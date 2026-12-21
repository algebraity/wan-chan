"""Direct local-cover checker; no canonicalizer or generator imports."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent


def all_sums(rows):
    return {0} if not rows else {
        xor_selection(rows, selection) for selection in range(1 << len(rows))}


def xor_selection(rows, selection):
    value = 0
    for i, row in enumerate(rows):
        if (selection >> i) & 1:
            value ^= row
    return value


def main():
    source = HERE / "certificate.json"
    data = json.loads(source.read_text())
    assert data["minimum_distance"] == 6 and data["codimension"] == 10
    stages = data["stages"]
    assert len(stages) == data["max_dimension"] + 1
    assert stages[0] == {"dimension": 0, "length": 10, "code_generators": [[]]}
    for k, stage in enumerate(stages):
        n = 10 + k
        assert stage["dimension"] == k and stage["length"] == n
        for rows in stage["code_generators"]:
            assert len(rows) == k and all(0 < row < 1 << n for row in rows)
            words = all_sums(rows)
            assert len(words) == 1 << k
            assert all(word == 0 or word.bit_count() >= 6 for word in words)
    count, invalid, mapped = 0, 0, 0
    assert len(data["covers"]) == data["max_dimension"]
    for k, cover in enumerate(data["covers"], 1):
        n = 10 + k
        assert cover["from_dimension"] == k - 1 and cover["to_dimension"] == k
        parents = stages[k - 1]["code_generators"]
        children = stages[k]["code_generators"]
        assert len(cover["parents"]) == len(parents)
        for rows, table in zip(parents, cover["parents"]):
            words = all_sums(rows)
            free = table["free_positions"]
            assert len(free) == len(set(free)) == 10 and all(0 <= j < n - 1 for j in free)
            representatives = [sum(((mask >> i) & 1) << j for i, j in enumerate(free))
                               for mask in range(1024)]
            # Exhaustive quotient coverage, avoiding row-pivot assumptions.
            assert len({v ^ u for v in representatives for u in words}) == 1 << (n - 1)
            assert len(table["cases"]) == 1024
            for v, certificate in zip(representatives, table["cases"]):
                count += 1
                if "short_parent_word" in certificate:
                    u = certificate["short_parent_word"]
                    assert u in words and (v ^ u).bit_count() + 1 < 6
                    invalid += 1
                    continue
                child = certificate["child"]
                assert 0 <= child < len(children)
                permutation = certificate["coordinate_permutation"]
                assert sorted(permutation) == list(range(n))
                mapping = certificate["row_basis_map"]
                assert len(mapping) == k and len(all_sums(mapping)) == 1 << k
                assert all(0 < row < 1 << k for row in mapping)
                extended = rows + [v | (1 << (n - 1))]
                permuted = [sum(((row >> old) & 1) << new for new, old in enumerate(permutation))
                            for row in extended]
                assert [xor_selection(permuted, selection) for selection in mapping] == children[child]
                mapped += 1
    out = {"status": "INDEPENDENT_INITIAL_SHORTENING_COVERS_VERIFIED",
           "certificate_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
           "stage_dimensions": list(range(len(stages))),
           "stage_counts": [len(stage["code_generators"]) for stage in stages],
           "cosets_checked": count, "shortword_witnesses": invalid,
           "explicit_equivalence_witnesses": mapped,
           "canonicalizer_not_trusted": True, "catalogue918_completeness_claim": False,
           "global_tensor_rank_claim": None, "formalization_status": "PENDING"}
    target = HERE / "independent_audit.json"
    target.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=2))


if __name__ == "__main__":
    main()
