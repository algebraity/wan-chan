"""Independent reconstruction and static-certificate replay; no solver.

No analytic verifier or its Gaussian routines are imported. Explicit bit
arrays are used for tensor arithmetic, instead of512-bit packed tensors.
"""
from pathlib import Path
from itertools import product
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPECTED = '48b5ec8a8d2b1c084dd1a94f503d73bd0be67a60f747baec9aaca359b7539512'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def span(vectors):
    out = {0}
    for v in vectors:
        out |= {x ^ v for x in list(out)}
    return out


def rank(vectors):
    pivots = {}
    for v in vectors:
        while v:
            k = v.bit_length()-1
            if k not in pivots:
                pivots[k] = v
                break
            v ^= pivots[k]
    return len(pivots)


def outer(a, b, c):
    return [(a >> i & 1)*(b >> j & 1)*(c >> k & 1)
            for i, j, k in product(range(8), repeat=3)]


def xor_arrays(*arrays):
    return [sum(values) % 2 for values in zip(*arrays)]


def equations(tensor):
    at = lambda i, j, k: tensor[64*i+8*j+k]
    values = []
    labels = []
    for i, j, k in product(range(8), repeat=3):
        values.extend([at(i,j,k) ^ at(j,i,k), at(i,j,k) ^ at(i,k,j)])
        labels.extend([['swap01',i,j,k], ['swap12',i,j,k]])
    for i, k in product(range(8), repeat=2):
        values.append(at(i,i,k))
        labels.append(['diagonal01',i,k])
    return values, labels


def replay_certificates(rows, rhs, certs):
    assert len(certs) == 17
    for i, cert in enumerate(certs, 1):
        mask, value = 0, 0
        assert len(cert['source_row_indices']) == len(set(cert['source_row_indices']))
        for j in cert['source_row_indices']:
            assert 0 <= j < len(rows)
            mask ^= rows[j]
            value ^= rhs[j]
        assert mask == cert['coefficient_mask'] == ((1 << i) | 1)
        assert value == cert['rhs']
    # Seventeen equations fixing bit_i XOR bit_0 have exactly two solutions.
    # No assertion that a computed row basis is complete is required.
    return [sum((first if i == 0 else first ^ certs[i-1]['rhs']) << i
                for i in range(18)) for first in (0,1)]


