#!/usr/bin/env python3
"""Regenerate and authenticate every original clause of a P62 epoch."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from constraints import ROOT, encode
from three_evaluations import three_evaluation_packet
from tail_sorting import tail_sorting_packet
from monomial_input_tail_support import monomial_input_tail_support_packet
from nonzero_input_tail_support import nonzero_input_tail_support_packet
from six_rank_output_tail_support import six_rank_output_tail_support_packet
from output_quotient_tail_support import output_quotient_tail_support_packet
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet
from hankel_column_basis_selection import hankel_column_basis_selection_packet
from output_profile_parity_lines import full_output_parity_lines_packet
from hankel_selected_column_coordinates import hankel_selected_column_coordinates_packet
from tail_prefix_product_avoidance import tail_prefix_product_avoidance_packet
from nonzero_hankel_factor_columns import nonzero_hankel_factor_columns_packet
from hankel_output_parity_check_factorization import hankel_output_parity_check_factorization_packet
from prefix_conditional_output_support import prefix_conditional_output_support_packet
from all_prefix_conditional_output_support import all_prefix_conditional_output_support_packet

GENERATORS = [
    ('0001_three_evaluation_shape.json', three_evaluation_packet),
    ('0002_tail_sorting.json', tail_sorting_packet),
    ('0003_monomial_input_tail_support.json', monomial_input_tail_support_packet),
    ('0004_all_nonzero_input_tail_support.json', nonzero_input_tail_support_packet),
    ('0005_six_rank_output_tail_support.json', six_rank_output_tail_support_packet),
    ('0006_output_quotient_tail_support.json', output_quotient_tail_support_packet),
    ('0007_hankel_rank_five_tail_factorization.json', hankel_rank_five_tail_factorization_packet),
    ('0008_hankel_column_basis_selection.json', hankel_column_basis_selection_packet),
    ('0009_output_parity_lines.json', full_output_parity_lines_packet),
    ('0010_hankel_selected_column_coordinates.json', hankel_selected_column_coordinates_packet),
    ('0011_tail_prefix_product_avoidance.json', tail_prefix_product_avoidance_packet),
    ('0012_nonzero_hankel_factor_columns.json', nonzero_hankel_factor_columns_packet),
    ('0013_hankel_output_parity_check_factorization.json', hankel_output_parity_check_factorization_packet),
    ('0014_prefix_conditional_output_support.json', prefix_conditional_output_support_packet),
    ('0015_all_prefix_conditional_output_support.json', all_prefix_conditional_output_support_packet),
]


def digest(contents):
    return hashlib.sha256(contents).hexdigest()


def authenticate(hashes):
    if not hashes:
        raise ValueError('missing recorded artifact hashes')
    for name, expected in hashes.items():
        path = ROOT / name
        if not path.resolve().is_relative_to(ROOT) or digest(path.read_bytes()) != expected:
            raise ValueError(f'recorded artifact differs: {name}')


def reconstruct(manifest, packet_directory=None):
    target = tuple(manifest.get(k) for k in ('algebra','tensor','field',
        'dimension','output_dimension','rank','tensor_dimensions'))
    if target != ('P_6_2','full_polynomial',2,6,11,16,[6,6,11]):
        raise ValueError('manifest is not ordinary full P6/r16 over F2')
    authenticate(manifest['baseline_artifact_sha256'])
    authenticate(manifest['implementation_sha256'])
    cnf, _ = encode(6,16)
    base_hash = digest(cnf.dimacs().encode())
    if base_hash != manifest['cnf_sha256'] or manifest['primary_variables'] != 368:
        raise ValueError('recorded baseline differs from actual target')
    packets, reports = [], []
    for epoch, entry in enumerate(manifest['constraint_packets'],1):
        if epoch > len(GENERATORS) or entry['epoch'] != epoch:
            raise ValueError('no reviewed generator for recorded epoch')
        name, generate = GENERATORS[epoch-1]
        if entry['file'] != name:
            raise ValueError(f'unexpected packet order: {entry["file"]}')
        expected = generate(cnf.variables,entry['lean_artifacts'],approved=True)
        contents = (json.dumps(expected)+'\n').encode()
        if digest(contents) != entry['sha256']:
            raise ValueError(f'packet reproduction mismatch: {name}')
        if packet_directory is not None and (packet_directory/name).read_bytes() != contents:
            raise ValueError(f'retained packet differs: {name}')
        if expected['input_variables'] != cnf.variables:
            raise ValueError('packet starts at another allocation')
        if len(expected['clauses']) != entry['clauses']:
            raise ValueError('packet clause count differs')
        if any(type(v) is not int or not v or abs(v)>expected['variables']
               for c in expected['clauses'] for v in c):
            raise ValueError('invalid generated literal')
        cnf.variables = expected['variables']
        cnf.clauses.extend(expected['clauses'])
        reports.append({'file':name,'epoch':epoch,'sha256':digest(contents),
            'clauses':len(expected['clauses']),
            'lean_artifact_sha256':expected['lean_artifact_sha256']})
        packets.append((name,contents))
    if (cnf.variables,len(cnf.clauses)) != (manifest['variables'],manifest['clauses']):
        raise ValueError('reconstructed counts differ')
    report = {'status':'EXACT_RECONSTRUCTION_CHECKED','algebra':'P_6_2',
        'tensor':'full_polynomial','field':2,'dimension':6,'output_dimension':11,
        'rank':16,'variables':cnf.variables,'clauses':len(cnf.clauses),
        'base_cnf_sha256':base_hash,'cnf_sha256':digest(cnf.dimacs().encode()),
        'constraint_packets':reports,
        'scope':'Exact ordered original clauses and current artifact hashes; no SAT/UNSAT conclusion'}
    return cnf, report, packets


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--manifest',type=Path,default=ROOT/'results/P_6_2/rank16/status.json')
    p.add_argument('--packets',type=Path)
    p.add_argument('--write-packets',type=Path)
    p.add_argument('--output',type=Path)
    args = p.parse_args()
    cnf, report, packets = reconstruct(json.loads(args.manifest.read_text()),args.packets)
    report['artifact_sha256'] = {str(Path(__file__).resolve().relative_to(ROOT)):digest(Path(__file__).read_bytes())}
    if args.write_packets:
        destination = args.write_packets.resolve()
        if not destination.is_relative_to(ROOT/'.work'):
            p.error('generated original inputs belong under repository .work')
        destination.mkdir(parents=True,exist_ok=True)
        for name,contents in packets:
            (destination/name).write_bytes(contents)
    if args.output:
        args.output.parent.mkdir(parents=True,exist_ok=True)
        tmp = args.output.with_suffix('.tmp')
        tmp.write_text(json.dumps(report,indent=2)+'\n')
        tmp.replace(args.output)
    print(json.dumps(report,indent=2))
