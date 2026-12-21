#!/usr/bin/env python3
"""Prepare additional input multiplicity clauses for normalized T_7(2).

Each mask 8..63 is proposed to occur at most twice in each input tail
family, using the concrete internal hyperplane-support certificate.
Production insertion requires its complete joint Lean and literal approval.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MASKS = tuple(range(8, 64))


def tail_hyperplane_packet():
    clauses = []
    for first_variable in (1, 120):
        for forbidden in MASKS:
            for positions in itertools.combinations(range(15), 3):
                clauses.append([
                    (-1 if forbidden & (1 << bit) else 1)
                    * (first_variable + 7 * (s + 2) + bit)
                    for s in positions for bit in range(6)
                ])
    assert len(clauses) == 50960 and sum(map(len, clauses)) == 917280
    return {
        'name': 'residual_hyperplane_tail_caps', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': 12352, 'variables': 12352, 'clauses': clauses,
        'lean_verified': False,
        'scope': 'Separate caps of two on each mask 8..63 in each low-six-bit '
                 'tail input family. Every triple has a coordinate difference '
                 'from the forbidden word. Approval requires the actual closed '
                 'internal hyperplane-support theorem and one final formula '
                 'retaining all five earlier packets, including input caps '
                 'and small output XOR flags. No new variables are allocated.',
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
    packet = tail_hyperplane_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'variables': packet['variables'], 'clauses': 50960,
                      'literal_count': 917280, 'masks': MASKS}))


if __name__ == '__main__':
    main()
