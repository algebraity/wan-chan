"""Independent actual geometry and solver-free U3 query audit."""
import argparse
from collections import Counter
from functools import cache
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location('extension_actual_core', HERE.parent / 'cross_mode_directions18/independent_audit.py')
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
R = frozenset({0, 27, 230, 253})
REPS = [1, 5, 6, 38]
ZERO, ONE = frozenset(), frozenset({0})


def xor(values):
    out = 0
    for v in values:
        out ^= v
    return out


def span(values):
    out = {0}
    for v in values:
        out |= {x ^ v for x in out}
    return frozenset(out)


def action(images, v):
    return xor(g for i, g in enumerate(images) if v >> i & 1)


def transpose(matrix):
    return sum(((matrix >> (3 * j + i)) & 1) << (3 * i + j) for i in range(3) for j in range(3))


def actual_automorphisms():
    gl = [g for g in range(512) if C.determinant(g)]
    assert len(gl) == 168
    coordinate = {C.physical(v): v for v in range(256)}
    maps = set()
    for g in gl:
        gi = next(h for h in gl if C.multiply(g, h) == 273)
        assert C.multiply(gi, g) == 273
        conjugated = [C.multiply(C.multiply(g, b), gi) for b in C.BASIS]
        maps.add(tuple(coordinate[b] for b in conjugated))
        maps.add(tuple(coordinate[transpose(b)] for b in conjugated))
    assert len(maps) == 336
    return sorted(maps)


def geometry():
    maps = actual_automorphisms()
    tensor_checks = 0
    for g in maps:
        assert len(span(g)) == 256
        physical = [C.physical(v) for v in g]
        for i, j in product(range(8), repeat=2):
            bracket = C.multiply(physical[i], physical[j]) ^ C.multiply(physical[j], physical[i])
            for k in range(8):
                assert C.trace(C.multiply(bracket, physical[k])) == C.TAU[i][j][k]
                tensor_checks += 1
    stabilizer = [g for g in maps if {action(g, v) for v in R} == R]
    assert len(stabilizer) == 42
    extensions = {span([27, 230, v]) for v in range(1, 256) if v not in R}
    assert len(extensions) == 63 and all(len(U) == 8 and R <= U for U in extensions)
    orbits = [{frozenset(action(g, v) for v in span([27, 230, rep])) for g in stabilizer} for rep in REPS]
    assert [len(o) for o in orbits] == [21, 14, 21, 7]
    assert set.union(*(set(o) for o in orbits)) == extensions
    assert all(not (a & b) for i, a in enumerate(orbits) for b in orbits[i + 1:])
    witnesses = []
    for U in sorted(extensions, key=lambda u: tuple(sorted(u))):
        ri = next(i for i, orbit in enumerate(orbits) if U in orbit)
        rep = span([27, 230, REPS[ri]])
        g = next(g for g in stabilizer if frozenset(action(g, v) for v in U) == rep)
        color_images = [action(g, 27), action(g, 230), action(g, 253)]
        assert set(color_images) == R - {0}
        witnesses.append({'U_nonzero': sorted(U - {0}), 'representative_index': ri,
                          'actual_automorphism_images': list(g),
                          'R_point_permutation': [sorted(R - {0}).index(v) for v in color_images]})
    points = {v for v in range(1, 256) if C.determinant(C.physical(v)) == 1 and C.characteristic_middle(C.physical(v)) == 1}
    assert len(points) == 24
    planes = {frozenset(v for v in range(256) if all(C.dot(row, v) == 0 for row in C.ROWS[x])) for x in points}
    assert len(planes) == 8
    assert all(len(P) == 4 and P - {0} <= points for P in planes)
    assert {frozenset(action(g, v) for v in R) for g in maps} == planes
    return maps, stabilizer, witnesses, {'actual_automorphisms': len(maps),
           'actual_tensor_coefficients_checked': tensor_checks, 'plane_stabilizer': len(stabilizer),
           'extension_count': len(extensions), 'extension_orbit_sizes': [len(o) for o in orbits],
           'extension_representatives': REPS, 'actual_regular_plane_orbit': len(planes)}


