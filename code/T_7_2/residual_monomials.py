#!/usr/bin/env python3
"""Emit nineteen monomial support bounds on the normalized T_7(2) residual.

Every clause is positive and uses an original tail factor bit. Mathematical,
Lean, joint-extension and literal approval remain necessary before insertion.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INPUT_THRESHOLDS = (6, 6, 5, 4, 3, 2)
OUTPUT_THRESHOLDS = (1, 2, 3, 4, 5, 6, 5)


def monomial_packet():
    clauses = []
    for first_variable, thresholds in (
        (1, INPUT_THRESHOLDS), (120, INPUT_THRESHOLDS),
        (239, OUTPUT_THRESHOLDS),
    ):
        for bit, lower_bound in enumerate(thresholds):
            for positions in itertools.combinations(range(15), 16 - lower_bound):
                clauses.append([
                    first_variable + 7 * (s + 2) + bit for s in positions
                ])
    assert len(clauses) == 22201
    return {
        'name': 'residual_monomial_support', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12292, 'variables': 12292, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Both residual input families have support thresholds '
                 '[6,6,5,4,3,2]; residual output thresholds are '
                 '[1,2,3,4,5,6,5]. Each bit uses every subset of size '
                 '16 minus its threshold. No auxiliary variables. '
                 'The genuine residual is six by six by seven.',
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    output = args.output.resolve()
    if not output.is_relative_to(ROOT / '.work'):
        parser.error('New unapproved candidates belong under .work.')
    if output.exists():
        parser.error('Choose a new candidate path to preserve previous bytes.')
    packet = monomial_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'],
                      'clauses': len(packet['clauses']),
                      'literal_count': sum(map(len, packet['clauses']))}))


if __name__ == '__main__':
    main()
