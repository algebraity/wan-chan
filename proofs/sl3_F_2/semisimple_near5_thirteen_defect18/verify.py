"""Small algebraic checks for the full-lift SEM13 defect normal form.

No solver, no classification of thirteen-term restricted algorithms, and no
assumption of independence for their restricted pair products.
"""
from pathlib import Path
from itertools import product
from functools import cache
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
DATA = "abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def lin(bs, v):
    result = 0
    for i, b in enumerate(bs):
        if v >> i & 1:
            result ^= b
    return result


def span(bs):
    return {lin(bs, v) for v in range(1 << len(bs))}


def basis(vs):
    bs = []
    ss = {0}
    for v in sorted(vs):
        if v not in ss:
            bs.append(v)
            ss = span(bs)
    return bs


def mat(x):
    return [x >> 6 & 1, x & 1, x >> 1 & 1,
            x >> 2 & 1, (x >> 6 ^ x >> 7) & 1, x >> 3 & 1,
            x >> 4 & 1, x >> 5 & 1, x >> 7 & 1]


def mul(a, b):
    return [sum(a[3*i+k]*b[3*k+j] for k in range(3)) % 2
            for i, j in product(range(3), repeat=2)]


@cache
def tau(x, y, z):
    a, b, c = mat(x), mat(y), mat(z)
    ab, ba = mul(a, b), mul(b, a)
    r = mul([s ^ t for s, t in zip(ab, ba)], c)
    return r[0] ^ r[4] ^ r[8]


T = [[[tau(1 << i, 1 << j, 1 << k) for k in range(8)]
      for j in range(8)] for i in range(8)]


def rows(x):
    return [sum((sum(T[i][j][k] * (x >> i & 1) for i in range(8)) % 2) << k
                for k in range(8)) for j in range(8)]


def toggle(ss, x):
    if x in ss:
        ss.remove(x)
    else:
        ss.add(x)


