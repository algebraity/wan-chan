"""Independent positive coordinate identities for the immutable4284 projected lists."""
from pathlib import Path
from itertools import product
from datetime import datetime, timezone
import argparse
import hashlib
import json

ROOT = Path('/hdd/math/sl3_tensor_rank')
INPUT = ROOT/'proofs/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18/data.json'


def digest_bytes(raw):
    return hashlib.sha256(raw).hexdigest()


def digest_object(value):
    return digest_bytes(json.dumps(value, sort_keys=True, separators=(',', ':')).encode())


def xor_selected(vectors, word):
    result = 0
    for i, value in enumerate(vectors):
        if word >> i & 1:
            result ^= value
    return result


def rank(vectors):
    pivots = {}
    for value in vectors:
        while value:
            bit = value.bit_length()-1
            if bit not in pivots:
                pivots[bit] = value
                break
            value ^= pivots[bit]
    return len(pivots)


def columns(rows, width):
    return [sum((row >> j & 1) << i for i, row in enumerate(rows)) for j in range(width)]


def kernel_relations(generators, width):
    equations = columns(generators, width)
    equations = [row for row in equations if row]
    pivots = []
    for column in range(len(generators)):
        found = next((i for i in range(len(pivots), len(equations))
                      if equations[i] >> column & 1), None)
        if found is None:
            continue
        current = len(pivots)
        equations[current], equations[found] = equations[found], equations[current]
        for i in range(len(equations)):
            if i != current and equations[i] >> column & 1:
                equations[i] ^= equations[current]
        pivots.append(column)
    free = [i for i in range(len(generators)) if i not in pivots]
    relations = [(1 << f) | sum(((equations[i] >> f) & 1) << p
                                for i, p in enumerate(pivots)) for f in free]
    assert rank(relations) == len(free)
    assert all(xor_selected(generators, relation) == 0 for relation in relations)
    return relations, free


def outer(a, b):
    return sum(((a >> i & 1)*(b >> j & 1)) << (3*i+j)
               for i, j in product(range(3), repeat=2))


def cube(q, a, c):
    return sum(((q >> i & 1)*(a >> j & 1)*(c >> k & 1)) << (9*i+3*j+k)
               for i, j, k in product(range(3), repeat=3))


def profile(matrices):
    return [rank([(xor_selected(matrices, bits) >> (3*i)) & 7 for i in range(3)])
            for bits in range(1, 8)]


