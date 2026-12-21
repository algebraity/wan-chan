#!/usr/bin/env python3
"""Emit the closed input multiplicity caps on normalized T_7(2) tails.

Each independent input family has at most two occurrences of each mask
4, 5, 6 and 7. Approval requires the joint Lean theorem and literal review.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def input_packet():
    clauses = []
    for first_variable in (1, 120):
        for forbidden in (4, 5, 6, 7):
            for positions in itertools.combinations(range(15), 3):
                clauses.append([
                    (-1 if forbidden & (1 << bit) else 1)
                    * (first_variable + 7 * (s + 2) + bit)
                    for s in positions for bit in range(6)
                ])
    assert len(clauses) == 3640 and sum(map(len, clauses)) == 65520
    return {
        'name': 'residual_input_multiplicities', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12292, 'variables': 12292, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Separate caps of two on masks 4,5,6,7 in each low-six-bit '
                 'tail input family. Every triple has a coordinate difference '
                 'from the forbidden word. Joint approval includes original '
                 'circuit, shape, comparators, projection and monomial bounds. '
                 'Normalization supplies the nonzero input range 1..63.',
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
    packet = input_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'], 'clauses': 3640,
                      'literal_count': 65520}))


if __name__ == '__main__':
    main()
