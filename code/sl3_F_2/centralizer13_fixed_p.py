"""Complete fixed-P flag completion queries; universal Lean coverage pending."""
import hashlib
import json
from pathlib import Path

import centralizer13_compatible as base

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT/'proofs/sl3_F_2/flag_near5_frames18/frames.json'
G = base.G
FREE = base.FREE


def lift(value):
    result = 0
    for q, vector in enumerate(G.B):
        if value >> q & 1:
            result ^= vector
    return result


def build(frame_index=0, target=None):
    target = G.TAU if target is None else target
    data = json.loads(DATA.read_text())
    assert data['free_coordinates'] == FREE
    frame = data['representatives'][frame_index]
    ps, cs = frame['P'], frame['particular_opposite_x1']
    assert len(ps) == len(cs) == 5 and all(c & 1 for c in cs)
    assert not any(sum(p >> i & 1 for p in ps) % 2 for i in range(8))
    assert all(sum((p >> i & 1)*(c >> j & 1) for p, c in zip(ps, cs)) % 2 == G.TAU[0][i][j]
               for i in range(8) for j in range(8))
    enc, factors, alpha, delta, meta = base.build()
    gamma = [False] + [enc.var() for _ in range(7)]

    def AND(a, b):
        if isinstance(a, bool):
            return b if a else False
        if isinstance(b, bool):
            return a if b else False
        if a == b:
            return a
        if a == -b:
            return False
        return enc.AND(a, b)

    def XOR(a, b):
        if isinstance(a, bool):
            return a != b if isinstance(b, bool) else -b if a else b
        if isinstance(b, bool):
            return -a if b else a
        if a == b:
            return False
        if a == -b:
            return True
        return enc.XOR(a, b)

    def xor_all(values):
        result = False
        for value in values:
            result = XOR(result, value)
        return result

    def lift_bits(bits):
        return [xor_all([bits[q] for q, vector in enumerate(G.B) if vector >> j & 1])
                for j in range(8)]

    bs = [lift_bits(term[1]) for term in factors]
    os = [lift_bits(term[2]) for term in factors]
    bc = {(j, k): [AND(bs[t][j], os[t][k]) for t in range(13)]
          for j in range(1, 8) for k in range(j+1, 8)}
    equations = 0
    for vi, i in enumerate(FREE):
        for j in range(1, 8):
            for k in range(j+1, 8):
                values = [AND(alpha[vi][t], bc[j, k][t]) for t in range(13)]
                if G.TAU[0][i][k]:
                    values.extend([gamma[j], delta[j]])
                if G.TAU[0][i][j]:
                    values.append(gamma[k])
                constant = sum((p >> i & 1)*(c >> j & 1)*(c >> k & 1)
                               for p, c in zip(ps, cs)) % 2
                rhs = bool(target[i][j][k] ^ constant)
                value = xor_all(values)
                if isinstance(value, bool):
                    if value != rhs:
                        enc.clauses.append([])
                else:
                    enc.clauses.append([value if rhs else -value])
                equations += 1
    assert equations == 84
    meta = dict(meta, frame_index=frame_index, fixed_P=ps,
                fixed_particular_opposite_x1=cs, gamma_ids=gamma[1:],
                completion_semantic_raw_bits=300, additional_common_shift_bits=7,
                symmetric_residual_equations=equations, variables=enc.n,
                clauses=len(enc.clauses), fixed_P_source_sha256=hashlib.sha256(DATA.read_bytes()).hexdigest(),
                scope='One of30 complete flag-near5 frames; coverage and encoder semantics await Lean')
    return enc, factors, alpha, delta, gamma, meta


def decode(model, factors, alpha, delta, gamma, frame_index=0):
    terms, first_extensions, difference = base.decode(model, factors, alpha, delta)
    common = sum(int(model[v]) << j for j, v in enumerate(gamma) if j)
    out = []
    for t, (a, b, c) in enumerate(terms):
        full_a = sum((a >> q & 1)*vector for q, vector in enumerate(G.W))
        full_a += sum(first_extensions[q][t] << i for q, i in enumerate(FREE))
        out.append((full_a, lift(b), lift(c)))
    frame = json.loads(DATA.read_text())['representatives'][frame_index]
    out.extend((p, c ^ common ^ difference, c ^ common)
               for p, c in zip(frame['P'], frame['particular_opposite_x1']))
    return out


def verify(terms, target=None):
    target = G.TAU if target is None else target
    return len(terms) == 18 and all(target[i][j][k] ==
        sum((a >> i & 1)*(b >> j & 1)*(c >> k & 1) for a, b, c in terms) % 2
        for i in range(8) for j in range(8) for k in range(8))


def positive_control(frame_index=0):
    candidate = json.loads((ROOT/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json').read_text())
    terms, extensions, difference = candidate['terms'], candidate['first_extensions'], candidate['common_difference']
    assert base.verify(terms, extensions, difference)
    frame = json.loads(DATA.read_text())['representatives'][frame_index]
    common = 246
    full = [(sum((a >> q & 1)*vector for q, vector in enumerate(G.W)) +
             sum(extensions[q][t] << i for q, i in enumerate(FREE)), lift(b), lift(c))
            for t, (a, b, c) in enumerate(terms)]
    full.extend((p, c ^ common ^ difference, c ^ common)
                for p, c in zip(frame['P'], frame['particular_opposite_x1']))
    target = [[[sum((a >> i & 1)*(b >> j & 1)*(c >> k & 1) for a, b, c in full) % 2
                for k in range(8)] for j in range(8)] for i in range(8)]
    assert all(target[0][i][j] == G.TAU[0][i][j] for i in range(8) for j in range(8))
    assert all(target[i][j][j] == 0 and target[i][j][k] == target[i][k][j]
               for i in range(8) for j in range(8) for k in range(8))
    enc, factors, alpha, delta, gamma, meta = build(frame_index, target)
    raw = {}
    for t, term in enumerate(terms):
        for variables, value in zip(factors[t], term):
            for j, v in enumerate(variables):
                raw[v] = bool(value >> j & 1)
    for vi, row in enumerate(alpha):
        for t, v in enumerate(row):
            raw[v] = bool(extensions[vi][t])
    for j in range(1, 8):
        raw[delta[j]] = bool(difference >> j & 1)
        raw[gamma[j]] = bool(common >> j & 1)
    assert len(raw) == 300 and decode(raw, factors, alpha, delta, gamma, frame_index) == full
    assert verify(full, target)
    enc.clauses.extend([[v if bit else -v] for v, bit in raw.items()])
    return enc, factors, alpha, delta, gamma, meta, target, raw
