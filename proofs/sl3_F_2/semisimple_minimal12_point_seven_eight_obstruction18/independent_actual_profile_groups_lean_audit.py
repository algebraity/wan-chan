"""Read-only actual original common-profile capacity source/artifact audit."""
from pathlib import Path
import hashlib
import importlib.util
import json
import re
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEAN = ROOT / 'lean/sl3_F_2' / HERE.name
RECEIPT = '1836543e88687b9eb75126185200b9734bf06d1fa70d9a11939a446defefc1ea'
SOURCE = 'a82eb65cf4fb976729d144dfca4b9b7c83bab7a91de158b3d4dda7e035c4e59b'
PRODUCER = '748a1d888bf055a094f58837d84a94ea9753c1245a7c9686589d0dcfbfc1a4d9'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD5 = STD | {'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
              'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def main():
    start, own = time.monotonic(), sha(__file__)
    pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins:
            assert pins[path] == wanted, path
        else:
            assert re.fullmatch('[a-f0-9]{64}', wanted) and sha(ROOT / path) == wanted, path
            pins[path] = wanted
    rp = LEAN / 'actual_profile_groups_verification.json'
    pin(rp.relative_to(ROOT), RECEIPT)
    d = json.loads(rp.read_text())
    assert d['status'] == 'ACTUAL_ORIGINAL_CANONICAL_MINIMAL_RESTRICTED_EXPRESSION_AND_PROFILE_GROUP_CAPACITY_LEAN_PASS'
    assert d['fresh_sources_compiled'] == 1 and d['reused_successful_source_objects'] == 0
    assert d['new_native_premises'] == d['solver_calls'] == 0
    for key, table in d.items():
        if isinstance(table, dict) and key.endswith('hashes'):
            for p, h in table.items():
                if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h):
                    pin(p, h)
    sp = LEAN / 'ActualProfileGroups.lean'
    pin(sp.relative_to(ROOT), SOURCE)
    assert len(d['rebuilt_objects_and_logs']) == 1
    rec = d['rebuilt_objects_and_logs'][str(sp.relative_to(ROOT))]
    assert rec['source_sha256'] == SOURCE and 'sem12_actual_profile_groups_fresh3' in rec['olean_path']
    pin(rec['olean_path'], rec['olean_sha256'])
    pin(rec['log_path'], rec['log_sha256'])
    text, log = sp.read_text(), (ROOT / rec['log_path']).read_text()
    assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', text)
    assert 'error:' not in log and 'sorryAx' not in log
    gates = {n: sorted(x.strip() for x in aa.split(',') if x.strip())
             for n, aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert gates == d['exact_public_axiom_gates'] and len(gates) == 2
    assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text))
    for n, aa in gates.items():
        assert set(aa) == (STD if n.endswith('.original_profile_evals_agree_on_full_radical') else OLD5)
    pp = ROOT / 'code/sl3_F_2/verify_sem12_actual_profile_groups_lean.py'
    pin(pp.relative_to(ROOT), PRODUCER)
    producer = pp.read_text()
    for token in ["MANUAL_SHA='"+SOURCE+"'", 'assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA',
                  "return {'ActualProfileGroups.lean':(ROOT/MANUAL_SOURCE).read_text()}",
                  'assert source in support and support[source]==digest',
                  "assert source in own and sha(ROOT/source)==item['source_sha256']"]:
        assert token in producer, token
    for token in ['(D : Decomp (Fin 8) (Fin 8) (Fin 8) r)', '(hD : D.eval=tau)',
                  '(e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)',
                  '(hout : ∀ j,j∉Set.range e', '(hH : ∀ t∈H,q t=q0)',
                  '(hA : ∀ t∈H,D.a (e t)∈A) (hC : ∀ t∈H,D.c (e t)∈C)',
                  'canonical_radical_cover v hv', 'original_profile_point_eval D e q hq',
                  'canonical_profiles_live12 D e q hq hout',
                  'actual_selected_twelve_term_restriction D hD 64 hx hl',
                  'have hmin : 12≤E.eval.rank', 'rw [hE,rrank_snd_eq,tau_isSymm.rrank_eq_12]',
                  'exact rrank_radical_ge_12 64 hx', 'f.symm (s t)',
                  'exact e.injective (congrArg Subtype.val (f.symm.injective h))',
                  'let Q:=Tensor3.basisRows (radical tau (vec 8 64))',
                  'E.a (σ t)=D.a (e t)', 'E.c (σ t)=D.c (e t)',
                  'E.b (σ t)=Q*ᵥD.b (e t)', 'let K:=H.image σ',
                  '(Module.finBasis F2 (radical tau (vec 8 64)) n).property',
                  'original_profile_evals_agree_on_full_radical D e q hq t u',
                  'Finset.card_image_iff.2',
                  'E.minimal_common_middle_domain_capacity hmin K (E.b (σ u)) hcommon A C hKA hKC']:
        assert token in text, token
    assert not any(token in text for token in ['(hr :', '(hown :', '(hmin :', 'IsCountCandidate'])
    extraction = (ROOT / 'lean/sl3_F_2/semisimple_minimal12_exclusion18/Extraction.lean').read_text()
    for token in ['∃ e : Fin 12 ≃ selected D x',
                  'E.a t=D.a (e t)', 'E.c t=D.c (e t)',
                  'E.b t=Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.b (e t)',
                  'E.eval=tau.map (1 : Matrix (Fin 8) (Fin 8) F2)']:
        assert token in extraction, token
    generic = (LEAN / 'MinimalProfileGroups.lean').read_text()
    for token in ['(hmin : r≤D.eval.rank)', '(hH : ∀ t∈H,D.b t=b)',
                  'pairColumns_linearIndependent_of_le_rank hmin',
                  'ha.fintype_card_le_finrank hc.fintype_card_le_finrank']:
        assert token in generic, token
    # Full actual covectors with the same W profile differ by N and agree
    # on EVERY W vector, without equating their old full middle covectors.
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    s = importlib.util.spec_from_file_location('actual_groups_separate_matrix', helper)
    G = importlib.util.module_from_spec(s)
    s.loader.exec_module(G)
    T, W = G.actual(), [1, 4, 64, 128]
    radical = {v for v in range(256) if T[64][v] == 0}
    assert radical == G.span(W) and len(radical) == 16
    fibers = {q: [] for q in range(16)}
    activity = pairings = 0
    for b in range(256):
        q = sum(G.parity(b, w) << h for h, w in enumerate(W))
        fibers[q].append(b)
        for u in range(16):
            assert G.parity(q, u) == G.parity(b, G.linear(W, u))
            activity += 1
    assert all(len(v) == 16 for v in fibers.values())
    N = G.ann(W)
    for values in fibers.values():
        for b in values:
            for c in values:
                assert b ^ c in N
                for v in radical:
                    assert G.parity(b, v) == G.parity(c, v)
                    pairings += 1
    assert activity == 4096 and pairings == 65536
    for key in ['arbitrary_original_decomposition_length',
                'same_original_selected_embedding_profiles_and_full_factors_retained',
                'entire_outside_annihilation_retained', 'accepted_original_minimal12_restriction_preserved',
                'full_original_opposite_factors_unchanged',
                'entire_restricted_profile_equality_and_containing_domains_explicit',
                'finite_domain_catalogue_and_orientation_and_whole7_8_pending']:
        assert d[key]
    assert not d['production_changed'] and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    assert sha(__file__) == own
    out = dict(status='SEPARATE_ACTUAL_ORIGINAL_MINIMAL12_COMMON_PROFILE_FULL_DOMAIN_CAPACITY_LEAN_REVIEW_PASS',
               audit_source_sha256=own, subject_receipt_sha256=RECEIPT,
               subject_formal_source_sha256=SOURCE, reproducer_source_sha256=PRODUCER,
               authenticated_unique_file_pins=len(pins), retained_accepted_source_object_log_triples=1,
               exact_public_axiom_gates=2, helper_exact_STD3=True, actual_exact_old_axioms=5, new_native_premises=0,
               actual_canonical_radical_vectors=16, full_original_profile_activity_cases=activity,
               same_full_radical_profile_fiber_pairings=pairings,
               inherited_ordinary_selected_restriction12_minimality_used_only_on_that_restriction=True,
               original_full_A_C_unchanged_under_exact_selected_embedding_transfer=True,
               common_complete_middle_columns_derived_in_actual_restricted_expression=True,
               equality_of_old_full_B_not_assumed_from_projected_profiles=True,
               same_arbitrary_r_D_e_q_outside_group_and_full_domain_memberships_retained=True,
               both_group_cardinality_capacity_bounds_derived_without_external_minimality_premise=True,
               failed_or_stopped_coordinate_probes_not_accepted_as_evidence=True,
               reviewer_prior_generic_review_and_development_source_read_disclosed=True,
               finite_domain_capacity_orientation_catalogue_and_whole7_8_pending=True,
               no_producer_exporter_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, production_changed=False,
               whole_point7_8_or_SEM12_excluded=False, global_rank_claim=None,
               extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_actual_profile_groups_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
