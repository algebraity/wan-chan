#!/usr/bin/env python3
"""Prepare compact input-support unions for the normalized T_7(2) tails.

Actual input-contraction bounds give support at least nine on bits 0,1
and at least eleven on bits 0,1,2, separately in both input families.
Full joint Lean and independent literal review is required for insertion.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BLOCKS = ((2, 7), (3, 5))


def input_union_packet():
    clauses = []
    for first_variable in (1, 120):
        for bit_count, subset_size in BLOCKS:
            for positions in itertools.combinations(range(15), subset_size):
                clauses.append([
                    first_variable + 7 * (s + 2) + bit
                    for s in positions for bit in range(bit_count)
                ])
    assert len(clauses) == 18876 and sum(map(len, clauses)) == 270270
    return {
        'name': 'residual_input_flag_unions', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Separate input-tail support unions: at least nine tails '
                 'have bit 0 or 1, and at least eleven have bit 0, 1 or 2. '
                 'Every seven-tail subset has a true low-two bit; every '
                 'five-tail subset has a true low-three bit. All literals '
                 'are existing positive input primaries. Approval requires '
                 'the actual residual contraction lower bounds and one final '
                 'formula retaining all eight earlier packets, original '
                 'coefficient circuit, comparators and unchanged output flags '
                 'and union. No new variables, gates or flags are allocated.',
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
    packet = input_union_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'], 'clauses': 18876,
                      'literal_count': 270270, 'blocks': BLOCKS}))


if __name__ == '__main__':
    main()
