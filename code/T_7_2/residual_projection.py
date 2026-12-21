#!/usr/bin/env python3
"""Emit the closed residual-projection packet for ordinary T_7(2).

The packet requires the preceding bilateral normalization. Generation alone
does not approve insertion; its Lean theorem and exact literals need review.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def projection_packet():
    # U: 1..119; V: 120..238; W: 239..357. Tail s is slot s+2.
    clauses = [
        [239 + 7 * (s + 2) + bit for s in positions for bit in range(6)]
        for positions in itertools.combinations(range(15), 3)
    ]
    assert len(clauses) == 455 and sum(map(len, clauses)) == 8190
    return {
        'name': 'residual_projection_support', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12292, 'variables': 12292, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Every three tail positions contain a nonzero low-six-bit '
                 'output. This extends the same final formula satisfying the '
                 'bilateral shape, fourteen comparators and original circuit. '
                 'The proof uses the closed analytic T6 lower bound thirteen.',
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
    packet = projection_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'],
                      'clauses': len(packet['clauses']), 'literal_count': 8190}))


if __name__ == '__main__':
    main()
