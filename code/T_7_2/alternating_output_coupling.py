#!/usr/bin/env python3
"""Prepare the conditional odd-output union packet for normalized T7 tails.

The actual alternating slices give odd-output support at least nine,
at least ten when an equal-input tail has nonzero odd output, and at
least eleven when all seven equal-input query triggers hold. This
generator creates an unapproved candidate. Complete joint Lean and
independent gate/literal verification are required before insertion.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INPUT_VARIABLES = 12352
ODD_COORDINATES = (1, 3, 5)
QUERY_MASKS = (2, 8, 10, 32, 34, 40, 42)


def coupling_packet():
    variable = INPUT_VARIABLES
    clauses = []

    def allocate(count):
        nonlocal variable
        block = list(range(variable + 1, variable + count + 1))
        variable += count
        return block

    def primary(offset, tail, bit):
        return offset + 7 * (tail + 2) + bit

    def conjunction(flag, inputs):
        clauses.extend([[-flag, value] for value in inputs])
        clauses.append([flag] + [-value for value in inputs])

    def disjunction(flag, inputs):
        clauses.extend([[-value, flag] for value in inputs])
        clauses.append([-flag] + list(inputs))

    def xor(flag, first, second):
        clauses.extend([[first, second, -flag], [first, -second, flag],
                        [-first, second, flag], [-first, -second, -flag]])

    equal_bits = allocate(90)
    equal_words = allocate(15)
    parity_flags = {q: allocate(15) for q in (10, 34, 40, 42)}
    equal_active = {q: allocate(15) for q in QUERY_MASKS}
    triggers = allocate(7)
    odd_union = allocate(15)
    some_trigger = allocate(1)[0]

    for tail in range(15):
        for bit in range(6):
            first = primary(1, tail, bit)
            second = primary(120, tail, bit)
            flag = equal_bits[6 * tail + bit]
            clauses.extend([[first, second, flag], [first, -second, -flag],
                            [-first, second, -flag], [-first, -second, flag]])
    for tail in range(15):
        conjunction(equal_words[tail], equal_bits[6 * tail:6 * tail + 6])

    for q in (10, 34, 40, 42):
        for tail in range(15):
            if q == 10:
                first, second = primary(239, tail, 1), primary(239, tail, 3)
            elif q == 34:
                first, second = primary(239, tail, 1), primary(239, tail, 5)
            elif q == 40:
                first, second = primary(239, tail, 3), primary(239, tail, 5)
            else:
                first, second = parity_flags[10][tail], primary(239, tail, 5)
            xor(parity_flags[q][tail], first, second)

    for q in QUERY_MASKS:
        for tail in range(15):
            if q in (2, 8, 32):
                query = primary(239, tail, q.bit_length() - 1)
            else:
                query = parity_flags[q][tail]
            conjunction(equal_active[q][tail], [equal_words[tail], query])
    for index, q in enumerate(QUERY_MASKS):
        disjunction(triggers[index], equal_active[q])
    for tail in range(15):
        disjunction(odd_union[tail], [primary(239, tail, bit) for bit in ODD_COORDINATES])
    disjunction(some_trigger, triggers)
    assert len(clauses) == 1200 and sum(map(len, clauses)) == 3314

    for positions in itertools.combinations(range(15), 7):
        clauses.append([odd_union[tail] for tail in positions])
    for positions in itertools.combinations(range(15), 6):
        clauses.append([-some_trigger] + [odd_union[tail] for tail in positions])
    for positions in itertools.combinations(range(15), 5):
        clauses.append([-flag for flag in triggers] + [odd_union[tail] for tail in positions])
    assert variable == 12645
    assert len(clauses) == 15643 and sum(map(len, clauses)) == 119430
    assert all(0 < abs(literal) <= variable for clause in clauses for literal in clause)
    return {
        'name': 'alternating_output_coupling', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': INPUT_VARIABLES, 'variables': variable, 'clauses': clauses,
        'lean_verified': False,
        'auxiliary_layout': {
            'equal_bits_tail_major_bit_major': equal_bits,
            'equal_words_tail_major': equal_words,
            'output_parity_query_major': parity_flags,
            'equal_input_and_active_query_major': equal_active,
            'query_existence_triggers': triggers,
            'odd_output_union_tail_major': odd_union,
            'some_query_trigger': some_trigger,
        },
        'scope': 'On the same fifteen normalized tails, exactly define six-bit '
                 'input equality, seven actual odd output queries, their '
                 'equal-input existential triggers and odd-output OR. '
                 'Odd-output support is at least nine unconditionally, at '
                 'least ten if any trigger holds, and at least eleven if all '
                 'seven triggers hold. Allocate 293 new auxiliary variables; '
                 'preserve all original primaries and all nine prior packet '
                 'assignments. Production use requires full joint Lean '
                 'extension and independent complete gate/literal binding.',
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
    packet = coupling_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'input_variables': INPUT_VARIABLES, 'variables': packet['variables'],
                      'clauses': len(packet['clauses']), 'literal_count': 119430,
                      'new_variables': 293, 'definition_clauses': 1200}))


if __name__ == '__main__':
    main()
