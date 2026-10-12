#!/usr/bin/env python3
"""Reproduce necessary-profile metadata and independent RAM-checker checks."""
import argparse
import copy
from datetime import datetime, timezone
import importlib.util
import json
from pathlib import Path
import resource
import sys

sys.dont_write_bytecode = True
from profile_reconstruct import ROOT, digest, reconstruct_profile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path,
                        default=ROOT / 'results/P_6_2/output_profile/status.json')
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    manifest = json.loads(args.manifest.read_text())
    if not manifest['constraint_packets']:
        parser.error('calibration requires the recorded sorting addition')
    valid = []
    epochs = [(0, 3315, 144040), (1, 3471, 144688)]
    if len(manifest['constraint_packets']) >= 2:
        epochs.append((2, 3471, 183584))
    for epoch, variables, clauses in epochs:
        prefix = copy.deepcopy(manifest)
        prefix['constraint_packets'] = prefix['constraint_packets'][:epoch]
        prefix.update(variables=variables, clauses=clauses)
        _, report, _ = reconstruct_profile(prefix)
        valid.append({'epoch': epoch, 'variables': variables, 'clauses': clauses,
                      'cnf_sha256': report['cnf_sha256']})
    failures = {}
    changes = (
        ('wrong_target', lambda m: m.update(dimension=7)),
        ('changed_baseline_hash', lambda m: m.update(cnf_sha256='0' * 64)),
        ('wrong_primary_count', lambda m: m.update(primary_variables=103)),
        ('changed_clause_count', lambda m: m.update(clauses=m['clauses'] + 1)),
        ('changed_packet_digest', lambda m: m['constraint_packets'][0].update(sha256='0' * 64)),
        ('changed_packet_order', lambda m: m['constraint_packets'][0].update(epoch=2)),
        ('missing_artifact_authentication', lambda m: m.update(baseline_artifact_sha256={})),
        ('changed_implementation_hash', lambda m: m['implementation_sha256'].update(
            {'code/P_6_2/profile_search.py': '0' * 64})))
    for name, change in changes:
        changed = copy.deepcopy(manifest)
        change(changed)
        try:
            reconstruct_profile(changed)
        except ValueError as error:
            failures[name] = {'rejected': True, 'reason': str(error)}
        else:
            raise AssertionError('changed manifest was accepted: ' + name)
    spec = importlib.util.spec_from_file_location(
        'wan_chan_profile_checker_calibration', ROOT / 'code/C_6_2/stream_verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.SCRATCH = ROOT / '.work/agent1/P_6_2/verification-bin'
    checker = shared.rejection_calibration()
    sources = ['code/P_6_2/calibrate_profile_verification.py',
               'code/P_6_2/profile_reconstruct.py', 'code/P_6_2/profile_stream_verify.py',
               'code/P_6_2/reconstruct.py', 'code/C_6_2/rup_check.cpp',
               'code/C_6_2/stream_verify.py', 'code/T_6_2/replay_cadical.cpp']
    report = {'status': 'PROFILE_RECONSTRUCTION_AND_RAM_CHECKER_CALIBRATION_PASS',
              'checked_utc': datetime.now(timezone.utc).isoformat(),
              'valid_profile_epochs': valid, 'invalid_manifest_rejections': failures,
              'independent_checker_calibration': checker,
              'artifact_sha256': {name: digest((ROOT / name).read_bytes()) for name in sources},
              'scope': 'Reconstruction and checker implementation checks only; no profile refutation or rank conclusion'}
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix('.tmp')
        temporary.write_text(json.dumps(report, indent=2) + '\n')
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
