#!/usr/bin/env python3
"""Bind partial-prefix scopes, exact full-table coverage and emitted literals."""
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
from compact_complete_prefix_conditional_output_support import (
    compact_complete_prefix_conditional_output_support_packet, compact_complete_prefix_profile_packet)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def prefix(q, p, profile):
    if q & (q - 1) == 0:
        return 1 + 8 * p + q.bit_length() - 1 if profile else 194 + 11 * p + q.bit_length() - 1
    return (3496 if profile else 22233) + 247 * p + q - 1 - q.bit_length()


def tail(q, s, profile):
    if q & (q - 1) == 0:
        return 25 + 8 * s + q.bit_length() - 1 if profile else 227 + 11 * s + q.bit_length() - 1
    return (129 if profile else 14553) + 247 * s + q - 1 - q.bit_length()


def main():
    cert = json.loads((HERE / 'certificate.json').read_text())
    sources = {key: ROOT / ('proofs/P_6_2/' + name + '/certificate.json') for key, name in [
        ('source_lower_certificate_sha256', 'output_quotient_tail_support'),
        ('source_actual_minor_certificate_sha256', 'complete_prefix_conditional_output_support'),
        ('source_one_bit_certificate_sha256', 'all_prefix_conditional_output_support')]}
    for key, path in sources.items():
        assert cert[key] == sha(path)
    source_lower = {r['coordinate_word']: r['lower'] for r in
        json.loads(sources['source_lower_certificate_sha256'].read_text())['all_nonzero_quotient_words']}
    full = json.loads(sources['source_actual_minor_certificate_sha256'].read_text())['adjusted_covectors']
    assert [(r['coordinate_word'], r['prefix_evaluation_word']) for r in full] == [
        (q, t) for q in range(1, 256) for t in range(8)]
    scopes = cert['scopes']
    assert len(scopes) == 977
    keys = [(r['coordinate_word'], r['lower'], r['prefix_condition_mask'], r['prefix_condition_word']) for r in scopes]
    assert keys == sorted(set(keys))
    maxima = [source_lower[r['coordinate_word']] for r in full]
    old_scopes, new_scopes = [], []
    compatible_members = 0
    distribution = Counter()
    for r in scopes:
        q, mask, value, bound = [r[k] for k in
            ['coordinate_word', 'prefix_condition_mask', 'prefix_condition_word', 'lower']]
        assert q in range(1, 256) and mask in range(1, 8) and value in range(8) and value & ~mask == 0
        assert source_lower[q] < bound <= 6
        compatible = [t for t in range(8) if t & mask == value]
        indices = [8 * (q - 1) + t for t in compatible]
        assert r['compatible_adjustments'] == compatible and r['certificate_indices'] == indices
        assert bound == min(full[i]['lower'] for i in indices)
        for index in indices:
            assert full[index]['coordinate_word'] == q
            maxima[index] = max(maxima[index], bound)
            compatible_members += 1
        if mask.bit_count() == 1:
            p = mask.bit_length() - 1
            old_scopes.append((p, value >> p & 1, q, bound))
        else:
            new_scopes.append(r)
            distribution[mask.bit_count(), bound] += 1
    old = json.loads(sources['source_one_bit_certificate_sha256'].read_text())['conditional_bounds']
    assert sorted(old_scopes) == sorted((r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word'], r['conditional_lower']) for r in old)
    assert len(old_scopes) == cert['old_scope_count'] == 342
    assert len(new_scopes) == cert['new_scope_count'] == 635
    assert maxima == [r['lower'] for r in full]
    attaining = cert['attaining_scope_indices']
    assert len(attaining) == 2040
    for index, chosen in enumerate(attaining):
        assert chosen in range(978)
        q, t, lower = [full[index][k] for k in ['coordinate_word', 'prefix_evaluation_word', 'lower']]
        if chosen == 977:
            assert source_lower[q] == lower
        else:
            scope = scopes[chosen]
            assert scope['coordinate_word'] == q and scope['lower'] == lower
            assert t & scope['prefix_condition_mask'] == scope['prefix_condition_word']
    assert distribution == {(2, 4): 12, (2, 5): 48, (3, 5): 3, (2, 6): 444, (3, 6): 128}

    parser_path = ROOT / 'code/P_6_2/verify_certificate_literals.py'
    spec = importlib.util.spec_from_file_location('literal_parser', parser_path)
    parser = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(parser)
    parser.ARITY['makeScope'] = 6
    data_path = ROOT / 'lean/P_6_2/compact_complete_prefix_conditional_output_support/Data.lean'
    data = data_path.read_text()
    assert sha(HERE / 'certificate.json') in data
    assert '⟨q,m,v,r,ts.toArray,indices.toArray⟩' in re.sub(r'\s+', '', data)
    def constructor(r):
        return parser.constructor('makeScope', *[r[k] for k in ['coordinate_word', 'prefix_condition_mask',
            'prefix_condition_word', 'lower', 'compatible_adjustments', 'certificate_indices']])
    arrays = {'scopeArray': [constructor(r) for r in scopes],
              'newScopeArray': [constructor(r) for r in new_scopes], 'attainingScopeArray': attaining}
    integer_fields = 0
    for name, expected in arrays.items():
        assert parser.parse(data, name) == expected
        integer_fields += parser.atomic_count(expected)
    allocations = []
    for is_profile, start, emit in [(False, 22973, compact_complete_prefix_conditional_output_support_packet),
                                    (True, 4236, compact_complete_prefix_profile_packet)]:
        packet = emit(start)
        assert packet['variables'] == packet['input_variables'] == start and packet['lean_verified'] is False
        index = literals = 0
        for r in new_scopes:
            q, mask, value, lower = [r[k] for k in ['coordinate_word', 'prefix_condition_mask', 'prefix_condition_word', 'lower']]
            guards = [prefix(q, p, is_profile) * (1 - 2 * (value >> p & 1))
                      for p in range(3) if mask >> p & 1]
            for positions in combinations(range(13), 14 - lower):
                expected = guards + [tail(q, s, is_profile) for s in positions]
                assert packet['clauses'][index] == expected
                assert all(0 < abs(v) <= start for v in expected)
                index += 1
                literals += len(expected)
        assert index == len(packet['clauses']) == 776061 and literals == 7970820
        allocations.append({'profile': is_profile, 'variables': start, 'clauses': index, 'signed_literals': literals})
        del packet
    guard_cases = 0
    for mask in range(1, 8):
        for value in range(8):
            if value & ~mask:
                continue
            for actual in range(8):
                guards = [bool(actual >> p & 1) != bool(value >> p & 1)
                          for p in range(3) if mask >> p & 1]
                assert any(guards) == (actual & mask != value)
                guard_cases += 1
    assert guard_cases == 208
    all_clauses = sum(math.comb(13, 14 - r['lower']) for r in scopes)
    all_literals = sum(math.comb(13, 14 - r['lower']) * (14 - r['lower'] + r['prefix_condition_mask'].bit_count()) for r in scopes)
    assert (all_clauses, all_literals) == (1020474, 10359375)
    paths = [Path(__file__), HERE / 'certificate.json', HERE / 'proof.md', HERE / 'verify.py', data_path, parser_path,
             ROOT / 'code/P_6_2/compact_complete_prefix_conditional_output_support.py',
             ROOT / 'code/P_6_2/complete_prefix_conditional_output_support.py',
             ROOT / 'code/P_6_2/output_profile_parity_lines.py',
             ROOT / 'code/P_6_2/constraints.py', ROOT / 'code/P_6_2/encode.py', *sources.values()]
    result = {'status': 'INDEPENDENT_COMPACT_PREFIX_SCOPE_DATA_AND_LITERAL_BINDING_PASSED',
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in paths},
              'all_scopes': 977, 'unchanged_old_one_bit_scopes': 342, 'additional_scopes': 635,
              'compatible_actual_minor_references_checked': compatible_members,
              'exact_full_table_equalities': 2040, 'attaining_witnesses_checked': 2040,
              'typed_literal_integer_fields': integer_fields,
              'ordered_allocations': allocations, 'partial_guard_truth_cases': guard_cases,
              'fresh_variables': 0, 'clauses': 776061, 'signed_literals': 7970820,
              'complete_profile_variables': 4236, 'complete_profile_clauses': 1207022,
              'complete_profile_signed_literals': 11731272,
              'generic_partial_condition_necessity_and_maximum_equivalence_reviewed': True,
              'all_old_assignment_values_retained': True,
              'scope': 'Exact retained342/new635 scope cover, every typed field and every main/shifted-profile clause. Compact predicates plus unchanged unconditional bounds equal all2040selected lower requirements. Formal joint/projection closure and any refutation remain separate checks; no rank conclusion.'}
    out = HERE / 'agent4_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
