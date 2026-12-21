"""Read-only same-original profile activity and full tight/near domain review."""
from pathlib import Path
from itertools import product
import ast, hashlib, importlib.util, json, re, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEAN = ROOT / 'lean/sl3_F_2' / HERE.name
RECEIPT = '92bb76fa9def594c32e78c724e704e1b5560b3fe3d57a1b093f79ad78e4058ea'
SOURCE = '2197988a73a89a71458c9ea513b78546a1a9c570d1e231c928d420c810c745de'
STD = {'Classical.choice', 'Quot.sound', 'propext'}


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''): h.update(block)
    return h.hexdigest()


def main():
    start = time.monotonic(); own = sha(__file__); pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins: assert pins[path] == wanted, path
        else:
            assert re.fullmatch('[a-f0-9]{64}', wanted) and sha(ROOT / path) == wanted, path
            pins[path] = wanted
    receipt = LEAN / 'point_domains_verification.json'
    pin(receipt.relative_to(ROOT), RECEIPT)
    d = json.loads(receipt.read_text())
    assert d['status'] == 'SAME_ORIGINAL_PROFILE_ACTIVITY_AND_TIGHT_NEAR_FULL_RADICAL_DOMAINS_LEAN_PASS' and d['new_native_premises'] == 0
    for key, table in d.items():
        if isinstance(table, dict) and key.endswith('hashes'):
            for p, h in table.items():
                if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h): pin(p, h)
    assert len(d['formal_source_hashes']) == 49 and len(d['inherited_dependency_olean_hashes']) == 48
    assert len(d['rebuilt_objects_and_logs']) == 1
    source, record = next(iter(d['rebuilt_objects_and_logs'].items()))
    pin(source, SOURCE); assert record['source_sha256'] == SOURCE
    pin(record['olean_path'], record['olean_sha256']); pin(record['log_path'], record['log_sha256'])
    text, log = (ROOT / source).read_text(), (ROOT / record['log_path']).read_text()
    assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', text) and 'error:' not in log and 'sorryAx' not in log
    gates = {n: sorted(x.strip() for x in aa.split(',') if x.strip())
             for n, aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert gates == d['exact_public_axiom_gates'] and len(gates) == 3 and all(set(v) == STD for v in gates.values())
    assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text))

    # The producer explicitly authenticates a manually authored source, rather
    # than claiming to generate its proof body. No export() call is made here.
    producer = ROOT / 'code/sl3_F_2/verify_sem12_seven_eight_point_domains_lean.py'
    tree = ast.parse(producer.read_text())
    assignments = {t.id: n.value for n in tree.body if isinstance(n, ast.Assign)
                   for t in n.targets if isinstance(t, ast.Name)}
    assert ast.literal_eval(assignments['MANUAL_SHA']) == SOURCE
    assert ast.literal_eval(assignments['NAME']) == HERE.name
    assert 'return {\'ActualPointDomains.lean\':(ROOT/MANUAL_SOURCE).read_text()}' in producer.read_text()

    # Read the exact typed interfaces: the explicit histogram defect bound is
    # converted to the whole-decomposition bound before applying a slice.
    for token in ['(D : Decomp (Fin 8) (Fin 8) (Fin 8) r)', '(hD : D.eval=tau)',
                  '(e : Fin 12 ↪ Fin r)', '(q : Fin 12 → Fin 15)',
                  '(hout : ∀ j,j∉Set.range e → ∀ h,D.b j',
                  'countWeight (multiplicity q) u≤(tau.contract1 (canonicalPoint u)).rank',
                  'countWeight (multiplicity q) u≤(tau.contract1 (canonicalPoint u)).rank+1',
                  '∀ z∈radical tau (canonicalPoint u)', 'D.swap12.tight_slice', 'D.swap12.near_tight_slice',
                  'original_point_weight_eq_histogram D e', 'original_profile_point_eval D e q hq u t',
                  'tau_isSymm.swap12_eq', 'mem_radical.1 hz']:
        assert token in text, token
    assert '(hr :' not in text and '(hown :' not in text and 'IsCountCandidate' not in text
    near = text.split('theorem original_near_point_domains', 1)[1]
    assert near.index(') ∨') < near.index(':= by')
    assert 'Or.inl (fun t ht z hz => hA (e t)' in near and 'Or.inr (fun t ht z hz => hC (e t)' in near
    assert near.count('D.swap12.near_tight_slice') == 1
    inherited = (ROOT / 'lean/Sl3Rank/SliceRadical.lean').read_text()
    assert '(∀ t, D.a t ⬝ᵥ x = 1 → ∀ z,' in inherited and 'near_tight_radical (fun s : A => D.b s)' in inherited
    tensor_defs = (ROOT / 'lean/Sl3Rank/Tensor.lean').read_text()
    assert re.search(r'def swap12\b[^\n]*', tensor_defs)
    histogram = (ROOT / 'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/ProfileHistogram.lean').read_text()
    for token in ['D.wt2 y=countWeight (multiplicity q) z', 'houtPoint', 'e.injective', 'Finset.card_image_iff']:
        assert token in histogram

    # Independent literal activity identity for every full covector, including
    # all zero-profile outside controls, plus actual symmetry/kernel semantics.
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    spec = importlib.util.spec_from_file_location('point_domains_separate_actual_trace', helper)
    G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
    T, W = G.actual(), [1, 4, 64, 128]
    activity = outside = symmetric = kernel_pairs = 0
    for cov, u in product(range(256), range(32)):
        point = G.linear(W, u % 16)
        profile = sum(G.parity(cov, w) << i for i, w in enumerate(W))
        assert G.parity(cov, point) == G.parity(profile, u % 16)
        if profile == 0: assert G.parity(cov, point) == 0; outside += 1
        activity += 1
    for u in range(16):
        point = G.linear(W, u)
        for i, j in product(range(8), repeat=2):
            assert G.parity(T[point][1 << i], 1 << j) == G.parity(T[point][1 << j], 1 << i)
            symmetric += 1
        for v in range(256):
            left = all(not G.parity(T[point][1 << i], v) for i in range(8))
            right = all(not G.parity(T[point][v], 1 << i) for i in range(8))
            assert left == right
            kernel_pairs += 1
    assert (activity, outside, symmetric, kernel_pairs) == (8192, 512, 1024, 4096)
    assert d['near_side_global_for_all_active_selected_original_terms']
    assert d['actual_point_weight_defect_bound_explicit'] and d['numerical_geometry_and_finite_domains_and_whole7_8_pending']
    for path, wanted in pins.items(): assert sha(ROOT / path) == wanted, path
    assert sha(__file__) == own
    out = dict(status='SEPARATE_ORIGINAL_PROFILE_ACTIVITY_AND_GLOBAL_TIGHT_NEAR_FULL_RADICAL_DOMAINS_LEAN_REVIEW_PASS',
               audit_source_sha256=own, subject_receipt_sha256=RECEIPT, subject_source_sha256=SOURCE,
               authenticated_unique_file_pins=len(pins), local_formal_sources=49, inherited_dependency_objects=48,
               retained_accepted_source_object_log_triples=1, exact_public_STD3_gates=3, new_native_premises=0,
               full_manual_source_and_producer_binding_read=True, arbitrary_original_r_D_e_q_and_all_outside_factors_preserved=True,
               actual_whole_point_weight_equals_original_histogram_before_slice=True,
               same_original_full_A_C_tight_domains_and_global_near_family_choice=True,
               entire_actual_radical_quantified=True, actual_contraction_rank_defect_bound_explicit=True,
               all_full_covector_profile_point_activity_cases=activity, zero_profile_outside_activity_controls=outside,
               literal_actual_contraction_symmetry_cells=symmetric, literal_radical_kernel_equivalence_pairs=kernel_pairs,
               no_own_weight_count_candidate_or_numerical_geometry_premise_added=True,
               no_profile_domain_catalogue_or_whole7_8_exclusion_claim=True,
               no_producer_exporter_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, production_changed=False,
               global_rank_claim=None, extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_point_domains_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__': main()
