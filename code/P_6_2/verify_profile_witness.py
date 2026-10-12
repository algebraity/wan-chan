#!/usr/bin/env python3
"""Check a concrete necessary profile against every reconstructed original."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from profile_reconstruct import ROOT, reconstruct_profile
from output_profile import encode_profile, check_profile


def model_for_columns(columns):
    if len(columns) != 13 or any(type(w) is not int or not 0 <= w < 256 for w in columns):
        raise ValueError('a profile has thirteen eight-bit integer columns')
    columns = sorted(columns)
    values = {}
    for row, word in enumerate(columns):
        for bit in range(8):
            values[1 + 8 * row + bit] = bool(word >> bit & 1)
        for mask in range(1, 256):
            if mask & (mask - 1):
                variable = 105 + 247 * row + mask - 1 - mask.bit_length()
                values[variable] = bool((word & mask).bit_count() % 2)
    for row, (x, y) in enumerate(zip(columns, columns[1:])):
        values[3316 + 13 * row] = bool((x >> 7 & 1) != (y >> 7 & 1))
        for bit in range(6, 0, -1):
            variable = 3317 + 13 * row + 2 * (6 - bit)
            values[variable] = bool((x >> bit & 1) != (y >> bit & 1))
            values[variable + 1] = (x >> bit) == (y >> bit)
    if set(values) != set(range(1, 3472)):
        raise ValueError('incomplete sorted-profile gate allocation')
    return columns, [v if values[v] else -v for v in range(1, 3472)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path,
                        default=ROOT / 'results/P_6_2/output_profile/status.json')
    parser.add_argument('--witness', required=True, type=Path)
    parser.add_argument('--assignment-output', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    data = json.loads(args.witness.read_text())
    columns, model = model_for_columns(data['columns'])
    manifest = json.loads(args.manifest.read_text())
    cnf, originals, _ = reconstruct_profile(manifest)
    if cnf.variables != 3471:
        raise ValueError('this witness builder uses the unchanged sorted-profile gates')
    _, primary_rows = encode_profile()
    checked = check_profile(cnf, primary_rows, model)
    if checked['columns'] != columns:
        raise ValueError('independent decoded rows differ from witness')
    artifact = {'field': 2, 'profile_dimension': 8, 'column_count': 13,
                'columns': columns, 'variables': cnf.variables,
                'cnf_sha256': originals['cnf_sha256'], 'model': model,
                'scope': 'Necessary output profile only; no tensor decomposition'}
    contents = (json.dumps(artifact, indent=2) + '\n').encode()
    if args.assignment_output:
        args.assignment_output.parent.mkdir(parents=True, exist_ok=True)
        args.assignment_output.write_bytes(contents)
    checked.update(verified_utc=datetime.now(timezone.utc).isoformat(),
                   variables=cnf.variables, clauses=len(cnf.clauses),
                   cnf_sha256=originals['cnf_sha256'],
                   constraint_packet_sha256={p['file']: p['sha256'] for p in originals['constraint_packets']},
                   assignment_sha256=hashlib.sha256(contents).hexdigest(),
                   witness_sha256=hashlib.sha256(args.witness.read_bytes()).hexdigest(),
                   artifact_sha256={name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest() for name in
                       ('code/P_6_2/verify_profile_witness.py', 'code/P_6_2/profile_reconstruct.py',
                        'code/P_6_2/reconstruct.py', 'code/P_6_2/output_profile.py')})
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(checked, indent=2) + '\n')
    print(json.dumps({k: checked[k] for k in
                     ('status', 'variables', 'clauses', 'cnf_sha256', 'columns', 'scope')}, indent=2))


if __name__ == '__main__':
    main()
