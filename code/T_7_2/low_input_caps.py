#!/usr/bin/env python3
"""Prepare the three remaining normalized input-word multiplicity caps.

Each mask 1, 2 or 3 occurs at most three times among either independent
input tail family. Complete joint Lean and literal review is required
before production insertion.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MASKS = (1, 2, 3)


def low_input_packet():
    clauses = []
    for first_variable in (1, 120):
        for forbidden in MASKS:
            for positions in itertools.combinations(range(15), 4):
                clauses.append([
                    (-1 if forbidden & (1 << bit) else 1)
                    * (first_variable + 7 * (s + 2) + bit)
                    for s in positions for bit in range(6)
                ])
    assert len(clauses) == 8190 and sum(map(len, clauses)) == 196560
    return {
        'name': 'residual_low_input_caps', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Separate caps of three on each mask 1, 2 or 3 in each '
                 'low-six-bit tail input family. Every four-tail subset '
                 'has a coordinate difference from the forbidden word. '
                 'Approval requires the actual internal root covers, '
                 'explicit canonical-prefix subtraction for mask 1, and '
                 'one final formula retaining all seven earlier packets '
                 'including high input caps and the existing output flag '
                 'union. No new variables are allocated.',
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
    packet = low_input_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'], 'clauses': 8190,
                      'literal_count': 196560, 'masks': MASKS}))


if __name__ == '__main__':
    main()
