"""Fresh genuine two-round original-slot minor chain, 28 necessary equations then contradiction."""
import argparse, importlib.util, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

BASE = 'semisimple_minimal12_point6_minor_obstruction18'
OLD = Path('lean/sl3_F_2') / BASE
NAME = 'semisimple_minimal12_point6_multi_round_minor_targets18'
REL = Path('lean/sl3_F_2') / NAME
PREFIX = 'Sl3Rank.Sl3.Sem12SlotMinors.'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=56)
    args = ap.parse_args()
    output, result_path = ROOT / args.output, ROOT / args.result
    lib = output / 'lib'
    assert not lib.exists(), 'Fresh isolated output required'
    assert not result_path.exists(), 'Preserve frozen receipt'
    prior_path = ROOT / OLD / 'first_minor_target_verification.json'
    assert sha(prior_path) == 'ed1dec750fce17f09a0c99d2a5678740842ad939e3bde75b85cb48ba55161aa3'
    prior = json.loads(prior_path.read_text())
    assert prior['status'].endswith('LEAN_PASS') and set(prior['qualified_axioms']) == STD
    support = {str(prior_path.relative_to(ROOT)): sha(prior_path)}
    for table in ['formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                  'byte_checked_generated_export_hashes', 'inherited_cached_dependency_olean_hashes',
                  'authenticated_prior_source_object_log_input_and_engine_hashes']:
        for p, h in prior.get(table, {}).items():
            if p in support:
                assert support[p] == h, p
            support[p] = h
    objects = {}
    for receipt in [prior] + [json.loads((ROOT / OLD / n).read_text()) for n in
            ['first_linear_target_verification.json','encoded_rows_verification.json', 'full_factor_source_verification.json']]:
        for source, item in receipt['rebuilt_objects_and_logs'].items():
            objects[source] = item['olean_path']
            support[item['olean_path']] = item['olean_sha256']
            support[item['log_path']] = item['log_sha256']
    ordinary = json.loads((ROOT / OLD / 'ordinary_slot_verification.json').read_text())
    objects[ordinary['source']] = ordinary['rebuilt_olean_path']
    assert len(objects) == 9
    for p, h in support.items():
        assert sha(ROOT / p) == h, p
    exporter = ROOT / 'code/sl3_F_2/generate_sem12_multi_round_minor_target_lean.py'
    spec = importlib.util.spec_from_file_location('first_minor_export', exporter)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    byte_exports = {}
    for name, content in module.export().items():
        path = ROOT / REL / name
        assert path.read_bytes() == content.encode(), path
        byte_exports[str(path.relative_to(ROOT))] = sha(path)
    sources = [OLD/'MinorChains.lean',REL/'MultiRoundMinor2_8_13.lean']
    own = set(map(str,sources))
    pins = closure(ROOT / REL / 'MultiRoundMinor2_8_13.lean')
    for p, h in pins.items():
        if p in support:
            assert support[p] == h, p
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in
        [Path(__file__), exporter, ROOT / 'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private = lib / 'sl3_F_2' / NAME
    private.mkdir(parents=True)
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
    names = ['OriginalMinorChainTarget.products_impossible','OriginalMinorChainTarget.ordinary_impossible',
        'multiRoundMinor_2_8_13_good','multiRoundMinor_2_8_13_ordinary_impossible']
    expected = {PREFIX + n: STD for n in names}
    parsed, built = {}, {}
    start, tick = utc(), time.monotonic()
    for source in sources:
        stem=source.stem
        target=lib/source.relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True,exist_ok=True)
        cp = subprocess.run(['taskset', '-c', str(args.cpu), str(LEAN), '-o', str(target), str(ROOT / source)],
                            cwd=ROOT, env=env, text=True, capture_output=True)
        text = cp.stdout + cp.stderr
        log = output / (stem + '.log')
        log.write_text(text)
        assert cp.returncode == 0 and 'error:' not in text and 'sorryAx' not in text, text[-20000:]
        gates = {n: {x.strip() for x in raw.split(',')} for n, raw in re.findall(
            r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
        for n, axioms in gates.items():
            assert n in expected and axioms == expected[n], (n, axioms)
        assert not (set(parsed) & set(gates))
        parsed.update(gates)
        built[str(source)] = dict(olean_path=str(target.relative_to(ROOT)), olean_sha256=sha(target),
                                 log_path=str(log.relative_to(ROOT)), log_sha256=sha(log))
        print(stem, 'PASS', flush=True)
    assert parsed == expected
    for table in [pins, support, tool_pins, cached]:
        for p, h in table.items():
            assert sha(ROOT / p) == h, p
    for name, content in module.export().items():
        assert (ROOT / REL / name).read_bytes() == content.encode(), name
    result = dict(status='FIRST_TWO_ROUND_MINOR_CHAIN_CANONICAL_ACTUAL_ORIGINAL_SLOT_EXCLUSION_LEAN_PASS',
        started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=2, formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
        byte_checked_generated_export_hashes=byte_exports,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached, rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD), exact_public_axiom_gates={n: sorted(a) for n, a in parsed.items()},
        new_native_premises=0, literal_representative_case=[2,8,13],
        original_selected_slots=12, original_coefficient_source_coordinates=300,
        full_restricted_tensor_coefficients=256,analytic_minor_rounds=2,
        necessary_original300_variable_equations_appended=28,final_source_minor_contradiction_stages=1,
        all_29_original_slot_minor_source_stages_kernel_checked=True,
        original_source_vector_and_free_coordinate_readouts_retained=True,
        exact_frozen_generic_original_source_minor_engine_used=True,
        original_ordinary_factor_products_supply_minor_zero=True,
        actual_canonical_tensor_target_matched_in_Lean=True,
        arbitrary_full_factor_lifts_zero_and_repeated_original_factors_retained=True,
        all_6974_minor_constant_cases_proved=False, actual_selected_profile_normalization_proved=False,
        actual_static_minor_case_cover_proved=False, actual_whole_SEM12_point6_exclusion_proved=False,
        solver_calls=0, production_changed=False, global_rank_claim=None,
        extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True, exist_ok=True)
    result_path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and
        k not in ['rebuilt_objects_and_logs', 'exact_public_axiom_gates']}, indent=2))


if __name__ == '__main__':
    main()
