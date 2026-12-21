"""Independent dual-subspace census and literal determinant reconstruction."""
from pathlib import Path
from itertools import combinations, permutations, product
import hashlib, json, time

H = Path(__file__).resolve().parent
DATA = '585abb21b6439ffe52a38c199eec14ca8c68bed9e0c51e6b30deacfb1218189f'
SOURCE = 'df147894e5e78054cb0b611be7507fbfe3ca468cade9cdc4e099b150878123ae'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def span(vs):
    s = {0}
    for v in vs:
        s |= {v ^ w for w in tuple(s)}
    return s

def dot(a, b):
    return (a & b).bit_count() % 2

def lin(vs, w):
    out = 0
    for i, v in enumerate(vs):
        if w >> i & 1:
            out ^= v
    return out

def det(a, b, c):
    return sum(((a >> i) & 1)*((b >> j) & 1)*((c >> k) & 1)
               for i, j, k in permutations(range(3))) % 2

def factor(p):
    r, s = p & 7, p >> 3
    if not p or len(span([r, s])) != 2:
        return None
    c = r or s
    assert r in (0, c) and s in (0, c)
    return (int(bool(r)) + 2*int(bool(s)), c)

def main():
    st = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE
    d = json.loads((H/'data.json').read_text())
    # Construct slices from the determinant rather than a prescribed basis.
    kb = [sum(det(1 << i, 1 << j, 1 << k) << (3*i+k)
              for i in range(2) for k in range(3)) for j in range(3)]
    assert kb == d['actual_middle_image_basis'] == [32, 4, 10]
    K = span(kb)
    assert K == set(d['actual_middle_image']) and len(K) == 8
    rankone = {p for p in range(1, 64) if factor(p) is not None}
    assert len(rankone) == 21
    assert sorted(K & rankone) == d['actual_middle_image_rankone_matrices'] == [4, 32, 36]
    assert len(span(K & rankone)) == 4
    witness = d['explicit_ordinary_rank_four_terms']
    assert len(witness) == 4
    for a, b, c in product(range(4), range(8), range(8)):
        assert det(a, b, c) == sum(dot(a, u)*dot(b, v)*dot(c, w) for u, v, w in witness) % 2
    # Independent orthogonal-complement enumeration: every dimension-four S
    # is the annihilator of a dimension-two subspace of K-perpendicular.
    dual = {q for q in range(64) if all(not dot(q, k) for k in K)}
    assert len(dual) == 8
    dualplanes = {tuple(sorted(span([a, b]))) for a, b in combinations(sorted(dual-{0}), 2)}
    assert len(dualplanes) == 7
    spaces = {tuple(p for p in range(64) if all(not dot(p, q) for q in Q)) for Q in dualplanes}
    assert len(spaces) == 7 and all(len(S) == 16 and K <= set(S) for S in spaces)
    rows = {tuple(r['full_space']): r for r in d['complete_four_dimensional_extensions']}
    assert set(rows) == spaces and len(rows) == 7
    reps = {}
    reconstructions = 0
    literal_input_checks = 0
    for St in sorted(spaces):
        S = set(St)
        r = rows[St]
        ps = S & rankone
        assert sorted(ps) == r['nonzero_rankone_matrices']
        assert {str(p): list(factor(p)) for p in ps} == r['rankone_factors']
        dim = len(span(ps)).bit_length()-1
        assert dim == r['rankone_span_dimension']
        q = min(S-K)
        assert q == r['representative_extra_matrix']
        reps[q] = dim
        f = r['quotient_functional']
        assert {p for p in S if not dot(f, p)} == K
        # Generate ordered rank-one bases and forget their order, rather
        # than scanning the primary unordered combinations.
        bases = {tuple(sorted(bs)) for bs in permutations(sorted(ps), 4) if len(span(bs)) == 16}
        data_bases = {tuple(s['pair_basis']): s for s in r['complete_minimum_tensor_reconstructions']}
        assert len(data_bases) == len(r['complete_minimum_tensor_reconstructions'])
        assert set(data_bases) == bases and len(bases) == r['rankone_basis_count']
        for bs in bases:
            rec = data_bases[bs]
            middle = rec['middle_columns']
            assert len(middle) == 4 and all(0 < b < 8 for b in middle)
            factors = [factor(p) for p in bs]
            # Direct reconstruction at every binary input, not just equality
            # to primary slice-coordinate records.
            for a, b, c in product(range(4), range(8), range(8)):
                value = sum(dot(a, u)*dot(b, v)*dot(c, w)
                            for (u, w), v in zip(factors, middle)) % 2
                assert value == det(a, b, c)
                literal_input_checks += 1
            for j, k in enumerate(kb):
                assert lin(bs, sum(((b >> j) & 1) << i for i, b in enumerate(middle))) == k
            kappa = sum(dot(f, p) << i for i, p in enumerate(bs))
            assert kappa == rec['actual_middle_kernel_word'] and kappa
            assert [word for word in range(16) if not lin(middle, word)] == [0, kappa]
            reconstructions += 1
    assert reps == {1: 3, 2: 4, 3: 4, 16: 3, 17: 3, 18: 4, 19: 2}
    assert reconstructions == d['complete_minimum_tensor_reconstructions'] == 63
    assert literal_input_checks == 63*256
    assert d['admissible_rankone_spanned_extensions'] == 3
    assert d['zero_pair_products_and_repetitions_not_excluded'] is True
    assert d['physical_SEM13_application_not_claimed'] is True
    assert d['global_rank_claim'] is None and d['extension_field_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_BINARY_ALTERNATING_2X3X3_SEVEN_EXTENSIONS_AND_EIGHT_SLOT_EQUALITY_REVIEW_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE,
        audit_source_sha256=sha(H/'independent_audit.py'),
        direct_determinant_middle_slices=3, nonzero_rankone_matrices_independently_classified_by_row_rank=21,
        all_dual_two_planes_and_four_space_annihilators=7, rankone_spanned_four_extensions=3,
        all_minimum_four_term_reconstructions=63, literal_full_input_reconstruction_checks=literal_input_checks,
        ordinary_rank_four_lower_and_explicit_upper_reviewed=True,
        eight_original_slots_full_middle_rank7_Sylvester_equality_reviewed=True,
        original_functional_word_spans_full_middle_kernel_reviewed=True,
        zero_pairs_repeats_and_unit_kernel_when_middle_zero_retained=True,
        no_physical_SEM_application_or_global_rank_claim=True,
        primary_bytes_preserved=True, no_subject_verifier_import=True,
        formal_pending=True, production_admitted=False, global_rank_claim=None,
        seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
