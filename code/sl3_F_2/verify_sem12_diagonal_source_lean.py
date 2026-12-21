"""Fresh actual original common-point diagonal source equations and augmentation."""
import argparse, importlib.util, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_minimal12_point6_minor_obstruction18'
REL = Path('lean/sl3_F_2') / NAME
PREFIX = 'Sl3Rank.Sl3.Sem12SlotMinors.'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=57)
    args = ap.parse_args()
    output, result_path = ROOT / args.output, ROOT / args.result
    lib = output / 'lib'
    assert not lib.exists(), 'Fresh isolated output required'
    assert not result_path.exists(), 'Preserve frozen receipt'
    prior_path = ROOT / REL / 'first_linear_target_verification.json'
    assert sha(prior_path) == '5c9ac313cbbaecd4c6cfa9e0dd75cd5e5bb85a2acefe45974b22a00851c95685'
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
    for receipt in [prior] + [json.loads((ROOT / REL / n).read_text()) for n in
            ['encoded_rows_verification.json', 'full_factor_source_verification.json']]:
        for source, item in receipt['rebuilt_objects_and_logs'].items():
            objects[source] = item['olean_path']
            support[item['olean_path']] = item['olean_sha256']
            support[item['log_path']] = item['log_sha256']
    ordinary = json.loads((ROOT / REL / 'ordinary_slot_verification.json').read_text())
    objects[ordinary['source']] = ordinary['rebuilt_olean_path']
    common_path=ROOT/REL/'common_point_verification.json'
    assert sha(common_path)=='e432b5e3f9803c02b2b1f1204f07ecbd81176087429cd8dd313cc68344380051'
    common=json.loads(common_path.read_text())
    support[str(common_path.relative_to(ROOT))]=sha(common_path)
    for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                  'inherited_cached_dependency_olean_hashes']:
        for p,h in common[table].items():
            if p in support: assert support[p]==h,p
            support[p]=h
    objects[common['source']]=common['rebuilt_olean_path']
    support[common['rebuilt_olean_path']]=common['rebuilt_olean_sha256']
    support[common['compile_log_path']]=common['compile_log_sha256']
    assert len(objects)==8
    for p, h in support.items():
        assert sha(ROOT / p) == h, p
    stems = ['DiagonalRows', 'AugmentedLinearTargets']
    own = {str(REL / (s + '.lean')) for s in stems}
    pins = closure(ROOT / REL / 'AugmentedLinearTargets.lean')
    for p, h in pins.items():
        if p in support:
            assert support[p] == h, p
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in
        [Path(__file__), ROOT / 'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private = lib / 'sl3_F_2' / NAME
    private.mkdir(parents=True)
    for source, obj in objects.items():
        (private / Path(source).with_suffix('.olean').name).symlink_to(ROOT / obj)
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
    names = ['original_full_factor_diagonal_row','packedDiagonalRow_correct',
        'original_full_factor_packed_diagonal_row','original_common_point_diagonal_value',
        'original_source_holds_append','original_diagonal_source_holds',
        'AugmentedLinearTargetLeaf.source_impossible','AugmentedLinearTargetLeaf.ordinary_impossible',
        'AugmentedLinearTargetLeaf.actual_common_point_impossible']
    expected = {PREFIX + n: STD for n in names}
    parsed, built = {}, {}
    start, tick = utc(), time.monotonic()
    for stem in stems:
        source, target = REL / (stem + '.lean'), private / (stem + '.olean')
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
    result = dict(status='ACTUAL_ORIGINAL_COMMON_POINT_DIAGONAL_SOURCE_AND_AUGMENTATION_LEAN_PASS',
        started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=2, formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached, rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD), exact_public_axiom_gates={n: sorted(a) for n,a in parsed.items()},
        new_native_premises=0, original_selected_slots=12,
        original_coefficient_source_coordinates=300, full_restricted_tensor_coefficients=256,
        additional_common_point_equations=6,
        additional_equations_derived_from_actual_full_original_decomposition=True,
        unchanged_original_products_preserved_through_source_augmentation=True,
        packed_diagonal_row_semantics_proved_for_all_original_slots_and_full_lifts=True,
        actual_common_point_rank4_and_both_original_supports_and_middle_count_remain_explicit=True,
        literal_augmented_static_certificates_instantiated=False,
        actual_selected_profile_normalization_proved=False,
        actual_static_minor_case_cover_proved=False, actual_whole_SEM12_point6_exclusion_proved=False,
        solver_calls=0, production_changed=False, global_rank_claim=None,
        extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True, exist_ok=True)
    result_path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and
        k not in ['rebuilt_objects_and_logs', 'exact_public_axiom_gates']}, indent=2))


if __name__ == '__main__':
    main()
