"""Read-only independent coverage/linear-parameter audit of frozen sem frames."""
from collections import Counter
import hashlib
import importlib.util
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('sem_independent_actual', HERE.parent / 'cross_mode_directions18/independent_audit.py')
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def span(values):
    out = {0}
    for v in values:
        out |= {x ^ v for x in out}
    return out


def xor(values):
    out = 0
    for v in values:
        out ^= v
    return out


def act(g, p):
    return sum(((v & p).bit_count() % 2) << i for i, v in enumerate(g))


def relations(P):
    return {u for u in range(1 << len(P)) if xor(v for i, v in enumerate(P) if u >> i & 1) == 0}


def contraction_check(P, values, matrix, active):
    assert all((sum((p >> i & 1) * (c >> j & 1)
                    for s, (p, c) in enumerate(zip(P, values)) if active >> s & 1) % 2)
               == (matrix[i] >> j & 1) for i in range(8) for j in range(8))


def main():
    source = HERE / 'frames.json'
    d = json.loads(source.read_text())
    maps, ann = d['stabilizers'], d['annihilator']
    nz = ann[1:]
    assert d['x'] == 64 and d['matrix_rows'] == C.ROWS[64]
    assert ann == [p for p in range(256) if all(C.dot(p, w) == 0 for w in d['radical'])]
    rep13 = {tuple(v['P']): v for v in d['live13_representatives']}
    expected13 = {P for P in combinations_with_replacement(nz, 5) if len(span(P)) == 16}
    cover13 = d['live13_coverage']
    assert len(cover13) == len(expected13) == 6048
    assert {tuple(w['P']) for w in cover13} == expected13
    used13 = set()
    for w in cover13:
        P, R = w['P'], tuple(w['representative_P'])
        g = maps[w['stabilizer_index']]
        perm = w['slot_permutation']
        assert sorted(perm) == list(range(5))
        transformed = [act(g, p) for p in P]
        assert tuple(transformed[i] for i in perm) == R and R in rep13
        used13.add(R)
    assert used13 == set(rep13) and len(rep13) == 525
    counts = Counter()
    for R, record in rep13.items():
        rel = relations(R)
        assert rel == {0, record['kernel_relation']}
        assert record['relation_weight'] == record['kernel_relation'].bit_count()
        counts[record['relation_weight']] += 1
        contraction_check(R, record['particular_C'], d['matrix_rows'], 31)
        assert all((c & 64) == 0 for c in record['particular_C'])
        for j in range(8):
            changed = [v ^ (1 << j if record['kernel_relation'] >> i & 1 else 0)
                       for i, v in enumerate(record['particular_C'])]
            contraction_check(R, changed, d['matrix_rows'], 31)
    assert dict(counts) == {2: 280, 3: 154, 4: 70, 5: 21}

    five = {P for P in combinations(nz, 5) if xor(P) == 0 and len(span(P)) == 16}
    expected_same = {(P, p) for P in five for p in nz}
    same = d['live12_same_or_six_coverage']
    same_reps = {(tuple(r['five_P']), r['sixth_P']) for r in d['live12_same_or_six_representatives']}
    assert len(same) == len(expected_same) == 2520
    assert {(tuple(w['five_P']), w['sixth_P']) for w in same} == expected_same
    used_same = set()
    for w in same:
        g = maps[w['stabilizer_index']]
        perm = w['five_slot_permutation']
        assert sorted(perm) == list(range(5))
        transformed = [act(g, p) for p in w['five_P']]
        R = (tuple(transformed[i] for i in perm), act(g, w['sixth_P']))
        assert R == (tuple(w['representative_five_P']), w['representative_sixth_P']) and R in same_reps
        used_same.add(R)
    assert used_same == same_reps and len(same_reps) == 231

    four = {H for H in combinations(nz, 4) if xor(H) == 0 and len(span(H)) == 8}
    expected_different = {(H, pair) for H in four
                          for pair in combinations_with_replacement([v for v in nz if v not in span(H)], 2)}
    different = d['live12_different_five_coverage']
    different_reps = {(tuple(r['common_four_P']), tuple(r['outside_pair']))
                      for r in d['live12_different_five_representatives']}
    assert len(different) == len(expected_different) == 3780
    assert {(tuple(w['common_four_P']), tuple(w['outside_pair'])) for w in different} == expected_different
    used_different = set()
    for w in different:
        g = maps[w['stabilizer_index']]
        perm = w['four_slot_permutation']
        assert sorted(perm) == list(range(4))
        transformed = [act(g, p) for p in w['common_four_P']]
        pair = [act(g, p) for p in w['outside_pair']]
        if w['swap_A_C']:
            pair.reverse()
        R = (tuple(transformed[i] for i in perm), tuple(pair))
        assert R == (tuple(w['representative_common_four_P']), tuple(w['representative_outside_pair']))
        assert R in different_reps
        used_different.add(R)
    assert used_different == different_reps and len(different_reps) == 336

    expected_queries = {(tuple(P) + (p,), kind, 31, h) for P, p in same_reps
                        for kind, h in [('same_five', 31), ('C_six', 63)]}
    expected_queries |= {(tuple(H) + pair, 'different_five', 31, 47) for H, pair in different_reps}
    queries = d['live12_queries']
    assert len(queries) == len(expected_queries) == 798
    assert {(tuple(q['P']), q['support_type'], q['A_x_mask'], q['C_x_mask']) for q in queries} == expected_queries
    for q in queries:
        P, g, h = q['P'], q['A_x_mask'], q['C_x_mask']
        for family, active, xmask in [('A', h, g), ('C', g, h)]:
            particular, ks = q['particular_' + family], q[family + '_kernel_basis']
            weighted = [v if active >> i & 1 else 0 for i, v in enumerate(P)]
            assert len(ks) == 2 and len(span(ks)) == 4
            assert relations(weighted) == span(ks)
            assert sum(((c >> 6) & 1) << i for i, c in enumerate(particular)) == xmask
            contraction_check(P, particular, d['matrix_rows'], active)
            for u in ks:
                for j in [0, 1, 2, 3, 4, 5, 7]:
                    changed = [v ^ (1 << j if u >> i & 1 else 0) for i, v in enumerate(particular)]
                    contraction_check(P, changed, d['matrix_rows'], active)
                    assert sum(((c >> 6) & 1) << i for i, c in enumerate(changed)) == xmask
    report = {'status': 'INDEPENDENT_ALL_SEMISIMPLE_FRAME_COVERAGE_AND_PARAMETERS_PASSED',
              'frames_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
              'live13_explicit_coverage_witnesses': len(cover13),
              'live12_explicit_coverage_witnesses': len(same) + len(different),
              'live13_linear_particular_and_kernel_families': len(rep13),
              'live12_complete_28_bit_opposite_parameterizations': len(queries),
              'solver_jobs_started': 0, 'universal_coverage_Lean_verified': False, 'new_rank_claim': None}
    (HERE / 'independent_audit.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
