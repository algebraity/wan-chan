#!/usr/bin/env python3
"""Read-only actual odd-module isotopy verification; no full upper bound."""
import argparse
import hashlib
import itertools
import json
from pathlib import Path


def mul(a, b):
    return ((a & 1) * b) ^ (((a >> 1) & 1) * ((b << 1) & 7)) ^ (((a >> 2) & 1) * ((b << 2) & 7))


def inverse(a):
    assert a & 1
    h = a ^ 1
    return 1 ^ h ^ mul(h, h)


def sigma(a, epsilon):
    return a ^ ((((a >> 1) & 1) * epsilon) << 2)


def split(a):
    return tuple(sum(((a >> (2 * i + j)) & 1) << i for i in range(3)) for j in range(2))


def join(a):
    return sum(((a[j] >> i) & 1) << (2 * i + j) for j in range(2) for i in range(3))


def act(p, x):
    return (mul(p[0], x[0]) ^ mul(p[1], x[1]),
            mul(p[2], x[0]) ^ mul(p[3], x[1]))


def odd(a, b):
    x, z = split(a), split(b)
    return mul(x[0], z[1]) ^ mul(x[1], z[0])


def covector(a, columns):
    return sum(((a & v).bit_count() & 1) << j for j, v in enumerate(columns))


def parameters():
    for p in itertools.product(range(8), repeat=4):
        determinant = mul(p[0], p[3]) ^ mul(p[1], p[2])
        if determinant & 1:
            for w in (1, 3, 5, 7):
                for epsilon in (0, 1):
                    yield p, determinant, w, epsilon


def transformed(terms, p, determinant, w, epsilon):
    left, right = [], []
    for j in range(6):
        x = split(1 << j)
        image = act(p, tuple(sigma(a, epsilon) for a in x))
        left.append(join(image))
        right.append(join(tuple(mul(w, a) for a in image)))
    dinv = inverse(mul(w, determinant))
    return [(covector(a, left), covector(b, right),
             sigma(mul(dinv, c), epsilon)) for a, b, c in terms]


def exact(terms):
    for i in range(6):
        for j in range(6):
            got = 0
            for a, b, c in terms:
                if ((a >> i) & 1) and ((b >> j) & 1):
                    got ^= c
            assert got == odd(1 << i, 1 << j)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    directory = Path(__file__).resolve().parent
    witness_path = directory.parent / "odd_output_rank_10/witness.json"
    witness = json.loads(witness_path.read_text())
    terms = [(s["alpha"], s["beta"], s["odd_gamma"]) for s in witness["terms"]]
    assert len(terms) == 10
    exact(terms)
    for a in range(8):
        for b in range(8):
            for c in range(8):
                assert mul(a, mul(b, c)) == mul(mul(a, b), c)
            assert mul(a, b) == mul(b, a)
            for epsilon in (0, 1):
                assert sigma(mul(a, b), epsilon) == mul(sigma(a, epsilon), sigma(b, epsilon))
        for epsilon in (0, 1):
            assert sigma(sigma(a, epsilon), epsilon) == a
        if a & 1:
            assert mul(a, inverse(a)) == mul(inverse(a), a) == 1
    matrices = 0
    for p in itertools.product(range(8), repeat=4):
        determinant = mul(p[0], p[3]) ^ mul(p[1], p[2])
        if not determinant & 1:
            continue
        matrices += 1
        dinv = inverse(determinant)
        pinv = tuple(mul(dinv, x) for x in (p[3], p[1], p[2], p[0]))
        for i in range(6):
            x = split(1 << i)
            assert act(p, act(pinv, x)) == act(pinv, act(p, x)) == x
        for i in range(6):
            for j in range(6):
                assert odd(join(act(p, split(1 << i))),
                           join(act(p, split(1 << j)))) == mul(determinant, odd(1 << i, 1 << j))
    count = 0
    for p, determinant, w, epsilon in parameters():
        new = transformed(terms, p, determinant, w, epsilon)
        assert all(0 < a < 64 and 0 < b < 64 and 0 < c < 8 for a, b, c in new)
        exact(new)
        count += 1
    assert matrices == 1536 and count == 12288
    result = {
        "status": "ACTUAL_MODULE_ISOTOPY_IDENTITIES_NATIVE_PASS",
        "field": "F2",
        "actual_tensor": "6x6x3, coefficient [i+j=2*k+1]",
        "source_witness_sha256": hashlib.sha256(witness_path.read_bytes()).hexdigest(),
        "proof_sha256": hashlib.sha256((directory / "proof.md").read_bytes()).hexdigest(),
        "verifier_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "unit_determinant_matrices": matrices,
        "two_sided_matrix_inverse_basis_checks": 2 * matrices * 6,
        "actual_determinant_slice_checks": matrices * 36,
        "parameter_entries": count,
        "transformed_witness_scalar_coefficients": count * 108,
        "ordinary_full_residual_upper_bound_claim": False,
        "lean_verification_claim": False
    }
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()

