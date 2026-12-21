"""Exact semisimple near-five frame partition; no solver or rank claim."""
from collections import Counter
import hashlib
import importlib.util
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / 'rank4_tight_frames18/frames.json'
spec = importlib.util.spec_from_file_location('actual_sem_core', HERE.parent / 'cross_mode_directions18/independent_audit.py')
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
X = 64
FREE_OPPOSITE = [0, 1, 2, 3, 4, 5, 7]


def xor(values):
    out = 0
    for value in values:
        out ^= value
    return out


def covector(images, value):
    return sum(C.dot(v, value) << i for i, v in enumerate(images))


def vector(images, value):
    return xor(v for i, v in enumerate(images) if value >> i & 1)


def kernel(P):
    return [u for u in range(1 << len(P)) if xor(p for i, p in enumerate(P) if u >> i & 1) == 0]


def basis(values):
    out = []
    for v in values:
        if C.span_rank(out + [v]) > len(out):
            out.append(v)
    return out


def matrix_solution(P, active=None, x_values=0):
    active = (1 << len(P)) - 1 if active is None else active
    weighted = [p if active >> i & 1 else 0 for i, p in enumerate(P)]
    ids, independent = [], []
    for i, p in enumerate(weighted):
        if C.span_rank(independent + [p]) > len(independent):
            ids.append(i)
            independent.append(p)
    assert len(ids) == 4
    coordinates = {xor(p for i, p in enumerate(independent) if u >> i & 1): u for u in range(16)}
    result = [0] * len(P)
    for j in range(8):
        column = sum((row >> j & 1) << i for i, row in enumerate(C.ROWS[X]))
        u = coordinates[column]
        for i, slot in enumerate(ids):
            result[slot] |= (u >> i & 1) << j
    assert all(not C.dot(v, X) for v in result)
    assert x_values in kernel(weighted)
    result = [v ^ (X if x_values >> i & 1 else 0) for i, v in enumerate(result)]
    ks = basis(kernel(weighted))
    assert len(ks) == len(P) - 4
    check_solution(weighted, result)
    for u in ks:
        for j in FREE_OPPOSITE:
            changed = [v ^ (1 << j if u >> i & 1 else 0) for i, v in enumerate(result)]
            check_solution(weighted, changed)
            assert all(C.dot(v, X) == (x_values >> i & 1) for i, v in enumerate(changed))
    return result, ks


def check_solution(P, columns):
    assert all((sum((p >> i & 1) * (c >> j & 1) for p, c in zip(P, columns)) & 1)
               == (C.ROWS[X][i] >> j & 1) for i in range(8) for j in range(8))


def permutation(before, after):
    slots = {}
    for i, p in enumerate(before):
        slots.setdefault(p, []).append(i)
    return [slots[p].pop(0) for p in after]


def check_tensor_map(images):
    assert C.span_rank(images) == 8
    physical = [C.physical(v) for v in images]
    assert all(C.trace(C.multiply(C.multiply(physical[i], physical[j]) ^
                                  C.multiply(physical[j], physical[i]), physical[k])) == C.TAU[i][j][k]
               for i in range(8) for j in range(8) for k in range(8))


