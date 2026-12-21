"""Check the complete Boolean frame family and its actual paired-column corollary."""
import argparse
import fcntl
import json
import os
import re
import subprocess
import time
from pathlib import Path

from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

PREFIX = Path('lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18')
MANIFEST = str(PREFIX/'boolean_frame_family_source_manifest.json')
MANIFEST_SHA = '2809451c03a2951da23bbd7a0e0c6fd8a1aa7ecc8c705e547e1a78f192a38b35'
PRIORS = {str(PREFIX/'boolean_frame_soundness_verification.json'):
              '8b622e61aafa7e819318b8e7946c70521ca27772e30283875d5f1585a934925a',
          str(PREFIX/'boolean_frame_pilot_verification.json'):
              '3cd3928567b071a5b6d6b3069ae51930e0cf8534eaaf5e42472371350cebfb62'}
INPUTS = {'.work/agent3/sem12_tight4_positive_frame_catalogue_preparation/preparation.json':
              'd0e21796a1fd11b7a99535d7ae1c767baf191b435023c88d72bbe6e7df7663ef',
          MANIFEST: MANIFEST_SHA}


def gates_from(text, expected):
    assert 'error:' not in text and 'sorryAx' not in text
    records = [(n, {x.strip() for x in raw.split(',')} if raw.strip() else set())
               for n, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)]
    records += [(n, set()) for n in re.findall(r"'([^']+)' does not depend on any axioms", text)]
    assert len(records) == len(set(n for n, _ in records)), records
    gates = dict(records)
    assert set(gates) == set(expected) and all(v <= STD for v in gates.values()), gates
    return gates


def dump(path, value):
    temp = path.with_suffix(path.suffix+'.tmp')
    temp.write_text(json.dumps(value, indent=2)+'\n')
    temp.replace(path)


