#!/usr/bin/env python3
"""Numeric packets for the seventeen-slot ordinary T_7(2) search.

Generation does not approve a packet. Mathematical, compiler and literal
binding records must be attached before the running controller may insert it.
"""
import argparse
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import CNF, ROOT, encode

_spec = importlib.util.spec_from_file_location(
    'wan_chan_t72_generic_comparator', ROOT / 'code/C_6_2/constraints.py')
_comparator = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_comparator)


def normalization_packet(input_variables=12166):
    base, factors = encode(7, 17)
    if input_variables != base.variables:
        raise ValueError('The first packet must extend the original unrestricted allocation.')
    extra = CNF()
    extra.variables = input_variables
    for term, triple in enumerate([(64, 1, 64), (1, 64, 64)]):
        for family in range(3):
            for bit, variable in enumerate(factors[family][term]):
                extra.add(variable if (triple[family] >> bit) & 1 else -variable)
    for term in range(2, 17):
        for family in range(2):
            extra.add(-factors[family][term][6])
    for term in range(2, 17):
        for family in range(2):
            extra.add(*factors[family][term][:6])
    for term in range(2, 16):
        _comparator.ordered(extra, factors[0][term][:6], factors[0][term + 1][:6])
    assert extra.variables == input_variables + 126
    assert len(extra.clauses) == 634
    return {'name': 'bilateral_socle_normalization', 'tensor': 'truncated',
            'dimension': 7, 'output_dimension': 7, 'field': 2, 'rank': 17,
            'input_variables': input_variables, 'variables': extra.variables,
            'clauses': extra.clauses, 'lean_verified': False,
            'scope': 'Two exact socle triples, fifteen independent nonzero low-six-bit input tails, and fourteen adjacent first-tail comparisons. No output-nonzero or independent second/output ordering clause. Approval requires the same-final-formula circuit extension theorem and exact literal binding.'}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--normalization-output', type=Path, required=True)
    args = parser.parse_args()
    destination = args.normalization_output.resolve()
    if not destination.is_relative_to(ROOT / '.work'):
        parser.error('New unapproved packet candidates belong under .work.')
    if destination.exists():
        parser.error('Choose a new candidate path to preserve prior records.')
    destination.parent.mkdir(parents=True, exist_ok=True)
    packet = normalization_packet()
    destination.write_text(json.dumps(packet, indent=2) + '\n')
    print(json.dumps({key: value for key, value in packet.items() if key != 'clauses'} |
                     {'clause_count': len(packet['clauses'])}, indent=2))


if __name__ == '__main__':
    main()
