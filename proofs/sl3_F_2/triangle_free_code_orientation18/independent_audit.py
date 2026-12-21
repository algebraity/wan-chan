"""Independent symbolic clauses and concrete models of the frozen query.

The source builder is reused; gate events and model values are independently
recorded and evaluated. Neither its intended_model nor verify is called.
"""
from pathlib import Path
from collections import Counter
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SOURCE_SHA = '61e0856e46a5cb27a0b983ccb454ebbb87ffb930b4bab3d1825c6cf534e0ac3a'
INPUT_SHA = 'f88eb6feffb4b0da4da905204dcf55dd479600afab18c4466f53a53bdcda8870'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def apply(cols, x):
    out = 0
    for i, v in enumerate(cols):
        if x >> i & 1:
            out ^= v
    return out


def dot(a, b):
    return (a & b).bit_count() % 2


def inverse(cols):
    lookup = {apply(cols, x): x for x in range(256)}
    assert len(lookup) == 256
    return [lookup[1 << i] for i in range(8)]


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    obj = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(obj)
    return obj


def main():
    start = time.monotonic()
    inp = json.loads((HERE/'input.json').read_text())
    assert sha(HERE/'input.json') == INPUT_SHA
    source = ROOT/inp['source_path']
    assert sha(source) == SOURCE_SHA == inp['source_sha256']
    for p, digest in inp['dependency_sha256'].items():
        assert sha(ROOT/p) == digest, p
    Q = load('ReviewedOrientation', source)
    original = Q.CNF

    class Trace(Q.cc.CNF):
        def __init__(self):
            super().__init__()
            self.defs = {}
            self.events = []
            self.covered = set()

        def record(self, op, z, args, before):
            self.defs[z] = (op, args)
            self.events.append((op, z, args))
            self.covered.update(range(before, len(self.clauses)))

        def AND(self, x, y):
            before = len(self.clauses)
            z = super().AND(x, y)
            self.record('AND', z, (x, y), before)
            return z

        def XOR(self, x, y):
            before = len(self.clauses)
            z = super().XOR(x, y)
            self.record('XOR', z, (x, y), before)
            return z

        def flag(self, bits, values):
            before = len(self.clauses)
            z = self.var()
            values = tuple(sorted(values))
            for y in values:
                self.clauses.append([-v if y >> i & 1 else v
                                     for i, v in enumerate(bits)] + [z])
            self.record('MEM', z, (tuple(bits), values), before)
            return z

        def at_least(self, lits, k):
            before = len(self.clauses)
            v = self.n
            result = super().at_least(lits, k)
            for i in range(1, len(lits)+1):
                for j in range(1, min(i, k)+1):
                    v += 1
                    self.defs[v] = ('AT', (tuple(lits[:i]), j))
                    self.events.append(('AT', v, (tuple(lits[:i]), j)))
            assert v == self.n and result == v
            self.covered.update(range(before, len(self.clauses)))
            return result

    Q.CNF = Trace
    checks = Counter()
    controls = {r['case_index']: r for r in
                json.loads((HERE/'controls.json').read_text())['anchored_controls']}
    P = json.loads((ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json').read_text())['pencils']
    assert len(P) == 10795 and max(p['rank'] for p in P) == 10
    try:
        for rec in inp['cases']:
            case, stage = rec['case_index'], rec['stage']
            e, M, N, meta = Q.build(case, stage)
            for key in ('variables', 'clauses', 'cnf_sha256'):
                assert meta[key] == rec[key], (case, stage, key)
            assert M == [[1+8*i+j for j in range(8)] for i in range(8)]
            assert N == [[65+8*i+j for j in range(8)] for i in range(8)]
            code = Q.CODES[rec['code_index']]['factor_columns']
            weights = {y: sum(dot(q, y) for q in code) for y in range(256)}
            assert min(weights[y] for y in range(1, 256)) == 6
            assert 9 not in weights.values()
            low6 = {y for y, w in weights.items() if w == 6}
            low7 = {y for y, w in weights.items() if w == 7}
            assert all(a ^ b not in low6 for a in low6 for b in low6 if a != b)

            # GF2 multilinear polynomials in128 M/N raw variables.
            cache = {v: frozenset({1 << (v-1)}) for v in range(1, 129)}
            def poly(v):
                if v < 0:
                    return poly(-v) ^ frozenset({0})
                if v not in cache:
                    op, args = e.defs[v]
                    assert op in ('XOR', 'AND')
                    a, b = map(poly, args)
                    if op == 'XOR':
                        cache[v] = a ^ b
                    else:
                        out = set()
                        for x in a:
                            for y in b:
                                z = x | y
                                if z in out: out.remove(z)
                                else: out.add(z)
                        cache[v] = frozenset(out)
                return cache[v]

            ungated = [c for i, c in enumerate(e.clauses) if i not in e.covered]
            assert len(ungated) >= 80
            for j, unit in enumerate(ungated[:64]):
                i, k = divmod(j, 8)
                expected = {((1 << (M[i][h]-1)) | (1 << (N[h][k]-1)))
                            for h in range(8)}
                assert len(unit) == 1
                # Literal's polynomial must equal1 when the inverse entry
                # is prescribed (diagonal positive, off-diagonal negative).
                assert poly(abs(unit[0])) == expected
                assert (unit[0] > 0) == (i == k)
                checks['symbolic_inverse_cells'] += 1

            forbidden = []
            pos = 64
            while pos < len(ungated) and len(ungated[pos]) == 8:
                clause = ungated[pos]
                y = 0
                physical = 0
                for i, v in enumerate(clause):
                    p = poly(abs(v))
                    assert all(m.bit_count() == 1 for m in p)
                    support = {m.bit_length() for m in p}
                    assert all(65+8*i <= z < 73+8*i for z in support)
                    current = sum(1 << (z-(65+8*i)) for z in support)
                    if i == 0: y = current
                    else: assert current == y
                    if v < 0: physical |= 1 << i
                forbidden.append((y, physical))
                pos += 1
            bad6 = set(meta['stage0_low6_excluded_physical_inputs'])
            bad7 = set(meta['stage0_low7_excluded_physical_inputs'])
            expect = [(y, x) for y in low6 for x in bad6]
            expect += [(y, x) for y in low7 for x in bad7]
            assert Counter(forbidden) == Counter(expect)
            checks['symbolic_forbidden_placements'] += len(forbidden)
            anchors = ungated[pos:pos+16]
            assert anchors == [[v] for v in meta['anchor_units']]
            for a, (A, y, value) in enumerate(((M, rec['anchor_physical_input'], rec['anchor_code_input']),
                                             (N, rec['anchor_code_input'], rec['anchor_physical_input']))):
                for i in range(8):
                    v = anchors[8*a+i][0]
                    assert poly(abs(v)) == {1 << (A[i][j]-1) for j in range(8) if y >> j & 1}
                    assert (v > 0) == bool(value >> i & 1)
                    checks['symbolic_anchor_bits'] += 1
            pos += 16

            if stage >= 1:
                flags = {}
                for op, z, args in e.events:
                    if op != 'MEM': continue
                    bits, values = args
                    assert set(values) == {y for y, w in weights.items() if w == 8}
                    x = None
                    for candidate in Q.SPECIAL['directions']:
                        if all(poly(v) == {1 << (M[i][j]-1) for j in range(8)
                                           if candidate >> j & 1}
                               for i, v in enumerate(bits)):
                            x = candidate
                            break
                    assert x is not None and x not in flags
                    flags[x] = z
                assert set(flags) == set(Q.SPECIAL['directions'])
                assert ungated[pos:pos+8] == [[-flags[x] for x in p] for p in Q.SPECIAL['planes']]
                checks['own_plane13_clauses'] += 8
                checks['exact_weight8_forward_flags'] += len(flags)
                pos += 8
            if stage >= 2:
                for rad, count in zip(Q.RAD, meta['stage2_radical_counts']):
                    assert rad['x'] == count['x']
                    for q, literal in zip(code, count['live_literals']):
                        leaves = []
                        def or_leaves(v):
                            if v < 0 and e.defs.get(-v, (None,))[0] == 'AND':
                                a, b = e.defs[-v][1]
                                or_leaves(-a)
                                or_leaves(-b)
                            else: leaves.append(v)
                        or_leaves(literal)
                        assert len(leaves) == 4
                        for v, w in zip(leaves, rad['radical_basis']):
                            expected = {1 << (M[i][j]-1) for i in range(8) for j in range(8)
                                        if q >> i & 1 and w >> j & 1}
                            assert poly(v) == expected
                            checks['symbolic_radical_evaluations'] += 1
                    t = count['threshold14']
                    assert e.defs[t] == ('AT', (tuple(count['live_literals']), 14))
                    assert ungated[pos] == [t]
                    pos += 1
                    checks['selected_live14_thresholds'] += 1
            assert pos == len(ungated)
            checks['actual_cnf_hashes'] += 1

            if case not in controls: continue
            I = controls[case]['M_column_images']
            J = inverse(I)
            assert inverse(J) == I
            assert apply(I, rec['anchor_physical_input']) == rec['anchor_code_input']
            actual_columns = [sum(dot(q, I[i]) << i for i in range(8)) for q in code]
            wt = {x: sum(dot(a, x) for a in actual_columns) for x in range(256)}
            assert all(wt[r['x']] >= 7 for r in Q.RAD)
            assert all(wt[x] >= 8 for x in Q.SPECIAL['directions'])
            assert all(sum(wt[x] for x in p['points']) >= 2*p['rank'] for p in P)
            assert all(sum(wt[x] for x in p) >= 28 for p in Q.SPECIAL['planes'])
            assert all(sum(any(dot(a, w) for w in r['radical_basis']) for a in actual_columns) >= 14
                       for r in Q.RAD)
            model = {A[j][i]: bool(B[i] >> j & 1)
                     for A, B in ((M, I), (N, J)) for j in range(8) for i in range(8)}
            def lit(v):
                return model[abs(v)] == (v > 0)
            for op, z, args in e.events:
                if op == 'AND': value = lit(args[0]) and lit(args[1])
                elif op == 'XOR': value = lit(args[0]) != lit(args[1])
                elif op == 'MEM': value = sum(int(lit(v)) << i for i, v in enumerate(args[0])) in args[1]
                elif op == 'AT': value = sum(lit(v) for v in args[0]) >= args[1]
                else: raise AssertionError(op)
                model[z] = value
            assert set(model) == set(range(1, e.n+1))
            assert all(any(lit(v) for v in c) for c in e.clauses)
            raw = [v if model[v] else -v for row in M+N for v in row]
            e.clauses.extend([[v] for v in raw])
            control = next(r for r in inp['positive_controls'] if r['case_index'] == case and r['stage'] == stage)
            assert Q.cnf_sha(e) == control['cnf_sha256']
            assert len(e.clauses) == control['clauses'] and e.n == control['variables']
            assert all(any(lit(v) for v in c) for c in e.clauses)
            checks['genuine_geometry_controls'] += 1
            checks['control_clause_checks'] += len(e.clauses)
            checks['control_pencil_checks'] += len(P)
            checks['control_radical_live_checks'] += 49
    finally:
        Q.CNF = original
    report = {'status': 'PASS', 'source_sha256': SOURCE_SHA, 'input_sha256': INPUT_SHA,
              'independent_verifier_sha256': sha(Path(__file__)), 'checks': dict(checks),
              'stage1_scope': 'own plane13 only; own8,8,10 allowed',
              'stage2_scope': 'pending conditional selected49 radical-live14',
              'tensor_decomposition_controls': 0, 'solver_calls': 0,
              'new_global_rank_claim': False, 'seconds': round(time.monotonic()-start, 6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
