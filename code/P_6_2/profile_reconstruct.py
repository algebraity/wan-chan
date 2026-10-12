#!/usr/bin/env python3
"""Authenticate the exact originals of the necessary output-profile search."""
import argparse
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from reconstruct import ROOT, authenticate, digest
from output_profile import encode_profile
from profile_row_sorting import profile_row_sorting_packet
from output_profile_parity_lines import profile_parity_lines_packet

GENERATORS = [
    ('0001_row_sorting.json', profile_row_sorting_packet),
    ('0002_parity_lines.json', profile_parity_lines_packet),
]


def reconstruct_profile(manifest, packet_directory=None):
    target = tuple(manifest.get(k) for k in
                   ('source_algebra', 'tensor', 'field', 'dimension', 'column_count'))
    if target != ('P_6_2', 'output_weight_profile', 2, 8, 13):
        raise ValueError('manifest is not the necessary P6 output profile')
    authenticate(manifest['baseline_artifact_sha256'])
    authenticate(manifest['implementation_sha256'])
    cnf, _ = encode_profile()
    base_hash = digest(cnf.dimacs().encode())
    if base_hash != manifest['cnf_sha256'] or manifest['primary_variables'] != 104:
        raise ValueError('recorded profile baseline differs')
    reports, packets = [], []
    for epoch, entry in enumerate(manifest['constraint_packets'], 1):
        if epoch > len(GENERATORS) or entry['epoch'] != epoch:
            raise ValueError('no reviewed generator for this profile epoch')
        name, generate = GENERATORS[epoch - 1]
        if entry['file'] != name:
            raise ValueError('unexpected profile packet order')
        packet = generate(cnf.variables, entry['lean_artifacts'], approved=True)
        contents = (json.dumps(packet) + '\n').encode()
        if digest(contents) != entry['sha256'] or len(packet['clauses']) != entry['clauses']:
            raise ValueError('profile packet differs')
        if packet_directory is not None and (packet_directory / entry['file']).read_bytes() != contents:
            raise ValueError('retained profile packet differs')
        if packet['input_variables'] != cnf.variables:
            raise ValueError('profile packet begins at another allocation')
        if any(type(v) is not int or not v or abs(v) > packet['variables']
               for clause in packet['clauses'] for v in clause):
            raise ValueError('invalid profile packet literal')
        cnf.variables = packet['variables']
        cnf.clauses.extend(packet['clauses'])
        reports.append({'file': entry['file'], 'epoch': epoch, 'sha256': digest(contents),
                        'clauses': len(packet['clauses']),
                        'lean_artifact_sha256': packet['lean_artifact_sha256']})
        packets.append((entry['file'], contents))
    if (cnf.variables, len(cnf.clauses)) != (manifest['variables'], manifest['clauses']):
        raise ValueError('reconstructed profile counts differ')
    report = {'status': 'EXACT_PROFILE_RECONSTRUCTION_CHECKED', 'source_algebra': 'P_6_2',
              'tensor': 'output_weight_profile', 'field': 2, 'dimension': 8,
              'column_count': 13, 'primary_variables': 104, 'variables': cnf.variables,
              'clauses': len(cnf.clauses), 'base_cnf_sha256': base_hash,
              'cnf_sha256': digest(cnf.dimacs().encode()), 'constraint_packets': reports,
              'scope': 'Exact ordered necessary-profile originals; no SAT/UNSAT or rank conclusion'}
    return cnf, report, packets


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path,
                        default=ROOT / 'results/P_6_2/output_profile/status.json')
    parser.add_argument('--packets', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    _, report, _ = reconstruct_profile(json.loads(args.manifest.read_text()), args.packets)
    report['artifact_sha256'] = {
        name: digest((ROOT / name).read_bytes()) for name in
        ('code/P_6_2/profile_reconstruct.py', 'code/P_6_2/reconstruct.py')}
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix('.tmp')
        temporary.write_text(json.dumps(report, indent=2) + '\n')
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