def frozen_coverage(maps, stabilizer, witnesses, data):
    lean = (ROOT / 'lean/Sl3RankComp/AutData.lean').read_text()
    literal = next(line.split(':=', 1)[1].strip() for line in lean.splitlines()
                   if line.startswith('def autImgs '))
    assert json.loads(literal) == [list(g) for g in maps]
    assert data['canonical_plane'] == [27, 230, 253]
    assert data['representative_extra_vectors'] == REPS
    assert data['extension_orbit_sizes'] == [21, 14, 21, 7]
    assert data['stabilizer_aut_indices'] == [i for i, g in enumerate(maps) if g in stabilizer]
    expected = {tuple(w['U_nonzero']) for w in witnesses}
    table = data['extension_table']
    assert len(table) == 63 and {tuple(w['extension']) for w in table} == expected
    coords = {0: 0, 27: 1, 230: 2, 253: 3}
    profiles = {tuple(c) for c in data['profile_cases']}
    assert profiles == {(a, b, c) for a, b, c in product(range(14), repeat=3)
                        if a + b + c == 13 and min(a + b, a + c, b + c) >= 8}
    color_actions = set()
    for g in stabilizer:
        a, b = coords[action(g, 27)], coords[action(g, 230)]
        permutation = tuple((((u & a).bit_count() % 2) + 2 * ((u & b).bit_count() % 2)) - 1
                            for u in range(1, 4))
        color_actions.add(permutation)
        for profile in profiles:
            moved = [0] * 3
            for old, new in enumerate(permutation):
                moved[new] = profile[old]
            assert tuple(moved) in profiles
    assert color_actions == {(0, 1, 2), (1, 2, 0), (2, 0, 1)}
    affine_examples = 0
    for w in table:
        ri = w['representative_index']
        assert w['representative_v'] == REPS[ri]
        g, gi = maps[w['aut_index']], maps[w['inverse_aut_index']]
        assert list(g) == w['images'] and g in stabilizer
        assert all(action(gi, action(g, 1 << j)) == 1 << j and
                   action(g, action(gi, 1 << j)) == 1 << j for j in range(8))
        rep = span([27, 230, REPS[ri]])
        U = frozenset([0] + w['extension'])
        assert frozenset(action(g, v) for v in rep) == U
        vimage = action(g, REPS[ri])
        assert vimage == w['representative_v_image'] and vimage in U - R
        first_outside = min(U - R)
        assert vimage ^ first_outside in R
        affine_examples += vimage != first_outside
        a, b = coords[action(g, 27)], coords[action(g, 230)]
        permutation = [(((u & a).bit_count() % 2) + 2 * ((u & b).bit_count() % 2)) - 1
                       for u in range(1, 4)]
        assert permutation == w['R_color_permutation'] and sorted(permutation) == [0, 1, 2]
    assert len(data['plane_transports']) == 8
    actual_planes = {frozenset(action(g, v) for v in R) for g in maps}
    assert {frozenset([0] + w['plane']) for w in data['plane_transports']} == actual_planes
    for w in data['plane_transports']:
        g, gi = maps[w['aut_index']], maps[w['inverse_aut_index']]
        assert list(g) == w['images']
        assert {action(g, v) for v in R} == set([0] + w['plane'])
        assert all(action(gi, action(g, 1 << j)) == 1 << j and
                   action(g, action(gi, 1 << j)) == 1 << j for j in range(8))
    for path, digest in data['dependencies_sha256'].items():
        assert hashlib.sha256((ROOT / path).read_bytes()).hexdigest() == digest, path
    return {'frozen_extension_witnesses_checked': len(table),
            'frozen_plane_transports_checked': len(data['plane_transports']),
            'formal_aut_table_entries_matched': len(maps),
            'actual_R_color_actions': [list(p) for p in sorted(color_actions)],
            'nontrivial_affine_extra_vector_transports': affine_examples,
            'dependency_sha256_entries_checked': len(data['dependencies_sha256'])}


def pxor(*polys):
    out = set()
    for p in polys:
        out.symmetric_difference_update(p)
    return frozenset(out)


def pmul(a, b):
    out = set()
    for x in a:
        for y in b:
            v = x | y
            if v in out:
                out.remove(v)
            else:
                out.add(v)
    return frozenset(out)


def bit(v):
    return ONE if v else ZERO


def traced_class(original):
    class Traced(original):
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
            n = self.n
            z = super().at_least(lits, k)
            for i in range(1, len(lits) + 1):
                for j in range(1, min(i, k) + 1):
                    n += 1
                    self.definitions[n] = ('counter', tuple(lits[:i]), j)
            if k > len(lits):
                n += 1
                self.definitions[n] = ('constant', False)
            assert n == self.n
            return z
    return Traced


