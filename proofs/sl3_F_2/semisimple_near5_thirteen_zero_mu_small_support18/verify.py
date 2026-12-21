"""SEM13 zero-mu support weights 5--7: finite positive witnesses, no solver.

All determinant computations below are ordinary formal polynomials.  In
particular X*Y*(X+Y) is retained rather than evaluated on binary points.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
BS = [2, 4, 8, 32, 64, 128, 17, 272]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def span(bs):
    s = {0}
    for b in bs:
        s |= {z ^ b for z in tuple(s)}
    return s


def rank(bs):
    return len(span(bs)).bit_length() - 1


def lin(bs, u):
    z = 0
    for i, b in enumerate(bs):
        if u >> i & 1:
            z ^= b
    return z


def basis(points):
    out = []
    s = {0}
    for v in sorted(points):
        if v not in s:
            out.append(v)
            s |= {v ^ w for w in tuple(s)}
    return out


def mul(a, b):
    return sum((sum((a >> (3*i+k) & 1) * (b >> (3*k+j) & 1)
                    for k in range(3)) % 2) << (3*i+j)
               for i, j in product(range(3), repeat=2))


def trace(a):
    return (a & 273).bit_count() % 2


BRACKET = [[mul(a, b) ^ mul(b, a) for b in BS] for a in BS]
ACTUAL = [[sum(trace(mul(BRACKET[i][j], c)) << k
               for k, c in enumerate(BS)) for j in range(8)] for i in range(8)]


def image(a, b):
    z = 0
    for i in range(8):
        if a >> i & 1:
            for j in range(8):
                if b >> j & 1:
                    z ^= ACTUAL[i][j]
    return z


def rows(a):
    return [image(a, 1 << j) for j in range(8)]


def planes(points):
    s = set(points)
    return sorted({tuple(sorted((a, b, a ^ b)))
                   for a, b in combinations(sorted(s - {0}), 2) if a ^ b in s})


def polynomial_product(a, b):
    """F2[X,Y] represented by a set of exponent pairs, without reduction."""
    out = set()
    for u in a:
        for v in b:
            w = (u[0] + v[0], u[1] + v[1])
            if w in out:
                out.remove(w)
            else:
                out.add(w)
    return out


def linear_polynomial(bits):
    return (
        ({(1, 0)} if bits & 1 else set()) |
        ({(0, 1)} if bits & 2 else set()))


def polynomial_det(m0, m1):
    out = set()
    for p in permutations(range(3)):
        z = {(0, 0)}
        for i, j in enumerate(p):
            z = polynomial_product(z, linear_polynomial(m0[i][j] | (m1[i][j] << 1)))
        out ^= z
    return sorted([list(v) for v in out])


def volume(a, b, c):
    return sum(((a >> p[0]) & 1) * ((b >> p[1]) & 1) * ((c >> p[2]) & 1)
               for p in permutations(range(3))) % 2


def actual_geometry():
    ds = json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']
    sems = [r for r in ds if r['type'] == 'semisimple_rank_four']
    small = json.loads((P/'semisimple_minimal12_point5_obstruction18/data.json').read_text())
    high = json.loads((P/'semisimple_near5_thirteen_balanced_point_lower8_18/data.json').read_text())
    pm = {tuple(r['points']): r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
    sm = {r['SEM_input']: r for r in small['all28_actual_SEM_records']}
    hm = {r['SEM_input']: r for r in high['all28_actual_SEM_records']}
    assert len(sems) == 28
    out = []
    for r in sems:
        x = r['x']
        W = r['radical_basis']
        ws = span(W)
        assert len(ws) == 16 and rank(W) == 4 and x in ws
        assert rank(rows(x)) == 4
        assert ws == {v for v in range(256) if all(not dot(q, v) for q in rows(x))}
        assert mul(lin(BS, x), lin(BS, x)) == lin(BS, x)
        ub = []
        for v in sorted(ws):
            if v not in span([x] + ub):
                ub.append(v)
        assert len(ub) == 3 and rank([x] + ub) == 4
        eta = [image(ub[1], ub[2]), image(ub[0], ub[2]), image(ub[0], ub[1])]
        assert rank(eta) == 3
        for a, b in product(range(16), repeat=2):
            u, v = lin([x] + ub, a), lin([x] + ub, b)
            qa, qb = a >> 1, b >> 1
            assert image(u, v) == lin(eta, sum(volume(qa, qb, 1 << j) << j for j in range(3)))
        av = []
        expected = planes(ws)
        expected = [ps for ps in expected if x not in ps]
        assert len(expected) == 28
        assert {tuple(z['points']) for z in sm[x]['all28_avoiding_pencils']} == set(expected)
        for ps in expected:
            t = pm[ps]
            assert t['rank'] in (8, 10)
            av.append({'points': list(ps), 'lower': t['rank'], 'witness': t['witness']})
        hs = []
        coords = {lin(W, z): z for z in range(16)}
        xc = coords[x]
        for q in range(1, 16):
            if not dot(q, xc):
                continue
            h = {v for v in ws if not dot(q, coords[v])}
            rs = [z for z in hm[x]['all8_outside_kernel_hyperplanes'] if z['outside_W_line'] == q]
            assert len(rs) == 1
            rr = rs[0]
            ps = tuple(rr['rank10_physical_pencil'])
            assert set(ps) <= h and len(h) == 8 and x not in h
            assert pm[ps]['rank'] == 10 and rr['rank10_witness'] == pm[ps]['witness']
            hs.append({'normal_on_W': q, 'rank10_pencil': list(ps), 'witness': rr['rank10_witness']})
        assert len(hs) == 8
        vv = []
        for pa, pb in product(planes(range(8)), repeat=2):
            ba, bb = basis(pa), basis(pb)
            witness = next((i, j, k) for i, j, k in product(range(2), range(2), range(8))
                           if dot(image(lin(ub, ba[i]), lin(ub, bb[j])), 1 << k))
            i, j, k = witness
            vv.append({'first_quotient_plane': list(pa), 'second_quotient_plane': list(pb),
                       'first_input': lin(ub, ba[i]), 'second_input': lin(ub, bb[j]),
                       'third_input': 1 << k, 'actual_value': 1})
        assert len(vv) == 49
        out.append({'SEM_input': x, 'W_basis': W, 'quotient_basis': ub,
                    'three_full_output_covectors': eta,
                    'all28_avoiding_pencils': av,
                    'all8_avoiding_hyperplane_rank10_witnesses': hs,
                    'all49_two_plane_nonzero_volume_witnesses': vv})
    return out


def formal_alt3_geometry():
    ps = planes(range(8))
    assert len(ps) == 7
    out = []
    for p in ps:
        a, b = basis(p)
        mats = [[[volume(v, 1 << i, 1 << j) for j in range(3)] for i in range(3)] for v in (a, b)]
        assert rank([sum(row[j] << j for j in range(3)) for m in mats for row in m]) == 3
        assert rank([sum(m[i][j] << i for i in range(3)) for m in mats for j in range(3)]) == 3
        assert polynomial_det(*mats) == []
        out.append({'plane': list(p), 'basis': [a, b], 'two_slice_matrices': mats,
                    'formal_determinant_monomials': [], 'both_other_flattening_ranks': [3, 3],
                    'ordinary_rank_lower': 4})
    linear_products = []
    for ls in product(range(1, 4), repeat=3):
        f = {(0, 0)}
        for q in ls:
            f = polynomial_product(f, linear_polynomial(q))
        assert f
        linear_products.append({'linear_form_masks': list(ls), 'formal_product_monomials': sorted([list(z) for z in f])})
    assert polynomial_product(polynomial_product({(1, 0)}, {(0, 1)}), {(1, 0), (0, 1)}) == {(2, 1), (1, 2)}
    lines = []
    for a in range(1, 8):
        rs = [sum(volume(a, 1 << i, 1 << j) << j for j in range(3)) for i in range(3)]
        assert rank(rs) == 2
        lines.append({'first_input': a, 'actual_rows': rs, 'matrix_rank': 2})
    return {'all7_first_plane_restrictions': out, 'all27_nonzero_form_products': linear_products,
            'binary_point_vanishing_control_XY_XplusY_monomials': [[1, 2], [2, 1]],
            'all7_first_line_restrictions': lines, 'squares_reduced': False}


def scalar_cases():
    five = []
    for k in range(4, 9):
        for p, q in product(range(4), repeat=2):
            if p < 1 or p+q > k-4 or (k >= 6 and q < 1):
                continue
            if p <= 2:
                lower = 4 if p == 1 else 2
                assert 8-k < lower
                why = 'first_factor_kernel_Alt3'
            else:
                assert (k, p, q) == (8, 3, 1)
                lower = 1
                why = 'two_quotient_planes_have_nonzero_volume'
            five.append({'selected_k': k, 'A_K_W_rank': p, 'C_K_W_rank': q,
                         'remaining_R_slots': 8-k, 'contradiction': why, 'required_rank_lower': lower})
    seven = []
    for k in range(4, 7):
        for p, q in product(range(4), repeat=2):
            if p+q > k-4 or (k >= 6 and q < 1):
                continue
            # A_H has a line and A_K has rank p, so a quotient line remains.
            lower = 4 if p == 0 else 2
            assert p <= 1 and 6-k < lower
            seven.append({'selected_k': k, 'A_K_W_rank': p, 'C_K_W_rank': q,
                          'A_H_plus_A_K_rank_upper': 1+p, 'remaining_R_slots': 6-k,
                          'required_Alt3_rank_lower': lower})
    six = [{'A_H_W_rank': p, 'B_H_W_rank': q} for p, q in product(range(1, 4), repeat=2) if p+q <= 2]
    assert six == [{'A_H_W_rank': 1, 'B_H_W_rank': 1}]
    seven_active = [{'A_H_W_rank': p, 'B_H_W_rank': q} for p, q in product(range(1, 4), repeat=2) if p+q <= 3]
    assert seven_active == [{'A_H_W_rank': 1, 'B_H_W_rank': 1}, {'A_H_W_rank': 1, 'B_H_W_rank': 2}, {'A_H_W_rank': 2, 'B_H_W_rank': 1}]
    return {'weight5_after_zero_qx_and_defect': five,
            'weight6_positive_rank_pairs': six,
            'weight7_positive_rank_pairs': seven_active,
            'weight7_after_B_H_rank2_and_k_at_most6': seven}


def compute():
    paths = [P/'minimal_restriction_live18/data.json', P/'pencil_capacity18/data.json',
             P/'semisimple_minimal12_point5_obstruction18/data.json',
             P/'semisimple_near5_thirteen_balanced_point_lower8_18/data.json',
             P/'semisimple_minimal12_exclusion18/data.json',
             P/'semisimple_near5_thirteen_defect18/data.json']
    pins = {str(p.relative_to(ROOT)): sha(p) for p in paths}
    assert pins['proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json'] == '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945'
    recs = actual_geometry()
    return {'scope': 'SEM13 near-five, zero outside other-point evaluations: other point weight at least eight; weights5,6,7 excluded. No arbitrary two-fives orientation claim.',
            'field': 'F2', 'ordinary_term_limit': 18, 'source_sha256': sha(HERE/'verify.py'),
            'immutable_dependencies': pins, 'all28_actual_SEM_records': recs,
            'formal_Alt3_rank_certificates': formal_alt3_geometry(), 'scalar_case_cover': scalar_cases(),
            'selected_W_covector_multiplicity_upper': 5,
            'selected_W_covector_multiplicity_upper_if_qx_one': 3,
            'excluded_other_point_weights': [4, 5, 6, 7],
            'uses_analytic_SEM12_closure': True, 'inherits_analytic_FLAG_no5': True,
            'uses_global_lower18': False, 'global_minimum_six_assumed': False,
            'zero_and_repeated_full_factors_allowed': True, 'solver_calls': 0, 'formal_pending': True}


def main():
    start = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    d = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(d, indent=2)+'\n')
    else:
        assert d == json.loads((HERE/'data.json').read_text())
    out = {'status': 'SEM13_ZERO_MU_OTHER_POINT_LOWER8_PASS', 'data_sha256': sha(HERE/'data.json'),
           'source_sha256': sha(HERE/'verify.py'), 'actual_SEM_inputs': 28,
           'avoiding_pencils': 784, 'avoiding_hyperplane_rank10_witnesses': 224,
           'two_plane_nonzero_actual_volume_witnesses': 1372,
           'formal_alternating_determinants': 7, 'formal_nonzero_linear_products': 27,
           'excluded_other_point_weights': [4, 5, 6, 7],
           'uses_analytic_SEM12_closure': True, 'inherits_analytic_FLAG_no5': True,
           'uses_global_lower18': False, 'formal_pending': True,
           'seconds': time.monotonic()-start}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