def main():
    sem = json.loads(SOURCE.read_text())['cases'][1]
    assert sem['x'] == X
    maps, nz = sem['stabilizers'], sem['annihilator'][1:]
    assert len(maps) == 12
    assert sem['matrix_rows'] == C.ROWS[X]
    radical = [v for v in range(256) if all(C.dot(row, v) == 0 for row in C.ROWS[X])]
    ann = [v for v in range(256) if all(C.dot(v, w) == 0 for w in radical)]
    assert radical == sem['radical'] and ann == sem['annihilator']
    assert C.RANK[X] == 4 and X in radical
    for images in maps:
        check_tensor_map(images)
        assert vector(images, X) == X
        assert sorted(covector(images, v) for v in ann) == ann
    assert len({tuple(g) for g in maps}) == 12
    assert all(tuple(vector(g, v) for v in h) in {tuple(m) for m in maps} for g in maps for h in maps)
    points = [v for v in range(1, 256) if C.multiply(C.physical(v), C.physical(v)) == C.physical(v)]
    transports = sem['point_transport_witnesses']
    assert len(points) == len(transports) == 28
    assert sorted(w['point'] for w in transports) == points
    for witness in transports:
        check_tensor_map(witness['images'])
        assert vector(witness['images'], X) == witness['point']

    rep13, coverage13, counts = {}, [], Counter()
    for P in combinations_with_replacement(nz, 5):
        if C.span_rank(P) != 4:
            continue
        relations = kernel(P)
        assert len(relations) == 2
        weight = relations[1].bit_count()
        assert weight in (2, 3, 4, 5)
        counts[weight] += 1
        transformed = [tuple(sorted(covector(g, p) for p in P)) for g in maps]
        rep = min(transformed)
        if rep not in rep13:
            particular, ks = matrix_solution(rep)
            assert len(ks) == 1
            rep13[rep] = {'P': list(rep), 'kernel_relation': ks[0],
                         'relation_weight': ks[0].bit_count(), 'particular_C': particular,
                         'opposite_C_free_bits': 8}
        gi = transformed.index(rep)
        coverage13.append({'P': list(P), 'representative_P': list(rep), 'stabilizer_index': gi,
                           'slot_permutation': permutation([covector(maps[gi], p) for p in P], rep)})
    assert dict(counts) == {2: 3360, 3: 1680, 4: 840, 5: 168}
    reps_by_weight = Counter(v['relation_weight'] for v in rep13.values())
    assert dict(reps_by_weight) == {2: 280, 3: 154, 4: 70, 5: 21}

    projective5 = [P for P in combinations(nz, 5) if xor(P) == 0 and C.span_rank(P) == 4]
    projective4 = [P for P in combinations(nz, 4) if xor(P) == 0 and C.span_rank(P) == 3]
    assert len(projective5) == 168 and len(projective4) == 105
    same_reps, same_cover = {}, []
    for P in projective5:
        for extra in nz:
            transformed = [(tuple(sorted(covector(g, p) for p in P)), covector(g, extra)) for g in maps]
            rep = min(transformed)
            same_reps[rep] = {'five_P': list(rep[0]), 'sixth_P': rep[1]}
            gi = transformed.index(rep)
            same_cover.append({'five_P': list(P), 'sixth_P': extra,
                               'representative_five_P': list(rep[0]), 'representative_sixth_P': rep[1],
                               'stabilizer_index': gi,
                               'five_slot_permutation': permutation([covector(maps[gi], p) for p in P], rep[0])})
    assert len(same_cover) == 2520 and len(same_reps) == 231

    different_reps, different_cover = {}, []
    for H in projective4:
        span = {xor(p for i, p in enumerate(H[:3]) if u >> i & 1) for u in range(8)}
        outside = [p for p in nz if p not in span]
        assert len(outside) == 8
        for pair in combinations_with_replacement(outside, 2):
            transformed = [(tuple(sorted(covector(g, p) for p in H)),
                            tuple(sorted(covector(g, p) for p in pair))) for g in maps]
            rep = min(transformed)
            different_reps[rep] = {'common_four_P': list(rep[0]), 'outside_pair': list(rep[1])}
            gi = transformed.index(rep)
            gp = [covector(maps[gi], p) for p in pair]
            different_cover.append({'common_four_P': list(H), 'outside_pair': list(pair),
                                    'representative_common_four_P': list(rep[0]),
                                    'representative_outside_pair': list(rep[1]), 'stabilizer_index': gi,
                                    'swap_A_C': gp[0] > gp[1],
                                    'four_slot_permutation': permutation([covector(maps[gi], p) for p in H], rep[0])})
    assert len(different_cover) == 3780 and len(different_reps) == 336

    queries12 = []
    for rep in sorted(same_reps):
        P = list(rep[0]) + [rep[1]]
        for h in (31, 63):
            apart, ak = matrix_solution(P, h, 31)
            cpart, ck = matrix_solution(P, 31, h)
            queries12.append({'support_type': 'same_five' if h == 31 else 'C_six', 'P': P,
                              'A_x_mask': 31, 'C_x_mask': h,
                              'particular_A': apart, 'A_kernel_basis': ak,
                              'particular_C': cpart, 'C_kernel_basis': ck,
                              'added_opposite_free_bits': 28})
    for rep in sorted(different_reps):
        P = list(rep[0]) + list(rep[1])
        apart, ak = matrix_solution(P, 47, 31)
        cpart, ck = matrix_solution(P, 31, 47)
        queries12.append({'support_type': 'different_five', 'P': P, 'A_x_mask': 31, 'C_x_mask': 47,
                          'particular_A': apart, 'A_kernel_basis': ak,
                          'particular_C': cpart, 'C_kernel_basis': ck,
                          'added_opposite_free_bits': 28})
    assert len(queries12) == 798
    data = {'status': 'COMPLETE_SEMISIMPLE_NEAR5_FRAME_PARTITION_PENDING_LEAN', 'x': X,
            'matrix_rows': C.ROWS[X], 'radical': radical, 'annihilator': ann, 'stabilizers': maps,
            'semisimple_point_transport_witnesses': transports,
            'source': '../rank4_tight_frames18/frames.json',
            'source_sha256': hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
            'nonzero_factor_premise': 'Certified ordinary rank >=18, applied to an18-term decomposition',
            'live13_representatives': [rep13[p] for p in sorted(rep13)], 'live13_coverage': coverage13,
            'live12_same_or_six_representatives': [same_reps[p] for p in sorted(same_reps)],
            'live12_same_or_six_coverage': same_cover,
            'live12_different_five_representatives': [different_reps[p] for p in sorted(different_reps)],
            'live12_different_five_coverage': different_cover, 'live12_queries': queries12,
            'live12_free_opposite_coordinates': FREE_OPPOSITE,
            'formalization_status': 'PENDING', 'solver_jobs_started': 0, 'new_rank_claim': None}
    (HERE / 'frames.json').write_text(json.dumps(data, indent=2) + '\n')
    report = {'status': data['status'], 'live13_frames': len(coverage13), 'live13_retained_cases': len(rep13),
              'live13_relation_weight_counts': dict(counts), 'live13_relation_weight_case_counts': dict(reps_by_weight),
              'live12_same_or_six_frames': len(same_cover), 'live12_same_or_six_cases': len(same_reps),
              'live12_different_five_frames': len(different_cover), 'live12_different_five_cases': len(different_reps),
              'live12_queries_with_support_profile': len(queries12),
              'live12_added_opposite_free_bits_per_query': 28,
              'actual_tensor_stabilizers_checked': len(maps), 'actual_tensor_coefficients_per_stabilizer': 512,
              'actual_semisimple_point_transports_checked': len(transports),
              'frames_sha256': hashlib.sha256((HERE / 'frames.json').read_bytes()).hexdigest(),
              'solver_jobs_started': 0, 'new_rank_claim': None}
    (HERE / 'verification.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
