#!/usr/bin/env python3
"""Compare the actual Python cardinality generator with checked Lean tables."""
import argparse
import ast
from itertools import combinations
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/C_6_2'))
from cardinality import at_least, membership_indicator
from encode import CNF


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--lean', type=Path,
                        default=ROOT / 'lean/C_6_2/crt_support_cardinality_packet/Clauses.lean')
    args = parser.parse_args()
    source = args.lean.read_text()
    for name, size, minimum, sign in [('subsets9', 9, 3, 1), ('subsets3', 3, 9, -1)]:
        match = re.search(r'def ' + name + r'\s*:[^\n]*:=\s*(\[[^\n]*\])', source)
        if match is None:
            raise ValueError(f'cannot locate Lean table {name}')
        actual = ast.literal_eval(match.group(1))
        expected = [list(indices) for indices in combinations(range(11), size)]
        if actual != expected:
            raise ValueError(f'Lean table {name} differs from complete generator order')
        cnf = CNF()
        at_least(cnf, [sign*(i+1) for i in range(11)], minimum)
        expected_clauses = [[sign*(i+1) for i in subset] for subset in actual]
        if cnf.clauses != expected_clauses:
            raise ValueError(f'Python clause block differs from Lean table {name}')
    cnf = CNF()
    word = [cnf.new() for _ in range(6)]
    flag = membership_indicator(cnf, word, [21,42,63])
    expected = []
    for target in range(64):
        expected.append([-(i+1) if target & (1<<i) else i+1 for i in range(6)]
                        + [flag if target in [21,42,63] else -flag])
    if cnf.clauses != expected:
        raise ValueError('Python membership clauses differ from reviewed literal semantics')
    print('Exact Python/Lean clause tables match: 64 membership clauses, 55 positive clauses, 165 negative clauses.')


if __name__ == '__main__':
    main()
