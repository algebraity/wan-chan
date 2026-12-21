#!/usr/bin/env python3
"""Prepare a grouped support constraint on four existing T_7(2) flags.

The proposed bound requires at least eleven of fifteen output tails to
have some existing flag true. It allocates no auxiliary variables.
Production use requires the full joint Lean and independent literal review.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
QUERIES = (65, 72, 80, 96)


def output_union_packet():
    clauses = [
        [12293 + 15 * query + tail for tail in positions for query in range(4)]
        for positions in itertools.combinations(range(15), 5)
    ]
    assert len(clauses) == 3003 and sum(map(len, clauses)) == 60060
    return {
        'name': 'residual_output_flag_union', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Union support at least eleven among fifteen tail outputs, '
                 'using the four existing flags in query order 65,72,80,96. '
                 'Every lexicographic five-tail subset contributes twenty '
                 'positive existing flag literals, in tail then query order. '
                 'Approval must retain all earlier packets, including the '
                 'small output XOR equations and high input tail caps.',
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
    packet = output_union_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'], 'clauses': 3003,
                      'literal_count': 60060, 'existing_queries': QUERIES}))


if __name__ == '__main__':
    main()
