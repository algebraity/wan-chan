#!/usr/bin/env python3
"""Emit four exact XOR/support families on normalized T_7(2) outputs.

Query order is 65,72,80,96, each requiring six true flags among fifteen
tails. Formal and literal approval is required before production insertion.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
QUERIES = (65, 72, 80, 96)
LOW_BITS = (0, 3, 4, 5)


def small_output_packet():
    clauses = []
    for query, low_bit in enumerate(LOW_BITS):
        flags = []
        for tail in range(15):
            x = 239 + 7 * (tail + 2) + low_bit
            y = 239 + 7 * (tail + 2) + 6
            flag = 12293 + 15 * query + tail
            flags.append(flag)
            clauses.extend(([x, y, -flag], [x, -y, flag],
                            [-x, y, flag], [-x, -y, -flag]))
        clauses.extend([flags[s] for s in positions]
                       for positions in itertools.combinations(range(15), 10))
    assert len(clauses) == 12252 and sum(map(len, clauses)) == 120840
    return {
        'name': 'residual_small_output_support', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12292, 'variables': 12352, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Four queries in order 65,72,80,96. Each tail flag is '
                 'exactly W[low_bit] XOR W[6], with low bits 0,3,4,5. '
                 'Each family has fifteen exact XOR gates and every '
                 'ten-position positive clause (support at least six). '
                 'The joint theorem retains input caps and all earlier packets.',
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
    packet = small_output_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'], 'clauses': 12252,
                      'literal_count': 120840, 'queries': QUERIES}))


if __name__ == '__main__':
    main()
