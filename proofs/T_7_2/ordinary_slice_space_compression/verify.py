#!/usr/bin/env python3
"""Read-only exhaustive small-tensor checks of the exact compression criteria."""
from collections import deque
import hashlib
import json
from pathlib import Path


def basis(words):
    pivots = {}
    for x in words:
        while x:
            p = x.bit_length() - 1
            if p in pivots:
                x ^= pivots[p]
            else:
                pivots[p] = x
                break
    return pivots


def reduce(x, pivots):
    for p in sorted(pivots, reverse=True):
        if x >> p & 1:
            x ^= pivots[p]
    return x


def values(pivots):
    words = [0]
    for x in pivots.values():
        words += [z ^ x for z in words]
    return words


def matrix_factors(m):
    rows = [m & 3, m >> 2]
    c = next((r for r in rows if r), 0)
    if not c or any(r not in (0, c) for r in rows):
        return None
    return sum(int(r != 0) << i for i, r in enumerate(rows)), c


def tensor_word(t):
    a, b, c = t
    return sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
               << (4 * i + 2 * j + k)
               for i in range(2) for j in range(2) for k in range(2))


def reconstruct(slices, space, axes, original):
    selected = []
    for m in sorted(values(space)):
        if matrix_factors(m) is not None and reduce(m, basis(selected)):
            selected.append(m)
    assert all(reduce(m, basis(selected)) == 0 for m in slices)
    first = [0] * len(selected)
    combinations = {0: 0}
    for s, m in enumerate(selected):
        combinations.update({x ^ m: z | (1 << s)
                             for x, z in list(combinations.items())})
    for i, m in enumerate(slices):
        z = combinations[m]
        for s in range(len(selected)):
            first[s] |= ((z >> s) & 1) << i
    got = 0
    for s, m in enumerate(selected):
        b, c = matrix_factors(m)
        term = [0] * 3
        term[axes[0]], term[axes[1]], term[axes[2]] = first[s], b, c
        got ^= tensor_word(term)
    assert got == original
    return len(selected)


def main():
    rank_one_tensors = sorted({tensor_word((a, b, c))
                              for a in range(1, 4)
                              for b in range(1, 4)
                              for c in range(1, 4)})
    assert len(rank_one_tensors) == 27
    distances = {0: 0}
    queue = deque([0])
    while queue:
        t = queue.popleft()
        for r in rank_one_tensors:
            u = t ^ r
            if u not in distances:
                distances[u] = distances[t] + 1
                queue.append(u)
    assert len(distances) == 256
    comparisons = reconstructions = extension_spaces = 0
    rank_one_matrices = [m for m in range(1, 16)
                         if matrix_factors(m) is not None]
    assert len(rank_one_matrices) == 9
    for t in range(256):
        for axis in range(3):
            axes = [axis] + [a for a in range(3) if a != axis]
            slices = []
            for i in range(2):
                m = 0
                for j in range(2):
                    for k in range(2):
                        index = [0] * 3
                        index[axes[0]], index[axes[1]], index[axes[2]] = i, j, k
                        bit = (t >> (4 * index[0] + 2 * index[1] + index[2])) & 1
                        m |= bit << (2 * j + k)
                slices.append(m)
            w = basis(slices)
            d = len(w)
            cone = basis(m for m in values(w) if matrix_factors(m) is not None)
            direct = all(reduce(m, cone) == 0 for m in slices)
            assert direct == (distances[t] <= d)
            if direct:
                assert reconstruct(slices, w, axes, t) <= d
                reconstructions += 1
            extended = direct
            for r in rank_one_matrices:
                if reduce(r, w) == 0:
                    continue
                h = basis([*w.values(), r])
                extension_spaces += 1
                cone_h = basis(m for m in values(h)
                               if matrix_factors(m) is not None)
                if all(reduce(m, cone_h) == 0 for m in slices):
                    assert reconstruct(slices, h, axes, t) <= d + 1
                    reconstructions += 1
                    extended = True
            assert extended == (distances[t] <= d + 1)
            comparisons += 2
    root = Path(__file__).resolve().parent
    result = {
        "status": "EXHAUSTIVE_SMALL_TENSOR_NATIVE_CHECK_PASSED",
        "scope": "All 256 actual binary 2x2x2 coefficient arrays, all three selected factors, and both exact criteria, against shortest sums of all 27 rank-one tensors.",
        "binary_tensors": 256,
        "axis_criterion_comparisons": comparisons,
        "actual_rank_one_extension_spaces": extension_spaces,
        "complete_reconstructions_checked": reconstructions,
        "generic_lean_verification_claim": False,
        "improved_T7_rank_claim": False,
        "bindings": [{"file": name,
                      "sha256": hashlib.sha256((root / name).read_bytes()).hexdigest()}
                     for name in ["proof.md", "verify.py"]],
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
