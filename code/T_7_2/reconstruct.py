#!/usr/bin/env python3
"""Reconstruct recorded T7 original clauses from public literal certificates.

This checks integer input identity and public mathematical bindings. It
performs no solver run, new Lean compilation or tensor-rank certification.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import ROOT, encode

KEYS = {'name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
        'input_variables', 'variables', 'clauses'}


def digest(contents):
    return hashlib.sha256(contents).hexdigest()


def public_file(name):
    path = (ROOT / name).resolve()
    if not path.is_relative_to(ROOT) or path.is_relative_to(ROOT / '.work'):
        raise ValueError('A mathematical artifact must be a public repository file.')
    if not path.is_file():
        raise ValueError(f'Missing public artifact: {name}')
    return path


def read_bound(name, expected):
    path = public_file(name)
    contents = path.read_bytes()
    if digest(contents) != expected:
        raise ValueError(f'Public artifact changed: {name}')
    return json.loads(contents)


def target(data):
    return (data.get('tensor'), data.get('field'), data.get('dimension'),
            data.get('output_dimension'), data.get('rank')) == ('truncated', 2, 7, 7, 17)


def reconstruct(manifest, *, epoch=None, packet_directory=None):
    if manifest.get('algebra') != 'T_7_2' or not target(manifest):
        raise ValueError('Manifest does not describe ordinary truncated T7/r17.')
    if manifest.get('tensor_dimensions') != [7, 7, 7]:
        raise ValueError('Incorrect tensor dimensions.')
    if manifest.get('primary_variables') != 357:
        raise ValueError('Incorrect ordinary input/output primary allocation.')
    for table in ('baseline_artifact_sha256', 'implementation_sha256'):
        if not manifest.get(table):
            raise ValueError('The manifest lacks the accepted baseline commitments.')
        for name, expected in manifest[table].items():
            if digest(public_file(name).read_bytes()) != expected:
                raise ValueError(f'Original baseline artifact changed: {name}')
    entries = manifest['constraint_packets']
    for index, entry in enumerate(entries, 1):
        if entry['epoch'] != index or Path(entry['file']).name != entry['file']:
            raise ValueError('Invalid packet epoch or filename.')
    if epoch is None:
        epoch = manifest.get('decisive_epoch', len(entries))
    if type(epoch) is not int or not 0 <= epoch <= len(entries):
        raise ValueError('Requested epoch is outside the recorded search.')
    cnf, _ = encode(7, 17)
    base_hash = digest(cnf.dimacs().encode())
    if base_hash != manifest.get('base_cnf_sha256', manifest.get('cnf_sha256')):
        raise ValueError('Baseline clause identity differs from the recorded target.')
    receipts = {}
    for path in sorted((ROOT / 'results/T_7_2/rank17').glob('*_injection.json')):
        value = json.loads(path.read_text())
        number = value['epoch']
        if number in receipts:
            raise ValueError('Multiple public insertion receipts for one epoch.')
        receipts[number] = (path, value)
    reports = []
    for number, entry in enumerate(entries[:epoch], 1):
        if number not in receipts:
            raise ValueError(f'Missing public insertion receipt for epoch {number}.')
        receipt_path, receipt = receipts[number]
        if not target(receipt) or receipt['applied_packet_sha256'] != entry['sha256']:
            raise ValueError('Receipt does not identify the applied packet.')
        if receipt['added_clauses'] != entry['clauses']:
            raise ValueError('Recorded added-clause counts differ.')
        packet = read_bound(receipt['literal_certificate'], receipt['literal_certificate_sha256'])
        if set(packet) != KEYS or not target(packet):
            raise ValueError('Mathematical certificate has another scope or extra fields.')
        mathematical = digest(json.dumps(packet, sort_keys=True, separators=(',', ':')).encode())
        if mathematical != receipt['mathematical_packet_sha256']:
            raise ValueError('Mathematical packet digest differs.')
        binding = read_bound(receipt['independent_binding'], receipt['independent_binding_sha256'])
        if not binding['status'].startswith('INDEPENDENT_T7_') or not binding['status'].endswith('_PASSED'):
            raise ValueError('Independent packet binding did not pass.')
        if binding['mathematical_packet_sha256'] != mathematical:
            raise ValueError('Independent binding covers different clauses.')
        for name, expected in binding['artifact_sha256'].items():
            if digest(public_file(name).read_bytes()) != expected:
                raise ValueError(f'Independent mathematical artifact changed: {name}')
        read_bound(receipt['formal_audit'], receipt['formal_audit_sha256'])
        generator = public_file(receipt['constraint_generator'])
        if digest(generator.read_bytes()) != receipt['constraint_generator_sha256']:
            raise ValueError('Packet generator source changed.')
        if packet['input_variables'] != cnf.variables:
            raise ValueError('Packet begins at another variable allocation.')
        maximum = packet['variables']
        if type(maximum) is not int or maximum < cnf.variables:
            raise ValueError('Invalid maximum variable.')
        clauses = packet['clauses']
        if not isinstance(clauses, list) or len(clauses) != entry['clauses']:
            raise ValueError('Packet clause count differs.')
        if any(not isinstance(c, list) or any(type(v) is not int or not v or abs(v) > maximum
                                             for v in c) for c in clauses):
            raise ValueError('Invalid original literal.')
        if packet_directory is not None:
            original = (packet_directory / entry['file']).read_bytes()
            if digest(original) != entry['sha256']:
                raise ValueError('Retained approved packet bytes differ.')
            original_data = json.loads(original)
            if not all(original_data[k] == packet[k] for k in KEYS):
                raise ValueError('Applied and public mathematical clauses differ.')
        cnf.variables = maximum
        cnf.clauses.extend(clauses)
        if (cnf.variables, len(cnf.clauses)) != (receipt['variables'], receipt['clauses']):
            raise ValueError('Receipt strengthened-circuit counts differ.')
        epoch_hash = digest(cnf.dimacs().encode())
        hashes = [value for key, value in receipt.items() if key.endswith('_dimacs_sha256')]
        if hashes != [epoch_hash]:
            raise ValueError('Receipt strengthened-circuit hash differs.')
        reports.append({'epoch': number, 'applied_packet_sha256': entry['sha256'],
            'mathematical_packet_sha256': mathematical, 'clauses': len(clauses),
            'insertion_receipt': str(receipt_path.relative_to(ROOT)),
            'insertion_receipt_sha256': digest(receipt_path.read_bytes()),
            'literal_certificate': receipt['literal_certificate'],
            'literal_certificate_sha256': receipt['literal_certificate_sha256'],
            'independent_binding': receipt['independent_binding'],
            'independent_binding_sha256': receipt['independent_binding_sha256']})
    if epoch == len(entries) and (cnf.variables, len(cnf.clauses)) != (
            manifest['variables'], manifest['clauses']):
        raise ValueError('Current reconstructed counts differ from the manifest.')
    if epoch == manifest.get('decisive_epoch') and (cnf.variables, len(cnf.clauses)) != (
            manifest['decisive_variables'], manifest['decisive_clauses']):
        raise ValueError('Decisive reconstructed counts differ from the manifest.')
    return cnf, {'status': 'EXACT_ORIGINAL_CLAUSE_RECONSTRUCTION_CHECKED',
        'algebra': 'T_7_2', 'tensor': 'truncated', 'field': 2,
        'dimension': 7, 'output_dimension': 7, 'rank': 17, 'epoch': epoch,
        'variables': cnf.variables, 'clauses': len(cnf.clauses),
        'base_cnf_sha256': base_hash, 'cnf_sha256': digest(cnf.dimacs().encode()),
        'constraint_packets': reports, 'retained_approved_packet_bytes_also_checked': packet_directory is not None,
        'scope': 'Exact original integer clauses and public mathematical bindings; no solver conclusion or new Lean compilation.'}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, default=ROOT / 'results/T_7_2/rank17/status.json')
    parser.add_argument('--epoch', type=int)
    parser.add_argument('--packets', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    output = args.output.resolve()
    if not output.is_relative_to(ROOT / '.work') or output.exists():
        parser.error('Choose a new ignored .work output path.')
    contents = args.manifest.read_bytes()
    _, report = reconstruct(json.loads(contents), epoch=args.epoch, packet_directory=args.packets)
    report['search_manifest_sha256'] = digest(contents)
    report['reconstruction_source_sha256'] = digest(Path(__file__).read_bytes())
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ('status', 'epoch', 'variables', 'clauses', 'cnf_sha256')}))


if __name__ == '__main__':
    main()