def positive_identity(generators, relations, free):
    assert len(generators) == 8 and len(relations) == len(free) == 3
    assert rank(generators) == 5
    selector = [sum((slot == original) << i for i, original in enumerate(free)) for slot in range(8)]
    assert [xor_selected(selector, row) for row in relations] == [1, 2, 4]
    projection = [xor_selected(relations, row) for row in selector]
    basis_columns = []
    span = {0: 0}
    for j, value in enumerate(columns(generators, 9)):
        if value in span:
            continue
        basis_columns.append(j)
        span.update({old ^ value: mask ^ (1 << j) for old, mask in list(span.items())})
    assert len(basis_columns) == 5 and len(span) == 32
    wanted_columns = columns([(1 << i) ^ row for i, row in enumerate(projection)], 8)
    coefficient_columns = [span[value] for value in wanted_columns]
    coefficient_rows = columns(coefficient_columns, 9)
    assert len(coefficient_rows) == 9
    product_rows = [xor_selected(coefficient_rows, row) for row in generators]
    assert [a ^ b for a, b in zip(product_rows, projection)] == [1 << i for i in range(8)]
    return dict(pair_rows8x9=generators, relation_rows3x8=relations,
                free_original_slots=free, selector_rows8x3=selector,
                coefficient_rows9x8=coefficient_rows, selected_pair_columns=basis_columns,
                full_identity_I_equals_PQ_plus_SR=True, relation_times_pair_zero=True,
                relation_times_selector_identity=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    out = ROOT/args.output
    assert not out.exists()
    before = INPUT.read_bytes()
    old = json.loads(before)
    volume = sum(1 << (9*i+3*j+k) for i, j, k in product(range(3), repeat=3)
                 if len({i, j, k}) == 3)
    patterns, identities = [], []
    for ma, mc in product(range(1, 8), repeat=2):
        qs = [q for q in range(1, 8) if q not in (ma, mc)]
        core = [(q, q ^ ma, q ^ mc) for q in qs]
        assert rank([cube(*r) for r in core]) == len(core)
        assert xor_selected([cube(*r) for r in core], (1 << len(core))-1) == volume
        if ma == mc:
            lists = [sorted(core+[(q, q ^ ma, q ^ mc)]*2) for q in qs]
            lists += [sorted(core+[(qa, 0, qa ^ mc), (qc, qc ^ ma, 0)])
                      for qa, qc in product(qs, repeat=2)]
            assert len(lists) == 42
        else:
            zero = [(q, 0, q ^ mc) for q in range(1, 8) if q != mc] + \
                   [(q, q ^ ma, 0) for q in range(1, 8) if q != ma] + \
                   [(q, 0, 0) for q in range(1, 8)]
            lists = [sorted(core+[(q, q ^ ma, q ^ mc)]*2+[z]) for q, z in product(qs, zero)]
            assert len(lists) == 95
        for rows in lists:
            assert len(rows) == 8 and sum(not a for q, a, c in rows) <= 1
            assert sum(not c for q, a, c in rows) <= 1
            assert xor_selected([cube(*r) for r in rows], 255) == volume
            pa = [outer(q, c) for q, a, c in rows]
            pc = [outer(q, a) for q, a, c in rows]
            ka, fa = kernel_relations(pa, 9)
            kc, fc = kernel_relations(pc, 9)
            assert len(ka) == len(kc) == 3
            small = [sum((sum((ka[j] >> t & 1)*(kc[k] >> t & 1)*(rows[t][0] >> u & 1)
                              for t in range(8)) % 2) << (3*j+k)
                         for j, k in product(range(3), repeat=2)) for u in range(3)]
            assert rank([x >> (3*i) & 7 for x in small for i in range(3)]) == 3
            assert rank([col for x in small for col in columns([x >> (3*i) & 7 for i in range(3)], 3)]) == 3
            patterns.append(dict(mA=ma, mC=mc, rows=rows, ka=ka, kc=kc, H=small, profile=profile(small)))
            identities.append(dict(first=positive_identity(pa, ka, fa),
                                   third=positive_identity(pc, kc, fc)))
    assert len(patterns) == len(identities) == 4284
    assert digest_object(patterns) == old['projected_patterns_sha256'] == \
        '8f9cf838e2bd9a0506543205de6c18a731568a266b4b393de9027c00eb6e30f9'
    assert INPUT.read_bytes() == before
    result = dict(status='PYTHON_ONLY_POSITIVE_ORIGINAL_KERNEL_COORDINATE_IDENTITIES_NO_LEAN_COVER_CLAIM',
                  stopped_utc=datetime.now(timezone.utc).isoformat(),
                  input_sha256={str(INPUT.relative_to(ROOT)): digest_bytes(before)},
                  preparation_source_sha256=digest_bytes(Path(__file__).read_bytes()),
                  exact_projected_pattern_digest=digest_object(patterns), literal_pattern_count=4284,
                  complete_positive_coordinate_identity_count=8568,
                  projected_patterns=patterns, original_coordinate_identities=identities,
                  all_original_eight_slots_zero_and_repeated_products_retained=True,
                  actual_projected_list_completeness_proved=False,
                  kernel_coordinate_lean_theorem_passed=False,
                  actual_lift_or_six_core_cover_proved=False,
                  old_verifier_imported_or_called=False, compiler_calls=0, solver_calls=0,
                  cnf_written=False, production_changed=False, global_rank_claim=None)
    out.mkdir(parents=True)
    p = out/'preparation.json'
    p.write_text(json.dumps(result, separators=(',', ':'))+'\n')
    print(json.dumps(dict(path=str(p.relative_to(ROOT)), sha256=digest_bytes(p.read_bytes()),
                          patterns=4284, positive_identities=8568, lean_cover_claim=False)))


if __name__ == '__main__':
    main()
