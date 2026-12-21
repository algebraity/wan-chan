"""Independent, solver-free fixed-P circuit and 512-cell semantics audit.

This reads frozen input data and builds circuits in memory. It starts no solver,
writes no proof stream, and makes no rank or universal-coverage claim.
"""
import argparse
from collections import Counter
from functools import cache
import hashlib
import itertools
import json
from pathlib import Path

import centralizer13_fixed_p as fixed
import centralizer13_completion as generic

ROOT = Path(__file__).resolve().parents[2]
ZERO, ONE = frozenset(), frozenset({0})


def xor(*polys):
    out = set()
    for p in polys:
        out.symmetric_difference_update(p)
    return frozenset(out)


def mul(a, b):
    out = set()
    for x in a:
        for y in b:
            z = x | y
            if z in out:
                out.remove(z)
            else:
                out.add(z)
    return frozenset(out)


def bit(x):
    return ONE if x else ZERO


OriginalCNF = fixed.base.cc.CNF


class TracedCNF(OriginalCNF):
    def __init__(self):
        super().__init__()
        self.definitions = {}

    def AND(self, x, y):
        z = super().AND(x, y)
        self.definitions[z] = ('and', x, y)
        return z

    def XOR(self, x, y):
        z = super().XOR(x, y)
        self.definitions[z] = ('xor', x, y)
        return z

    def at_least(self, lits, k):
        before = self.n
        out = super().at_least(lits, k)
        v = before
        for i in range(1, len(lits) + 1):
            for j in range(1, min(i, k) + 1):
                v += 1
                self.definitions[v] = ('counter', tuple(lits[:i]), j)
        if k > len(lits):
            v += 1
            self.definitions[v] = ('constant', False)
        assert v == self.n
        return out


def semantic_map(factors, alpha, delta, gamma):
    order = [v for term in factors for row in term for v in row]
    order += [v for row in alpha for v in row] + delta[1:] + gamma[1:]
    assert len(order) == len(set(order)) == 300
    return {v: frozenset({1 << i}) for i, v in enumerate(order)}


def polynomials(enc, raw):
    @cache
    def value(lit):
        if isinstance(lit, bool):
            return bit(lit)
        if lit < 0:
            return xor(value(-lit), ONE)
        if lit in raw:
            return raw[lit]
        op, *args = enc.definitions[lit]
        if op == 'and':
            return mul(value(args[0]), value(args[1]))
        if op == 'xor':
            return xor(value(args[0]), value(args[1]))
        raise AssertionError(('non-algebraic variable in residual', lit, op))
    return value


def error(value, unit):
    assert len(unit) == 1
    return xor(value(unit[0]), ONE)


def clause_value(clause, model):
    return any(model[abs(lit)] == (lit > 0) for lit in clause)


def extend_control(enc, raw):
    """Evaluate exact gates/counters; satisfy each independent radical choice."""
    model = dict(raw)
    choices = set(range(1, enc.n + 1)) - set(raw) - set(enc.definitions)
    model.update({v: False for v in choices})

    def val(lit):
        return model[abs(lit)] == (lit > 0)

    for z, record in sorted(enc.definitions.items()):
        op, *args = record
        if op == 'and':
            model[z] = val(args[0]) and val(args[1])
        elif op == 'xor':
            model[z] = val(args[0]) != val(args[1])
        elif op == 'counter':
            model[z] = sum(val(lit) for lit in args[0]) >= args[1]
        else:
            assert op == 'constant'
            model[z] = args[0]
    allowed = {v: {False, True} for v in choices}
    for clause in enc.clauses:
        if any(abs(lit) not in choices and val(lit) for lit in clause):
            continue
        unknown = [lit for lit in clause if abs(lit) in choices]
        assert len(unknown) == 1, ('failed deterministic clause', clause)
        lit = unknown[0]
        allowed[abs(lit)].intersection_update({lit > 0})
    for v, choices_v in allowed.items():
        assert choices_v, ('inconsistent radical choice', v)
        model[v] = min(choices_v)
    assert len(model) == enc.n
    assert all(clause_value(c, model) for c in enc.clauses)
    return model, len(choices)


