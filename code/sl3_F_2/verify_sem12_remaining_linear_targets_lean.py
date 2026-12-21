"""Extend the frozen original-row criterion to the 76 flagged linear leaves.

No solver is called. Existing first-case sources and objects are authenticated,
not rebuilt. Every additional leaf is freshly compiled once on a bounded worker.
"""
import argparse, concurrent.futures, importlib.util, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

BASE = 'semisimple_minimal12_point6_minor_obstruction18'
NAME = 'semisimple_minimal12_point6_extra_linear_targets18'
OLD = Path('lean/sl3_F_2') / BASE
REL = Path('lean/sl3_F_2') / NAME
PREFIX = 'Sl3Rank.Sl3.Sem12SlotMinors.'
FIRST_SHA = '5c9ac313cbbaecd4c6cfa9e0dd75cd5e5bb85a2acefe45974b22a00851c95685'


def collection_source(cases):
    imports = ['import sl3_F_2.' + (BASE if c == (10, 0, 1) else NAME) +
               '.LinearLeaf' + '_'.join(map(str, c)) for c in cases]
    entries = []
    for c in cases:
        label = '_'.join(map(str, c))
        entries.append('⟨(' + str(c[0]) + ',' + str(c[1]) + ',' + str(c[2]) +
                       '),linearLeaf_' + label + ',linearLeaf_' + label + '_good,rfl⟩')
    return '\n'.join(imports) + '''

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedExtraLinearCase where
  key : ℕ × ℕ × ℕ
  leaf : LinearTargetLeaf
  good : leaf.good
  target_eq : leaf.target=canonicalTargetCode

def checkedExtraLinearCases : Fin 76 → CheckedExtraLinearCase :=
  ![''' + ',\n    '.join(entries) + ''']

theorem all_extra_linear_good (i : Fin 76) :
    (checkedExtraLinearCases i).leaf.good := (checkedExtraLinearCases i).good

/-- Every entry excludes ordinary full factors in its literal domains for the
actual canonical restriction; reduction to these entries is a separate theorem. -/
theorem all_extra_linear_ordinary_impossible (i : Fin 76)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h j k,∑ t,vec 4 ((checkedExtraLinearCases i).leaf.profiles t) h*(af t j*cf t k)=
      restrictionTarget canonicalW h j k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 ((checkedExtraLinearCases i).leaf.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 ((checkedExtraLinearCases i).leaf.right t j))) : False := by
  apply (checkedExtraLinearCases i).leaf.ordinary_impossible (all_extra_linear_good i) af cf
  · intro h j k
    change _=literalTarget256 (checkedExtraLinearCases i).leaf.target h j k
    rw [(checkedExtraLinearCases i).target_eq,← canonical_target_eq]
    exact hT h j k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.all_extra_linear_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.all_extra_linear_ordinary_impossible
'''


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpus', default='55')
    args = ap.parse_args()
    cpus = list(map(int, args.cpus.split(',')))
    assert len(cpus) == len(set(cpus)) and cpus
    output, result_path = ROOT / args.output, ROOT / args.result
    lib = output / 'lib'
    assert not lib.exists(), 'Fresh isolated output required'
    assert not result_path.exists(), 'Preserve final receipt'
    prior_path = ROOT / OLD / 'first_linear_target_verification.json'
    assert sha(prior_path) == FIRST_SHA
    prior = json.loads(prior_path.read_text())
    assert prior['status'].endswith('LEAN_PASS') and set(prior['qualified_axioms']) == STD
    support = {str(prior_path.relative_to(ROOT)): FIRST_SHA}
    for table in ['formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                  'byte_checked_generated_export_hashes', 'inherited_cached_dependency_olean_hashes',
                  'authenticated_prior_source_object_log_input_and_engine_hashes']:
        for p, h in prior.get(table, {}).items():
            if p in support:
                assert support[p] == h, p
            support[p] = h
    objects = {}
    for receipt in [prior] + [json.loads((ROOT / OLD / n).read_text()) for n in
            ['encoded_rows_verification.json', 'full_factor_source_verification.json']]:
        for source, item in receipt['rebuilt_objects_and_logs'].items():
            objects[source] = item['olean_path']
            support[item['olean_path']] = item['olean_sha256']
            support[item['log_path']] = item['log_sha256']
    ordinary = json.loads((ROOT / OLD / 'ordinary_slot_verification.json').read_text())
    objects[ordinary['source']] = ordinary['rebuilt_olean_path']
    assert len(objects) == 7
    for p, h in support.items():
        assert sha(ROOT / p) == h, p
    exporter = ROOT / 'code/sl3_F_2/generate_sem12_remaining_linear_target_lean.py'
    # This new exporter retains the frozen original-row criterion; its bytes are pinned below.
    spec = importlib.util.spec_from_file_location('frozen_first_linear_export', exporter)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    data_path = ROOT / 'proofs/sl3_F_2' / BASE / 'data.json'
    data = json.loads(data_path.read_text())
    certificates = []
    for p in sorted(data_path.parent.glob('certificates_shard*.json')):
        certificates.extend(json.loads(p.read_text())['cases'])
    cases = sorted(tuple(c['case']) for c in certificates
                   if c['leaf'] == 'LINEAR_TARGET' and c['diagonal_all_six'])
    assert len(cases) == len(set(cases)) == 76 and (21, 1, 1) in cases
    cases_bytes = json.dumps(cases, separators=(',', ':')).encode()
    import hashlib
    cases_sha = hashlib.sha256(cases_bytes).hexdigest()
    own, byte_exports, generated = set(), {}, {}
    (ROOT / REL).mkdir(parents=True, exist_ok=True)
    start, tick = utc(), time.monotonic()
    for index, case in enumerate(cases):
        exported = module.export(case)
        assert (ROOT / OLD / 'CanonicalTarget.lean').read_bytes() == exported['CanonicalTarget.lean'].encode()
        name = 'LinearLeaf' + '_'.join(map(str, case)) + '.lean'
        path = ROOT / (OLD if case == (10, 0, 1) else REL) / name
        content = exported[name]
        if path.exists():
            assert path.read_bytes() == content.encode(), path
        else:
            path.write_text(content)
        byte_exports[str(path.relative_to(ROOT))] = sha(path)
        generated[case] = path
        if case != (10, 0, 1):
            own.add(str(path.relative_to(ROOT)))
        if index % 100 == 0:
            print('Generated', index + 1, '/', len(cases), flush=True)
    collection = ROOT / REL / 'Main.lean'
    text = collection_source(cases)
    if collection.exists():
        assert collection.read_bytes() == text.encode()
    else:
        collection.write_text(text)
    own.add(str(collection.relative_to(ROOT)))
    byte_exports[str(collection.relative_to(ROOT))] = sha(collection)
    pins = closure(collection)
    for p, h in pins.items():
        if p in support:
            assert support[p] == h, p
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in
                 [Path(__file__), exporter, ROOT / 'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private = lib / 'sl3_F_2' / NAME
    private.mkdir(parents=True)
    old_private = lib / 'sl3_F_2' / BASE
    old_private.mkdir()
    for source, obj in objects.items():
        (old_private / Path(source).with_suffix('.olean').name).symlink_to(ROOT / obj)
    cache = ROOT / 'lean/.lake/build/lib/lean'
    for p in (cache / 'sl3_F_2').iterdir():
        target = lib / 'sl3_F_2' / p.name
        if not target.exists():
            target.symlink_to(p)
    cached = {}
    for p in pins:
        if p in own or p in objects:
            continue
        obj = cache / Path(p).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(), obj
        cached[str(obj.relative_to(ROOT))] = sha(obj)
    paths = [lib, cache, MATHLIB / '.lake/build/lib/lean'] + sorted(
        (MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, LEAN_PATH=':'.join(map(str, paths)))

    def compile_one(source, cpu, expected_names):
        target = private / source.with_suffix('.olean').name
        t0 = time.monotonic()
        cp = subprocess.run(['taskset', '-c', str(cpu), str(LEAN), '-o', str(target), str(source)],
                            cwd=ROOT, env=env, text=True, capture_output=True)
        text = cp.stdout + cp.stderr
        log = output / (source.stem + '.log')
        log.write_text(text)
        assert cp.returncode == 0 and 'error:' not in text and 'sorryAx' not in text, (str(source), text[-20000:])
        gates = {n: {x.strip() for x in raw.split(',')} for n, raw in re.findall(
            r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
        assert gates == {PREFIX + n: STD for n in expected_names}, (str(source), gates)
        return dict(olean_path=str(target.relative_to(ROOT)), olean_sha256=sha(target),
                    log_path=str(log.relative_to(ROOT)), log_sha256=sha(log),
                    elapsed_seconds=time.monotonic()-t0, cpu=cpu,
                    exact_public_axiom_gates={n: sorted(a) for n, a in gates.items()})

    fresh_cases = [c for c in cases if c != (10, 0, 1)]
    built = {}

    def worker(worker_index):
        records = {}
        for case in fresh_cases[worker_index::len(cpus)]:
            label = '_'.join(map(str, case))
            source = generated[case]
            records[str(source.relative_to(ROOT))] = compile_one(source, cpus[worker_index],
                ['linearLeaf_' + label + '_good', 'linearLeaf_' + label + '_ordinary_impossible'])
            checkpoint = output / ('worker' + str(worker_index) + '_progress.json')
            checkpoint.write_text(json.dumps(dict(cpu=cpus[worker_index], completed=records), indent=2)+'\n')
            if len(records) % 10 == 0:
                print('Worker', cpus[worker_index], 'compiled', len(records), '/',
                      len(fresh_cases[worker_index::len(cpus)]), flush=True)
        return records

    with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus)) as pool:
        futures = [pool.submit(worker, i) for i in range(len(cpus))]
        for future in concurrent.futures.as_completed(futures):
            built.update(future.result())
    assert len(built) == 76
    print('All 76 additional leaves compiled; checking collection', flush=True)
    built[str(collection.relative_to(ROOT))] = compile_one(collection, cpus[0],
        ['all_extra_linear_good', 'all_extra_linear_ordinary_impossible'])
    for table in [pins, support, tool_pins, cached, byte_exports]:
        for p, h in table.items():
            assert sha(ROOT / p) == h, p
    result = dict(status='ALL_76_FLAGGED_LINEAR_TARGETS_USE_ORIGINAL256_ROWS_CANONICAL_ACTUAL_LEAN_PASS',
        started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=77, authenticated_original_frozen_criterion_reused=True,
        literal_case_count=76, exact_ordered_literal_cases=cases, ordered_literal_cases_sha256=cases_sha,
        formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
        byte_checked_generated_export_hashes=byte_exports,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached, rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD), exact_public_axiom_gate_count=154,
        new_native_premises=0, original_selected_slots=12,
        original_coefficient_source_coordinates=300, full_restricted_tensor_coefficients=256,
        all_cited_rows_matched_to_generic_original_full_coefficient_semantics=True,
        actual_canonical_tensor_target_matched_in_Lean=True,
        no_extra_common_point_source_equations_used=True, all_1018_linear_composition_proved=False,
        actual_selected_profile_normalization_proved=False, actual_static_minor_case_cover_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False, solver_calls=0, production_changed=False,
        global_rank_claim=None, extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True, exist_ok=True)
    result_path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs', 'exact_ordered_literal_cases']}, indent=2))


if __name__ == '__main__':
    main()
