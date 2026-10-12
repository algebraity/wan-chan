#!/usr/bin/env python3
"""Reconstruct one explicitly restricted tensor CNF; no global lower bound."""
import argparse
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from reconstruct import ROOT, digest, reconstruct
from tail_sorting import tail_sorting_packet


def expand(basis, word):
    value = 0
    for j, column in enumerate(basis):
        if word >> j & 1:
            value ^= column
    return value


def reconstruct_fixed_profile(parent_manifest, columns):
    if len(columns) != 13 or any(type(w) is not int or not 0 <= w < 256 for w in columns):
        raise ValueError('expected thirteen eight-bit output masks')
    kernel = [word for word in range(8192) if expand(columns, word) == 0]
    if len(kernel) != 32:
        raise ValueError('the displayed output profile must have rank eight')
    span, basis = {0}, []
    for word in kernel:
        if word not in span:
            basis.append(word)
            span |= {v ^ word for v in span}
    if len(basis) != 5:
        raise ValueError('incorrect kernel basis dimension')
    old = [sum(((row >> s) & 1) << j for j, row in enumerate(basis)) for s in range(13)]
    selected, minor, span = [], [], {0}
    for s, word in enumerate(old):
        if word not in span:
            selected.append(s)
            minor.append(word)
            span |= {v ^ word for v in span}
        if len(selected) == 5:
            break
    inverse = {expand(minor, word): word for word in range(32)}
    if len(selected) != 5 or len(inverse) != 32:
        raise ValueError('singular selected syndrome minor')
    systematic = [inverse[word] for word in old]
    if any(systematic[s] != 1 << j for j, s in enumerate(selected)):
        raise ValueError('selected syndrome columns are not the identity')
    if any(expand(columns, sum(((word >> j) & 1) << s for s, word in enumerate(systematic)))
           for j in range(5)):
        raise ValueError('systematic coordinates do not annihilate the output profile')
    cnf, parent, _ = reconstruct(parent_manifest)
    if cnf.variables != 21268 or len(parent['constraint_packets']) != 11:
        raise ValueError('this branch uses the recorded eleven-epoch parent')
    if cnf.clauses[44284:44740] != tail_sorting_packet(12936)['clauses']:
        raise ValueError('parent comparator interval differs')
    del cnf.clauses[44284:44740]
    _, (_, _, output) = encode(6, 16)
    for s, word in enumerate(columns):
        full = (word << 1) | ((word.bit_count() % 2) << 9)
        for degree, variable in enumerate(output[s + 3]):
            cnf.add(variable if full >> degree & 1 else -variable)
    for j in range(5):
        for s in range(13):
            cnf.add((17889 + 13 * j + s) * (1 if systematic[s] >> j & 1 else -1))
            cnf.add((21204 + 13 * j + s) * (1 if s == selected[j] else -1))
    report = {'status': 'CONDITIONAL_CNF_RECONSTRUCTION_CHECKED', 'field': 2,
              'algebra': 'P_6_2', 'tensor': 'full_polynomial', 'rank': 16,
              'variables': cnf.variables, 'clauses': len(cnf.clauses),
              'cnf_sha256': digest(cnf.dimacs().encode()), 'parent': parent,
              'profile_columns': columns, 'kernel_basis_words': basis,
              'selected_indices': selected, 'fixed_systematic_syndromes': systematic,
              'omitted_input_sorting_clause_interval': [44284, 44740],
              'reserved_sorting_variables': [12937, 13044], 'fixed_units': 273,
              'scope': 'Only this explicitly restricted CNF. UNSAT gives no ordinary tensor-rank lower bound and no exclusion of every formula with the displayed profile.',
              'artifact_sha256': {'code/P_6_2/fixed_output_profile.py': digest(Path(__file__).read_bytes())}}
    return cnf, report


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', required=True, type=Path)
    parser.add_argument('--witness', required=True, type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    _, report = reconstruct_fixed_profile(json.loads(args.manifest.read_text()),
                                          json.loads(args.witness.read_text())['columns'])
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ('status', 'variables', 'clauses', 'cnf_sha256', 'scope')}, indent=2))
