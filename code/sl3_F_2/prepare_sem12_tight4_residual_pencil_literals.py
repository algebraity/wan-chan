"""Prepare immutable packed pencil inputs; no Lean, solver or admission claim."""
import argparse
import hashlib
import json
from datetime import datetime, timezone
from itertools import product
from pathlib import Path

ROOT = Path('/hdd/math/sl3_tensor_rank')
FRAMES = Path('proofs/sl3_F_2/rank4_tight_frames18/frames.json')
COVER = Path('proofs/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18/data.json')
Q, Z = [1, 4, 128], [2, 8, 16, 32]


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def matrix3(v):
    basis = [1 << p for p in [1, 2, 3, 5, 6, 7]] + [17, 272]
    result = 0
    for i, b in enumerate(basis):
        if v >> i & 1:
            result ^= b
    return result


def multiply3(a, b):
    return sum((sum((a >> (3*i+k) & 1) * (b >> (3*k+j) & 1)
                    for k in range(3)) & 1) << (3*i+j)
               for i, j in product(range(3), repeat=2))


def tau(a, b, c):
    a, b, c = map(matrix3, (a, b, c))
    abc = multiply3(multiply3(a, b) ^ multiply3(b, a), c)
    return ((abc >> 0) ^ (abc >> 4) ^ (abc >> 8)) & 1


def rank(vectors):
    pivots = {}
    for value in vectors:
        while value:
            p = value.bit_length() - 1
            if p in pivots:
                value ^= pivots[p]
            else:
                pivots[p] = value
                break
    return len(pivots)


def packed_product(a, c):
    return sum(((a >> i & 1) * (c >> j & 1)) << (4*i+j)
               for i, j in product(range(4), repeat=2))


def rows(n):
    return [(n >> (4*i)) & 15 for i in range(4)]


def columns(n):
    return [sum(((n >> (4*i+j)) & 1) << i for i in range(4)) for j in range(4)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    out = ROOT / args.output
    assert not out.exists()
    raw = {p: (ROOT / p).read_bytes() for p in [FRAMES, COVER]}
    frames = next(c for c in json.loads(raw[FRAMES])['cases'] if c['x'] == 64)['representatives']
    old = json.loads(raw[COVER])
    assert len(frames) == 59 and old['tested_frame_pencils'] == 241664
    tags = old['stacked_rank4_minor_hex']
    assert len(tags) == 241664 * 5
    target = [sum(tau(z1, q, z2) << (4*i+j)
                  for i, z1 in enumerate(Z) for j, z2 in enumerate(Z)) for q in Q]
    frame_records, survivors, positive = [], [], 0
    for fi, frame in enumerate(frames):
        small = [[sum(((v >> (z.bit_length()-1)) & 1) << i for i, z in enumerate(Z))
                  for v in frame[key]] for key in ['B', 'C']]
        pair = [packed_product(a, c) for a, c in zip(*small)]
        subset = []
        for bits in range(16):
            v = 0
            for i, p in enumerate(pair):
                if bits >> i & 1:
                    v ^= p
            subset.append(v)
        frame_records.append(dict(first_full=frame['B'], third_full=frame['C'],
                                  first_Z=small[0], third_Z=small[1],
                                  original_pair_products=pair, all16_original_subset_sums=subset))
        for code, bits in enumerate(product(range(16), repeat=3)):
            ns = [t ^ subset[b] for t, b in zip(target, bits)]
            tag_at = 5 * (4096*fi + code)
            tag = int(tags[tag_at:tag_at+5], 16)
            rr = [v for n in ns for v in rows(n)]
            cc = [v for n in ns for v in columns(n)]
            if tag:
                axis, ids = tag >> 16, [(tag >> (4*k)) & 15 for k in range(4)]
                assert axis in [0, 1] and len(set(ids)) == 4 and max(ids) < 12
                supplied = rr if axis == 0 else cc
                assert rank([supplied[i] for i in ids]) == 4
                positive += 1
            else:
                assert rank(rr) == rank(cc) == 3
                survivors.append(dict(frame=fi, Kbits=list(bits), N=ns,
                                      profile=[rank(rows((ns[0] if q & 1 else 0) ^
                                          (ns[1] if q & 2 else 0) ^
                                          (ns[2] if q & 4 else 0))) for q in range(1, 8)]))
    assert positive == 241625 and len(survivors) == 39
    assert survivors == old['all39_lowrank_pencils']
    for p, before in raw.items():
        assert (ROOT / p).read_bytes() == before
    result = dict(status='PYTHON_ONLY_PACKED241664_RESIDUAL_PENCIL_INPUT_PREPARATION_NO_LEAN_CLAIM',
                  stopped_utc=datetime.now(timezone.utc).isoformat(),
                  input_sha256={str(p): sha(b) for p, b in raw.items()},
                  preparation_source_sha256=sha(Path(__file__).read_bytes()),
                  actual_3x3_basis_matrix_codes=[2, 4, 8, 32, 64, 128, 17, 272],
                  quotient_rows=Q, offradical_rows=Z, actual_packed_target_slices=target,
                  frame_records=frame_records, stacked_rank4_minor_hex=tags,
                  exact39_lowrank_pencils=survivors, tested_original_pencils=241664,
                  positive_stacked4_minors=positive, lowrank_both_exact3=39,
                  zero_and_repeated_original_projected_columns_retained=True,
                  all4096_original_K_evaluation_choices_per_frame_retained=True,
                  lean_finite_cover_proved=False, actual_frame_normalization_proved=False,
                  original_verifier_called=False, compiler_calls=0, solver_calls=0,
                  cnf_written=False, production_changed=False, global_rank_claim=None)
    out.mkdir(parents=True)
    destination = out / 'preparation.json'
    destination.write_text(json.dumps(result, separators=(',', ':')) + '\n')
    print(json.dumps(dict(path=str(destination.relative_to(ROOT)), sha256=sha(destination.read_bytes()),
                          positive_minors=positive, lowrank_controls=len(survivors),
                          actual_target_slices=target, lean_claim=False)))


if __name__ == '__main__':
    main()
