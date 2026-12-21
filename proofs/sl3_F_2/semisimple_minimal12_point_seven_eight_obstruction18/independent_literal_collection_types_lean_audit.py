"""Read-only uniform full-original literal certificate interface audit."""
from pathlib import Path
import hashlib
import importlib.util
import json
import re
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEAN = ROOT / 'lean/sl3_F_2' / HERE.name
RECEIPT = 'd966e11a597f51a6a47d7ae0cfd818c9e5a267bd7907a6a200adf7f1a5d0228f'
SOURCE = 'd715ddce4ffef53afbdf7a8629960d0d063ffcb904940e60840453277018e5e0'
PRODUCER = 'e64b62e38f7602db75f86f15d61210c2b417a8f9a2aa7f78e8c6cad9adae9d8b'
STD = {'Classical.choice', 'Quot.sound', 'propext'}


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
    rp = LEAN / 'literal_collection_types_verification.json'
    pin(rp.relative_to(ROOT), RECEIPT)
    d = json.loads(rp.read_text())
    assert d['status'] == 'UNIFORM_ORDINARY_FULL_DOMAIN_CERTIFICATE_ACTUAL_ORIGINAL_WRAPPER_LEAN_PASS'
    assert d['fresh_sources_compiled'] == 1 and d['reused_successful_source_objects'] == 0
    assert d['new_native_premises'] == d['solver_calls'] == 0
    for key, table in d.items():
        if isinstance(table, dict) and key.endswith('hashes'):
            for p, h in table.items():
                if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h):
                    pin(p, h)
    assert len(d['rebuilt_objects_and_logs']) == 1
    sp = LEAN / 'LiteralFamilyTypes.lean'
    pin(sp.relative_to(ROOT), SOURCE)
    rec = d['rebuilt_objects_and_logs'][str(sp.relative_to(ROOT))]
    assert rec['source_sha256'] == SOURCE
    assert 'sem12_seven_eight_literal_collection_types_fresh2' in rec['olean_path']
    pin(rec['olean_path'], rec['olean_sha256'])
    pin(rec['log_path'], rec['log_sha256'])
    source, log = sp.read_text(), (ROOT / rec['log_path']).read_text()
    assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', source)
    assert 'error:' not in log and 'sorryAx' not in log
    gates = {n: sorted(x.strip() for x in aa.split(',') if x.strip())
             for n, aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert gates == d['exact_public_axiom_gates'] and len(gates) == 2
    assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', source))
    assert all(set(aa) == STD for aa in gates.values())
    pp = ROOT / 'code/sl3_F_2/verify_sem12_seven_eight_literal_collection_types_lean.py'
    pin(pp.relative_to(ROOT), PRODUCER)
    producer = pp.read_text()
    for token in ["MANUAL_SHA='"+SOURCE+"'", 'assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA',
                  "return {'LiteralFamilyTypes.lean':(ROOT/MANUAL_SOURCE).read_text()}",
                  'assert source in support and support[source]==digest',
                  "assert source in own and sha(ROOT/source)==item['source_sha256']"]:
        assert token in producer, token
    for token in ['structure CaseKey where', 'linear : Bool', 'leaf : Option ℕ',
                  'profiles : Fin 12 → ℕ', 'left : Fin 12 → Fin 7 → ℕ',
                  'right : Fin 12 → Fin 7 → ℕ', '∀ af cf : Fin 12 → Fin 8 → F2',
                  '(∀ h i k,∑ t,vec 4 (m.profiles t) h*(af t i*cf t k)',
                  'restrictionTarget FirstLinear.canonicalW h i k)',
                  'impossible : OrdinaryImpossible metadata',
                  '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r)', '(hD : D.eval=tau)',
                  '(J : Finset (Fin r)) (e : Fin 12 ≃ J)',
                  '(hout : ∀ t,t∉J → ∀ h : Fin 4', '(hq : ∀ t h,vec 4 (m.profiles t) h=',
                  'apply hm (fun t=>D.a (e t)) (fun t=>D.c (e t)) ?_ hA hC',
                  'original_selected_full_restriction_equations D hD FirstLinear.canonicalW J e hout h i k',
                  'actual_original_impossible c.metadata c.impossible D hD J e hout hq hA hC']:
        assert token in source, token
    assert source.count('(hA : ∀ t,D.a (e t)∈Submodule.span F2') == 2
    assert source.count('(hC : ∀ t,D.c (e t)∈Submodule.span F2') == 2
    assert not any(token in source for token in ['(hr :', '(hown :', '(hmin :', '(hpositive :', '(hcoeff :'])
    restriction = (LEAN / 'ActualRestriction.lean').read_text()
    for token in ['fun h i k => tau.form (Pi.single i 1) (W h) (Pi.single k 1)',
                  'Fintype.sum_equiv e', 'Finset.sum_coe_sort J',
                  'rw [hOutside t hn h,zero_mul]', 'D.form_eval (Pi.single i 1) (W h) (Pi.single k 1)',
                  'rw [hD] at hf']:
        assert token in restriction, token
    first = (LEAN / 'FirstLinear.lean').read_text()
    assert 'vec 8 (![1,4,64,128] h)' in first
    target = int(re.search(r'  target := (\d+)', first)[1])
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    s = importlib.util.spec_from_file_location('literal_types_separate_actual_trace', helper)
    G = importlib.util.module_from_spec(s)
    s.loader.exec_module(G)
    T, W = G.actual(), [1, 4, 64, 128]
    full_target = sum(G.parity(T[1 << i][w], 1 << k) << (64*h+8*i+k)
                      for h, w in enumerate(W) for i in range(8) for k in range(8))
    assert full_target == target
    profile_cells = 0
    for b in range(256):
        q = sum(G.parity(b, w) << h for h, w in enumerate(W))
        for h, w in enumerate(W):
            assert (q >> h & 1) == G.parity(b, w)
            profile_cells += 1
    assert profile_cells == 1024
    for key in ['arbitrary_original_decomposition_length',
                'same_original_selected_embedding_profiles_and_full_factors_retained',
                'entire_outside_annihilation_retained',
                'actual_full256_coefficient_equations_derived_from_same_original_decomposition',
                'exact_profile_and_full_domain_membership_explicit',
                'complete395_collection_and_exact_domain_cover_pending']:
        assert d[key]
    assert not d['production_changed'] and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    assert sha(__file__) == own
    out = dict(status='SEPARATE_UNIFORM_FULL_ORIGINAL_LITERAL_CERTIFICATE_INTERFACE_LEAN_REVIEW_PASS',
               audit_source_sha256=own, subject_receipt_sha256=RECEIPT,
               subject_formal_source_sha256=SOURCE, reproducer_source_sha256=PRODUCER,
               authenticated_unique_file_pins=len(pins), retained_accepted_source_object_log_triples=1,
               exact_public_axiom_gates=2, exact_standard_axioms=True, new_native_premises=0,
               literal_actual_target_coefficients=256, full_original_profile_bit_checks=profile_cells,
               same_original_D_J_equivalence_e_full_factors_outside_and_profiles_retained=True,
               exact_full_opposite_factor_domain_memberships_remain_explicit=True,
               all_actual256_coefficients_derived_without_extra_actual_premise=True,
               key_is_metadata_not_a_completed_family_coverage_claim=True,
               whole395_collection_and_exact_domain_cover_pending=True,
               accepted_first_leaf_and_actual_restriction_interfaces_reused_not_rebuilt=True,
               manual_source_producer_and_rejected_artifact_exclusion_read=True,
               no_producer_exporter_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, production_changed=False,
               whole_point7_8_or_SEM12_excluded=False, global_rank_claim=None,
               extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_literal_collection_types_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
