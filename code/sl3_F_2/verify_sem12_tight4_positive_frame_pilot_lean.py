"""Check only positive-code semantics and64 witnesses; no full65536-cover claim."""
import argparse, fcntl, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_minimal12_tight4_remainder_ranks18'
PREFIX = Path('lean/sl3_F_2') / NAME
PRE = 'Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.'
SOURCES = {
    str(PREFIX/'PositiveFrameCodeData.lean'): '9f1e4ab33dd798ca03541471da42bde12eff0147a51ab8a95f8ab4a8ac4cd1a5',
    str(PREFIX/'PositiveFrameCodeSemantics.lean'): '8a3e4303c8f25174c64f5208a3f4f248c927fb93bc48d8dffc16739485b197bb',
    str(PREFIX/'PositiveFrameCodePilot.lean'): '11aadd0eaa65d25aba97966bbc6e3676e900c42b0eaca60190efd13048e6d8e6',
}
PUBLIC = {
    'PositiveFrameCodeData': {PRE+n for n in ['shared_slot_codes_bijective', 'frame_lift_projection',
        'frame_lift_annihilates_entire_actual_radical', 'frame_stabilizers_fix_actual_center']},
    'PositiveFrameCodeSemantics': {PRE+n for n in ['every_binary_square_frame_has_code',
        'positive_control_of_nonsingular_code', 'full_original_pair_normalizes_of_checked_code',
        'actual_canonical_tight4_frame_cover_of_positive_code_cover']},
    'PositiveFrameCodePilot': {PRE+'pilot64_positive_frame_controls'},
}
PRIORS = {
    str(PREFIX/'active_frame_uniqueness_verification.json'): 'aed5f9609e25cc9bb44fe2ed9ce5e90747a0002a2fcbbb90f22a7197e46fa11b',
    str(PREFIX/'all_centers_outer_ranks_verification.json'): 'db904394ffd072bd9bc4c6f21f9573efaf0f6a1119948717f016e71e43355945',
}
PREPARATION = '.work/agent3/sem12_tight4_positive_frame_catalogue_preparation/preparation.json'
PREPARATION_SHA = 'd0e21796a1fd11b7a99535d7ae1c767baf191b435023c88d72bbe6e7df7663ef'

