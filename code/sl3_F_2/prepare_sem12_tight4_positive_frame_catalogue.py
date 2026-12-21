"""Prepare positive full-frame/kernel witnesses; no Lean/solver/admission claim."""
from pathlib import Path
from itertools import permutations
from collections import Counter
import argparse, datetime, hashlib, json

ROOT = Path('/hdd/math/sl3_tensor_rank')
CATALOGUE = Path('proofs/sl3_F_2/rank4_tight_frames18/frames.json')

def sha_bytes(data):
    return hashlib.sha256(data).hexdigest()

def parity(x):
    return x.bit_count() & 1

def span_rank(columns):
    pivots = {}
    for value in columns:
        while value:
            pivot = value.bit_length() - 1
            if pivot in pivots:
                value ^= pivots[pivot]
            else:
                pivots[pivot] = value
                break
    return len(pivots)

def image(columns, value):
    result = 0
    for i, column in enumerate(columns):
        if value >> i & 1:
            result ^= column
    return result

def lift(value):
    return sum(((value >> i) & 1) << j for i, j in enumerate((1, 3, 4, 5)))

def project(value):
    return sum(((value >> j) & 1) << i for i, j in enumerate((1, 3, 4, 5)))

def covector(images, value):
    return sum(parity(value & column) << i for i, column in enumerate(images))

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    out = ROOT / args.output
    assert not out.exists()
    source_bytes = (ROOT / CATALOGUE).read_bytes()
    data = json.loads(source_bytes)
    case = next(c for c in data['cases'] if c['x'] == 64)
    assert len(case['coverage']) == 840 and len(case['representatives']) == 59
    assert len(case['stabilizers']) == 12
    cover = {tuple(record['B']): record for record in case['coverage']}
    reps = {tuple(record['B']): (i, record) for i, record in enumerate(case['representatives'])}
    perms = list(permutations(range(4)))
    perm_index = {value: i for i, value in enumerate(perms)}
    records = []
    census = Counter()
    rep_census = Counter()
    for code in range(65536):
        small = [(code >> (4*t)) & 15 for t in range(4)]
        rank = span_rank(small)
        if rank < 4:
            kernel = next(k for k in range(1, 16) if image(small, k) == 0)
            assert kernel != 0 and image(small, kernel) == 0
            records.append([kernel, 0, 0])
            census['nonzero_original_kernel_witnesses'] += 1
            continue
        original_a = list(map(lift, small))
        order = sorted(range(4), key=original_a.__getitem__)
        record = cover[tuple(original_a[t] for t in order)]
        original_c = [0] * 4
        for sorted_index, original_index in enumerate(order):
            original_c[original_index] = record['C'][sorted_index]
        assert all(lift(project(v)) == v for v in original_a + original_c)
        for i, expected in enumerate(case['matrix_rows']):
            row = 0
            for a, c in zip(original_a, original_c):
                if a >> i & 1:
                    row ^= c
            assert row == expected
        representative_index, representative = reps[tuple(record['representative_B'])]
        shared_permutation = tuple(order[t] for t in record['slot_permutation'])
        assert sorted(shared_permutation) == list(range(4))
        symmetry_index = record['stabilizer_index']
        swap = bool(record['swap_opposite_modes'])
        symmetry = case['stabilizers'][symmetry_index]
        first = original_c if swap else original_a
        third = original_a if swap else original_c
        assert [covector(symmetry, first[t]) for t in shared_permutation] == representative['B']
        assert [covector(symmetry, third[t]) for t in shared_permutation] == representative['C']
        c_code = sum(project(v) << (4*t) for t, v in enumerate(original_c))
        witness = 1 + (((representative_index * 12 + symmetry_index) * 2 + int(swap)) * 24
                       + perm_index[shared_permutation])
        records.append([0, c_code, witness])
        census['same_original_paired_full_frame_witnesses'] += 1
        rep_census[representative_index] += 1
    assert len(records) == 65536
    assert census == {'nonzero_original_kernel_witnesses': 45376,
                      'same_original_paired_full_frame_witnesses': 20160}
    assert set(rep_census) == set(range(59))
    assert (ROOT / CATALOGUE).read_bytes() == source_bytes
    result = dict(status='PYTHON_ONLY_COMPLETE_POSITIVE_FRAME_CATALOGUE_PREPARATION_NO_LEAN_CLAIM',
                  stopped_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                  input_sha256={str(CATALOGUE): sha_bytes(source_bytes)},
                  preparation_source_sha256=sha_bytes(Path(__file__).read_bytes()),
                  coordinate_positions=[1, 3, 4, 5], canonical_center=64,
                  actual_slice_rows=case['matrix_rows'], symmetry_images=case['stabilizers'],
                  representative_full_pairs=case['representatives'], shared_permutations=perms,
                  code_witness_records=records, exact_census=dict(census),
                  representative_census=dict(sorted(rep_census.items())),
                  source_column_order_retained_in_partner_code=True,
                  one_common_permutation_for_both_full_families=True,
                  zero_repeated_columns_retained_in_singular_branch=True,
                  future_lean_and_actual_catalogue_bridge_pending=True,
                  production_changed=False, solver_calls=0, cnf_written=False,
                  global_rank_claim=None, extension_field_catalogue_claim=False)
    out.mkdir(parents=True)
    destination = out / 'preparation.json'
    destination.write_text(json.dumps(result, separators=(',', ':')) + '\n')
    print(json.dumps(dict(path=str(destination.relative_to(ROOT)),
                          sha256=sha_bytes(destination.read_bytes()), exact_census=dict(census),
                          byte_count=destination.stat().st_size, lean_claim=False)))

if __name__ == '__main__':
    main()
