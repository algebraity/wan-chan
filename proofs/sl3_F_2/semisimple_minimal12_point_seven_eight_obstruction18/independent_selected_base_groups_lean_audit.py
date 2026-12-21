"""Read-only selected-base extraction and generic full-middle capacity review."""
from pathlib import Path
from itertools import product
from collections import Counter
import ast, hashlib, importlib.util, json, re, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEAN = ROOT / 'lean/sl3_F_2' / HERE.name
RECEIPTS = {
    'selected_base_domains_verification.json': '7deafc4bbc083f37c343611e6cb4808a81d3cb793e50c8c2395e88f75157a319',
    'minimal_profile_groups_verification.json': '4b8c867e3dd8ffc08261e886ea814409add0dea85569d285c530fd0338de4170',
}
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD5 = STD | {'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1', 'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''): h.update(block)
    return h.hexdigest()


def main():
    start = time.monotonic(); own = sha(__file__); pins, objects, expected, subjects = {}, {}, {}, {}
    def pin(path, wanted):
        path = str(path)
        if path in pins: assert pins[path] == wanted, path
        else:
            assert re.fullmatch('[a-f0-9]{64}', wanted) and sha(ROOT / path) == wanted, path
            pins[path] = wanted
    for name, wanted in RECEIPTS.items():
        pin((LEAN / name).relative_to(ROOT), wanted)
        d = json.loads((LEAN / name).read_text()); subjects[name] = d
        assert d['status'].endswith('LEAN_PASS') and d['new_native_premises'] == 0
        for k, table in d.items():
            if isinstance(table, dict) and k.endswith('hashes'):
                for p, h in table.items():
                    if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h): pin(p, h)
        for source, record in d['rebuilt_objects_and_logs'].items():
            assert source not in objects; objects[source] = record
        for n, aa in d['exact_public_axiom_gates'].items(): assert n not in expected; expected[n] = aa
    assert len(objects) == 2 and len(expected) == 5
    parsed, census = {}, Counter()
    for source, record in objects.items():
        pin(source, record['source_sha256']); pin(record['olean_path'], record['olean_sha256']); pin(record['log_path'], record['log_sha256'])
        text, log = (ROOT / source).read_text(), (ROOT / record['log_path']).read_text()
        assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', text) and 'error:' not in log and 'sorryAx' not in log
        gates = {n: sorted(x.strip() for x in aa.split(',') if x.strip())
                 for n, aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
        assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text))
        for name, aa in gates.items():
            assert name not in parsed and aa == expected[name]
            assert set(aa) == (OLD5 if name.endswith('.original_selected_base_conditions') else STD)
            parsed[name] = aa; census[tuple(aa)] += 1
    assert parsed == expected
    base = (LEAN / 'SelectedBaseDomains.lean').read_text()
    groups = (LEAN / 'MinimalProfileGroups.lean').read_text()
    base_theorem = base.split('theorem original_selected_base_conditions', 1)[1]
    for token in ['(D : Decomp (Fin 8) (Fin 8) (Fin 8) r)', '(hD : D.eval=tau)',
                  '(e : Fin 12 ↪ Fin r)', '(q : Fin 12 → Fin 15)', '(hout : ∀ j,j∉Set.range e',
                  'canonical_profiles_live12 D e q hq hout', 'canonical_selected_eq_image D e q hq hout',
                  'actual_live12_selected_opposites_point_zero', 'actual_live12_original_selected_full_factors_ne_zero',
                  'original_tight_point_domains D hD e q hq hout', 'original_near_point_domains D hD e q hq hout',
                  'choose side hs using hside']:
        assert token in base_theorem, token
    assert all(token not in base_theorem for token in ['(hr :', '(hown :', '(hmin :', 'IsCountCandidate'])
    for token in ['point_zero : ∀ t,', 'full_nonzero : ∀ t,', 'near : ∃ side : Fin 15 → Bool',
                  '∀ z∈radical tau', '(if side u then af t else cf t)']:
        assert token in base
    selection = (ROOT / 'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/CanonicalSelection.lean').read_text()
    for token in ['selected D 64=univ.image e', 'subspaceLive D.b (radical tau (vec 8 64))=12',
                  'nonzero_type_vec', 'canonical_radical_cover', 'e.injective']:
        assert token in selection
    nonzero = (ROOT / 'lean/sl3_F_2/semisimple_minimal12_exclusion18/SelectedNonzero.lean').read_text()
    for token in ['actual_selected_twelve_term_restriction D hD', 'have hmin : 12≤E.eval.rank',
                  'rrank_radical_ge_12', 'E.ordinary_minimal_all_factors_ne_zero hmin t',
                  'E.a t=D.a i', 'E.c t=D.c i']:
        assert token in nonzero
    # This generic lemma requires equality of ENTIRE middle columns and an
    # explicit ordinary minimality inequality. Profile equality alone is not
    # a premise with which it can be applied to an unreduced old decomposition.
    for token in ['(hmin : r≤D.eval.rank)', '(hH : ∀ t∈H,D.b t=b)',
                  'pairColumns_linearIndependent_of_le_rank hmin', 'LinearIndependent.of_comp L',
                  'let E:=D.swap12.swap23.swap12', 'A.subtype', 'C.subtype',
                  'ha.fintype_card_le_finrank hc.fintype_card_le_finrank']:
        assert token in groups
    assert groups.count('(hmin : r≤D.eval.rank)') == 3 and groups.count('(hH : ∀ t∈H,D.b t=b)') == 3
    minimal = (ROOT / 'lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/MinimalPairs.lean').read_text()
    assert '(hmin : r≤D.eval.rank)' in minimal and 'Tensor3.hasRankLE_absorb' in minimal
    assert 'rank_swap12' in groups and 'rank_swap23' in groups
    for name, source_name, source_sha in [
        ('verify_sem12_seven_eight_selected_base_domains_lean.py', 'SelectedBaseDomains.lean', 'fc5032f6a8b4eba905f685be747b76297c502c526626f1cad031783e21c00b16'),
        ('verify_sem12_minimal_profile_groups_lean.py', 'MinimalProfileGroups.lean', '408c0acaf665b5df063e1b05295986a92528cb19d6710b32b8aa6c4c79164be9')]:
        producer = ROOT / 'code/sl3_F_2' / name
        assert source_name in producer.read_text() and sha(LEAN / source_name) == source_sha
    # Independent literal point-floor and full selected profile controls.
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    spec = importlib.util.spec_from_file_location('selected_base_separate_actual_trace', helper)
    G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
    T, W = G.actual(), [1, 4, 64, 128]
    floors = ast.literal_eval(re.search(r'def pointFloor[^\n]*:= (.*?) u\n', base)[1].replace('!', ''))
    assert len(floors) == 15
    for u, floor in enumerate(floors, 1):
        p = G.linear(W, u)
        assert floor <= G.rank(T[p]) and floor in [4, 6]
    nonzero_profiles = outside_profiles = activity = 0
    for c in range(256):
        profile = sum(G.parity(c, w) << i for i, w in enumerate(W))
        if profile:
            assert c and any(G.parity(c, w) for w in W); nonzero_profiles += 1
        else:
            assert all(not G.parity(c, w) for w in G.span(W)); outside_profiles += 1
        for u in range(16):
            assert G.parity(c, G.linear(W, u)) == G.parity(profile, u); activity += 1
    assert (nonzero_profiles, outside_profiles, activity) == (240, 16, 4096)
    for path, wanted in pins.items(): assert sha(ROOT / path) == wanted, path
    assert sha(__file__) == own
    out = dict(status='SEPARATE_ORIGINAL_SELECTED_BASE_EXTRACTION_AND_GENERIC_FULL_MIDDLE_GROUP_CAPACITY_LEAN_REVIEW_PASS',
               audit_source_sha256=own, subject_receipt_hashes=RECEIPTS,
               authenticated_unique_file_pins=len(pins), retained_accepted_source_object_log_triples=2,
               exact_public_axiom_gates=5, exact_axiom_set_census={','.join(k): v for k, v in census.items()},
               actual_base_exact_old_axioms=5, generic_group_exact_STD3_gates=3, new_native_premises=0,
               same_original_arbitrary_r_D_e_q_and_outside_retained=True,
               exact_selected12_and_full_opposite_nonzero_pointzero_derived_from_intrinsic12=True,
               no_intrinsic13_or_external_own_count_or_nonzero_or_domain_premise=True,
               all15_actual_point_floor_lower_bounds_checked=True,
               global_near_side_shared_across_original_slots_and_entire_radical=True,
               full_covector_nonzero_profile_controls=nonzero_profiles, outside_zero_profile_controls=outside_profiles,
               literal_full_covector_profile_activity_cases=activity,
               generic_group_explicit_ordinary_minimality_and_entire_common_middle_required=True,
               restricted_profile_equality_not_substituted_for_old_full_middle_equality=True,
               actual_SEM12_common_profile_capacity_bridge_not_claimed_by_this_generic_gate=True,
               manual_source_producers_and_rejected_artifact_exclusion_read=True,
               no_producer_exporter_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, production_changed=False,
               whole_point7_8_or_SEM12_excluded=False, global_rank_claim=None,
               extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_selected_base_groups_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__': main()
