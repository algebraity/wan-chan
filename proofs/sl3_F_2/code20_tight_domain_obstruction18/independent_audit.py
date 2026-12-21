"""Read-only independent domain, polarization and196-case replay.

Only Agent4's independently written array-arithmetic helpers are imported.
Regular-column independence is checked on every65536 coefficient mask.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPECTED = 'd248da0c61574fea6af9a4ffc2e8f4992807b88821edceb789d733d3c553651b'
CORE = ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/independent_audit.py'
spec = importlib.util.spec_from_file_location('IndependentCore19', CORE)
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def main():
    start = time.monotonic()
    assert C.sha(HERE/'data.json') == EXPECTED
    d = json.loads((HERE/'data.json').read_text())
    path = ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
    assert C.sha(path) == d['code_source_sha256']
    assert C.sha(ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/verify.py') == d['core_source_sha256']
    code = json.loads(path.read_text())['canonical_codes'][1]
    q = code['factor_columns']
    assert q == d['code_columns'] and code['generator_rows'] == d['code_generator_rows']
    assert C.rank(q) == 8
    assert [sum((v >> i & 1) << t for t,v in enumerate(q)) for i in range(8)] == code['generator_rows']
    low = [y for y in range(1,256) if sum(C.dot(v,y) for v in q) == 6]
    assert low == d['weight6_inputs'] and len(low) == 20
    p = 0
    for v in q: p ^= v
    assert p == d['parity_covector'] == 120
    W = {y for y in range(256) if not C.dot(p,y)}
    wb = d['parity_kernel_basis']
    assert C.rank(wb) == 7 and C.span(wb) == W
    assert set(low) <= W
    domains = []
    regular = []
    V = {}
    exceptional = []
    for t, rec in enumerate(d['slot_domains']):
        assert rec['slot'] == t and rec['q'] == q[t]
        active = [y for y in low if C.dot(q[t],y)]
        assert active and active == rec['active6_inputs']
        H = C.span(active)
        assert C.span(rec['support_span_basis']) == H
        D = {b for b in range(256) if all(not C.dot(b,y) for y in active)}
        assert D == set(rec['domain_elements']) and p in D
        domains.append(D)
        if len(D) == 4:
            assert len(H) == 64
            regular.append(t)
            V[t] = min(D-{0,p})
        else:
            assert len(D) == len(H) == 16
            exceptional.append(t)
    assert regular == d['regular_slot_order'] and len(regular) == 16
    assert exceptional == d['exceptional_slots'] == [2,5]
    E = C.span([12,20,96,160])
    assert domains[2] == domains[5] == E
    assert q[2] == 121 and q[5] == 1 and q[2] ^ q[5] == p
    # Full first-input duals isolate exceptional coefficients even though
    # q2 and q5 agree when restricted to W. This distinction is essential.
    assert (C.dot(q[2],8), C.dot(q[5],8)) == (1,0)
    assert (C.dot(q[2],9), C.dot(q[5],9)) == (0,1)
    choices = sorted(v for v in E-{0,p} if v < (v ^ p))
    assert choices == d['exceptional_pair_plane_representatives'] == [12,20,24,160,172,180,184]
    polar_counts = Counter()
    for b,c in product(sorted(E-{0}), repeat=2):
        if b == c: continue
        rb = sum(C.dot(b,w) << i for i,w in enumerate(wb))
        rc = sum(C.dot(c,w) << i for i,w in enumerate(wb))
        zero_wedge = all(C.dot(b,z)*C.dot(c,w) == C.dot(b,w)*C.dot(c,z)
                         for z,w in product(wb,repeat=2))
        dependent = rb == 0 or rc == 0 or rb == rc
        parity_in_pair = p in {b,c,b^c}
        assert zero_wedge == dependent == parity_in_pair
        polar_counts['zero_wedge' if zero_wedge else 'nonzero_wedge'] += 1
        if zero_wedge:
            plane = {0,b,c,b^c}
            assert sum(plane == {0,p,v,p^v} for v in choices) == 1
    assert polar_counts == Counter({'zero_wedge':42,'nonzero_wedge':168})

    def pair(t,v):
        return sum(C.dot(q[t],1 << i)*C.dot(v,w) << (7*i+j)
                   for i in range(8) for j,w in enumerate(wb))
    columns = [pair(t,V[t]) for t in regular]
    assert columns == d['regular_diagonal_matrix_columns']
    # Complete direct independence proof, not an elimination certificate.
    sums = [0]
    for g in columns:
        sums.extend(x ^ g for x in list(sums))
    assert len(sums) == len(set(sums)) == 65536
    cases = d['diagonal_cases']
    keys = {(r['v2'],r['v5'],r['delta2'],r['delta5']) for r in cases}
    assert len(cases) == len(keys) == 196
    assert keys == set(product(choices,choices,range(2),range(2)))
    counts = Counter()
    nonzero = []
    for rec in cases:
        a,b,d2,d5 = rec['v2'],rec['v5'],rec['delta2'],rec['delta5']
        target = (pair(2,a) if d2 else 0) ^ (pair(5,b) if d5 else 0)
        assert target == rec['target_matrix_bits']
        if rec['status'] == 'INCONSISTENT':
            h = rec['separating_functional']
            assert 0 <= h < (1 << 56)
            assert all(not C.dot(h,g) for g in columns) and C.dot(h,target)
        else:
            mask = rec['regular_coefficient_mask']
            assert 0 <= mask < (1 << 16) and sums[mask] == target
            delta = sum((mask >> j & 1) << t for j,t in enumerate(regular))
            delta |= (d2 << 2) | (d5 << 5)
            assert delta == rec['delta_mask']
            assert rec['status'] == ('ALL_ZERO' if delta == 0 else 'NONZERO')
            if delta: nonzero.append(rec)
        counts[rec['status']] += 1
    assert counts == Counter({'ALL_ZERO':49,'INCONSISTENT':146,'NONZERO':1})
    assert len(nonzero) == 1
    winner = nonzero[0]
    assert winner['v2'] == winner['v5'] == 172
    assert winner['delta_mask'] == (1 << 18)-1
    V[2] = V[5] = 172

    base = [0]*512
    switches = []
    for t, qt in enumerate(q):
        v = V[t]
        base = C.xor_arrays(base,C.outer(qt,v,v^p))
        switches.append(C.xor_arrays(C.outer(qt,p,v),C.outer(qt,v,p)))
    rhs, labels = C.equations(base)
    bits = [C.equations(g)[0] for g in switches]
    rows = [sum(bits[t][j] << t for t in range(18)) for j in range(len(rhs))]
    assert labels == d['epsilon_constraint_labels']
    assert rows == d['epsilon_source_rows'] and rhs == d['epsilon_source_rhs']
    candidates = C.replay_certificates(rows,rhs,d['epsilon_rref_certificates'])
    assert sorted(candidates) == d['epsilon_assignments'] == [82262,179881]
    tensors = []
    for mask in candidates:
        assert all(C.dot(row,mask) == value for row,value in zip(rows,rhs))
        S = C.xor_arrays(base,*[switches[t] for t in range(18) if mask >> t & 1])
        direct = [0]*512
        for t in range(18):
            b = V[t] ^ (p if mask >> t & 1 else 0)
            direct = C.xor_arrays(direct,C.outer(q[t],b,b^p))
        assert S == direct and not any(C.equations(S)[0])
        tensors.append(S)
    assert tensors[0] == tensors[1]
    S = tensors[0]
    encoded = [sum(S[64*i+8*j+k] << (8*j+k) for j,k in product(range(8),repeat=2))
               for i in range(8)]
    assert encoded == d['unique_alternating_tensor_rows']
    x = d['rank2_contraction_input']
    assert x == 31
    contraction = [sum((sum(S[64*i+8*j+k]*(x >> i & 1) for i in range(8)) % 2) << k
                       for k in range(8)) for j in range(8)]
    assert contraction == d['rank2_contraction_rows'] == [0,0,0,0,0,192,160,96]
    assert len(d['rank2_contraction_row_basis']) == C.rank(contraction) == 2
    assert set(contraction) <= C.span(d['rank2_contraction_row_basis'])
    other = json.loads((ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/data.json').read_text())
    assert encoded == other['unique_alternating_tensor_rows']
    report = {'status':'PASS', 'source_data_sha256':EXPECTED,
              'independent_verifier_sha256':C.sha(Path(__file__)),
              'independent_array_core_sha256':C.sha(CORE),
              'low_six_inputs':20, 'regular_domains_dimension2':16,
              'exceptional_domains_dimension4':2,
              'exceptional_ordered_independent_pairs':210,
              'parity_pair_planes':7, 'zero_wedge_pairs':42, 'nonzero_wedge_pairs':168,
              'full_first_input_isolators':[8,9],
              'regular_column_coefficient_masks_checked':65536,
              'diagonal_cases':196, 'diagonal_case_status_counts':dict(counts),
              'epsilon_row_certificates':17, 'epsilon_candidates':sorted(candidates),
              'same_tensor_cells':512, 'same_tensor_as_code19':True,
              'rank_two_input':31, 'rank_two_contraction':contraction,
              'scope':'selected high-rank4 code20, all orientations',
              'new_necessary_constraint':'each family has some rank4 input of weight<=6',
              'global_rank18_excluded':False, 'lean_composition_pending':True,
              'solver_calls':0, 'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
