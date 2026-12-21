"""Verify the 3426 unflagged one-round multiple-minor leaves, reusing the first.

No solver is called. Existing first-case sources and objects are authenticated,
not rebuilt. Every other leaf is freshly compiled once on a bounded worker.
"""
import argparse, concurrent.futures, importlib.util, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

BASE = 'semisimple_minimal12_point6_minor_obstruction18'
NAME = 'semisimple_minimal12_point6_multiple_minor_targets18'
OLD = Path('lean/sl3_F_2') / BASE
REL = Path('lean/sl3_F_2') / NAME
PREFIX = 'Sl3Rank.Sl3.Sem12SlotMinors.'
FIRST_SHA = 'd7dfd14e730be13f66354acd6da9a317659068cbfe57a4d81a5cba1b12526ead'


def collection_source(cases):
    imports=[];entries=[]
    for c in cases:
        label='_'.join(map(str,c))
        if c==(6,8,9):
            imports.append('import sl3_F_2.semisimple_minimal12_point6_one_round_minor_targets18.OneRoundMinor6_8_9')
            leaf='oneRoundMinor_6_8_9'
        else:
            imports.append('import sl3_F_2.'+NAME+'.OneRoundMinor'+label)
            leaf='oneRoundMinor_'+label
        entries.append('⟨('+','.join(map(str,c))+'),'+leaf+','+leaf+'_good,rfl⟩')
    return '\n'.join(imports)+"""

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedMultipleMinorCase where
  key : ℕ × ℕ × ℕ
  leaf : OriginalMinorTarget
  good : leaf.good
  target_eq : leaf.target=canonicalTargetCode

def checkedMultipleMinorCases : Fin 3426 → CheckedMultipleMinorCase :=
  !["""+',\n    '.join(entries)+"""]

theorem all_multiple_minor_good (i : Fin 3426) :
    (checkedMultipleMinorCases i).leaf.good := (checkedMultipleMinorCases i).good

theorem all_multiple_minor_ordinary_impossible (i : Fin 3426)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h j k,∑ t,vec 4 ((checkedMultipleMinorCases i).leaf.profiles t) h*(af t j*cf t k)=
      restrictionTarget canonicalW h j k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 ((checkedMultipleMinorCases i).leaf.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 ((checkedMultipleMinorCases i).leaf.right t j))) : False := by
  apply (checkedMultipleMinorCases i).leaf.ordinary_impossible (all_multiple_minor_good i) af cf
  · intro h j k
    change _=literalTarget256 (checkedMultipleMinorCases i).leaf.target h j k
    rw [(checkedMultipleMinorCases i).target_eq,← canonical_target_eq]
    exact hT h j k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.all_multiple_minor_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.all_multiple_minor_ordinary_impossible
"""


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpus', default='57,58,59')
    args = ap.parse_args()
    cpus = list(map(int, args.cpus.split(',')))
    assert len(cpus) == len(set(cpus)) and cpus
    output, result_path = ROOT / args.output, ROOT / args.result
    lib = output / 'lib'
    assert not lib.exists(), 'Fresh isolated output required'
    assert not result_path.exists(), 'Preserve final receipt'
    prior_path = ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_one_round_minor_targets18/first_verification.json'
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
            ['first_minor_target_verification.json','first_linear_target_verification.json',
             'encoded_rows_verification.json', 'full_factor_source_verification.json']]:
        for source, item in receipt['rebuilt_objects_and_logs'].items():
            objects[source] = item['olean_path']
            support[item['olean_path']] = item['olean_sha256']
            support[item['log_path']] = item['log_sha256']
    ordinary = json.loads((ROOT / OLD / 'ordinary_slot_verification.json').read_text())
    objects[ordinary['source']] = ordinary['rebuilt_olean_path']
    assert len(objects) == 10
    for p, h in support.items():
        assert sha(ROOT / p) == h, p
    exporter = ROOT / 'code/sl3_F_2/generate_sem12_one_round_minor_target_lean.py'
    assert sha(exporter) == support[str(exporter.relative_to(ROOT))]
    spec = importlib.util.spec_from_file_location('frozen_first_linear_export', exporter)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    data_path = ROOT / 'proofs/sl3_F_2' / BASE / 'data.json'
    data = json.loads(data_path.read_text())
    certificates = []
    for p in sorted(data_path.parent.glob('certificates_shard*.json')):
        certificates.extend(json.loads(p.read_text())['cases'])
    def hint_length(h):
        return len(h) if isinstance(h,list) else int(h,16).bit_count()
    cases = sorted(tuple(c['case']) for c in certificates
        if c['leaf']=='MINOR_CONSTANT_ONE' and not c['diagonal_all_six']
        and len(c['rounds'])==1 and hint_length(c['rounds'][0]['constant_one_hint'])>1)
    assert len(cases) == len(set(cases)) == 3426 and (6, 8, 9) in cases
    cases_bytes = json.dumps(cases, separators=(',', ':')).encode()
    import hashlib
    cases_sha = hashlib.sha256(cases_bytes).hexdigest()
    own, byte_exports, generated = set(), {}, {}
    (ROOT / REL).mkdir(parents=True, exist_ok=True)
    start, tick = utc(), time.monotonic()
    for index, case in enumerate(cases):
        if case==(6,8,9):
            path=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_one_round_minor_targets18/OneRoundMinor6_8_9.lean'
            assert sha(path)==support[str(path.relative_to(ROOT))]
        else:
            exported=module.export(case)
            name='OneRoundMinor'+'_'.join(map(str,case))+'.lean'
            path=ROOT/REL/name
            content=exported[name]
            if path.exists():
                assert path.read_bytes()==content.encode(),path
            else:
                path.write_text(content)
            own.add(str(path.relative_to(ROOT)))
        byte_exports[str(path.relative_to(ROOT))]=sha(path)
        generated[case]=path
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
                 [Path(__file__), ROOT / 'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private = lib / 'sl3_F_2' / NAME
    private.mkdir(parents=True)
    old_private = lib / 'sl3_F_2' / BASE
    old_private.mkdir()
    for source, obj in objects.items():
        linked=lib/Path(source).relative_to('lean').with_suffix('.olean')
        linked.parent.mkdir(parents=True,exist_ok=True)
        linked.symlink_to(ROOT/obj)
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

    fresh_cases = [c for c in cases if c != (6, 8, 9)]
    built = {}

    def worker(worker_index):
        records = {}
        for case in fresh_cases[worker_index::len(cpus)]:
            label = '_'.join(map(str, case))
            source = generated[case]
            records[str(source.relative_to(ROOT))] = compile_one(source, cpus[worker_index],
                ['oneRoundMinor_' + label + '_good', 'oneRoundMinor_' + label + '_ordinary_impossible'])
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
    assert len(built) == 3425
    print('All 3425 additional multiple-minor leaves compiled; checking collection', flush=True)
    built[str(collection.relative_to(ROOT))] = compile_one(collection, cpus[0],
        ['all_multiple_minor_good','all_multiple_minor_ordinary_impossible'])
    for table in [pins, support, tool_pins, cached, byte_exports]:
        for p, h in table.items():
            assert sha(ROOT / p) == h, p
    result = dict(status='ALL_3426_MULTIPLE_MINOR_REPRESENTATIVES_CANONICAL_ACTUAL_LEAN_PASS',
        started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=3426, authenticated_prior_first_minor_leaf_reused=True,
        literal_case_count=3426, exact_ordered_literal_cases=cases, ordered_literal_cases_sha256=cases_sha,
        formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
        byte_checked_generated_export_hashes=byte_exports,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached, rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD), exact_public_axiom_gate_count=6852,
        new_native_premises=0, original_selected_slots=12,
        original_coefficient_source_coordinates=300, full_restricted_tensor_coefficients=256,
        all_cited_original_slot_minors_and_source_xor_recoveries_kernel_checked=True,
        actual_canonical_tensor_target_matched_in_Lean=True,
        all_6974_minor_constant_cases_proved=False,
        actual_selected_profile_normalization_proved=False, actual_static_minor_case_cover_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False, solver_calls=0, production_changed=False,
        global_rank_claim=None, extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True, exist_ok=True)
    result_path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs', 'exact_ordered_literal_cases']}, indent=2))


if __name__ == '__main__':
    main()