def compute():
    dependencies = {}
    for name, pin in [
        ("minimal_restriction_live18/data.json", "d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482"),
        ("minimal_pair_products18/data.json", "8d122feea371eeed7664505425fcc61ddd387694b66717719ec28910aed244af"),
        ("semisimple_minimal12_outside_rankone18/data.json", "e89d273485d171a2f3389c311ba0a640c6fbe7ccf116fe62508db3d52f2bf914"),
        ("semisimple_minimal12_outside_rankone18/verify.py", "4e5636eb261192f288601b8d89e29174bf7b41b844b8acdb213ba7e141f1c57d"),
    ]:
        path = P / name
        assert sha(path) == pin
        dependencies[str(path.relative_to(ROOT))] = pin

    actual = []
    for x in range(1, 256):
        if mul(mat(x), mat(x)) != mat(x):
            continue
        rr = rows(x)
        assert len(span(rr)) == 16
        W = {v for v in range(256) if all(not dot(r, v) for r in rr)}
        assert len(W) == 16 and x in W
        assert all(tau(x, w, 1 << i) == 0 for w in W for i in range(8))
        actual.append({"x": x, "W_basis": basis(W), "matrix_rank": 4})
    assert len(actual) == 28

    frames = []
    for rel in range(1, 32):
        if rel.bit_count() == 1:
            continue  # a unit relation is precisely a zero full column
        pivot = (rel & -rel).bit_length() - 1
        others = [i for i in range(5) if i != pivot]
        cols = [0] * 5
        for j, i in enumerate(others):
            cols[i] = 1 << j
            if rel >> i & 1:
                cols[pivot] ^= 1 << j
        assert len(span(cols)) == 16 and all(cols)
        ker = [v for v in range(32) if lin(cols, v) == 0]
        assert ker == [0, rel]
        # Every scalar row of C|W belongs to exactly this one-dimensional kernel.
        for row in range(32):
            assert (lin(cols, row) == 0) == (row in (0, rel))
        frames.append({"kernel_generator5": rel, "kernel_weight": rel.bit_count(),
                       "pivot": pivot, "full_B_columns4": cols})
    assert len(frames) == 26
    assert {r["kernel_weight"]: sum(s["kernel_weight"] == r["kernel_weight"] for s in frames)
            for r in frames} == {2: 10, 3: 10, 4: 5, 5: 1}

    # Use a separate formal symbol for every full AB product and every C factor.
    # A term (j,k) denotes L_j tensor C_k. No restriction or scalar evaluation is
    # used here: this is the full-space identity, for every nonzero binary h.
    relations = []
    expected = {(j, j) for j in range(13)}
    for h in range(1, 1 << 13):
        p = (h & -h).bit_length() - 1
        out = set()
        for j in range(13):
            if j == p:
                continue
            toggle(out, (j, j))
            if h >> j & 1:
                toggle(out, (j, p))
        for j in range(13):
            if h >> j & 1:
                toggle(out, (j, p))
        assert out == expected
        # All new inside C evaluations are h_j+h_j*h_p=0.
        assert all(((h >> j & 1) ^ ((h >> j & 1) * (h >> p & 1))) == 0
                   for j in range(13) if j != p)
        relations.append({"h13": h, "absorbed_slot": p})
    assert len(relations) == 8191

    balanced = []
    for mu, rel in product(range(2), range(1, 32)):
        weight = mu * rel.bit_count()
        # h=0, matrix lower four and no tight four force weight five.
        if 4 <= weight <= 5 and weight != 4:
            assert mu == 1 and rel == 31
            balanced.append({"mu": mu, "P5": rel, "point_weight": weight})
    assert balanced == [{"mu": 1, "P5": 31, "point_weight": 5}]

    rank_one_support = []
    for rel in range(1, 32):
        if rel.bit_count() < 2:
            continue
        # mu=1 follows from D=M_x when mu=0; the rewritten SEM12 point
        # weight is wt(P)+1. Its five/six conclusion is a cited dependency.
        rewritten_weight = rel.bit_count() + 1
        if rewritten_weight in (5, 6):
            rank_one_support.append({"P5": rel, "kernel_weight": rel.bit_count(),
                                     "new_C_point_weight": rewritten_weight})
    assert len(rank_one_support) == 6
    assert {r["kernel_weight"] for r in rank_one_support} == {4, 5}

    return {
        "scope": "Necessary full-lift defect normal form for SEM13 selected by opposite point5; not an exclusion",
        "field": "F2", "ordinary_rank_lower18_used": True,
        "selected_restriction_lower12_used": True,
        "new_noFLAG5_used": False, "global_min6_used": False,
        "restricted_thirteen_pair_independence_assumed": False,
        "dependencies": dependencies, "all28_actual_sem_radicals": actual,
        "all26_nonzero_column_rank4_five_column_kernel_forms": frames,
        "all8191_full_absorption_identities": relations,
        "zero_h_support_cases": balanced,
        "rank_one_defect_SEM12_point_support_corollary": rank_one_support,
        "full_defect_support": ["Ann(x)", "Ann(W)"],
        "full_defect_rank_upper": 4,
        "rewrite_term_counts_for_defect_rank1_to4": [18, 19, 20, 21],
        "SEM13_excluded": False, "global_rank19_claim": False,
    }


def main():
    started = time.monotonic()
    assert sha(HERE / "data.json") == DATA
    data = compute()
    assert data == json.loads((HERE / "data.json").read_text())
    out = {"status": "SEM13_FULL_LIFT_DEFECT_NORMAL_FORM_PASS",
           "data_sha256": DATA, "verifier_sha256": sha(Path(__file__)),
           "actual_sem_radicals": 28, "rank4_five_column_forms": 26,
           "scalar_kernel_checks": 26 * 32,
           "full_absorption_identities": 8191,
           "rank_one_SEM12_support_cases": 6,
           "solver_calls": 0, "formal_pending": True,
           "SEM13_excluded": False, "global_rank19_claim": False,
           "seconds": time.monotonic() - started}
    (HERE / "verification.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=2))


if __name__ == "__main__":
    main()