def main():
    start = time.monotonic()
    assert sha(HERE/'data.json') == EXPECTED
    d = json.loads((HERE/'data.json').read_text())
    code_path = ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
    assert sha(code_path) == d['code_source_sha256']
    code = json.loads(code_path.read_text())['canonical_codes'][0]
    q = code['factor_columns']
    assert q == d['code_columns'] and code['generator_rows'] == d['code_generator_rows']
    assert rank(q) == 8
    assert [sum((v >> i & 1) << t for t, v in enumerate(q)) for i in range(8)] == code['generator_rows']
    low = [x for x in range(1,256) if sum(dot(v,x) for v in q) == 6]
    assert low == d['weight6_inputs'] and len(low) == 19
    p = 0
    for v in q: p ^= v
    assert p == d['parity_covector'] == 62
    assert all(not dot(p,x) for x in low)
    W = {x for x in range(256) if not dot(p,x)}
    wb = d['parity_kernel_basis']
    assert rank(wb) == 7 and span(wb) == W
    v = []
    ordered_domain_pairs = 0
    for t, rec in enumerate(d['slot_domains']):
        assert rec['slot'] == t and rec['q'] == q[t]
        active = [x for x in low if dot(q[t],x)]
        assert active and active == rec['active6_inputs']
        H = span(active)
        assert rank(active) == 6 and len(H) == 64
        assert span(rec['support_span_basis']) == H
        D = {b for b in range(256) if all(not dot(b,x) for x in active)}
        assert D == set(rec['domain_elements']) and len(D) == 4
        vt = rec['second_domain_generator']
        assert vt not in (0,p) and D == {0,p,vt,p^vt}
        v.append(vt)
        # All six possible ordered independent pairs are accounted for.
        for b, c in product(sorted(D-{0}), repeat=2):
            if b == c: continue
            delta = int(b != p and c != p)
            assert all(dot(b,z)*dot(c,z) == delta*dot(vt,z) for z in W)
            if delta:
                assert (b,c) in ((vt,vt^p),(vt^p,vt))
            else:
                assert b == p or c == p
            ordered_domain_pairs += 1
    assert len(v) == 18 and ordered_domain_pairs == 108

    delta_rows = [sum(dot(q[t],1 << i)*dot(v[t],w) << t for t in range(18))
                  for i in range(8) for w in wb]
    assert delta_rows == d['delta_source_rows']
    delta_candidates = replay_certificates(delta_rows, [0]*56,
                                          d['delta_rref_certificates'])
    assert delta_candidates == [0, (1 << 18)-1]
    assert all(not dot(row,mask) for row in delta_rows for mask in delta_candidates)

    # Independent explicit-array construction of the affine switch tensor.
    base = [0]*512
    switches = []
    for qt, vt in zip(q,v):
        base = xor_arrays(base, outer(qt,vt,vt^p))
        switches.append(xor_arrays(outer(qt,p,vt), outer(qt,vt,p)))
    rhs, labels = equations(base)
    switch_equations = [equations(g)[0] for g in switches]
    rows = [sum(switch_equations[t][j] << t for t in range(18))
            for j in range(len(rhs))]
    assert labels == d['epsilon_constraint_labels']
    assert rows == d['epsilon_source_rows'] and rhs == d['epsilon_source_rhs']
    candidates = replay_certificates(rows, rhs, d['epsilon_rref_certificates'])
    assert sorted(candidates) == d['epsilon_assignments'] == [49365,212778]
    tensors = []
    for mask in candidates:
        assert all(dot(row,mask) == value for row,value in zip(rows,rhs))
        S = xor_arrays(base, *[switches[t] for t in range(18) if mask >> t & 1])
        assert not any(equations(S)[0])
        # Direct independent domain-pair construction agrees on512 cells.
        direct = [0]*512
        for t in range(18):
            b = v[t] ^ (p if mask >> t & 1 else 0)
            c = b ^ p
            direct = xor_arrays(direct, outer(q[t],b,c))
        assert S == direct
        tensors.append(S)
    assert tensors[0] == tensors[1]
    S = tensors[0]
    encoded = [sum(S[64*i+8*j+k] << (8*j+k) for j,k in product(range(8),repeat=2))
               for i in range(8)]
    assert encoded == d['unique_alternating_tensor_rows']
    x = d['rank2_contraction_input']
    assert x == 31 and x != 0
    contraction = [sum((sum(S[64*i+8*j+k]*(x >> i & 1) for i in range(8)) % 2) << k
                       for k in range(8)) for j in range(8)]
    assert contraction == d['rank2_contraction_rows'] == [0,0,0,0,0,192,160,96]
    rb = d['rank2_contraction_row_basis']
    assert len(rb) == rank(rb) == rank(contraction) == 2
    assert set(contraction) <= span(rb)
    # Verify alternation and symmetry as evaluated forms, beyond basis entries.
    for y in range(256):
        for k in range(8):
            assert sum(S[64*i+8*j+k]*(y >> i & 1)*(y >> j & 1)
                       for i,j in product(range(8),repeat=2)) % 2 == 0

    report = {'status':'PASS', 'source_data_sha256':EXPECTED,
              'independent_verifier_sha256':sha(Path(__file__)),
              'construction':'explicit tensor arrays; static row certificate replay',
              'low_six_inputs':19, 'rank_six_slot_spans':18,
              'ordered_independent_domain_pairs_checked':ordered_domain_pairs,
              'delta_equations':56, 'delta_row_combination_certificates':17,
              'epsilon_equations':len(rows), 'epsilon_row_combination_certificates':17,
              'epsilon_candidates':sorted(candidates), 'same_tensor_cells':512,
              'rank_two_input':31, 'rank_two_contraction':contraction,
              'all_repeated_input_evaluations_checked':256*8,
              'scope':'code19 selected high-rank4 branch only; intrinsic all orientations',
              'code20_excluded':False, 'new_global_rank_claim':False,
              'solver_calls':0, 'lean_composition_pending':True,
              'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
