"""Read-only original count-interface, natural reconstruction and pilot audit.

No producer, exporter, Lean compiler or solver is imported or executed.
"""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import ast, hashlib, importlib.util, json, re, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
NAME = HERE.name
LEAN = ROOT / 'lean/sl3_F_2' / NAME
STD = {'propext', 'Quot.sound', 'Classical.choice'}
SUBJECTS = {
    'count_bounds_verification.json': '62fb227a3ce4b3a37c962a056c35e5179c3ceecdeb69ca98a673b42ac3c179e5',
    'count_cover_pilot_verification.json': '6b65deae2b34e6ff284c247d8ff6f53d0e4d8194168a86d9a5c34de0e6b88aae',
}
PREFIX = 'Sl3Rank.Sem12SevenEightArithmetic.'


def digest(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for data in iter(lambda: f.read(1 << 20), b''):
            h.update(data)
    return h.hexdigest()


def literal_assign(tree, name):
    nodes = [n.value for n in tree.body if isinstance(n, ast.Assign)
             and any(isinstance(t, ast.Name) and t.id == name for t in n.targets)]
    assert len(nodes) == 1, name
    return ast.literal_eval(nodes[0])


def flattened_add(node):
    if isinstance(node, ast.BinOp) and isinstance(node.op, ast.Add):
        return flattened_add(node.left) + flattened_add(node.right)
    return [node]


def arr(items):
    return '![' + ','.join(map(str, items)) + ']'


def main():
    started = time.monotonic()
    own = digest(__file__)
    pins, objects, expected, receipts = {}, {}, {}, {}

    def pin(path, wanted):
        path = str(path)
        assert re.fullmatch(r'[0-9a-f]{64}', wanted), (path, wanted)
        if path in pins:
            assert pins[path] == wanted, path
        else:
            assert digest(ROOT / path) == wanted, path
            pins[path] = wanted

    for name, wanted in SUBJECTS.items():
        path = LEAN / name
        pin(path.relative_to(ROOT), wanted)
        d = json.loads(path.read_text())
        receipts[name] = d
        assert d['status'].endswith('LEAN_PASS') and d['new_native_premises'] == 0
        for key, table in d.items():
            if isinstance(table, dict) and (key.endswith('hashes') or key.endswith('_pins')):
                for p, h in table.items():
                    if isinstance(h, str) and re.fullmatch('[0-9a-f]{64}', h):
                        pin(p, h)
        for source, record in d['rebuilt_objects_and_logs'].items():
            assert source not in objects
            objects[source] = record
        for theorem, axioms in d['exact_public_axiom_gates'].items():
            assert theorem not in expected
            expected[theorem] = sorted(axioms)

    prior_path = Path('lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json')
    pin(prior_path, '9464b4a7780781993153366065a253760204b62b57d7acd48ced5f725d629720')
    prior = json.loads((ROOT / prior_path).read_text())
    actual_axioms = set(prior['qualified_axioms'])
    assert len(actual_axioms) == 74
    assert actual_axioms == set(receipts['count_bounds_verification.json']['qualified_actual_axioms'])
    actual_gate = 'Sl3Rank.Sl3.Sem12SevenEightActualCounts.original_canonical_seven_eight_counts'
    assert set(expected[actual_gate]) == actual_axioms
    assert len(objects) == 5 and len(expected) == 9

    found, axiom_census = {}, Counter()
    for source, record in objects.items():
        assert source in pins
        if 'source_sha256' in record:
            assert pins[source] == record['source_sha256']
        assert record.get('returncode', 0) == 0
        pin(record['olean_path'], record['olean_sha256'])
        pin(record['log_path'], record['log_sha256'])
        text = (ROOT / source).read_text()
        log = (ROOT / record['log_path']).read_text()
        assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b', text), source
        assert 'error:' not in log and 'sorryAx' not in log, source
        parsed = {n: sorted(a.strip() for a in raw.split(',') if a.strip())
                  for n, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms", log):
            parsed[n] = []
        assert set(parsed) == set(re.findall(r'#print axioms ([\w.]+)', text)), source
        for theorem, aa in parsed.items():
            assert theorem not in found and aa == expected[theorem]
            assert set(aa) == actual_axioms if theorem == actual_gate else set(aa) <= STD
            found[theorem] = aa
            axiom_census[tuple(aa)] += 1
    assert found == expected

    source = {p.stem: p.read_text() for p in [LEAN / (n + '.lean') for n in
              ['CountBounds', 'ActualCounts', 'CountSmallCaps', 'CountCandidates', 'SevenEightCountBlock12_11']]}
    bounds, actual, caps, candidates, pilot = [source[n] for n in
              ['CountBounds', 'ActualCounts', 'CountSmallCaps', 'CountCandidates', 'SevenEightCountBlock12_11']]

    # The old actual interface is reused by a literal, complete source transform.
    old_actual = (ROOT / 'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/ActualCounts.lean').read_text()
    transformed = old_actual
    for before, after in [
        ('import sl3_F_2.semisimple_minimal12_point_upper8_18.CountArithmeticCore', 'import sl3_F_2.' + NAME + '.CountBounds'),
        ('Sl3Rank.Sl3.Sem12HighPoint', 'Sl3Rank.Sl3.Sem12SevenEightActualCounts'),
        ('original_canonical_high_weight_counts', 'original_canonical_seven_eight_counts'),
        ('Sl3Rank.Sem12Upper8Arithmetic', 'Sl3Rank.Sem12SevenEightArithmetic'),
        ('HighWeightCounts', 'SevenEightCounts'),
        ('(hown : 9≤D.wt2 (canonicalPoint 4))', '(hown : 7≤D.wt2 (canonicalPoint 4) ∧ D.wt2 (canonicalPoint 4)≤8)'),
        ('exact ⟨ht0,hown,hf2', 'exact ⟨ht0,hown.1,hown.2,hf2'),
        ('count_total_reordered (', 'Sl3Rank.Sem12Upper8Arithmetic.count_total_reordered ('),
    ]:
        transformed = transformed.replace(before, after)
    assert actual == transformed
    for token in ['(D : Decomp (Fin 8) (Fin 8) (Fin 8) r)', '(hD : D.eval=tau)',
                  '(e : Fin 12 ↪ Fin r)', '(q : Fin 12 → Fin 15)', '(hq : ∀ t h,D.b (e t)',
                  '(hout : ∀ j,j∉Set.range e', '(hown : 7≤D.wt2', 'D.wt2 (canonicalPoint 4)≤8)',
                  'original_point_weight_eq_histogram', 'original_canonical_point_floor',
                  'original_canonical_noFlag_counts hr D hD e q hq hout']:
        assert token in actual, token
    assert 'original_canonical_necessary_counts' not in actual

    # Parse the exact arithmetic predicate independently of the exporter.
    predicate = bounds.split('def SevenEightCounts', 1)[1].split(':=', 1)[1].split('\nprivate theorem', 1)[0].strip()
    clauses = [x.strip().removeprefix('(').removesuffix(')') for x in predicate.split('∧')]
    assert len(clauses) == 56
    def side(s):
        terms = re.findall(r'n\s+(\d+)', s)
        return tuple(map(int, terms)) if terms else int(s.strip())
    parsed = []
    for clause in clauses:
        match = re.fullmatch(r'(.*?)\s*(≤|≠|=)\s*(.*?)', clause)
        assert match, clause
        parsed.append((side(match[1]), match[2], side(match[3])))
    def value(s, n):
        return sum(n[i] for i in s) if isinstance(s, tuple) else s
    def satisfies(n):
        for lhs, op, rhs in parsed:
            a, b = value(lhs, n), value(rhs, n)
            if (op == '≤' and a > b) or (op == '=' and a != b) or (op == '≠' and a == b):
                return False
        return True
    assert parsed[0] == (tuple(range(15)), '=', 12)
    own_types = tuple(i for i in range(15) if ((i + 1) & 4).bit_count() & 1)
    assert parsed[1] == (7, '≤', own_types) and parsed[2] == (own_types, '≤', 8)
    helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    spec = importlib.util.spec_from_file_location('independent_count_actual_trace', helper)
    G = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(G)
    tensor = G.actual()
    W = [1, 4, 64, 128]
    def point(z):
        return G.linear(W, z)
    for z in range(1, 16):
        coeffs = tuple(i for i in range(15) if ((i + 1) & z).bit_count() & 1)
        rank = G.rank([tensor[point(z)][1 << j] for j in range(8)])
        assert parsed[2 + z] == (rank, '≤', coeffs)
    pencils = re.findall(r'original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout\s+(\d+) (\d+) (\d+)', actual)
    assert len(pencils) == 35
    spaces = set()
    pencil_coefficients = []
    for index, (v, w, k) in enumerate(pencils):
        v, w, k = int(v), int(w), int(k)
        assert v and w and v != w
        spaces.add(tuple(sorted([v, w, v ^ w])))
        coeffs = tuple(i for i in range(15)
                       if not (((i + 1) & v).bit_count() & 1)
                       and not (((i + 1) & w).bit_count() & 1))
        assert len(coeffs) == 3 and k in [6, 8, 10]
        assert parsed[18 + index] == (coeffs, '≤', 12 - k)
        pencil_coefficients.append((coeffs, 12 - k))
    assert spaces == {tuple(sorted([v, w, v ^ w])) for v in range(1, 16) for w in range(v + 1, 16)}
    for index, z in enumerate([1, 2, 7]):
        assert parsed[53 + index] == (tuple(i for i in range(15) if ((i + 1) & z).bit_count() & 1), '≠', 5)
    # Direct summed-inequality certificates, valid for arbitrary naturals.
    special_indices = [2, 6, 8, 9, 14]
    selected = [(2, 3, 6), (2, 11, 14), (4, 9, 14), (6, 9, 12), (5, 8, 14), (6, 8, 13)]
    assert all((p, 2) in pencil_coefficients for p in selected)
    assert Counter(i for p in selected for i in p) == Counter(own_types + tuple(special_indices) * 2)
    for digit, required_cap in [(0, 16), (1, 16), (7, 14), (10, 16)]:
        options = [p for p in pencil_coefficients if digit in p[0] and set(p[0]) - {digit} <= set(own_types)]
        witnesses = [ps for ps in combinations(options, 4)
                     if sum(cap for _, cap in ps) == required_cap
                     and Counter(i for p, _ in ps for i in p) == Counter(own_types + (digit,) * 4)]
        assert witnesses, (digit, required_cap)
    for own_count in range(7, 13):
        for special_sum in range(13):
            if own_count + 2 * special_sum <= 12:
                assert special_sum <= 2
        for digit in range(13):
            if 4 * digit + own_count <= 16:
                assert digit <= 2
            if 4 * digit + own_count <= 14:
                assert digit <= 1

    # Exact finite digit representations; unknown input digits were bounded by
    # the preceding natural inequalities, rather than by a caller's finite box.
    raw = re.search(r'def specialDigit.*?:=\s*\((.*?) s\) j', bounds, re.S)[1]
    special_table = ast.literal_eval(raw.replace('!', ''))
    specials = sorted([p for p in product(range(3), repeat=5) if sum(p) <= 2], key=lambda p: (sum(p), p))
    assert list(map(tuple, special_table)) == specials and len(set(specials)) == 21
    odd_indices = [3, 4, 5, 11, 12, 13]
    for digits in product(range(3), repeat=6):
        code = sum(d * 3 ** i for i, d in enumerate(digits))
        assert 0 <= code < 729 and tuple(code // 3 ** i % 3 for i in range(6)) == digits
    def reconstruct(s, o, a, b, c):
        n = [0] * 15
        for i, d in zip(special_indices, specials[s]):
            n[i] = d
        for i, power in zip(odd_indices, range(6)):
            n[i] = o // 3 ** power % 3
        n[0], n[1], n[7] = a, b, c
        n[10] = max(0, 12 - sum(n))
        return tuple(n)
    rows = ast.literal_eval(re.search(r'def candidateCounts.*?:=\s*\((.*?) k\)', candidates, re.S)[1].replace('!', ''))
    data = json.loads((HERE / 'data.json').read_text())
    assert rows == data['all96_candidates'] and len(rows) == len(set(map(tuple, rows))) == 96
    candidate_set = set(map(tuple, rows))
    candidate_census = Counter()
    for n in candidate_set:
        assert len(n) == 15 and satisfies(n) and max(n) <= 2 and n[7] <= 1
        s = specials.index(tuple(n[i] for i in special_indices))
        o = sum(n[i] * 3 ** j for j, i in enumerate(odd_indices))
        assert reconstruct(s, o, n[0], n[1], n[7]) == n
        candidate_census[sum(n[i] for i in own_types)] += 1
    pilot_positive, pilot_seen = [], set()
    for j, a, b, c in product(range(32), range(3), range(3), range(2)):
        o = (32 * 11 + j) % 729
        n = reconstruct(12, o, a, b, c)
        pilot_seen.add((12, o, a, b, c))
        if satisfies(n):
            assert n in candidate_set
            pilot_positive.append(n)
    assert len(pilot_seen) == 576 and len(pilot_positive) == len(set(pilot_positive)) == 15

    # Static exporter provenance. Read literal templates, never call export().
    exporter = ROOT / 'code/sl3_F_2/generate_sem12_seven_eight_count_cover_lean.py'
    tree = ast.parse(exporter.read_text())
    head, tail, pre = [literal_assign(tree, x) for x in ['HEAD', 'TAIL', 'PRE']]
    strings = [n.value for n in ast.walk(tree) if isinstance(n, ast.Constant) and isinstance(n.value, str)]
    core_literal = [s for s in strings if s.startswith('private theorem scalar_four_cap')]
    match_literal = [s for s in strings if s.startswith('def candidateMatch')]
    assert len(core_literal) == len(match_literal) == 1
    expected_caps = 'import sl3_F_2.' + NAME + '.CountBounds\n' + head + core_literal[0] + tail
    expected_caps += ''.join('#print axioms ' + pre + n + '\n' for n in
                            ['seven_eight_tight_small_caps', 'all_natural_seven_eight_counts_have_small_parameters'])
    assert caps == expected_caps
    expected_candidates = 'import sl3_F_2.' + NAME + '.CountSmallCaps\n' + head
    expected_candidates += 'def candidateCounts (k : Fin 96) : Fin 15 → ℕ :=\n  (!['
    expected_candidates += ',\n    '.join(arr(n) for n in rows) + '] k)\n\n' + match_literal[0]
    expected_candidates += tail + '#print axioms ' + pre + 'countCandidate_spec\n'
    assert candidates == expected_candidates
    expected_pilot = 'import sl3_F_2.' + NAME + '.CountCandidates\n' + head
    expected_pilot += '''theorem seven_eight_count_block_12_11 :
    ∀ j : Fin 32,∀ a b : Fin 3,∀ c : Fin 2,
      SevenEightCounts (smallGeneratedCounts 12 (boundedOddIndex 11 j) a b c) →
        IsCountCandidate (smallGeneratedCounts 12 (boundedOddIndex 11 j) a b c) := by
  decide +kernel
''' + tail + '#print axioms ' + pre + 'seven_eight_count_block_12_11\n'
    assert pilot == expected_pilot
    for token in ['(List.finRange 15).all', '(List.finRange 96).any', 'n=candidateCounts k',
                  'List.any_eq_true.mp', 'List.all_eq_true.mp', 'funext fun i']:
        assert token in candidates
    for token in ['∃ (s : Fin 21) (o : Fin 729) (a b : Fin 6) (c : Fin 3)',
                  'funext i', 'fin_cases i', 'have ht:=h.1', 'omega']:
        assert token in bounds
    assert 'all_natural_seven_eight_counts_have_small_parameters' in caps
    assert receipts['count_cover_pilot_verification.json']['kernel_blocks'] == 1
    assert not receipts['count_cover_pilot_verification.json']['complete_unbounded_natural_histogram_cover_proved']
    assert receipts['count_bounds_verification.json']['actual_SEM12_point7_8_exclusion_proved'] is False

    for path, wanted in pins.items():
        assert digest(ROOT / path) == wanted, path
    assert digest(__file__) == own
    out = dict(
        status='SEPARATE_ORIGINAL_SEVEN_EIGHT_COUNT_INPUTS_UNBOUNDED_RECONSTRUCTION_AND_PILOT_LEAN_REVIEW_PASS',
        audit_source_sha256=own, subject_receipt_hashes=SUBJECTS,
        authenticated_unique_file_pins=len(pins), accepted_source_object_log_triples=len(objects),
        exact_public_axiom_gates=len(found), generic_standard_or_subset_gates=8,
        actual_exact_inherited_axioms=len(actual_axioms), new_native_premises=0,
        exact_axiom_set_census={','.join(k): v for k, v in axiom_census.items()},
        actual_same_original_D_e_q_profiles_outside_and_explicit_own7_8_preserved=True,
        no_own6_bounded_histogram_or_new_outside_factor_nonzero_premise=True,
        all15_actual_matrix_point_floors_and_histogram_coefficients_checked=True,
        all35_exact_original_pencil_annihilator_counts_checked=True,
        all3_actual_FLAG_point_histogram_matches_checked=True,
        unbounded_special_sum_and_four_pencil_integer_certificates_read_and_checked=True,
        all21_special_five_digit_patterns_and729_ternary_codes_checked=True,
        exact_total_truncated_subtraction_reconstruction_read=True,
        all96_literal_candidates_and_full_fifteen_coordinate_matcher_checked=True,
        literal_candidate_own_weight_census=dict(candidate_census),
        pilot_special_and_odd_block=[12, 11], pilot_parameter_tuples=len(pilot_seen),
        pilot_nonvacuous_positives=len(pilot_positive),
        actual_input_full_source_transform_and_three_pilot_byte_exports_reconstructed=True,
        all_five_accepted_byte_export_hash_bindings_authenticated=True,
        full483_block_96_cover_or14_orbit_normalization_reviewed=False,
        actual7_8_profile_domain_entry_and_whole_branch_exclusion_proved=False,
        no_exporter_producer_compiler_solver_or_protected_process_operation=True,
        all_frozen_bytes_preserved=True, production_changed=False,
        global_rank_claim=None, extension_field_rank_claim=None,
        seconds=time.monotonic() - started)
    destination = HERE / 'independent_count_inputs_pilot_lean_audit.json'
    destination.write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
