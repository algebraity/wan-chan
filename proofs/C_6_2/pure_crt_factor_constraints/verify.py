#!/usr/bin/env python3
"""Exact finite constants for the pure-CRT factor theorem; no SAT solver."""
import json
from pathlib import Path

ALLOWED = [5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63]
FORBIDDEN = [1,2,3,4,6,7,8,9,11,12,13,14,16,18,19,22,23,24,25,26,28,29,
             31,32,33,35,36,37,38,41,43,44,46,47,48,49,50,52,53,55,56,58,59,61,62]


def parity(x):
    return x.bit_count() % 2


def matrix_product(a, b):
    out = []
    for row in a:
        got = 0
        for i, brow in enumerate(b):
            if row >> i & 1:
                got ^= brow
        out.append(got)
    return out


def main():
    cert = json.loads(Path(__file__).with_name("certificate.json").read_text())
    total_minors = 0
    for case in cert["subspaces"]:
        basis = case["basis"]
        rho = case["rank_lower_bounds"]
        assert len(basis) == 4 and len(rho) == 16
        vectors = []
        for a in range(16):
            v = 0
            for i in range(4):
                if a >> i & 1:
                    v ^= basis[i]
            vectors.append(v)
        assert len(set(vectors)) == 16
        assert rho[0] == 0 and sum(rho) == case["rank_sum"] == 74
        assert len(case["minor_certificates"]) == 15
        for a, minor in enumerate(case["minor_certificates"], 1):
            r = rho[a]
            v = vectors[a]
            assert minor["parameter"] == a
            assert minor["vector"] == v
            assert minor["rank_lower_bound"] == r
            rs, cs = minor["rows"], minor["columns"]
            assert len(rs) == len(set(rs)) == r
            assert len(cs) == len(set(cs)) == r
            assert all(0 <= x < 6 for x in rs + cs)
            rows = [sum(((v >> ((i-j) % 6)) & 1) << k for k,j in enumerate(cs)) for i in rs]
            assert rows == minor["minor_rows"]
            inv = minor["inverse_rows"]
            assert len(inv) == r
            assert matrix_product(rows, inv) == [1 << i for i in range(r)]
            assert matrix_product(inv, rows) == [1 << i for i in range(r)]
            total_minors += 1
        parity_counts = [sum((rho[a] + parity(a & ell)) % 2 for a in range(16)) for ell in range(16)]
        assert parity_counts == case["parity_extra_counts"]
        allowed = [ell for ell,t in enumerate(parity_counts) if t <= 6]
        assert len(allowed) == 3
        assert allowed == [item["ell"] for item in case["allowed_parity_cases"]]
        for item in case["allowed_parity_cases"]:
            ell = item["ell"]
            eps = [(rho[a] + parity(a & ell)) % 2 for a in range(16)]
            assert sum(eps) == 4
            assert [a for a in range(16) if eps[a]] == item["odd_extra_positions"]
            g = [rho[a] + eps[a] for a in range(16)]
            assert g == item["g"]
            halves = [sum(g[a] for a in range(16) if a >> i & 1) for i in range(4)]
            assert halves == item["coordinate_half_sums"] == [40] * 4
            for j in range(1,16):
                w = [g[a] + 2*(a == j) for a in range(16)]
                i = next(i for i in range(4) if j >> i & 1)
                assert sum(w[a] for a in range(16) if a >> i & 1) == 42
                assert 42 % 4 != 0
    direct = json.loads(Path(__file__).with_name("direct_hyperplane_certificate.json").read_text())["cases"]
    assert [item["excluded_mask"] for item in direct] == [0, *FORBIDDEN]
    direct_minors = 0
    for item in direct:
        h, basis = item["excluded_mask"], item["basis"]
        pattern = cert["subspaces"][item["pattern_index"]]
        rho = item["rank_lower_bounds"]
        assert rho == pattern["rank_lower_bounds"]
        assert all(parity(h & v) == 0 for v in basis)
        vectors = []
        for a in range(16):
            v = 0
            for i, b in enumerate(basis):
                if a >> i & 1:
                    v ^= b
            vectors.append(v)
        assert len(set(vectors)) == 16
        assert len(item["minor_certificates"]) == 15
        for a, minor in enumerate(item["minor_certificates"], 1):
            v, r = vectors[a], rho[a]
            assert minor["parameter"] == a and minor["vector"] == v
            assert minor["rank_lower_bound"] == r
            rs, cs = minor["rows"], minor["columns"]
            assert len(rs) == len(set(rs)) == r and len(cs) == len(set(cs)) == r
            assert all(0 <= n < 6 for n in rs + cs)
            rows = [sum(((v >> ((i-j) % 6)) & 1) << k for k,j in enumerate(cs)) for i in rs]
            assert rows == minor["minor_rows"]
            inv = minor["inverse_rows"]
            assert len(inv) == r
            assert matrix_product(rows, inv) == [1 << i for i in range(r)]
            assert matrix_product(inv, rows) == [1 << i for i in range(r)]
            direct_minors += 1
    assert direct_minors == 690
    assert sorted({item["excluded_mask"] for item in direct} | set(ALLOWED)) == list(range(64))
    assert not ({item["excluded_mask"] for item in direct} & set(ALLOWED))
    print(f"Verified {total_minors} template minors, 9 parity certificates, 135 tiny obstructions, and {direct_minors} direct minors covering all 46 excluded masks.")



if __name__ == "__main__":
    main()
