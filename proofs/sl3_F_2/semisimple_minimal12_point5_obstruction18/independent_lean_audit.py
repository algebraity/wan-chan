"""Read-only actual SEM12 point-five Lean source, provenance and geometry audit."""
from pathlib import Path
from collections import Counter
from itertools import product
import hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PIN = '43b3174bb20702e6ce1230cce912d105ede6a8cc10dfc40656849c20bf416afa'
PRIOR = 'ced796818970e4f1297e8813033aa6f6887ced07ef29923cac80ce526b09a553'
TOOL = '278d39fa39056da6983469feb44571124f43a90f4f437b6f6df85aef56072a30'
HELP = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
R12 = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12', 'H1')}
PENCIL = STD | {f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
FULL = R12 | PENCIL
PREFIX = 'Sl3Rank.Sl3.Sem12Point5.'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def load(name, p):
    s = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m

def span(vs):
    out = {0}
    for v in vs:
        out |= {a ^ v for a in tuple(out)}
    return out

def expected_gates():
    out = {}
    for n in ('actual_rank4_live_ge_twelve', 'actual_live12_selected_opposites_point_zero',
              'actual_selected_twelve_term_restriction'):
        out['Sl3Rank.Sl3.Sem12Actual.'+n] = R12
    for n in ('actual_live12_original_partition', 'outside_middle_vanishes'):
        out['Sl3Rank.Sl3.Sem12Actual.'+n] = STD
    for n in ('mem_outsideFirstKernel', 'outsideFirstKernel_le_actual_radical',
              'outsideFirstKernel_finrank_ge_two', 'actual_point_not_mem_outsideFirstKernel',
              'pointActive_subset_selected', 'original_seven_survivor_bound', 'kernel8_complete',
              'SemPencilContext.actual_radical_cover', 'plane_eq_span_fin_two', 'sem_contexts_ready'):
        out[PREFIX+n] = STD
    for n in ('actual_live12_exists_original_kernel_two_plane', 'actual_oriented_live12_point5_impossible'):
        out[PREFIX+n] = R12
    out[PREFIX+'SemPencilContext.every_actual_avoiding_two_plane_lower8'] = PENCIL
    for i in range(28):
        out[PREFIX+f'sem_context_{i}_ready'] = STD
    out[PREFIX+'actual_sem_contexts_cover'] = STD - {'Classical.choice'}
    for n in ('actual_live12_own_point5_impossible_at_context', 'actual_sem_live12_own_point_ne_five',
              'actual_sem_own_point5_live_ge_thirteen', 'actual_sem_all_modes_point5_live_ge_thirteen'):
        out[PREFIX+n] = FULL
    assert len(out) == 51
    return out

def main():
    st = time.monotonic()
    assert sha(L/'verification.json') == PIN
    prior = ROOT/'lean/sl3_F_2/semisimple_minimal12_exclusion18/extraction_verification.json'
    assert sha(prior) == PRIOR
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_point5_actual_lean.py') == TOOL
    d = json.loads((L/'verification.json').read_text())
    n = 0
    for field, count in (('formal_source_hashes', 103), ('reproducer_source_hashes', 3),
                         ('reviewed_input_hashes', 5), ('inherited_cached_dependency_olean_hashes', 68)):
        assert len(d[field]) == count
        for rel, pin in d[field].items():
            assert sha(ROOT/rel) == pin, rel
            n += 1
    assert n == 179 and d['prior_frozen_actual_sem12_extraction_receipt_sha256'] == PRIOR
    assert len(d['rebuilt_objects_and_logs']) == d['fresh_sources_compiled'] == 35
    parsed = {}
    for source, record in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']
        for kind in ('olean', 'log'):
            assert sha(ROOT/record[kind+'_path']) == record[kind+'_sha256']
        log = (ROOT/record['log_path']).read_text()
        assert 'error:' not in log and 'sorryAx' not in log
        gates = re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)
        for name, raw in gates:
            assert name not in parsed
            parsed[name] = {a.strip() for a in raw.split(',')}
    assert parsed == expected_gates()
    assert {k: sorted(v) for k, v in parsed.items()} == d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms']) == FULL and len(FULL) == 75
    assert set(d['qualified_generic_axioms']) == STD
    # Replay only the pure deterministic export; never invoke Lean or the
    # fresh-build reproducer and never write any exported source.
    gen = load('independent_sem12_point5_export_bytecheck', ROOT/'code/sl3_F_2/generate_sem12_point5_lean.py')
    exports = gen.export()
    assert len(exports) == len(d['generated_export_hashes']) == d['generated_exports_byte_checked'] == 30
    for name, content in exports.items():
        p = L/name
        assert p.read_bytes() == content.encode()
        assert sha(p) == d['generated_export_hashes'][str(p.relative_to(ROOT))]
    # Independent packed actual tensor, not the exporter or primary verifier,
    # proves each literal code list is the full physical contraction radical
    # and each catalogue contains every avoiding two-plane exactly once.
    hp = H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELP
    A = load('independent_sem12_point5_actual_geometry', hp)
    actual_centers = {x for x in range(1, 256) if A.mm(A.M[x], A.M[x]) == A.M[x]}
    contexts = re.findall(r'^  ⟨(\d+),!\[([\d,]+)\],!\[(.*?)\]⟩', (L/'PencilContexts.lean').read_text(), re.M | re.S)
    assert len(contexts) == 28
    analytic = json.loads((H/'data.json').read_text())
    rows = {r['SEM_input']: r for r in analytic['all28_actual_SEM_records']}
    assert set(rows) == actual_centers
    seen_centers = set()
    bounds = Counter()
    pair_checks = 0
    for raw_x, raw_codes, raw_pencils in contexts:
        x = int(raw_x)
        assert x not in seen_centers
        seen_centers.add(x)
        codes = list(map(int, raw_codes.split(',')))
        W = {v for v in range(256) if not A.image(x, v)}
        assert set(codes) == W == span(rows[x]['radical_basis']) and len(codes) == len(W) == 16
        assert A.rank(A.rows(x)) == 4 and x in W
        records = [tuple(map(int, v)) for v in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩', raw_pencils)]
        assert len(records) == 28
        actual_planes = {tuple(sorted((a, b, a ^ b))) for a, b in product(W-{0}, repeat=2)
                         if a != b and x not in (a, b, a ^ b)}
        recorded_planes = set()
        for record, old in zip(records, rows[x]['all28_avoiding_pencils']):
            a, b, z, lower, witness = record
            assert a ^ b == z and a and b and a != b and x not in (a, b, z)
            assert a in W and b in W and z in W and lower in (8, 10)
            assert list(record[:3]) == old['points'] and lower == old['lower'] and witness == old['witness']
            key = tuple(sorted((a, b, z)))
            assert key not in recorded_planes
            recorded_planes.add(key)
            bounds[lower] += 1
        assert recorded_planes == actual_planes and len(actual_planes) == 28
        for a, b in product(W-{0}, repeat=2):
            if a != b and x not in (a, b, a ^ b):
                assert tuple(sorted((a, b, a ^ b))) in recorded_planes
                pair_checks += 1
    assert seen_centers == actual_centers and len(actual_centers) == 28
    assert bounds == {8: 588, 10: 196} and pair_checks == 4704
    for name in ('Main.lean', 'OutsideKernel.lean', 'SevenSurvivors.lean', 'PencilCover.lean'):
        text = (L/name).read_text()
        assert not re.search(r'\b(sorry|axiom|native_decide)\b', text)
    main_text = (L/'Main.lean').read_text()
    assert '(hr : r≤18)' in main_text and '(hD : D.eval=tau)' in main_text
    assert '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in main_text
    assert '(hs : x∉flagsL)' in main_text and 'actual_sem_all_modes_point5_live_ge_thirteen' in main_text
    assert 'D.swap12.near_tight_slice' in main_text and 'D.swap12.swap23.swap12' in main_text
    assert d['new_native_premises'] == 0 and d['true_intrinsic_rank12_lower_bound_used'] is True
    for field in ('intrinsic_SEM_rank13_claim', 'actual_whole_SEM12_completion_exclusion_proved',
                  'requires_FLAG_five_exclusion', 'requires_global_lower18', 'production_changed'):
        assert d[field] is False
    assert d['global_tensor_rank_claim'] is None
    assert sha(L/'verification.json') == PIN and sha(prior) == PRIOR
    out = dict(status='INDEPENDENT_ACTUAL_FULL_SEM12_POINT_FIVE_LEAN_PROOF_REVIEW_PASS',
        frozen_lean_receipt_sha256=PIN, audit_source_sha256=sha(H/'independent_lean_audit.py'),
        authenticated_source_tool_input_cached_object_pins=n,
        authenticated_fresh_objects_and_logs=70, exact_public_axiom_gates=51,
        deterministic_exports_byte_compared=30, actual_physical_SEM_centers=28,
        complete_actual_avoiding_planes=784, avoiding_ordered_pair_checks=pair_checks,
        inherited_lower8_records=588, inherited_lower10_records=196,
        exact_actual_axioms=75, inherited_rank12_native_axioms=2,
        inherited_pencil_native_axioms=70, new_native_premises=0,
        original_full_kernel_plane_and_seven_survivors_source_reviewed=True,
        unknown_original_plane_to_complete_actual_certificate_cover_reviewed=True,
        both_near_tight_orientations_all_modes_and_shorter_lengths_reviewed=True,
        true_intrinsic_twelve_no_intrinsic_thirteen_premise=True,
        complete_SEM12_point5_branch_only=True, entire_SEM12_completion_not_proved=True,
        no_FLAG_five_or_global_lower18_premise=True,
        no_duplicate_Lean_build=True, frozen_sources_receipts_and_objects_preserved=True,
        production_admitted=False, global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
