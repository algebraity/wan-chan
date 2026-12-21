"""Read-only scoped96-to14 normalization and full-original transport audit."""
from pathlib import Path
from collections import Counter
from itertools import product
import ast, hashlib, importlib.util, json, re, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEAN = ROOT / 'lean/sl3_F_2' / HERE.name
OLD = ROOT / 'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18'
RECEIPT = '17740e886164dc738c623f172ea7074ec2cd7950bf880a3934d2bb6a7c332dac'
STD = {'propext', 'Quot.sound', 'Classical.choice'}


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for data in iter(lambda: stream.read(1 << 20), b''):
            h.update(data)
    return h.hexdigest()


def array(text, name):
    expression = re.search(r'^def ' + name + r'[^\n]*:= (.+)$', text, re.M)[1]
    return ast.literal_eval(expression.replace('!', ''))


def literal(tree, name):
    nodes = [n.value for n in tree.body if isinstance(n, ast.Assign)
             and any(isinstance(t, ast.Name) and t.id == name for t in n.targets)]
    assert len(nodes) == 1
    return ast.literal_eval(nodes[0])


def vec(xs):
    return '![' + ','.join(map(str, xs)) + ']'


def main():
    start = time.monotonic()
    own = sha(__file__)
    pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins:
            assert pins[path] == wanted, path
        else:
            assert re.fullmatch('[a-f0-9]{64}', wanted) and sha(ROOT / path) == wanted, path
            pins[path] = wanted
    path = LEAN / 'profile14_verification.json'
    pin(path.relative_to(ROOT), RECEIPT)
    d = json.loads(path.read_text())
    assert d['status'] == 'EXACT96_CANDIDATE_TO14_PROFILES_AND_SAME_ORIGINAL_FULL_FACTOR_TRANSPORT_LEAN_PASS'
    assert d['new_native_premises'] == 0
    for key, table in d.items():
        if isinstance(table, dict) and key.endswith('hashes'):
            for p, h in table.items():
                if isinstance(h, str) and re.fullmatch('[0-9a-f]{64}', h):
                    pin(p, h)
    found, census = {}, Counter()
    assert len(d['rebuilt_objects_and_logs']) == 2
    for source, record in d['rebuilt_objects_and_logs'].items():
        pin(source, record['source_sha256'])
        pin(record['olean_path'], record['olean_sha256'])
        pin(record['log_path'], record['log_sha256'])
        text, log = (ROOT / source).read_text(), (ROOT / record['log_path']).read_text()
        assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', text)
        assert 'error:' not in log and 'sorryAx' not in log
        gates = {n: sorted(x.strip() for x in aa.split(',') if x.strip())
                 for n, aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms", log): gates[n] = []
        assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text))
        for name, axioms in gates.items():
            assert name not in found and axioms == d['exact_public_axiom_gates'][name] and set(axioms) <= STD
            found[name] = axioms
            census[tuple(axioms)] += 1
    assert found == d['exact_public_axiom_gates'] and len(found) == 4

    finite, physical = [(LEAN / n).read_text() for n in ['Finite14Normalization.lean', 'Physical14Normalization.lean']]
    old_action, old_physical = [(OLD / n).read_text() for n in ['ProfileNormalization.lean', 'PhysicalProfileNormalization.lean']]
    data = json.loads((HERE / 'data.json').read_text())
    action, inverse = [array(old_action, n) for n in ['profileActionFn', 'profileActionInv']]
    input_images, inverse_images, local = [array(old_physical, n) for n in ['stabilizerImages', 'stabilizerInverseImages', 'stabilizerLocalCodes']]
    choices, representatives, counts, profiles = [array(finite, n) for n in
        ['normalizationAction96', 'normalizationRepresentative96', 'representativeCounts14', 'representativeProfiles14']]
    assert len(choices) == len(representatives) == 96 and len(counts) == len(profiles) == 14
    assert counts == data['all14_representative_counts'] and input_images == data['actual_stabilizers']
    rows = data['all96_candidates']
    assert len(rows) == len(set(map(tuple, rows))) == 96
    records = {tuple(r['counts']): r for r in data['all96_whole_term_transports']}
    assert set(records) == set(map(tuple, rows))
    normalized_coefficients = profile_coefficients = 0
    for a in range(12):
        assert sorted(action[a]) == sorted(inverse[a]) == list(range(15))
        for q in range(15):
            assert action[a][inverse[a][q]] == inverse[a][action[a][q]] == q
        assert [0] + [q+1 for q in action[a]] == data['W_covector_actions'][a]
    for i, original_counts in enumerate(rows):
        a, r = choices[i], representatives[i]
        assert 0 <= a < 12 and 0 <= r < 14
        record = records[tuple(original_counts)]
        assert record['stabilizer_index'] == a and record['representative_counts'] == counts[r]
        for q in range(15):
            assert original_counts[inverse[a][q]] == counts[r][q]
            normalized_coefficients += 1
        original_profile = [q for q, multiplicity in enumerate(original_counts) for _ in range(multiplicity)]
        sigma = record['whole_term_permutation']
        assert len(original_profile) == 12 and sorted(sigma) == list(range(12))
        assert [action[a][original_profile[sigma[t]]] for t in range(12)] == profiles[r]
    for row, profile in zip(counts, profiles):
        assert len(profile) == sum(row) == 12 and all(0 <= q < 15 for q in profile)
        for q in range(15):
            assert profile.count(q) == row[q]
            profile_coefficients += 1
    assert (normalized_coefficients, profile_coefficients) == (1440, 210)

    # Recompute the full physical action and its profile restriction using the
    # reviewer's explicit matrix trace, rather than the primary action helper.
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    spec = importlib.util.spec_from_file_location('profile14_separate_actual_trace', helper)
    G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
    T, W, units = G.actual(), [1, 4, 64, 128], [1 << i for i in range(8)]
    def tr(a, b, c): return G.parity(T[a][b], c)
    def covector(images, c): return sum(G.parity(images[i], c) << i for i in range(8))
    trace_cells = full_restrictions = full_inverse_checks = 0
    for a in range(12):
        images, inv = input_images[a], inverse_images[a]
        assert G.rank(images) == G.rank(inv) == 8 and G.linear(images, 64) == 64
        assert {G.linear(images, w) for w in G.span(W)} == set(G.span(W))
        for v in range(256):
            assert G.linear(inv, G.linear(images, v)) == G.linear(images, G.linear(inv, v)) == v
            assert covector(inv, covector(images, v)) == covector(images, covector(inv, v)) == v
            full_inverse_checks += 1
        for i, w in enumerate(W): assert G.linear(images, w) == G.linear(W, local[a][i])
        for x, y, z in product(units, repeat=3):
            assert tr(G.linear(images, x), G.linear(images, y), G.linear(images, z)) == tr(x, y, z)
            trace_cells += 1
        for c, h in product(range(256), range(4)):
            old_profile = sum(G.parity(c, w) << i for i, w in enumerate(W))
            mapped = covector(images, c)
            expected = 0 if old_profile == 0 else action[a][old_profile-1]+1
            assert G.parity(mapped, W[h]) == ((expected >> h) & 1)
            full_restrictions += 1
    assert (trace_cells, full_restrictions, full_inverse_checks) == (6144, 12288, 3072)

    # Exact new byte exports from literal source templates, without calling
    # the generator's export function or any other producer entrypoint.
    tree = ast.parse((ROOT / 'code/sl3_F_2/generate_sem12_seven_eight_profile14_lean.py').read_text())
    head, tail, pre = [literal(tree, n) for n in ['HEAD', 'TAIL', 'PRE']]
    literals = [n.value for n in ast.walk(tree) if isinstance(n, ast.Constant) and isinstance(n.value, str)]
    proof = [s for s in literals if s.startswith('theorem normalization_count_witnesses96')]
    physical_proof = [s for s in literals if s.startswith('theorem original_candidate_profile14_normalization')]
    assert len(proof) == len(physical_proof) == 1
    expected = 'import sl3_F_2.' + HERE.name + '.CountCandidates\nimport sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfileNormalization\n' + head
    expected += 'def normalizationAction96 : Fin 96 → Fin 12 := ' + vec(choices) + '\n\n'
    expected += 'def normalizationRepresentative96 : Fin 96 → Fin 14 := ' + vec(representatives) + '\n\n'
    expected += 'def representativeCounts14 : Fin 14 → Fin 15 → ℕ := ' + vec(map(vec, counts)) + '\n\n'
    expected += 'def representativeProfiles14 : Fin 14 → Fin 12 → Fin 15 := ' + vec(map(vec, profiles)) + '\n\n'
    expected += proof[0] + tail + ''.join('#print axioms ' + pre + n + '\n' for n in
        ['normalization_count_witnesses96', 'representative14_multiplicities', 'finite_profile14_normalization'])
    assert finite == expected
    expected_physical = 'import sl3_F_2.' + HERE.name + '.Finite14Normalization\nimport sl3_F_2.semisimple_minimal12_point6_count_cover18.PhysicalProfileNormalization\n' + head
    expected_physical += physical_proof[0] + tail + '#print axioms ' + pre + 'original_candidate_profile14_normalization\n'
    assert physical == expected_physical
    for token in ['(hcounts : IsCountCandidate (multiplicity q))', 'let ρ:=σ.viaFintypeEmbedding e',
                  'viaFintypeEmbedding_apply_image', 'viaFintypeEmbedding_apply_notMem_range',
                  'Decomp.eval_reindex', 'stabilizerMap_actual D hD a', 'stabilizerMap_outside D e hout',
                  'stabilizerMap_profiles D e q hq']:
        assert token in physical
    assert '(hr :' not in physical and '(hown :' not in physical
    for token in ['countCandidate_spec', 'multiplicity_profile_action', 'exists_profile_permutation']:
        assert token in finite
    permutation = (OLD / 'ProfilePermutation.lean').read_text()
    for token in ['Fintype.equivOfCardEq', 'Equiv.ofFiberEquiv E', 'Equiv.ofFiberEquiv_map E']:
        assert token in permutation
    assert d['exact96_candidate_membership_premise_explicit'] and d['complete_unbounded96_count_cover_and_actual7_8_exclusion_pending']
    for p, h in pins.items(): assert sha(ROOT / p) == h, p
    assert sha(__file__) == own
    out = dict(status='SEPARATE_SCOPED96_TO14_NORMALIZATION_AND_SAME_FULL_ORIGINAL_FACTOR_TRANSPORT_LEAN_REVIEW_PASS',
               audit_source_sha256=own, subject_receipt_sha256=RECEIPT,
               authenticated_unique_file_pins=len(pins), retained_accepted_source_object_log_triples=2,
               exact_public_standard_or_subset_axiom_gates=4,
               exact_axiom_set_census={','.join(k): v for k, v in census.items()}, new_native_premises=0,
               all96_candidate_transformed_multiplicities=normalized_coefficients,
               all14_profile_type_multiplicities=profile_coefficients,
               all96_literal_whole_slot_permutation_witnesses_checked=True,
               actual_full_invertible_tensor_actions=12, full_input_and_covector_inverse_cases=full_inverse_checks,
               literal_actual_tensor_preservation_cells=trace_cells,
               all_full_covector_W_restriction_cases=full_restrictions,
               same_original_D_e_q_and_one_whole_slot_permutation_read=True,
               arbitrary_original_length_and_outside_fixed_proved_by_generic_embedding_extension=True,
               no_independent_factor_sorting_or_full_lift_loss=True,
               both_exact_byte_exports_independently_reconstructed_from_static_templates=True,
               exact96_membership_explicit=True, whole96_cover_or_actual_entry_not_assumed=True,
               no_producer_exporter_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, production_changed=False,
               whole_point7_8_or_SEM12_excluded=False, global_rank_claim=None,
               extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_profile14_lean_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__': main()
