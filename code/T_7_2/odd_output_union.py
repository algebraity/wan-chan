#!/usr/bin/env python3
"""Prepare the ten-term odd-output support packet for normalized T7 tails.

Reuse the fifteen exact odd-output OR flags introduced by the alternating
coupling packet. The separate odd-output rank-ten proof must receive a
complete joint Lean and independent literal binding before production use.
New candidates belong under .work and carry no verification approval.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INPUT_VARIABLES = 12645
ODD_OUTPUT_FLAGS = tuple(range(12630, 12645))


def odd_output_packet():
    clauses = [[ODD_OUTPUT_FLAGS[s] for s in positions]
               for positions in itertools.combinations(range(15), 6)]
    assert len(clauses) == 5005
    assert sum(map(len, clauses)) == 30030
    return {
        'name': 'odd_output_rank_ten_union', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': INPUT_VARIABLES, 'variables': INPUT_VARIABLES,
        'clauses': clauses, 'lean_verified': False,
        'scope': 'On the same fifteen normalized tails, the actual degree '
                 '1,3,5 output projection has ordinary rank ten. Reuse all '
                 'fifteen exact odd-output OR flags from the preceding '
                 'alternating coupling packet and require at least ten '
                 'true flags. Preserve all primaries and all preceding '
                 'auxiliary assignments; introduce no variables. Complete '
                 'joint Lean and independent literal binding are required '
                 'before production insertion.',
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
    packet = odd_output_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'input_variables': INPUT_VARIABLES,
                      'variables': INPUT_VARIABLES, 'clauses': 5005,
                      'literal_count': 30030, 'new_variables': 0}))


if __name__ == '__main__':
    main()
