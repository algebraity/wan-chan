"""Check the direct original mixed-zero-block rank-three bound on both outer row matrices."""
import argparse, fcntl, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_minimal12_tight4_remainder_ranks18'
PREFIX = Path('lean/sl3_F_2') / NAME
PRE = 'Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.'
SOURCES = {'lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18/MixedBlockRankThree.lean': 'f8534d7b507917591fb94f6d1cfce66d202357323e957fdba1be2b2ee40c802b', 'lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18/CanonicalMixedBlockRows.lean': 'e0576e93e928baa27b6e9ad69602f9c85d127e0457a7ca26f58d83b1aefa6800'}
PUBLIC = {'MixedBlockRankThree': {'Sl3Rank.AltThree.Sem12TightFour.projected_zero_tensor_gives_original_pair_zero_product', 'Sl3Rank.AltThree.Sem12TightFour.supplied_pair_rows_rank_ge_five', 'Sl3Rank.AltThree.Sem12TightFour.eight_original_third_rows_rank_le_three_of_volume_and_zero_block'}, 'CanonicalMixedBlockRows': {'Sl3Rank.Sl3.Sem12TightFourActual.actual_quotient_quotient_offradical_zero', 'Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_same_original_both_offradical_ranks_le_three', 'Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_original_third_offradical_rows_le_three'}}
PRIORS = {'lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18/canonical_both_outer_verification.json': '9240348960dadba3f2195bc001aaae53725cbf2576c9040c7f993ac8d53aab3b'}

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
    inputs = {}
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
            lock = (ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+')
            fcntl.flock(lock.fileno(), fcntl.LOCK_EX)
            while True:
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
                print('WAIT_HEADROOM_OR_CPU', available, conflicts, flush=True)
                time.sleep(10)
            one = time.monotonic()
            cp = subprocess.run(['taskset', '-c', str(a.cpu), str(LEAN), '-j1', '--memory=6000',
                                 '-o', str(target), str(ROOT/source)], cwd=ROOT,
                                env=dict(os.environ, LEAN_PATH=':'.join(map(str, paths))),
                                text=True, capture_output=True)
            lock.close()
            text = cp.stdout+cp.stderr
            log = out/(Path(source).stem+'.log')
            log.write_text(text)
            assert cp.returncode == 0, text[-14000:]
            gates = gates_from(text, PUBLIC[Path(source).stem])
            all_gates.update(gates)
            built[source] = dict(source_sha256=digest, olean_path=str(target.relative_to(ROOT)),
                                 olean_sha256=sha(target), log_path=str(log.relative_to(ROOT)),
                                 log_sha256=sha(log), elapsed_seconds=time.monotonic()-one)
        (out/'accepted_source_progress.json').write_text(json.dumps(dict(
            status='PARTIAL_DIRECT_MIXED_BLOCK_SOURCE_ACCEPTANCE_ONLY', new_native_premises=0,
            rebuilt_objects_and_logs=built, exact_public_axiom_gates={n: sorted(v) for n, v in all_gates.items()}),
            indent=2)+'\n')
        print(Path(source).stem, 'PASS', flush=True)
    for table in [pins, tools, engines, inherited, PRIORS, inputs]:
        for p, digest in table.items():
            assert sha(ROOT/p) == digest, p
    assert set(all_gates) == set.union(*PUBLIC.values())
    result = dict(status='ACTUAL_CANONICAL_TIGHT4_SAME_ORIGINAL_EIGHT_BOTH_OFFRADICAL_ROW_RANKS_AT_MOST_THREE_FROM_DIRECT_ZERO_PRODUCTS_LEAN_PASS',
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  formal_source_hashes=pins, reproducer_source_hashes=tools,
                  authenticated_prior_receipt_hashes=PRIORS, authenticated_input_hashes=inputs,
                  compiler_and_mathlib_manifest_hashes=engines, inherited_dependency_olean_hashes=inherited,
                  rebuilt_objects_and_logs=built, exact_public_axiom_gates={n: sorted(v) for n, v in all_gates.items()},
                  new_native_premises=0, fresh_sources_compiled=len(built)-len(reused),
                  reused_successful_source_objects=len(reused), same_original_eight_remainder_equivalence_retained=True,
                  both_original_outer_offradical_row_ranks_at_most_three_proved=True,
                  actual_quotient_volume_and_zero_mixed_block_derived=True,
                  independent_full_remainder_rank_six_or_rank_splitting_premise=False,
                  original_length_bound_required=False, intrinsic_live_floor_used=False,
                  whole_tight4_proved=False, whole_sem12_proved=False, production_changed=False,
                  solver_calls=0, global_rank_claim=None, extension_field_catalogue_claim=False)
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and k not in
                      ['rebuilt_objects_and_logs', 'exact_public_axiom_gates']}, indent=2))

if __name__ == '__main__':
    main()
