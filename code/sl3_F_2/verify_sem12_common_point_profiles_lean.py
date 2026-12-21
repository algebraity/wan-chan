"""Fresh original-factor parity/count bridge for all 896 common-point leaves."""
import argparse, importlib.util, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_minimal12_point6_minor_obstruction18'
REL = Path('lean/sl3_F_2') / NAME
PREFIX = 'Sl3Rank.Sl3.Sem12CommonPoint.'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=55)
    args = ap.parse_args()
    output, result_path = ROOT / args.output, ROOT / args.result
    lib = output / 'lib'
    assert not lib.exists(), 'Fresh isolated output required'
    assert not result_path.exists(), 'Preserve frozen receipt'
    prior_path = ROOT / REL / 'common_point_verification.json'
    assert sha(prior_path) == 'e432b5e3f9803c02b2b1f1204f07ecbd81176087429cd8dd313cc68344380051'
    prior = json.loads(prior_path.read_text())
    assert prior['status'].endswith('LEAN_PASS') and set(prior['qualified_axioms']) == STD
    support = {str(prior_path.relative_to(ROOT)): sha(prior_path)}
    for table in ['formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                  'inherited_cached_dependency_olean_hashes']:
        for p, h in prior.get(table, {}).items():
            if p in support:
                assert support[p] == h, p
            support[p] = h
    support[prior['rebuilt_olean_path']] = prior['rebuilt_olean_sha256']
    support[prior['compile_log_path']] = prior['compile_log_sha256']
    data_path = ROOT / 'proofs/sl3_F_2' / NAME / 'data.json'
    assert sha(data_path) == '4a48a319b381d657cd8c77ddf3ab4157c3feb7c5b838c8998731a9b805932f71'
    data = json.loads(data_path.read_text())
    inputs = {str(data_path.relative_to(ROOT)): sha(data_path)}
    inputs.update({str((data_path.parent / p).relative_to(ROOT)): h
                   for p, h in data['frozen_files'].items()})
    inputs.update(data['dependencies'])
    for table in [support, inputs]:
        for p, h in table.items():
            assert sha(ROOT / p) == h, p
    exporter = ROOT / 'code/sl3_F_2/generate_sem12_common_point_profiles_lean.py'
    spec = importlib.util.spec_from_file_location('common_point_profiles_export', exporter)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    byte_exports = {}
    for name, content in module.export().items():
        path = ROOT / REL / name
        assert path.read_bytes() == content.encode(), path
        byte_exports[str(path.relative_to(ROOT))] = sha(path)
    stems = ['CommonPointProfiles', 'CommonPointLeaves']
    own = {str(REL / (s + '.lean')) for s in stems}
    pins = closure(ROOT / REL / 'CommonPointLeaves.lean')
    for p, h in pins.items():
        if p in support:
            assert support[p] == h, p
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in
        [Path(__file__), exporter, ROOT / 'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private = lib / 'sl3_F_2' / NAME
    private.mkdir(parents=True)
    (private / 'CommonPoint.olean').symlink_to(ROOT / prior['rebuilt_olean_path'])
    cache = ROOT / 'lean/.lake/build/lib/lean'
    for p in (cache / 'sl3_F_2').iterdir():
        target = lib / 'sl3_F_2' / p.name
        if not target.exists():
            target.symlink_to(p)
    cached = {}
    for p in pins:
        if p in own or p == prior['source']:
            continue
        obj = cache / Path(p).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(), obj
        cached[str(obj.relative_to(ROOT))] = sha(obj)
    paths = [lib, cache, MATHLIB / '.lake/build/lib/lean'] + sorted(
        (MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, LEAN_PATH=':'.join(map(str, paths)))
    names = ['representedR_card', 'original_common_point_profile_zero',
        'CommonPointProfileLeaf.original_impossible', 'original_middle_point_eval',
        'original_middle_point_support_card', 'CountedCommonPointProfileLeaf.original_impossible',
        'commonPointPairs175_good', 'commonPointCaseLeaf_good', 'all_common_point_case_original_impossible']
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
    for table in [pins, support, tool_pins, cached, inputs]:
        for p, h in table.items():
            assert sha(ROOT / p) == h, p
    for name, content in module.export().items():
        assert (ROOT / REL / name).read_bytes() == content.encode(), name
    result = dict(status='ALL_896_COMMON_POINT_LITERAL_PARITY_AND_POINT_COUNTS_ORIGINAL_FACTOR_LEAN_PASS',
        started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=2, formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
        reviewed_input_hashes=inputs, byte_checked_generated_export_hashes=byte_exports,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached, rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD), exact_public_axiom_gates={n: sorted(a) for n, a in parsed.items()},
        new_native_premises=0, literal_common_point_case_count=896,
        distinct_profile_point_pairs=175, distinct_profiles=24,
        original_selected_slots=12, original_remainder_slots=6,
        original_full_middle_sum_zero_descends_to_profile_parity=True,
        six_remainder_count_and_nonzero_parity_kernel_checked=True,
        at_least_two_original_remainder_middle_values_derived_from_literal_profiles=True,
        arbitrary_original_length_zero_or_repeated_factors_allowed=True,
        actual_point_rank_four_and_both_original_support_containments_remain_explicit=True,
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