def polynomials(enc, raw):
    @cache
    def p(lit):
        if isinstance(lit, bool):
            return bit(lit)
        if lit < 0:
            return pxor(p(-lit), ONE)
        if lit in raw:
            return raw[lit]
        op, x, y = enc.definitions[lit]
        assert op in ('and', 'xor')
        return pmul(p(x), p(y)) if op == 'and' else pxor(p(x), p(y))
    return p


def evaluate_control(enc, raw):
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
            model[z] = sum(val(v) for v in args[0]) >= args[1]
        else:
            assert op == 'constant'
            model[z] = args[0]
    groups = [c for c in enc.clauses if c and all(v > 0 and v in choices for v in c)]
    assert set().union(*(set(g) for g in groups)) == choices
    assert sum(map(len, groups)) == len(choices)
    for group in groups:
        relevant = [c for c in enc.clauses if any(abs(v) in group for v in c)]
        found = False
        for chosen in group:
            for v in group:
                model[v] = v == chosen
            if all(any(val(v) for v in c) for c in relevant):
                found = True
                break
        assert found, ('orientation choice failed', group)
    assert len(model) == enc.n and all(any(val(v) for v in c) for c in enc.clauses)
    return model, len(choices), len(groups)


def dimacs_digest(enc):
    h = hashlib.sha256(f'p cnf {enc.n} {len(enc.clauses)}\n'.encode())
    for clause in enc.clauses:
        h.update((' '.join(map(str, clause)) + ' 0\n').encode())
    return h.hexdigest()