def gates_from(text, expected):
    assert 'error:' not in text and 'sorryAx' not in text
    gates = {n: ({x.strip() for x in raw.split(',')} if raw.strip() else set())
             for n, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
    for n in re.findall(r"'([^']+)' does not depend on any axioms", text):
        assert n not in gates
        gates[n] = set()
    assert set(gates) == expected and all(v <= STD for v in gates.values()), gates
    return gates

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=55)
    ap.add_argument('--reuse-progress', type=Path)
    a = ap.parse_args()
    out, destination = ROOT/a.output, ROOT/a.result
    assert not out.exists() and not destination.exists()
    assert sha(ROOT/PREPARATION) == PREPARATION_SHA
    prep = json.loads((ROOT/PREPARATION).read_text())
    inputs = {PREPARATION: PREPARATION_SHA, **prep['input_sha256']}
    for p, h in inputs.items():
        assert sha(ROOT/p) == h, p
    for p, h in SOURCES.items():
        assert sha(ROOT/p) == h, p
    support, by_source = {}, {}
    for p, digest in PRIORS.items():
        assert sha(ROOT/p) == digest
        receipt = json.loads((ROOT/p).read_text())
        assert receipt['status'].endswith('LEAN_PASS') and receipt['new_native_premises'] == 0
        for key, table in receipt.items():
            if key.endswith('hashes') and isinstance(table, dict):
                for path, value in table.items():
                    if isinstance(value, str):
                        if path in support:
                            assert support[path] == value
                        support[path] = value
        for source, item in receipt['rebuilt_objects_and_logs'].items():
            support[item['olean_path']] = item['olean_sha256']
            support[item['log_path']] = item['log_sha256']
            by_source[source] = item['olean_path']
    pins = closure(ROOT/next(reversed(SOURCES)))
    cache = ROOT/'lean/.lake/build/lib/lean'
    objects, inherited = {}, {}
    for source, digest in pins.items():
        if source in SOURCES:
            assert SOURCES[source] == digest
            continue
        assert support.get(source) == digest, source
        suffix = str(Path(source).relative_to('lean').with_suffix('.olean'))
        candidates = ([by_source[source]] if source in by_source else []) + \
            [str((cache/suffix).relative_to(ROOT))] + [p for p in support if p.endswith('/'+suffix)]
        obj = next(p for p in candidates if p in support and (ROOT/p).is_file())
        assert sha(ROOT/obj) == support[obj], obj
        objects[source], inherited[obj] = obj, support[obj]
    out.mkdir(parents=True)
    lib = out/'lib'
    lib.mkdir()
    for source, obj in objects.items():
        target = lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True, exist_ok=True)
        target.symlink_to(ROOT/obj)
    paths = [lib, cache, MATHLIB/'.lake/build/lib/lean'] + \
        sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    tools = {str(p.relative_to(ROOT)): sha(p) for p in [Path(__file__),
        ROOT/'code/sl3_F_2/generate_sem12_tight4_positive_frame_pilot_lean.py',
        ROOT/'code/sl3_F_2/prepare_sem12_tight4_positive_frame_catalogue.py',
        ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
    engines = {str(LEAN): sha(LEAN), str(MATHLIB/'lake-manifest.json'): sha(MATHLIB/'lake-manifest.json')}
    built, all_gates, reused = {}, {}, {}
    if a.reuse_progress:
        old = json.loads((ROOT/a.reuse_progress).read_text())
        for source, item in old['rebuilt_objects_and_logs'].items():
            assert source in SOURCES and item['source_sha256'] == SOURCES[source]
            assert sha(ROOT/item['olean_path']) == item['olean_sha256']
            assert sha(ROOT/item['log_path']) == item['log_sha256']
            gates = gates_from((ROOT/item['log_path']).read_text(), PUBLIC[Path(source).stem])
            built[source] = item
            all_gates.update(gates)
            reused[source] = item
    start, tick = utc(), time.monotonic()
    for source, digest in SOURCES.items():
        target = lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True, exist_ok=True)
        if source in reused:
            target.symlink_to(ROOT/reused[source]['olean_path'])
        else:
            while True:
                lock = (ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+')
                fcntl.flock(lock.fileno(), fcntl.LOCK_EX)
                available = int(next(x.split()[1] for x in Path('/proc/meminfo').read_text().splitlines()
                                     if x.startswith('MemAvailable:')))/1024**2
                conflicts = []
                for proc in Path('/proc').iterdir():
                    if not proc.name.isdigit():
                        continue
                    try:
                        args = (proc/'cmdline').read_bytes().split(b'\0')
                        if args[0].endswith(b'/bin/lean') and os.sched_getaffinity(int(proc.name)) == {a.cpu}:
                            conflicts.append(proc.name)
                    except (FileNotFoundError, ProcessLookupError, PermissionError):
                        pass
                if available >= 26 and not conflicts:
                    break
                lock.close()
                print('WAIT_HEADROOM_OR_CPU', available, conflicts, flush=True)
                time.sleep(10)
            one = time.monotonic()
            log = out/(Path(source).stem+'.log')
            proc = subprocess.Popen(['taskset', '-c', str(a.cpu), str(LEAN), '-j1', '--memory=6000',
                                     '-o', str(target), str(ROOT/source)], cwd=ROOT,
                                    env=dict(os.environ, LEAN_PATH=':'.join(map(str, paths))),
                                    text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, bufsize=1)
            chunks, terminated_on_error = [], False
            with log.open('w') as stream:
                for line in proc.stdout:
                    chunks.append(line)
                    stream.write(line)
                    stream.flush()
                    if not terminated_on_error and ('error:' in line or 'sorryAx' in line):
                        proc.terminate()
                        terminated_on_error = True
                returncode = proc.wait()
            lock.close()
            text = ''.join(chunks)
            assert returncode == 0 and not terminated_on_error, text[-14000:]
            gates = gates_from(text, PUBLIC[Path(source).stem])
            all_gates.update(gates)
            built[source] = dict(source_sha256=digest, olean_path=str(target.relative_to(ROOT)),
                                 olean_sha256=sha(target), log_path=str(log.relative_to(ROOT)),
                                 log_sha256=sha(log), elapsed_seconds=time.monotonic()-one)
        (out/'accepted_source_progress.json').write_text(json.dumps(dict(
            status='PARTIAL_POSITIVE_FRAME_PILOT_ACCEPTED_OBJECTS_ONLY', new_native_premises=0,
            rebuilt_objects_and_logs=built, exact_public_axiom_gates={n: sorted(v) for n, v in all_gates.items()}),
            indent=2)+'\n')
        print(Path(source).stem, 'PASS', flush=True)
    for table in [pins, tools, engines, inherited, PRIORS, inputs]:
        for p, digest in table.items():
            assert sha(ROOT/p) == digest, p
    assert set(all_gates) == set.union(*PUBLIC.values())
    result = dict(status='POSITIVE64_FRAME_PILOT_AND_ACTUAL_ORIGINAL_FRAME_COVER_CONDITIONAL_ON_FULL65536_FINITE_GATE_LEAN_PASS',
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  formal_source_hashes=pins, reproducer_source_hashes=tools,
                  authenticated_prior_receipt_hashes=PRIORS, authenticated_input_hashes=inputs,
                  compiler_and_mathlib_manifest_hashes=engines, inherited_dependency_olean_hashes=inherited,
                  rebuilt_objects_and_logs=built, exact_public_axiom_gates={n: sorted(v) for n, v in all_gates.items()},
                  new_native_premises=0, fresh_sources_compiled=len(built)-len(reused),
                  reused_successful_source_objects=len(reused), literal_positive_pilot_cases=64,
                  complete_binary_matrix_encoder_proved=True, complete_65536_positive_control_premise_explicit=True,
                  unchanged_original_paired_full_columns_retained=True, actual_59_frame_cover_unconditionally_proved=False,
                  whole_tight4_proved=False, whole_sem12_proved=False, production_changed=False,
                  solver_calls=0, global_rank_claim=None, extension_field_catalogue_claim=False)
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and k not in
                      ['rebuilt_objects_and_logs', 'exact_public_axiom_gates']}, indent=2))

if __name__ == '__main__':
    main()
