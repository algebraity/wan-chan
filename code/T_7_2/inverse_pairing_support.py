#!/usr/bin/env python3
"""Prepare rank-tight inverse-pairing support constraints for T7 tails.

The four actual invertible odd-output slices require six active terms,
or seven if an active constituent has zero inverse pairing. Reuse the
original baseline input-product gates and the existing output parities.
All new candidates are unapproved until their complete joint Lean and
independent literal bindings pass.
"""
import argparse
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INPUT_VARIABLES = 12645
QUERIES = (32, 34, 40, 42)
PARITY_STARTS = {34: 12473, 40: 12488, 42: 12503}
FEATURE_COORDINATES = {
    5: tuple((i, 5 - i) for i in range(6)),
    7: tuple((i, 7 - i) for i in range(2, 6)),
    9: tuple((i, 9 - i) for i in range(4, 6)),
}


def inverse_pairing_packet():
    variable = INPUT_VARIABLES
    clauses = []

    def allocate(count):
        nonlocal variable
        result = list(range(variable + 1, variable + count + 1))
        variable += count
        return result

    def old_pair(tail, first, second):
        return 358 + 49 * (tail + 2) + 7 * first + second

    def output_flag(query, tail):
        if query == 32:
            return 239 + 7 * (tail + 2) + 5
        return PARITY_STARTS[query] + tail

    def xor(flag, first, second):
        clauses.extend([[first, second, -flag], [first, -second, flag],
                        [-first, second, flag], [-first, -second, -flag]])

    feature_states = {}
    for degree in (5, 7, 9):
        width = len(FEATURE_COORDINATES[degree]) - 1
        block = allocate(15 * width)
        feature_states[degree] = [block[s * width:(s + 1) * width]
                                  for s in range(15)]
    pairing_flags = {q: allocate(15) for q in (34, 42, 40)}
    active_zero_pairing = {q: allocate(15) for q in QUERIES}
    triggers = allocate(4)

    for degree in (5, 7, 9):
        for tail in range(15):
            products = [old_pair(tail, i, j)
                        for i, j in FEATURE_COORDINATES[degree]]
            previous = products[0]
            for flag, product in zip(feature_states[degree][tail], products[1:]):
                xor(flag, previous, product)
                previous = flag

    for tail in range(15):
        p5 = feature_states[5][tail][-1]
        p7 = feature_states[7][tail][-1]
        p9 = feature_states[9][tail][-1]
        xor(pairing_flags[34][tail], p5, p9)
        xor(pairing_flags[42][tail], p5, p7)
        xor(pairing_flags[40][tail], pairing_flags[42][tail], p9)

    for query in QUERIES:
        for tail in range(15):
            query_flag = output_flag(query, tail)
            pairing = (feature_states[5][tail][-1] if query == 32
                       else pairing_flags[query][tail])
            active = active_zero_pairing[query][tail]
            clauses.extend([[-active, query_flag], [-active, -pairing],
                            [active, -query_flag, pairing]])
    for index, query in enumerate(QUERIES):
        trigger = triggers[index]
        inputs = active_zero_pairing[query]
        clauses.extend([[-active, trigger] for active in inputs])
        clauses.append([-trigger] + inputs)
    assert len(clauses) == 964 and sum(map(len, clauses)) == 2764

    for query in QUERIES:
        for positions in itertools.combinations(range(15), 10):
            clauses.append([output_flag(query, tail) for tail in positions])
    for index, query in enumerate(QUERIES):
        for positions in itertools.combinations(range(15), 9):
            clauses.append([-triggers[index]] +
                           [output_flag(query, tail) for tail in positions])
    assert variable == 12889
    assert len(clauses) == 32996 and sum(map(len, clauses)) == 323084
    assert all(0 < abs(lit) <= variable for row in clauses for lit in row)
    return {
        'name': 'rank_tight_inverse_pairing_support', 'tensor': 'truncated',
        'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
        'input_variables': INPUT_VARIABLES, 'variables': variable,
        'clauses': clauses, 'lean_verified': False,
        'auxiliary_layout': {
            'covector_product_feature_xor_states_degree_major_tail_major':
                feature_states,
            'inverse_pairing_flags_query_order_34_42_40': pairing_flags,
            'active_and_zero_inverse_pairing_query_order_32_34_40_42':
                active_zero_pairing,
            'inverse_pairing_existence_triggers_query_order_32_34_40_42':
                triggers,
        },
        'scope': 'On the same fifteen normalized tails, each actual query '
                 '32,34,40,42 has at least six active output terms, and '
                 'at least seven if one active term has zero inverse '
                 'pairing. Reuse the twelve selected existing baseline '
                 'pair products per tail and the unchanged four output '
                 'query flags. The covector product degrees seven and '
                 'nine are input-pair features, not retained T7 outputs. '
                 'Allocate 244 new flags for their parities and distinct '
                 'inverse-pairing triggers. Preserve all eleven prior '
                 'packets on one common final formula. Production use '
                 'requires complete joint Lean and independent binding.',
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
    packet = inverse_pairing_packet()
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({'status': 'UNAPPROVED_CANDIDATE_GENERATED',
                      'input_variables': INPUT_VARIABLES,
                      'variables': packet['variables'], 'clauses': 32996,
                      'literal_count': 323084, 'new_variables': 244,
                      'definition_clauses': 964}))


if __name__ == '__main__':
    main()