def query_audit(path, frozen):
    spec = importlib.util.spec_from_file_location('audited_extension_query', path)
    query = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(query)
    assert hashlib.sha256(path.read_bytes()).hexdigest() == frozen['encoder_sha256']
    assert [list(c) for c in query.CASES] == frozen['profile_cases']
    cases = {(c['extension_index'], tuple(c['counts'])): c for c in frozen['cases']}
    assert len(cases) == len(frozen['cases']) == 24
    original = query.Q.CNF
    query.Q.CNF = traced_class(original)
    reports = []
    try:
        for ei in range(4):
            for counts in query.CASES:
                enc, factors, colors, T, alpha, meta = query.build(ei, counts)
                assert meta['normalized'] is False
                assert len(factors) == 18 and sum(counts) == len(alpha) == 13
                ids = [v for t in factors for row in t for v in row] + alpha
                assert len(ids) == len(set(ids)) == meta['total_raw_factor_bits'] == 301
                raw = {v: frozenset({1 << i}) for i, v in enumerate(ids)}
                p = polynomials(enc, raw)
                basis = meta['physical_basis']
                assert basis[:2] == [27, 230] and len(span(basis)) == 256
                physical = [C.physical(v) for v in basis]
                for a, direction in enumerate([27, 230, REPS[ei]]):
                    vphysical = C.physical(direction)
                    for j in range(8):
                        bracket = C.multiply(vphysical, physical[j]) ^ C.multiply(physical[j], vphysical)
                        for k in range(8):
                            assert T[a][j][k] == C.trace(C.multiply(bracket, physical[k]))
                units = [c for c in enc.clauses if len(c) == 1][-64:]
                assert len(units) == 64
                pencil_units = [c for c in enc.clauses if len(c) == 1][:128]
                assert len(pencil_units) == 128
                for unit, (a, j, k) in zip(pencil_units, product(range(2), range(8), range(8))):
                    expected = pxor(*(pmul(raw[factors[t][0][j]], raw[factors[t][1][k]])
                                      for t in range(18) if colors[t] >> a & 1), bit(T[a][j][k]))
                    assert pxor(p(unit[0]), ONE) == expected
                for unit, (j, k) in zip(units, product(range(8), repeat=2)):
                    expected = pxor(*(pmul(raw[alpha[t]], pmul(raw[factors[t][0][j]], raw[factors[t][1][k]]))
                                      for t in range(13)), bit(T[2][j][k]))
                    assert pxor(p(unit[0]), ONE) == expected
                weight_profile = [sum(query.Q.dot(c, x) for c in colors) for x in range(1, 4)]
                expected_choices = sum(6 for w in weight_profile if w in (8, 9))
                assert meta['first_orientation_choice_variables'] == expected_choices
                stored = cases[ei, tuple(counts)]
                assert stored['variables'] == enc.n and stored['clauses'] == len(enc.clauses)
                assert stored['adapted_targets'] == T
                assert stored['first_extension_ids'] == alpha
                assert stored['first_orientation_choice_variables'] == expected_choices
                assert stored['cnf_sha256'] == dimacs_digest(enc)
                reports.append({'extension_index': ei, 'counts': list(counts),
                                'variables': enc.n, 'clauses': len(enc.clauses),
                                'raw_bits': len(ids), 'actual_target_coefficients_checked': 192,
                                'restriction_equation_polynomials_checked': 192,
                                'first_orientation_choice_variables': expected_choices})
        e, f, colors, T, alpha, meta, raw = query.positive_control()
        model, choices, groups = evaluate_control(e, raw)
        terms, abits = query.decode(model, f, alpha)
        assert query.verify(terms, colors, abits, T)
        stored = frozen['actual19_positive_control']
        assert stored['cnf_sha256'] == dimacs_digest(e)
        assert {int(v): bool(b) for v, b in stored['raw_bit_assignments'].items()} == raw
        assert stored['adapted_terms'] == terms and stored['first_extension_bits'] == abits
        assert stored['adapted_targets'] == T
        physical = [C.physical(v) for v in meta['physical_basis']]
        for a, direction in enumerate([27, 230, meta['extension_vector']]):
            for j in range(8):
                bracket = C.multiply(C.physical(direction), physical[j]) ^ C.multiply(physical[j], C.physical(direction))
                for k in range(8):
                    assert T[a][j][k] == C.trace(C.multiply(bracket, physical[k]))
        source_terms = json.loads((ROOT / 'data/D19_F2.json').read_text())['terms']
        trace_terms, adapted = [], []
        for term in source_terms:
            a, b, c = [sum(int(v) << i for i, v in enumerate(term[key])) for key in ('a', 'b', 'c')]
            c = sum(C.trace(C.multiply(C.physical(c), base)) << i for i, base in enumerate(C.BASIS))
            trace_terms.append((a, b, c))
            u = C.dot(a, 27) + 2 * C.dot(a, 230)
            bb = sum(C.dot(b, v) << j for j, v in enumerate(meta['physical_basis']))
            cc = sum(C.dot(c, v) << j for j, v in enumerate(meta['physical_basis']))
            adapted.append((u, a, bb, cc))
            if u == 0:
                assert C.dot(a, meta['extension_vector']) == 0
        assert all(C.TAU[i][j][k] == sum((a >> i & 1) * (b >> j & 1) * (c >> k & 1)
                                        for a, b, c in trace_terms) % 2
                   for i, j, k in product(range(8), repeat=3))
        adapted.sort(key=lambda t: (t[0] if t[0] else 4,
                                   tuple(v >> j & 1 for v in t[2:] for j in range(8))))
        assert terms == [[b, c] for u, a, b, c in adapted]
        assert abits == [C.dot(a, meta['extension_vector']) for u, a, b, c in adapted if u]
        control = {'length': meta['length'], 'first_live': len(alpha),
                   'extension_vector': meta['extension_vector'], 'raw_bits_fixed': len(raw),
                   'clauses_directly_evaluated': len(e.clauses), 'orientation_choices': choices,
                   'orientation_groups': groups, 'actual_coefficients_checked': 192}
        control['actual_full_tensor_coefficients_checked'] = 512
    finally:
        query.Q.CNF = original
    return reports, control, {'query_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
           'base_query_sha256': hashlib.sha256(Path(query.Q.__file__).read_bytes()).hexdigest()}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--query', default=str(ROOT / '.work/analytic/regular_plane_extension13_query.py'))
    args = ap.parse_args()
    maps, stabilizer, witnesses, geom = geometry()
    input_path = HERE / 'input.json'
    frozen = json.loads(input_path.read_text())
    cover = frozen_coverage(maps, stabilizer, witnesses, frozen)
    reports, control, hashes = query_audit(Path(args.query), frozen)
    report = {'status': 'INDEPENDENT_GEOMETRY_AND_24_EXTENSION_CIRCUITS_PASSED',
              'geometry': geom, 'independently_reconstructed_extension_witnesses': witnesses,
              'frozen_coverage': cover,
              'input_sha256': hashlib.sha256(input_path.read_bytes()).hexdigest(),
              'queries': reports, 'actual_D19_control': control, **hashes,
              'solver_jobs_started': 0, 'coverage_Lean_verified': False, 'new_rank_claim': None}
    (HERE / 'independent_audit.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({'status': report['status'], 'geometry': geom, 'queries': len(reports),
                      'frozen_coverage': cover, 'actual_D19_control': control, **hashes,
                      'solver_jobs_started': 0}, indent=2))


if __name__ == '__main__':
    main()