def locks_for_stage(cpu, threshold):
    """Use the existing shared reservation and short compiler lock, releasing both on waits."""
    while True:
        reservation = (ROOT/'.work/agent3/sem12_twelve_gib_stage_serial.lock').open('a+')
        if not try_lock(reservation, fcntl.LOCK_SH):
            reservation.close()
            print('WAIT_EXISTING_12GB_STAGE_RESERVATION', flush=True)
            time.sleep(10)
            continue
        serial = (ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+')
        if not try_lock(serial, fcntl.LOCK_EX):
            serial.close()
            reservation.close()
            time.sleep(10)
            continue
        available = int(next(x.split()[1] for x in Path('/proc/meminfo').read_text().splitlines()
                             if x.startswith('MemAvailable:')))/1024**2
        conflicts = []
        for p in Path('/proc').iterdir():
            if not p.name.isdigit():
                continue
            try:
                args = (p/'cmdline').read_bytes().split(b'\0')
                if args[0].endswith(b'/bin/lean') and cpu in os.sched_getaffinity(int(p.name)):
                    conflicts.append(dict(pid=int(p.name), affinity=sorted(os.sched_getaffinity(int(p.name)))))
            except (FileNotFoundError, ProcessLookupError, PermissionError):
                pass
        if available >= threshold and not conflicts:
            return reservation, serial, dict(available_gib=available, checked_utc=utc(),
                                            free_cpu=cpu, direct_threshold_gib=threshold,
                                            shared_12gb_reservation_held=True, short_compiler_lock_held=True)
        serial.close()
        reservation.close()
        print('WAIT_DIRECT_HEADROOM_OR_CPU', round(available, 3), conflicts, flush=True)
        time.sleep(10)


def try_lock(handle, operation):
    try:
        fcntl.flock(handle.fileno(), operation | fcntl.LOCK_NB)
        return True
    except BlockingIOError:
        return False


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=55)
    ap.add_argument('--reuse-progress', type=Path)
    ap.add_argument('--max-new-sources', type=int)
    a = ap.parse_args()
    out, destination = ROOT/a.output, ROOT/a.result
    assert not out.exists() and not destination.exists()
    assert sha(ROOT/MANIFEST) == MANIFEST_SHA
    manifest = json.loads((ROOT/MANIFEST).read_text())
    sources = manifest['formal_source_hashes']
    expected = manifest['public_theorems']
    order = [str(PREFIX/(n+'.lean')) for n in manifest['compilation_order']]
    assert len(sources) == len(order) == len(set(order)) == 259 and set(order) == set(sources)
    assert manifest['total_bounded_codes'] == 65536 and manifest['new_literal_kernel_decisions'] == 65472
    assert len(set(manifest['reused_accepted_pilot_codes'])) == 64
    for p, digest in INPUTS.items():
        assert sha(ROOT/p) == digest, p
    for p, digest in sources.items():
        assert sha(ROOT/p) == digest, p
    tools = {str(p.relative_to(ROOT)): sha(p) for p in [Path(__file__),
        ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
        ROOT/'code/sl3_F_2/generate_sem12_tight4_boolean_frame_family_lean.py']}
    assert tools['code/sl3_F_2/generate_sem12_tight4_boolean_frame_family_lean.py'] == manifest['generator_sha256']
    engines = {str(LEAN): sha(LEAN), str(MATHLIB/'lake-manifest.json'): sha(MATHLIB/'lake-manifest.json')}
    support, by_source = {}, {}
    for p, digest in PRIORS.items():
        assert sha(ROOT/p) == digest, p
        receipt = json.loads((ROOT/p).read_text())
        assert receipt['status'].endswith('LEAN_PASS') and receipt['new_native_premises'] == 0
        for key, table in receipt.items():
            if key.endswith('hashes') and isinstance(table, dict):
                for path, value in table.items():
                    if isinstance(value, str):
                        assert path not in support or support[path] == value, path
                        support[path] = value
        for source, item in receipt['rebuilt_objects_and_logs'].items():
            support[item['olean_path']] = item['olean_sha256']
            support[item['log_path']] = item['log_sha256']
            by_source[source] = item['olean_path']
    pins = closure(ROOT/PREFIX/'ActualFrameCatalogue.lean')
    assert all(pins.get(p) == v for p, v in sources.items())
    cache = ROOT/'lean/.lake/build/lib/lean'
    objects, inherited = {}, {}
    for source, digest in pins.items():
        if source in sources:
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
    built, all_gates, reused = {}, {}, {}
    if a.reuse_progress:
        old = json.loads((ROOT/a.reuse_progress).read_text())
        assert old['family_source_manifest_sha256'] == MANIFEST_SHA and old['new_native_premises'] == 0
        assert old['reproducer_source_hashes'] == tools and old['compiler_and_mathlib_manifest_hashes'] == engines
        for source, item in old['rebuilt_objects_and_logs'].items():
            assert source in sources and item['source_sha256'] == sources[source]
            assert sha(ROOT/item['olean_path']) == item['olean_sha256']
            assert sha(ROOT/item['log_path']) == item['log_sha256']
            gates = gates_from((ROOT/item['log_path']).read_text(), expected[Path(source).stem])
            assert item['exact_public_axiom_gates'] == {n: sorted(v) for n, v in gates.items()}
            built[source], reused[source] = item, item
            all_gates.update(gates)
    start, tick, fresh = utc(), time.monotonic(), 0

    def progress(status):
        return dict(status=status, updated_utc=utc(), started_utc=start, new_native_premises=0,
                    family_source_manifest_sha256=MANIFEST_SHA,
                    formal_source_hashes=pins, reproducer_source_hashes=tools,
                    compiler_and_mathlib_manifest_hashes=engines,
                    authenticated_prior_receipt_hashes=PRIORS, authenticated_input_hashes=INPUTS,
                    inherited_dependency_olean_hashes=inherited,
                    rebuilt_objects_and_logs=built,
                    exact_public_axiom_gates={n: sorted(v) for n, v in all_gates.items()},
                    accepted_blocks=sum(Path(p).stem.startswith('BooleanFrameCheck') for p in built),
                    total_blocks=256, fresh_sources_compiled=fresh,
                    reused_successful_source_objects=len(reused),
                    complete_65536_cover_not_inferred_from_partial_progress=True)

    for source in order:
        target = lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True, exist_ok=True)
        if source in reused:
            target.symlink_to(ROOT/reused[source]['olean_path'])
            continue
        if a.max_new_sources is not None and fresh >= a.max_new_sources:
            dump(out/'accepted_source_progress.json', progress('PARTIAL_COMPLETE_BOOLEAN_FRAME_FAMILY_SOURCE_ACCEPTANCE'))
            print('PLANNED_PARTIAL_STOP', len(built), 'accepted sources', flush=True)
            return
        assert sha(ROOT/source) == sources[source]
        final = Path(source).stem == 'ActualFrameCatalogue'
        memory, threshold = (6000, 26) if final else (2000, 22)
        reservation, serial, launch = locks_for_stage(a.cpu, threshold)
        one = time.monotonic()
        try:
            cp = subprocess.run(['taskset', '-c', str(a.cpu), str(LEAN), '-j1', f'--memory={memory}',
                                 '-o', str(target), str(ROOT/source)], cwd=ROOT,
                                env=dict(os.environ, LEAN_PATH=':'.join(map(str, paths))),
                                text=True, capture_output=True)
        finally:
            serial.close()
            reservation.close()
        text = cp.stdout+cp.stderr
        log = out/(Path(source).stem+'.log')
        log.write_text(text)
        assert cp.returncode == 0, text[-16000:]
        gates = gates_from(text, expected[Path(source).stem])
        all_gates.update(gates)
        built[source] = dict(source_sha256=sources[source], olean_path=str(target.relative_to(ROOT)),
                             olean_sha256=sha(target), log_path=str(log.relative_to(ROOT)),
                             log_sha256=sha(log), elapsed_seconds=time.monotonic()-one,
                             exact_public_axiom_gates={n: sorted(v) for n, v in gates.items()},
                             launch_resource_observation=launch, compiler_memory_limit_mb=memory)
        fresh += 1
        dump(out/'accepted_source_progress.json', progress('PARTIAL_COMPLETE_BOOLEAN_FRAME_FAMILY_SOURCE_ACCEPTANCE'))
        print(Path(source).stem, 'PASS', len(built), '/259', flush=True)
    for table in [pins, tools, engines, inherited, PRIORS, INPUTS]:
        for p, digest in table.items():
            assert sha(ROOT/p) == digest, p
    assert set(built) == set(sources)
    assert set(all_gates) == {n for group in expected.values() for n in group} and len(all_gates) == 260
    result = progress('COMPLETE65536_BOOLEAN_FRAME_CONTROLS_AND_UNCONDITIONAL_ACTUAL_CANONICAL_PAIRED59_FRAME_CATALOGUE_LEAN_PASS')
    result.update(stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  total_bounded_codes=65536, singular_controls=45376, nonsingular_controls=20160,
                  reused_previously_accepted_literal_controls=64, new_literal_controls=65472,
                  complete_65536_boolean_cover_proved=True,
                  actual_59_frame_cover_unconditionally_proved=True,
                  exact_original_paired_four_slots_and_full_eight_coordinate_columns=True,
                  one_shared_permutation_for_both_outer_families=True,
                  actual_canonical_own4_arbitrary_decomposition_length=True,
                  external_finite_cover_or_nonsingularity_premise_at_actual_theorem=False,
                  whole_transformed_decomposition_transport_proved=False,
                  residual_pencil_cover_proved=False, whole_tight4_proved=False,
                  whole_sem12_proved=False, production_changed=False, solver_calls=0,
                  global_rank_claim=None, extension_field_catalogue_claim=False)
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(dict(status=result['status'], stopped_utc=result['stopped_utc'],
                          elapsed_seconds=result['elapsed_seconds'], accepted_sources=len(built),
                          exact_axiom_gates=len(all_gates)), indent=2))


if __name__ == '__main__':
    main()
