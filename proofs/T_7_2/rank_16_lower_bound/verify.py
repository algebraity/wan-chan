#!/usr/bin/env python3
"""Read-only actual finite-witness verification, independent of discovery."""

import collections
import hashlib
import json
from pathlib import Path


def multiply(a, b, n=7):
    out = 0
    for i in range(n):
        if (a >> i) & 1:
            out ^= b << i
    return out & ((1 << n) - 1)


def linear(columns, mask):
    out = 0
    for i, column in enumerate(columns):
        if (mask >> i) & 1:
            out ^= column
    return out


def span(basis):
    out = [0]
    for b in basis:
        out += [p ^ b for p in out]
    return out


def valuation(mask):
    assert mask > 0
    return (mask & -mask).bit_length() - 1


def matrix_product(left, right):
    return [linear(left, column) for column in right]


def main():
    directory = Path(__file__).resolve().parent
    certificate = json.loads((directory / "certificate.json").read_text())
    assert certificate["format"] == "T72_SUPPORT_CERTIFICATE_V1"
    assert certificate["algebra"] == "F2[x]/(x^7)"
    maps, nodes = certificate["maps"], certificate["nodes"]
    assert len(maps) == 441 and len(nodes) == 200
    inverse_basis_checks = tensor_vector_checks = minor_scalar_checks = 0
    for i, m in enumerate(maps):
        assert m["index"] == i
        for name in ["P", "Q", "H"]:
            a, inv = m[name], m[name + "_inverse"]
            assert len(a) == len(inv) == 7
            assert all(type(p) is int and 0 <= p < 128 for p in a + inv)
            assert matrix_product(a, inv) == [1 << j for j in range(7)]
            assert matrix_product(inv, a) == [1 << j for j in range(7)]
            inverse_basis_checks += 14
        for a in range(7):
            for b in range(7):
                lhs = linear(m["H"], multiply(m["P"][a], m["Q"][b]))
                assert lhs == multiply(1 << a, 1 << b)
                tensor_vector_checks += 1
    methods, dimensions = collections.Counter(), collections.Counter()
    edges = 0
    for i, node in enumerate(nodes):
        assert node["index"] == i
        k, basis, bound = node["dimension"], node["basis"], node["bound"]
        assert 2 <= k <= 7 and len(basis) == k
        assert all(type(p) is int and 0 < p < 128 for p in basis)
        pts = span(basis)
        assert len(set(pts)) == 1 << k
        assert type(bound) is int and bound > 0
        method = node["method"]
        methods[method] += 1
        dimensions[k] += 1
        children = node["children"]
        if k == 2:
            assert not children
            plane = node["plane"]
            vals = sorted(valuation(p) for p in pts[1:])
            d, same_d, e = vals
            assert d == same_d and d < e
            assert plane["d"] == d and plane["e"] == e
            n, t = 7 - d, 7 - e
            assert plane["reduced_dimension"] == n and plane["difference_rank"] == t
            if method == "point_average":
                assert bound <= n + (t + 1) // 2
            else:
                assert method == "square_zero_pencil"
                assert 2 * (e - d) >= n and bound <= n + t
                assert valuation(basis[0]) == d and valuation(basis[1]) == e
                unit, inv, nilp = (plane[name] for name in
                                   ["unit_mask", "unit_inverse", "nilpotent_mask"])
                assert unit == basis[0] >> d
                assert 0 < unit < (1 << n) and unit & 1
                assert 0 < inv < (1 << n)
                assert multiply(unit, inv, n) == multiply(inv, unit, n) == 1
                assert nilp == multiply(basis[1] >> d, inv, n)
                assert valuation(nilp) == e - d and multiply(nilp, nilp, n) == 0
                # Actual minor: rows e-d..n-1, columns 0..t-1 of L_nilp.
                minor_columns = [
                    sum(((multiply(nilp, 1 << j, n) >> (e - d + r)) & 1) << r
                        for r in range(t))
                    for j in range(t)
                ]
                cinv = plane["minor_inverse_columns"]
                assert len(cinv) == t and all(0 <= p < (1 << t) for p in cinv)
                assert matrix_product(minor_columns, cinv) == [1 << j for j in range(t)]
                assert matrix_product(cinv, minor_columns) == [1 << j for j in range(t)]
                minor_scalar_checks += 2 * t * t
            continue
        assert method in ["hyperplane_average", "injectivity"]
        if method == "hyperplane_average":
            expected_labels = list(range(1, 1 << k))
        else:
            z = node["coordinate_point"]
            assert type(z) is int and 0 < z < (1 << k) and pts[z] != 0
            expected_labels = [h for h in range(1, 1 << k)
                               if (h & z).bit_count() & 1]
        assert [edge["covector"] for edge in children] == expected_labels
        lower = []
        for edge in children:
            ci, mi, h = edge["node"], edge["map"], edge["covector"]
            assert type(ci) is int and 0 <= ci < i
            assert type(mi) is int and 0 <= mi < len(maps)
            child, m = nodes[ci], maps[mi]
            assert child["dimension"] == k - 1
            kernel = {p for q, p in enumerate(pts) if not ((q & h).bit_count() & 1)}
            image = {linear(m["P"], p) for p in span(child["basis"])}
            assert image == kernel and len(kernel) == 1 << (k - 1)
            lower.append(child["bound"])
            edges += 1
        if method == "hyperplane_average":
            denominator = (1 << k) - 2
            assert bound <= (sum(lower) + denominator - 1) // denominator
        else:
            assert lower and bound <= min(lower) + 1
    root = certificate["root"]
    assert root == len(nodes) - 1
    endpoint = nodes[root]
    assert endpoint["basis"] == [1, 2, 4, 8, 16, 32, 64]
    assert endpoint["dimension"] == 7 and endpoint["bound"] == certificate["bound"] == 16
    endpoint_bounds = collections.Counter(nodes[e["node"]]["bound"] for e in endpoint["children"])
    assert endpoint_bounds == {15: 120, 14: 6, 13: 1}
    assert sum(v * n for v, n in endpoint_bounds.items()) == 1897 > 126 * 15
    assert edges == 2941
    sha = {name: hashlib.sha256((directory / name).read_bytes()).hexdigest()
           for name in ["certificate.json", "proof.md", "verify.py"]}
    print(json.dumps({
        "status": "ACTUAL_SUPPORT_CERTIFICATE_IDENTITIES_PASS",
        "scope": "All actual finite fields, inverses, ordinary isotopies, child kernel equalities, coverage and numeric rule inequalities.",
        "logical_boundary": "The universal support induction, square-zero pencil lower bound and genuine ordinary semantics require their stated proof/Lean correspondence.",
        "nodes": len(nodes), "maps": len(maps), "edges": edges,
        "methods": dict(methods), "dimensions": dict(dimensions),
        "inverse_basis_checks": inverse_basis_checks,
        "tensor_vector_checks": tensor_vector_checks,
        "tensor_scalar_entries": 7 * tensor_vector_checks,
        "square_zero_minor_inverse_entries": minor_scalar_checks,
        "endpoint_bounds": dict(endpoint_bounds), "endpoint_sum": 1897,
        "sha256": sha,
    }, indent=2))


if __name__ == "__main__":
    main()
