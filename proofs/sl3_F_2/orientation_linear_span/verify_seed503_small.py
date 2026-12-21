"""Self-contained replay of the three-equation seed503 obstruction.

Reads only the canonical JSON certificate plus the independently
matrix-derived tensor checker; the scratch source family is not needed.
"""
from pathlib import Path
import importlib.util
import json

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("span_core", HERE / "verify.py")
span = importlib.util.module_from_spec(spec)
spec.loader.exec_module(span)
core = span.core


def main():
    p = json.loads((HERE / "seed503_small_projection.json").read_text())
    A, spaces, slot = p["A"], p["domain_bases"], p["slot"]
    tight, recomputed, floor_failures = span.domains(A)
    assert not floor_failures and spaces == recomputed
    assert slot == 10 and spaces[slot] == [4, 16, 43, 64, 138]
    assert all(len(L) > 2 for L in spaces)
    assert [e["local_functional"] for e in p["equations"]] == [6789129, 7149596, 16235520]
    assert [e["rhs"] for e in p["equations"]] == [0, 1, 1]
    for e in p["equations"]:
        h = int(e["full_tensor_functional_hex"], 16)
        f = e["local_functional"]
        assert core.dot(h, span.TARGET) == e["rhs"]
        for t, (a, L) in enumerate(zip(A, spaces)):
            for i, u in enumerate(L):
                for j, v in enumerate(L):
                    expected = (f >> (i * len(L) + j)) & 1 if t == slot else 0
                    assert core.dot(h, span.outer(a, u, v)) == expected
    for b in range(32):
        for c in range(32):
            matrix = sum(c << (5 * i) for i in range(5) if (b >> i) & 1)
            values = [core.dot(matrix, e["local_functional"]) for e in p["equations"]]
            u = ((b >> 0) ^ (b >> 3)) & 1
            v = ((b >> 2) ^ (b >> 3) ^ (b >> 4)) & 1
            r = ((c >> 0) ^ (c >> 3)) & 1
            s = ((c >> 1) ^ (c >> 2)) & 1
            z = ((c >> 2) ^ (c >> 3) ^ (c >> 4)) & 1
            assert values == [(u * r) ^ (v * s), (u * z) ^ (v * s), v * (r ^ s)]
            assert values != [0, 1, 1]
    print("CHECKED: seed503 excluded by three equations at slot10; all1024 factor pairs including zero checked; no independence or global rank bound used.")


if __name__ == "__main__":
    main()
