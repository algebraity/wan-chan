#!/usr/bin/env python3
"""Independently bind saved actual minors, typed data and emitted literals."""
from collections import Counter
import hashlib
import importlib.util
from itertools import combinations
import json
import math
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from all_prefix_conditional_output_support import all_prefix_conditional_output_support_packet
from output_quotient_tail_support import output_quotient_tail_support_packet


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def product(left, right):
    result = []
    for row in left:
        value = 0
        for k in range(len(right)):
            if row >> k & 1:
                value ^= right[k]
        result.append(value)
    return result


def xor_clauses(x, y, z):
    return [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]


def old_atom(q, s):
    return (227 + 11 * s + q.bit_length() - 1 if q & (q - 1) == 0
            else 14553 + 247 * s + q - 1 - q.bit_length())


def prefix_atom(q, p, start):
    return (194 + 11 * p + q.bit_length() - 1 if q & (q - 1) == 0
            else start + 1 + 247 * p + q - 1 - q.bit_length())


def main():
    certificate = json.loads((HERE / 'certificate.json').read_text())
    old_cert_path = ROOT / 'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    assert certificate['source_certificate_sha256'] == sha(old_cert_path)
    lowers = {r['coordinate_word']: r['lower'] for r in
              json.loads(old_cert_path.read_text())['all_nonzero_quotient_words']}
    records = certificate['conditional_bounds']
    keys = [(r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word']) for r in records]
    assert keys == sorted(set(keys)) and len(keys) == 342
    minors = entries = inverse_entries = 0
    distribution = Counter()
    for record in records:
        p, v, q, n = (record[k] for k in
                      ['prefix_slot', 'prefix_evaluation', 'coordinate_word', 'conditional_lower'])
        assert p in range(3) and v in range(2) and q in range(1, 256)
        assert record['source_lower'] == lowers[q] and n == lowers[q] + 1
        assert [m['prefix_evaluation_word'] for m in record['members']] == [
            t for t in range(8) if t >> p & 1 == v]
        distribution[p, n] += 1
        for member in record['members']:
            t = member['prefix_evaluation_word']
            word = (2 * q) ^ (t & 1) ^ (1024 * (t >> 1 & 1)) ^ (2047 * (t >> 2 & 1))
            assert member['actual_output_covector_word'] == word
            rs, cs = member['input_rows'], member['input_columns']
            assert len(rs) == len(cs) == n and rs == sorted(set(rs)) and cs == sorted(set(cs))
            assert all(i in range(6) for i in rs + cs)
            matrix = [sum((word >> (i + j) & 1) << k for k, j in enumerate(cs)) for i in rs]
            inverse = member['inverse_row_words']
            assert matrix == member['minor_row_words'] and len(inverse) == n
            assert all(0 <= row < 2 ** n for row in matrix + inverse)
            assert product(matrix, inverse) == product(inverse, matrix) == [1 << i for i in range(n)]
            minors += 1
            entries += n * n
            inverse_entries += 2 * n * n
    assert (minors, entries, inverse_entries) == (1368, 33804, 67608)
    assert all(distribution[p, n] == count for p in range(3)
               for n, count in [(3, 5), (4, 18), (5, 72), (6, 19)])

    parser_path = ROOT / 'code/P_6_2/verify_certificate_literals.py'
    spec = importlib.util.spec_from_file_location('literal_parser', parser_path)
    parser = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(parser)
    parser.ARITY.update(makeConditionalBound=6, makeConditionalMinor=6)
    data_path = ROOT / 'lean/P_6_2/all_prefix_conditional_output_support/Data.lean'
    data = data_path.read_text()
    compact = re.sub(r'\s+', '', data)
    assert sha(HERE / 'certificate.json') in data
    assert '⟨t,q,rs.toArray,cs.toArray,mat.toArray,inv.toArray⟩' in compact
    assert '⟨j,v,q,lb,r,members.toArray⟩' in compact
    expected_data = [parser.constructor('makeConditionalBound',
        r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word'], r['source_lower'], r['conditional_lower'],
        [parser.constructor('makeConditionalMinor', m['prefix_evaluation_word'],
         m['actual_output_covector_word'], m['input_rows'], m['input_columns'],
         m['minor_row_words'], m['inverse_row_words']) for m in r['members']]) for r in records]
    assert parser.parse(data, 'boundArray') == expected_data
    literal_fields = parser.atomic_count(expected_data)

    old_expected = []
    for s in range(13):
        for q in range(1, 256):
            if q & (q - 1):
                low = q & -q
                old_expected.extend(xor_clauses(old_atom(q ^ low, s), old_atom(low, s), old_atom(q, s)))
    assert len(old_expected) == 12844
    assert output_quotient_tail_support_packet(14552)['clauses'][:12844] == old_expected
    allocations = []
    for start in [22232, 24000, 30000]:
        expected = []
        for p in range(3):
            for q in range(1, 256):
                if q & (q - 1):
                    low = q & -q
                    expected.extend(xor_clauses(prefix_atom(q ^ low, p, start),
                                                prefix_atom(low, p, start), prefix_atom(q, p, start)))
        for r in records:
            q, p, n = r['coordinate_word'], r['prefix_slot'], r['conditional_lower']
            guard = prefix_atom(q, p, start) * (1 - 2 * r['prefix_evaluation'])
            for positions in combinations(range(13), 14 - n):
                expected.append([guard] + [old_atom(q, s) for s in positions])
        packet = all_prefix_conditional_output_support_packet(start)
        assert packet['variables'] == start + 741 and packet['clauses'] == expected
        assert len(expected) == 247377 and sum(map(len, expected)) == 2397447
        assert packet['lean_verified'] is False
        allocations.append(start)

    parity_cases = 0
    for word in range(256):
        for q in range(1, 256):
            if q & (q - 1):
                low = q & -q
                assert ((word & q).bit_count() & 1) == (((word & (q ^ low)).bit_count() ^ (word & low).bit_count()) & 1)
            parity_cases += 1
    guarded_cases = 0
    for n in range(3, 7):
        bad = set()
        for false_positions in combinations(range(13), 14 - n):
            complement = 8191 ^ sum(1 << s for s in false_positions)
            word = complement
            while True:
                bad.add(word)
                if word == 0:
                    break
                word = (word - 1) & complement
        assert bad == {word for word in range(8192) if word.bit_count() < n}
        for word in range(8192):
            for actual in range(2):
                for premise in range(2):
                    guard = bool(actual) if premise == 0 else not bool(actual)
                    assert (guard or word not in bad) == (actual != premise or word.bit_count() >= n)
                    guarded_cases += 1
    sources = ['proofs/P_6_2/all_prefix_conditional_output_support/' + name for name in
               ['certificate.json', 'proof.md', 'verify.py', 'independent_verify.py']]
    sources += ['lean/P_6_2/all_prefix_conditional_output_support/Data.lean',
                'proofs/P_6_2/output_quotient_tail_support/certificate.json',
                'code/P_6_2/verify_certificate_literals.py', 'code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
                'code/P_6_2/output_quotient_tail_support.py', 'code/P_6_2/output_profile_parity_lines.py',
                'code/P_6_2/all_prefix_conditional_output_support.py',
                'code/P_6_2/audit_all_prefix_conditional_output_support.py']
    result = {'status': 'INDEPENDENT_ALL_PREFIX_CONDITIONAL_SAVED_DATA_LITERAL_REVIEW_PASSED',
              'artifact_sha256': {name: sha(ROOT / name) for name in sources},
              'conditional_bounds': 342, 'actual_minors': minors, 'actual_minor_entries': entries,
              'two_order_inverse_entries': inverse_entries, 'exact_typed_literal_integer_fields': literal_fields,
              'old_tail_atoms': 3315, 'old_XOR_clauses': 12844, 'allocation_offsets': allocations,
              'prefix_dot_product_cases': parity_cases, 'guarded_cardinality_truth_cases': guarded_cases,
              'fresh_variables': 741, 'clauses': 247377, 'signed_literals': 2397447,
              'generic_actual_contraction_necessity_reviewed': True,
              'same_assignment_extension_preserves_all_old_values': True,
              'unary_conditions_equivalent_to_all_selected_contraction_ranks': False,
              'scope': 'Saved actual inverse minors, complete typed literal field binding, and every ordered emitter literal. Generic Lean closure and formal standalone projection are separate obligations. These unary-conditioned bounds are necessary but need not capture every selected actual contraction rank; no global rank claim.'}
    out = HERE / 'agent4_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
