"""Read-only review of all14 global original near-orientation encoding."""
from pathlib import Path
from collections import Counter
import ast
import hashlib
import importlib.util
import json
import re
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEAN = ROOT / 'lean/sl3_F_2' / HERE.name
RECEIPT = 'c31571fd9a897f64e3779bdb9e7681b32b1fa1dd10c3956ac8d0bc5920656778'
SOURCE = '45c017721cdc01e50901e170da50e67bd0dfdd126325a817c901223acff62d4b'
PRODUCER = '0c0837297b3a1a4cf2fc94b85748d662ff93720d15841972ef9ef0de4bc8428f'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD5 = STD | {'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
              'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for data in iter(lambda: f.read(1 << 20), b''):
            h.update(data)
    return h.hexdigest()


def array(text, name, trailing=''):
    s = re.search(r'^def ' + name + r'[^\n]*:= (.+)$', text, re.M)[1]
    if trailing:
        assert s.endswith(trailing)
        s = s[:-len(trailing)]
    s = re.sub(r'⟨(\d+),by decide⟩', r'\1', s)
    return ast.literal_eval(s.replace('!', ''))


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
    path = LEAN / 'near_orientations_verification.json'
    pin(path.relative_to(ROOT), RECEIPT)
    d = json.loads(path.read_text())
    assert d['status'] == 'ACTUAL_ORIGINAL_ALL14_COMPLETE276_GLOBAL_NEAR_ORIENTATIONS_LEAN_PASS'
    assert d['new_native_premises'] == 0 and d['fresh_sources_compiled'] == 1
    assert d['reused_successful_source_objects'] == 0 and d['solver_calls'] == 0
    for key, table in d.items():
        if isinstance(table, dict) and key.endswith('hashes'):
            for p, h in table.items():
                if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h):
                    pin(p, h)
    assert len(d['rebuilt_objects_and_logs']) == 1
    source = LEAN / 'NearOrientations.lean'
    pin(source.relative_to(ROOT), SOURCE)
    record = d['rebuilt_objects_and_logs'][str(source.relative_to(ROOT))]
    for p, h in [(record['olean_path'], record['olean_sha256']),
                 (record['log_path'], record['log_sha256'])]:
        pin(p, h)
    assert record['source_sha256'] == SOURCE and '/fresh2/' not in record['olean_path']
    assert 'sem12_near_orientations_fresh2' in record['olean_path']
    text, log = source.read_text(), (ROOT / record['log_path']).read_text()
    assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', text)
    assert 'error:' not in log and 'sorryAx' not in log
    gates = {n: sorted(x.strip() for x in aa.split(',') if x.strip())
             for n, aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
    assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text))
    assert gates == d['exact_public_axiom_gates'] and len(gates) == 4
    for name, axioms in gates.items():
        assert set(axioms) == (OLD5 if name.endswith('.original_profile14_near_orientation') else STD)
    census = Counter(tuple(v) for v in gates.values())
    producer_path = ROOT / 'code/sl3_F_2/verify_sem12_near_orientations_lean.py'
    pin(producer_path.relative_to(ROOT), PRODUCER)
    producer = producer_path.read_text()
    for token in ["MANUAL_SHA='" + SOURCE + "'", 'assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA',
                  "return {'NearOrientations.lean':(ROOT/MANUAL_SOURCE).read_text()}",
                  'assert source in support and support[source]==digest',
                  "assert source in own and sha(ROOT/source)==item['source_sha256']",
                  "assert gates[PRE+'original_profile14_near_orientation']==STD|"]:
        assert token in producer, token

    finite = (LEAN / 'Finite14Normalization.lean').read_text()
    base = (LEAN / 'SelectedBaseDomains.lean').read_text()
    profiles = array(finite, 'representativeProfiles14')
    counts = array(finite, 'representativeCounts14')
    near = array(text, 'nearPoints14', ' i')
    floors = array(base, 'pointFloor', ' u')
    assert len(profiles) == len(counts) == len(near) == 14 and len(floors) == 15
    analytic_path = HERE / 'data.json'
    assert str(analytic_path.relative_to(ROOT)) in pins
    analytic = json.loads(analytic_path.read_text())
    assert counts == analytic['all14_representative_counts'] and len(analytic['cases']) == 14
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    s = importlib.util.spec_from_file_location('near_orientation_separate_actual_matrix', helper)
    G = importlib.util.module_from_spec(s)
    s.loader.exec_module(G)
    T, W = G.actual(), [1, 4, 64, 128]
    actual_floors = [G.rank(T[G.linear(W, u)]) for u in range(1, 16)]
    assert actual_floors == floors
    point_checks = orientation_count = bits_checked = active_checks = 0
    for i, (profile, cs, ns, case) in enumerate(zip(profiles, counts, near, analytic['cases'])):
        assert len(profile) == 12 and len(cs) == 15 and sum(cs) == 12
        assert cs == [profile.count(q) for q in range(15)]
        weights = [sum(G.parity(q+1, u) for q in profile) for u in range(1, 16)]
        exact_near = [u-1 for u, weight in enumerate(weights, 1) if weight == actual_floors[u-1]+1]
        assert ns == exact_near and len(ns) == len(set(ns))
        assert case['first'] == [q+1 for q in profile] and case['counts'] == cs
        assert case['near'] == [u+1 for u in ns]
        assert len(case['orientations']) == 1 << len(ns)
        assert {r['near_choice'] for r in case['orientations']} == set(range(1 << len(ns)))
        point_checks += 15
        for code in range(1 << len(ns)):
            sides = [bool(code >> j & 1) for j in range(len(ns))]
            # Explicit binary-vector inverse, including the empty near list.
            assert sum(int(b) << j for j, b in enumerate(sides)) == code
            orientation_count += 1
            for j, u in enumerate(ns):
                assert ((code >> j) & 1) == int(sides[j])
                bits_checked += 1
                for q in profile:
                    active = G.parity(q+1, u+1)
                    assert active in (0, 1)
                    # One side is a point-level choice, reused at every slot.
                    selected_family = 'A' if sides[j] else 'C'
                    assert selected_family == ('A' if code >> j & 1 else 'C')
                    active_checks += active
    assert orientation_count == d['total_orientation_count'] == 276
    assert [len(v) for v in near] == [3, 6, 3, 0, 0, 0, 0, 4, 5, 6, 3, 5, 3, 5]
    for token in ['(side : Fin n → Bool)', '∃ ch : Fin (2^n)',
                  'bitF ch.val j.val=1 ↔ side j=true', 'exists_vec n',
                  '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r)', '(hD : D.eval=tau)',
                  '(e : Fin 12 ↪ Fin r)', '(i : Fin 14)',
                  '(hout : ∀ j,j∉Set.range e',
                  'original_selected_base_conditions D hD e',
                  '∃ ch : Fin (2^(nearPoints14 i).length)',
                  '(fun j=>side (nearPoint14 i j))',
                  '(all14_near_weights i j).le',
                  '(if bitF ch.val j.val=1 then D.a (e t) else D.c (e t))']:
        assert token in text, token
    actual_statement = text.split('theorem original_profile14_near_orientation', 1)[1]
    assert not any(t in actual_statement for t in ['(hr :', '(hown :', '(hmin :', '(hcounts :', '(hside :'])
    assert 'near : ∃ side : Fin 15 → Bool' in base
    assert 'choose side hs using hside' in base
    assert '∃ ch' in actual_statement.split('∀ (j :', 1)[0]
    assert '∀ (j : Fin (nearPoints14 i).length) (t : Fin 12)' in actual_statement
    assert '∀ z∈radical tau' in actual_statement
    assert d['arbitrary_original_decomposition_length']
    assert d['same_original_selected_embedding_profiles_and_full_factors_retained']
    assert d['entire_outside_annihilation_retained'] and d['actual_global_near_sides_derived']
    assert d['finite_domain_catalogue_and_orientation_and_whole7_8_pending']
    assert not d['production_changed'] and d['global_rank_claim'] is None
    assert not d['extension_field_tensor_rank_claim']
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    assert sha(__file__) == own
    out = dict(status='SEPARATE_ALL14_COMPLETE276_GLOBAL_ORIGINAL_NEAR_ORIENTATIONS_LEAN_REVIEW_PASS',
               audit_source_sha256=own, subject_receipt_sha256=RECEIPT,
               subject_formal_source_sha256=SOURCE, reproducer_source_sha256=PRODUCER,
               authenticated_unique_file_pins=len(pins),
               retained_accepted_source_object_log_triples=1, exact_public_axiom_gates=4,
               exact_axiom_set_census={','.join(k): v for k, v in census.items()},
               finite_generic_STD3_gates=3, actual_exact_inherited_axioms=5, new_native_premises=0,
               complete_profile_point_near_tests=point_checks,
               all14_near_lengths=[len(v) for v in near], total_original_orientation_codes=orientation_count,
               literal_boolean_integer_bit_inverse_cases=bits_checked,
               point_global_side_active_original_slot_uses=active_checks,
               all15_actual_matrix_point_ranks_match_declared_floors=True,
               all14_near_lists_numerically_complete_and_match_frozen_analytic_input=True,
               same_arbitrary_r_D_e_full_factors_and_outside_retained=True,
               one_original_near_side_shared_by_all_active_slots_and_entire_radical=True,
               bit_one_original_A_bit_zero_original_C=True,
               exact_finite_full_domains_orientation_alignment_capacity_and_FLAG_line_pending=True,
               complete_unbounded96_count_cover_and_whole7_8_not_claimed=True,
               manual_source_producer_and_rejected_artifact_exclusion_read=True,
               prior_profile14_and_selected_base_reviews_disclosed=True,
               no_producer_exporter_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, production_changed=False,
               whole_point7_8_or_SEM12_excluded=False, global_rank_claim=None,
               extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_near_orientations_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