def gate_truth_tables():
    checked = 0
    for op in ('AND', 'XOR'):
        e = OriginalCNF()
        x, y = e.var(), e.var()
        z = getattr(e, op)(x, y)
        for a, b, c in itertools.product((False, True), repeat=3):
            m = {x: a, y: b, z: c}
            expected = c == ((a and b) if op == 'AND' else (a != b))
            assert all(clause_value(q, m) for q in e.clauses) == expected
            checked += 1
    return checked


def lifted(value, row):
    return [xor(*(value(row[q]) for q, b in enumerate(fixed.G.B) if b >> j & 1))
            for j in range(8)]


def frame_audit(frame_index, generic_build):
    enc, factors, alpha, delta, gamma, meta = fixed.build(frame_index)
    raw = semantic_map(factors, alpha, delta, gamma)
    value = polynomials(enc, raw)
    frame = json.loads(fixed.DATA.read_text())['representatives'][frame_index]
    ps, cs = frame['P'], frame['particular_opposite_x1']
    B = [lifted(value, t[1]) for t in factors]
    C = [lifted(value, t[2]) for t in factors]
    A = [[value(v) for v in row] for row in alpha]
    D, Y = [value(v) for v in delta], [value(v) for v in gamma]
    extra_units = [c for c in enc.clauses if len(c) == 1][-84:]
    residual = {}
    cells = [(vi, j, k) for vi in range(4) for j in range(1, 8) for k in range(j + 1, 8)]
    assert len(extra_units) == len(cells) == 84
    for unit, (vi, j, k) in zip(extra_units, cells):
        i = fixed.FREE[vi]
        k0 = sum((p >> i & 1) * (c >> j & 1) * (c >> k & 1)
                 for p, c in zip(ps, cs)) % 2
        expected = xor(*(mul(A[vi][t], mul(B[t][j], C[t][k])) for t in range(13)),
                       Y[j] if fixed.G.TAU[0][i][k] else ZERO,
                       D[j] if fixed.G.TAU[0][i][k] else ZERO,
                       Y[k] if fixed.G.TAU[0][i][j] else ZERO,
                       bit(fixed.G.TAU[i][j][k] ^ k0))
        assert error(value, unit) == expected
        residual[vi, j, k] = expected

    # Substitute P constants and C0+gamma into the separately compiled generic query.
    ge, gf, ga, gd, gp, gc, gm = generic_build
    gr = dict(raw)
    for row, p, crow, c in zip(gp, ps, gc, cs):
        for v, i in zip(row, fixed.FREE):
            gr[v] = bit(p >> i & 1)
        for j in range(1, 8):
            gr[crow[j]] = xor(bit(c >> j & 1), Y[j])
    # Gamma ids overlap the generic P range; all generic inputs are replaced above.
    gv = polynomials(ge, gr)
    generic_units = [c for c in ge.clauses if len(c) == 1][-116:]
    assert len(generic_units) == 116
    assert all(error(gv, unit) == ZERO for unit in generic_units[:32])
    assert all(error(gv, unit) == residual[cell]
               for unit, cell in zip(generic_units[32:], cells))

    # Check every decoded tensor equation symbolically against Q or compatibility
    # equations plus the 84 residual equations, in the Boolean polynomial ring.
    compat = {}
    compat_units = [c for c in enc.clauses if len(c) == 1][-196:-84]
    # add_compat orders all seven diagonals, then its twenty-one off-diagonals.
    compat_cells = [(vi, j, k) for vi in range(4) for j, k in fixed.base.MON]
    assert len(compat_units) == len(compat_cells) == 112
    for unit, (vi, j, k) in zip(compat_units, compat_cells):
        i = fixed.FREE[vi]
        q = [mul(B[t][j], C[t][j]) if j == k else
             xor(mul(B[t][j], C[t][k]), mul(B[t][k], C[t][j])) for t in range(13)]
        expected = xor(*(mul(A[vi][t], q[t]) for t in range(13)),
                       D[k] if fixed.G.TAU[0][i][j] else ZERO,
                       D[j] if j != k and fixed.G.TAU[0][i][k] else ZERO,
                       bit(fixed.G.TAU[0][i][j] if j == k else 0))
        assert error(value, unit) == expected
        compat[vi, j, k] = expected
    first = [[ZERO] * 8 for _ in range(13)]
    for t in range(13):
        for q, w in enumerate(fixed.G.W):
            assert w == 1 << (w.bit_length() - 1)
            first[t][w.bit_length() - 1] = value(factors[t][0][q])
        for vi, i in enumerate(fixed.FREE):
            first[t][i] = A[vi][t]
    added_c = [[xor(bit(c >> j & 1), Y[j]) for j in range(8)] for c in cs]
    added_b = [[xor(row[j], D[j]) for j in range(8)] for row in added_c]
    qerrors = {(q, p, r): xor(*(mul(value(factors[t][0][q]),
                                  mul(value(factors[t][1][p]), value(factors[t][2][r])))
                               for t in range(13)), bit(fixed.G.Q[q][p][r]))
               for q in range(4) for p in range(7) for r in range(7)}
    kinds = Counter()
    w_coordinates = {w.bit_length() - 1: q for q, w in enumerate(fixed.G.W)}
    for i, j, k in itertools.product(range(8), repeat=3):
        actual_error = xor(*(mul(first[t][i], mul(B[t][j], C[t][k])) for t in range(13)),
                           *(mul(added_b[t][j], added_c[t][k])
                             for t, p in enumerate(ps) if p >> i & 1),
                           bit(fixed.G.TAU[i][j][k]))
        if i in w_coordinates:
            expected = xor(*(qerrors[w_coordinates[i], p, r]
                             for p, b in enumerate(fixed.G.B) if b >> j & 1
                             for r, c in enumerate(fixed.G.B) if c >> k & 1))
            kind = 'restricted_Q'
        elif j == 0 or k == 0:
            expected, kind = ZERO, 'fixed_x_contraction'
        else:
            vi = fixed.FREE.index(i)
            if j == k:
                expected, kind = compat[vi, j, j], 'diagonal_compatibility'
            elif j < k:
                expected, kind = residual[vi, j, k], 'upper_residual'
            else:
                expected, kind = xor(residual[vi, k, j], compat[vi, k, j]), 'lower_from_symmetry'
        assert actual_error == expected, (frame_index, i, j, k, kind)
        kinds[kind] += 1

    ce, cf, ca, cd, cy, cm, target, control_raw = fixed.positive_control(frame_index)
    model, choices = extend_control(ce, control_raw)
    terms = fixed.decode(model, cf, ca, cd, cy, frame_index)
    assert fixed.verify(terms, target)
    return {'frame_index': frame_index, 'variables': enc.n, 'clauses': len(enc.clauses),
            'raw_semantic_bits': len(raw), 'residual_polynomials_checked': len(cells),
            'generic_substitution_equations_checked': len(generic_units),
            'decoded_coefficient_polynomials_checked': sum(kinds.values()),
            'coefficient_sources': dict(kinds), 'control_clauses_evaluated': len(ce.clauses),
            'control_raw_bits': len(control_raw), 'control_radical_choices': choices,
            'control_coefficients_checked': 512}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out')
    args = ap.parse_args()
    fixed.base.cc.CNF = TracedCNF
    try:
        generic_build = generic.build()
        frames = [frame_audit(i, generic_build) for i in range(30)]
    finally:
        fixed.base.cc.CNF = OriginalCNF
    paths = [Path(fixed.__file__), Path(generic.__file__), Path(fixed.base.__file__),
             ROOT / 'code/sat/check_centralizer.py', fixed.DATA, Path(__file__)]
    report = {'status': 'ALL30_SOLVER_FREE_EXACT_ENCODER_AUDITS_PASSED',
              'sha256': {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
              'gate_truth_table_assignments_checked': gate_truth_tables(),
              'frames': frames, 'solver_jobs_started': 0, 'proof_streams_written': 0,
              'universal_coverage_Lean_verified': False, 'new_rank_claim': None}
    text = json.dumps(report, indent=2) + '\n'
    if args.out:
        Path(args.out).write_text(text)
    print(json.dumps({'status': report['status'], 'frames': len(frames),
                      'coefficient_polynomials_checked': sum(f['decoded_coefficient_polynomials_checked'] for f in frames),
                      'control_clauses_evaluated': sum(f['control_clauses_evaluated'] for f in frames),
                      'solver_jobs_started': 0}))


if __name__ == '__main__':
    main()
