#!/usr/bin/env python3
"""Run a formally reachable prefix-refined necessary profile.

Reuse the existing persistent profile protocol without changing its frozen
source. Operational records and original CNFs remain under .work. The
complete projection and numeric literal audits are mandatory at launch.
"""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
import profile_search as protocol
from prefix_refined_output_profile import encode_prefix_profile, check_prefix_profile

ROOT = Path(__file__).resolve().parents[2]
AUDIT = 'results/P_6_2/prefix_refined_output_profile_projection/formal_verification.json'
EMITTER = 'lean/P_6_2/prefix_refined_output_profile_projection/emitter_audit.json'
DIRECTORY = 'lean/P_6_2/prefix_refined_output_profile_projection/'
SOURCES = [
    'code/P_6_2/prefix_profile_search.py',
    'code/P_6_2/prefix_refined_output_profile.py',
    'code/P_6_2/all_prefix_conditional_output_support.py',
    'code/P_6_2/profile_search.py',
    'code/P_6_2/output_profile.py',
    'code/P_6_2/output_quotient_tail_support.py',
    'code/P_6_2/profile_row_sorting.py',
    'code/P_6_2/output_profile_parity_lines.py',
    'code/P_6_2/encode.py',
    'code/C_6_2/live_cadical.cpp',
]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def baseline_approval():
    audit = json.loads((ROOT / AUDIT).read_text())
    if audit.get('status') != 'CHECKED':
        raise ValueError('the complete prefix-profile projection is not checked')
    checks = {c['source']: c for c in audit['checks'] + audit['reused_compilations']}
    endpoints = {DIRECTORY + 'Complete.lean', DIRECTORY + 'Projection.lean'}
    if not endpoints <= checks.keys():
        raise ValueError('the full ordinary-formula projection endpoint is missing')
    for name, c in checks.items():
        if digest(ROOT / name) != c['source_sha256']:
            raise ValueError(f'formal dependency changed: {name}')
    emitter = json.loads((ROOT / EMITTER).read_text())
    if emitter.get('status') != 'PREFIX_REFINED_PROFILE_LITERAL_MAPPING_PASS':
        raise ValueError('the complete shifted literal audit is missing')
    for name, expected in emitter['sources_sha256'].items():
        if digest(ROOT / name) != expected:
            raise ValueError(f'profile emitter changed: {name}')
    artifacts = list(checks) + [AUDIT, EMITTER,
        DIRECTORY + 'verification.json', DIRECTORY + 'semantics.md',
        'proofs/P_6_2/prefix_refined_output_profile_projection/proof.md',
        'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json',
        'proofs/P_6_2/output_quotient_tail_support/certificate.json',
    ]
    return {name: digest(ROOT / name) for name in artifacts}


def encode():
    cnf, prefixes, tails = encode_prefix_profile()
    return cnf, (prefixes, tails)


def check(cnf, factors, model):
    prefixes, tails = factors
    return check_prefix_profile(cnf, prefixes, tails, model)


def main():
    original_write = protocol.atomic_json
    def write(path, record):
        if path.name == 'status.json':
            record.update(tensor='prefix_refined_output_weight_profile', prefix_column_count=3,
                          scope='Necessary joint prefix/output data; SAT supplies no tensor decomposition')
            record.setdefault('implementation_sha256', {}).update(
                {name: digest(ROOT / name) for name in SOURCES})
        original_write(path, record)
    protocol.baseline_approval = baseline_approval
    protocol.encode_profile = encode
    protocol.check_profile = check
    protocol.atomic_json = write
    return protocol.main()


if __name__ == '__main__':
    raise SystemExit(main())
