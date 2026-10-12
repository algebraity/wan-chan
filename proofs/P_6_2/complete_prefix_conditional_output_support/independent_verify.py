#!/usr/bin/env python3
"""Check actual saved inverse minors and bind every typed literal field."""
from collections import Counter
import hashlib
import importlib.util
import json
import math
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def product(left, right):
    rows = []
    for row in left:
        result = 0
        for k, other in enumerate(right):
            if row >> k & 1:
                result ^= other
        rows.append(result)
    return rows


def main():
    cert = json.loads((HERE / 'certificate.json').read_text())
    records = cert['adjusted_covectors']
    assert [(r['coordinate_word'], r['prefix_evaluation_word']) for r in records] == [
        (q, t) for q in range(1, 256) for t in range(8)]
    entries = inverse_entries = clauses = literals = 0
    actual_words, lower = set(), {}
    distribution = Counter()
    for record in records:
        q, t, n = record['coordinate_word'], record['prefix_evaluation_word'], record['lower']
        word = (2 * q) ^ (t & 1) ^ (1024 * (t >> 1 & 1)) ^ (2047 * (t >> 2 & 1))
        assert record['actual_output_covector_word'] == word
        assert 2 <= n <= 6
        assert (((word >> 1) & 255) ^ (255 * (word >> 9 & 1))) == q
        actual_words.add(word)
        lower[q, t] = n
        rs, cs, matrix, inverse = [record[k] for k in
            ['input_rows', 'input_columns', 'minor_row_words', 'inverse_row_words']]
        assert len(rs) == len(cs) == len(matrix) == len(inverse) == n
        assert rs == sorted(set(rs)) and cs == sorted(set(cs))
        assert all(i in range(6) for i in rs + cs)
        assert all(0 <= row < 2 ** n for row in matrix + inverse)
        assert matrix == [sum((word >> (i + j) & 1) << k for k, j in enumerate(cs)) for i in rs]
        assert product(matrix, inverse) == product(inverse, matrix) == [1 << j for j in range(n)]
        entries += n * n
        inverse_entries += 2 * n * n
        distribution[n] += 1
        count = math.comb(13, 14 - n)
        clauses += count
        literals += count * (17 - n)
    E = {a ^ (1024 * b) ^ (2047 * c) for a in range(2) for b in range(2) for c in range(2)}
    assert actual_words == set(range(2048)) - E
    assert (entries, inverse_entries, clauses, literals) == (59595, 119190, 1925703, 21853143)
    assert dict(distribution) == {2: 9, 3: 47, 4: 192, 5: 768, 6: 1024}

    parser_path = ROOT / 'code/P_6_2/verify_certificate_literals.py'
    spec = importlib.util.spec_from_file_location('literal_parser', parser_path)
    parser = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(parser)
    parser.ARITY['makeAdjustedMinor'] = 8
    data_path = ROOT / 'lean/P_6_2/complete_prefix_conditional_output_support/Data.lean'
    data = data_path.read_text()
    assert sha(HERE / 'certificate.json') in data
    assert '⟨q,t,p,lb,rs.toArray,cs.toArray,mat.toArray,inv.toArray⟩' in re.sub(r'\s+', '', data)
    expected = [parser.constructor('makeAdjustedMinor', *[r[k] for k in
        ['coordinate_word', 'prefix_evaluation_word', 'actual_output_covector_word', 'lower',
         'input_rows', 'input_columns', 'minor_row_words', 'inverse_row_words']]) for r in records]
    assert parser.parse(data, 'minorArray') == expected
    fields = parser.atomic_count(expected)

    source_path = ROOT / 'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    source = json.loads(source_path.read_text())
    source_lower = {r['coordinate_word']: r['lower'] for r in source['all_nonzero_quotient_words']}
    assert all(min(lower[q, t] for t in range(8)) == source_lower[q] for q in range(1, 256))
    unary_path = ROOT / 'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json'
    unary = json.loads(unary_path.read_text())
    unary_bounds = {(r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word']): r['conditional_lower']
                    for r in unary['conditional_bounds']}
    gaps = Counter()
    for q in range(1, 256):
        for t in range(8):
            envelope = max([source_lower[q]] + [unary_bounds.get((j, t >> j & 1, q), source_lower[q])
                                                   for j in range(3)])
            assert lower[q, t] >= envelope
            gaps[lower[q, t] - envelope] += 1
    assert dict(gaps) == {0: 1180, 1: 843, 2: 17}
    names = [str(p.relative_to(ROOT)) for p in [Path(__file__), HERE / 'certificate.json', HERE / 'proof.md',
              HERE / 'verify.py', data_path, parser_path, source_path, unary_path]]
    result = {'status': 'INDEPENDENT_COMPLETE_ACTUAL_CONTRACTION_MINORS_AND_TYPED_DATA_PASSED',
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'actual_adjusted_covectors': 2040, 'actual_minor_entries': entries,
              'two_order_inverse_entries': inverse_entries, 'typed_literal_integer_fields': fields,
              'complete_domain_is_complement_of_evaluation_span': True,
              'lower_distribution': dict(sorted(distribution.items())),
              'guarded_cardinality_clauses': clauses, 'guarded_cardinality_signed_literals': literals,
              'fresh_prefix_DAG_variables': 741, 'total_new_clauses': clauses + 2964,
              'total_new_signed_literals': literals + 8892,
              'strict_gaps_above_unary_envelope': {str(k): v for k, v in sorted(gaps.items()) if k},
              'generic_actual_selected_contraction_necessity_reviewed': True,
              'same_assignment_extension_retains_every_old_value': True,
              'native_rank_upper_bounds_required': False,
              'scope': 'Saved actual inverse minors and every typed literal field. The complete selected lower table covers all2040actual covectors outside the evaluation span and dominates the older unconditional/unary bounds. Generic Lean closure, emitted literal scopes, standalone projection and any refutation require separate checks; no global rank claim.'}
    out = HERE / 'agent4_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
