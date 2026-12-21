"""Read-only actual original union-kernel rank-four Lean bridge review."""
from pathlib import Path
import hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PIN = '202468e602bd56e80009f76d5cbe17f8b427ac55915f21e059f153b8f3f4f17d'
TOOL = 'e982d4d0f248485d5b5fd1c40324e6ee30063eb5bb231a8c306f2841d668671c'
HELP = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
FULL = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12', 'H1')} | {
    f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
PREFIX = 'Sl3Rank.Sl3.Sem12KernelPoint.'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def load(name, p):
    s = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m

def main():
    st = time.monotonic()
    assert sha(L/'verification.json') == PIN
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_kernel_point_actual_lean.py') == TOOL
    d = json.loads((L/'verification.json').read_text())
    pins = {}
    for field, count in (('formal_source_hashes', 144), ('reproducer_source_hashes', 4),
                        ('reviewed_input_hashes', 5), ('authenticated_prior_receipt_hashes', 6),
                        ('authenticated_prior_source_object_log_and_input_hashes', 277),
                        ('inherited_cached_dependency_olean_hashes', 72)):
        assert len(d[field]) == count
        for path, value in d[field].items():
            if path in pins:
                assert pins[path] == value
            else:
                assert sha(ROOT/path) == value, path
                pins[path] = value
    assert d['authenticated_dependency_objects'] == 40
    expected = {PREFIX+n: STD for n in ('union_kernel_le_outside_kernel',
        'original_regular_union_kernel_impossible', 'eight_input_rank_seven_kernel_line',
        'regular_contexts_ready', 'regular_contexts_cover', 'all_actual_rank4_contractions')}
    for i in range(28):
        expected[PREFIX+f'regular_context_{i}_ready'] = STD
        expected[PREFIX+f'regular_context_{i}_cover'] = STD - {'Classical.choice'}
    for n in ('actual_sem_point6_first_union_kernel_point_rank_four',
              'actual_sem_point6_first_unique_kernel_line', 'actual_sem_point6_both_unique_kernel_lines'):
        expected[PREFIX+n] = FULL
    assert len(expected) == 65
    parsed = {}
    assert len(d['rebuilt_objects_and_logs']) == d['fresh_sources_compiled'] == 32
    for source, record in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']
        for kind in ('olean', 'log'):
            assert sha(ROOT/record[kind+'_path']) == record[kind+'_sha256']
        log = (ROOT/record['log_path']).read_text()
        assert 'error:' not in log and 'sorryAx' not in log
        for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S):
            assert name not in parsed
            parsed[name] = {x.strip() for x in raw.split(',')}
    assert parsed == expected
    assert {k: sorted(v) for k, v in parsed.items()} == d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms']) == FULL and len(FULL) == 75
    assert set(d['qualified_generic_axioms']) == STD
    gen = load('independent_kernel_point_pure_export', ROOT/'code/sl3_F_2/generate_sem12_kernel_point_lean.py')
    exports = gen.export()
    assert len(exports) == len(d['generated_export_hashes']) == d['generated_exports_byte_checked'] == 30
    for name, content in exports.items():
        assert (L/name).read_bytes() == content.encode()
        assert sha(L/name) == d['generated_export_hashes'][str((L/name).relative_to(ROOT))]
    hp = H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELP
    A = load('independent_kernel_point_actual_geometry', hp)
    centers = list(map(int, re.findall(r'^  ⟨(\d+),!\[',
        (ROOT/'lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/PencilContexts.lean').read_text(), re.M)))
    assert len(centers) == len(set(centers)) == 28
    assert set(centers) == {x for x in range(1, 256) if A.mm(A.M[x], A.M[x]) == A.M[x]}
    records = [tuple(map(int, row)) for row in re.findall(
        r'⟨⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩,\[(\d+)\],false⟩', (L/'Contexts.lean').read_text())]
    assert len(records) == 140
    catalogue = {tuple(sorted(r['points'])): r for r in json.loads(
        (H.parent/'pencil_capacity18/data.json').read_text())['pencils']}
    unique_planes = set()
    for i, x in enumerate(centers):
        seen = set()
        for a, b, z, bound, witness, y in records[5*i:5*i+5]:
            assert a ^ b == z and len({a, b, z}) == 3 and a and b and y in (a, b, z)
            E = tuple(sorted((a, b, z)))
            assert x in E and y != x and x ^ y in E
            assert catalogue[E]['rank'] == bound == 8 and catalogue[E]['witness'] == witness
            assert A.rank(A.rows(y)) == 6 and not A.image(x, y)
            assert not A.image(y, a) and not A.image(y, b)
            assert y not in seen
            seen.add(y)
            unique_planes.add(E)
        assert seen == {y for y in range(1, 256) if not A.image(x, y) and A.rank(A.rows(y)) == 6}
        assert len(seen) == 5
    assert len(unique_planes) == 112
    ranks = [A.rank(A.rows(y)) for y in range(1, 256)]
    assert ranks.count(4) == 49 and ranks.count(6) == 206
    for name in ('PointCore.lean', 'Main.lean', *exports):
        assert not re.search(r'\b(sorry|axiom|native_decide)\b', (L/name).read_text())
    main_text = (L/'Main.lean').read_text()
    core_text = (L/'PointCore.lean').read_text()
    assert '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in main_text
    assert '(hk : D.wt2 (vec 8 x)=6)' in main_text and '(hr : r≤18)' in main_text
    assert 'D.tight_slice' in core_text and 'hB : B⊆pointActive D x' in core_text
    assert 'p.threshold_pair hp (show r≤19 by omega) D hD y y hj hj' in main_text
    assert 'let E := D.swap12.swap23.swap12' in main_text
    assert d['new_native_premises'] == 0
    for field in ('literal_plane_line_catalogue_parameterization_formalized',
                  'all4704_finite_partition_records_formalized', 'actual_whole_SEM12_point6_exclusion_proved',
                  'actual_whole_SEM12_completion_exclusion_proved', 'intrinsic_SEM_rank13_claim',
                  'requires_FLAG_five_exclusion', 'requires_global_lower18', 'production_changed'):
        assert d[field] is False
    assert d['rank_four_points_may_be_FLAG_or_SEM'] is True
    assert d['both_physical_opposite_kernel_lines_kept_separate'] is True
    assert d['global_tensor_rank_claim'] is None
    for path, value in pins.items():
        assert sha(ROOT/path) == value
    assert sha(L/'verification.json') == PIN
    out = dict(status='INDEPENDENT_ACTUAL_SEM12_POINT6_BOTH_RANK4_ORIGINAL_UNION_KERNEL_LINES_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN, audit_source_sha256=sha(H/'independent_lean_audit.py'),
        authenticated_unique_source_object_log_input_tool_and_prior_receipt_pins=len(pins),
        authenticated_fresh_objects_and_logs=64, exact_public_axiom_gates=65,
        pure_deterministic_exports_byte_compared=30,
        independently_checked_actual_SEM_centers=28, complete_actual_regular_radical_points=140,
        unique_actual_common_radical_pencil_planes=112, actual_rank4_directions_checked=49,
        exact_actual_axioms=75, new_native_premises=0,
        original_regular_support_A_equals_remainder_B_subset_active_contradiction_reviewed=True,
        inherited_threshold_pair_explicitly_permits_same_direction_y_y=True,
        arbitrary_original_kernel_points_covered_without_catalogue_membership_hypothesis=True,
        rank_seven_physical_line_extraction_and_two_full_mode_roles_reviewed=True,
        rank4_kernel_generators_may_be_FLAG_or_SEM_and_kept_separate=True,
        all_original_full_lifts_zeros_repeats_and_shorter_lengths_retained=True,
        literal_line_partition_and_complete_SEM12_point6_exclusion_still_separate=True,
        no_duplicate_Lean_build=True, all_frozen_bytes_preserved=True,
        production_admitted=False, global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
