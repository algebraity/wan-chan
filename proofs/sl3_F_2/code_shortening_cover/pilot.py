"""Generate small shortening covers; every discarded child has a witness."""
from itertools import product
from pathlib import Path
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent


def span(rows):
    words = {0}
    for row in rows:
        words |= {word ^ row for word in words}
    return words


def invertible_maps(k):
    return [rows for rows in product(range(1, 1 << k), repeat=k)
            if len(span(rows)) == 1 << k]


def free_positions(rows, n):
    pivots = {}
    for row in rows:
        value = row
        while value:
            p = value.bit_length() - 1
            if p in pivots:
                value ^= pivots[p]
            else:
                pivots[p] = value
                break
    assert len(pivots) == len(rows)
    return [i for i in range(n) if i not in pivots]


def canonical(rows, n, maps):
    columns = [sum(((row >> j) & 1) << i for i, row in enumerate(rows)) for j in range(n)]
    best = None
    for mapping in maps:
        transformed = [sum(((column & row).bit_count() & 1) << i for i, row in enumerate(mapping))
                       for column in columns]
        permutation = sorted(range(n), key=lambda j: (transformed[j], j))
        key = tuple(transformed[j] for j in permutation)
        if best is None or key < best[0]:
            best = key, mapping, permutation
    key, mapping, permutation = best
    representative = [sum(((column >> i) & 1) << j for j, column in enumerate(key))
                      for i in range(len(rows))]
    return key, representative, list(mapping), permutation


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-dimension", type=int, default=2, choices=[1, 2, 3])
    parser.add_argument("--out", default=str(HERE / "certificate.json"))
    args = parser.parse_args()
    started = time.time()
    stages = [{"dimension": 0, "length": 10, "code_generators": [[]]}]
    covers = []
    for k in range(1, args.max_dimension + 1):
        n = 10 + k
        maps = invertible_maps(k)
        next_codes, index, parent_covers = [], {}, []
        for parent in stages[-1]["code_generators"]:
            free = free_positions(parent, n - 1)
            assert len(free) == 10
            words = sorted(span(parent))
            cases = []
            for mask in range(1024):
                v = sum(((mask >> i) & 1) << j for i, j in enumerate(free))
                bad = next((u for u in words if (v ^ u).bit_count() < 5), None)
                if bad is not None:
                    cases.append({"short_parent_word": bad})
                    continue
                key, representative, mapping, permutation = canonical(parent + [v | (1 << (n - 1))], n, maps)
                if key not in index:
                    index[key] = len(next_codes)
                    next_codes.append(representative)
                cases.append({"child": index[key], "row_basis_map": mapping,
                              "coordinate_permutation": permutation})
            parent_covers.append({"free_positions": free, "cases": cases})
        covers.append({"from_dimension": k - 1, "to_dimension": k, "parents": parent_covers})
        stages.append({"dimension": k, "length": n, "code_generators": next_codes})
    output = {"status": "PILOT_SHORTENING_COVER_GENERATED", "minimum_distance": 6,
              "codimension": 10, "max_dimension": args.max_dimension,
              "stages": stages, "covers": covers,
              "generator_source_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "elapsed_seconds": time.time() - started,
              "catalogue918_completeness_claim": False, "global_tensor_rank_claim": None}
    Path(args.out).write_text(json.dumps(output, separators=(",", ":")) + "\n")
    print(json.dumps({"stage_counts": [len(stage["code_generators"]) for stage in stages],
                      "covered_cosets": sum(1024 * len(cover["parents"]) for cover in covers),
                      "elapsed_seconds": output["elapsed_seconds"], "output": args.out}, indent=2))


if __name__ == "__main__":
    main()
