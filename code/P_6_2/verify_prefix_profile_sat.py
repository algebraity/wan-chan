#!/usr/bin/env python3
"""Recheck a saved necessary-profile SAT model against every original clause.

This checks satisfiability of the joint prefix/output condition. It neither
constructs input factors nor establishes any tensor-rank bound.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from prefix_profile_reconstruct import ROOT, reconstruct_prefix_profile
from prefix_refined_output_profile import encode_prefix_profile, check_prefix_profile


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def verify(manifest_path, model_path, witness_path):
    manifest = json.loads(manifest_path.read_text())
    if manifest.get('status') != 'PROFILE_SAT_VERIFIED' or not manifest.get('stopped_utc'):
        raise ValueError('manifest is not a completed checked profile SAT result')
    cnf, reconstruction, _ = reconstruct_prefix_profile(manifest)
    if (manifest.get('decisive_epoch'), manifest.get('decisive_variables'),
            manifest.get('decisive_clauses')) != (0, cnf.variables, len(cnf.clauses)):
        raise ValueError('saved model does not have the reconstructed decisive input')
    if manifest['constraint_packets']:
        raise ValueError('this saved witness is for the original profile only')
    model = json.loads(model_path.read_text())
    if (model.get('source_algebra'), model.get('tensor')) != (
            'P_6_2', 'prefix_refined_output_weight_profile'):
        raise ValueError('model belongs to another problem')
    _, prefixes, rows = encode_prefix_profile()
    checked = check_prefix_profile(cnf, prefixes, rows, model['model'])
    # JSON object keys convert the integer coordinate words to strings.
    checked = json.loads(json.dumps(checked))
    witness = json.loads(witness_path.read_text())
    if checked != witness:
        raise ValueError('saved mathematical witness differs from the checked model')
    return {
        'status': 'SAVED_PREFIX_PROFILE_SAT_RECHECKED',
        'source_algebra': 'P_6_2',
        'tensor': 'prefix_refined_output_weight_profile',
        'manifest_sha256': sha256(manifest_path),
        'model_sha256': sha256(model_path),
        'witness_sha256': sha256(witness_path),
        'cnf_sha256': reconstruction['cnf_sha256'],
        'variables_checked': cnf.variables,
        'original_clauses_checked': len(cnf.clauses),
        'unconditional_weights_checked': len(checked['weights']),
        'conditional_bounds_checked': checked['conditional_bounds_checked'],
        'prefix_words': checked['prefix_words'],
        'output_words': checked['output_words'],
        'checker_sha256': sha256(Path(__file__).resolve()),
        'reconstruction_checker_sha256': sha256(ROOT / 'code/P_6_2/prefix_profile_reconstruct.py'),
        'scope': 'Necessary prefix/output condition only; no tensor formula or rank bound',
    }


def main():
    base = ROOT / 'results/P_6_2/prefix_refined_output_profile'
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, default=base / 'status.json')
    parser.add_argument('--model', type=Path, default=base / 'sat_model.json')
    parser.add_argument('--witness', type=Path, default=base / 'witness.json')
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    report = verify(args.manifest, args.model, args.witness)
    contents = json.dumps(report, indent=2) + '\n'
    if args.output:
        temporary = args.output.with_suffix(args.output.suffix + '.tmp')
        temporary.write_text(contents)
        temporary.replace(args.output)
    print(contents, end='')


if __name__ == '__main__':
    main()
