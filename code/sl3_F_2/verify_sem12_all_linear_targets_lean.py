"""Compose the two frozen linear batches without rebuilding checked leaves."""
import argparse, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

BASE = 'semisimple_minimal12_point6_minor_obstruction18'
NAME = 'semisimple_minimal12_point6_linear_target_obstruction18'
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
    assert not result_path.exists(), 'Preserve final receipt'
    support, objects, batches = {}, {}, []

    def add_pin(p, h):
        if p in support:
            assert support[p] == h, p
        support[p] = h

    def load_receipt(path):
        d = json.loads(path.read_text())
        assert d['status'].endswith('LEAN_PASS') and set(d['qualified_axioms']) == STD
        assert d['new_native_premises'] == 0
        add_pin(str(path.relative_to(ROOT)), sha(path))
        for table in ['formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                      'byte_checked_generated_export_hashes', 'inherited_cached_dependency_olean_hashes',
                      'authenticated_prior_source_object_log_input_and_engine_hashes']:
            for p, h in d.get(table, {}).items():
                add_pin(p, h)
        for source, item in d['rebuilt_objects_and_logs'].items():
            objects[source] = item['olean_path']
            add_pin(item['olean_path'], item['olean_sha256'])
            add_pin(item['log_path'], item['log_sha256'])
        return d

    for name in ['semisimple_minimal12_point6_plain_linear_targets18',
                 'semisimple_minimal12_point6_extra_linear_targets18']:
        batches.append(load_receipt(ROOT / 'lean/sl3_F_2' / name / 'verification.json'))
    assert [d['literal_case_count'] for d in batches] == [942, 76]
    for name in ['first_linear_target_verification.json', 'encoded_rows_verification.json',
                 'full_factor_source_verification.json']:
        path = ROOT / 'lean/sl3_F_2' / BASE / name
        assert sha(path) == support[str(path.relative_to(ROOT))], path
        load_receipt(path)
    ordinary_path = ROOT / 'lean/sl3_F_2' / BASE / 'ordinary_slot_verification.json'
    assert sha(ordinary_path) == support[str(ordinary_path.relative_to(ROOT))]
    ordinary = json.loads(ordinary_path.read_text())
    objects[ordinary['source']] = ordinary['rebuilt_olean_path']
    assert len(objects) == 1026
    for p, h in support.items():
        assert sha(ROOT / p) == h, p
    cases = [tuple(c) for d in batches for c in d['exact_ordered_literal_cases']]
    assert len(cases) == len(set(cases)) == 1018
    expected_cases = []
    for path in sorted((ROOT / 'proofs/sl3_F_2' / BASE).glob('certificates_shard*.json')):
        assert sha(path) == support[str(path.relative_to(ROOT))]
        expected_cases.extend(tuple(c['case']) for c in json.loads(path.read_text())['cases']
                              if c['leaf'] == 'LINEAR_TARGET')
    assert set(cases) == set(expected_cases)
    source = ROOT / REL / 'Main.lean'
    pins = closure(source)
    for p, h in pins.items():
        if p in support:
            assert support[p] == h, p
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in
        [Path(__file__), ROOT / 'code/sl3_F_2/verify_cartan_graph_lean.py']}
    for source_path, object_path in objects.items():
        target = lib / Path(source_path).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True, exist_ok=True)
        target.symlink_to(ROOT / object_path)
    target = lib / REL.relative_to('lean') / 'Main.olean'
    target.parent.mkdir(parents=True, exist_ok=True)
    cache = ROOT / 'lean/.lake/build/lib/lean'
    for p in (cache / 'sl3_F_2').iterdir():
        link = lib / 'sl3_F_2' / p.name
        if not link.exists():
            link.symlink_to(p)
    cached = {}
    for p in pins:
        if p == str(source.relative_to(ROOT)) or p in objects:
            continue
        obj = cache / Path(p).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(), obj
        cached[str(obj.relative_to(ROOT))] = sha(obj)
    paths = [lib, cache, MATHLIB / '.lake/build/lib/lean'] + sorted(
        (MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    start, tick = utc(), time.monotonic()
    cp = subprocess.run(['taskset', '-c', str(args.cpu), str(LEAN), '-o', str(target), str(source)],
        cwd=ROOT, env=dict(os.environ, LEAN_PATH=':'.join(map(str, paths))), text=True, capture_output=True)
    text = cp.stdout + cp.stderr
    log = output / 'Main.log'
    log.write_text(text)
    assert cp.returncode == 0 and 'error:' not in text and 'sorryAx' not in text, text[-20000:]
    parsed = {n: {x.strip() for x in raw.split(',')} for n, raw in re.findall(
        r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
    assert parsed == {PREFIX+n: STD for n in ['all_linear_target_good',
                                           'all_linear_target_ordinary_impossible']}, parsed
    for table in [pins, support, tool_pins, cached]:
        for p, h in table.items():
            assert sha(ROOT / p) == h, p
    result = dict(status='ALL_1018_LITERAL_LINEAR_TARGET_ORIGINAL_FACTOR_EXCLUSIONS_LEAN_PASS',
        started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=1, authenticated_prior_objects=1026,
        original_frozen_linear_case_classification_covered_exactly=True,
        literal_case_count=1018, ordered_case_blocks=[942, 76],
        formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached,
        rebuilt_objects_and_logs={str(source.relative_to(ROOT)): dict(
            olean_path=str(target.relative_to(ROOT)), olean_sha256=sha(target),
            log_path=str(log.relative_to(ROOT)), log_sha256=sha(log))},
        qualified_axioms=sorted(STD), exact_public_axiom_gates={n: sorted(a) for n, a in parsed.items()},
        new_native_premises=0, original_selected_slots=12,
        original_coefficient_source_coordinates=300, full_restricted_tensor_coefficients=256,
        all_original_full_factor_lifts_zero_and_repeated_factors_retained=True,
        actual_canonical_tensor_target_matched_in_Lean=True,
        no_extra_common_point_source_equations_used=True,
        actual_selected_profile_normalization_proved=False, actual_static_minor_case_cover_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False, solver_calls=0, production_changed=False,
        global_rank_claim=None, extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True, exist_ok=True)
    result_path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs', 'exact_public_axiom_gates']}, indent=2))


if __name__ == '__main__':
    main()
