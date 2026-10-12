#!/usr/bin/env python3
"""Check exact finite cube coverage against authenticated actual minor bounds."""
from pathlib import Path
from collections import Counter
import hashlib
import json
import math

directory = Path(__file__).resolve().parent
raw = (directory / 'certificate.json').read_bytes()
certificate = json.loads(raw)
objects = {}
for key, name in [
    ('source_lower_certificate_sha256', 'output_quotient_tail_support'),
    ('source_actual_minor_certificate_sha256', 'complete_prefix_conditional_output_support'),
    ('source_one_bit_certificate_sha256', 'all_prefix_conditional_output_support')]:
    source_raw = (directory.parent / name / 'certificate.json').read_bytes()
    assert certificate[key] == hashlib.sha256(source_raw).hexdigest()
    objects[key] = json.loads(source_raw)
assert certificate['field'] == 2 and certificate['prefix_rows'] == 3
assert certificate['coordinate_dimension'] == 8 and certificate['tail_slots'] == 13
lower = {r['coordinate_word']: r['lower']
         for r in objects['source_lower_certificate_sha256']['all_nonzero_quotient_words']}
actual = {(r['coordinate_word'], r['prefix_evaluation_word']): r['lower']
          for r in objects['source_actual_minor_certificate_sha256']['adjusted_covectors']}
scopes = certificate['scopes']
assert len(scopes) == 977
keys = [(r['coordinate_word'], r['lower'], r['prefix_condition_mask'], r['prefix_condition_word']) for r in scopes]
assert keys == sorted(set(keys))
old = set()
new = []
cover = {(q, t): lower[q] for q in range(1, 256) for t in range(8)}
all_clauses = all_literals = new_clauses = new_literals = 0
distribution = Counter()
for record in scopes:
    q, mask, value, bound = (record[k] for k in
        ['coordinate_word', 'prefix_condition_mask', 'prefix_condition_word', 'lower'])
    assert q in range(1, 256) and 0 < mask < 8 and value in range(8) and value & ~mask == 0
    assert lower[q] < bound <= 6
    members = [t for t in range(8) if t & mask == value]
    assert members == record['compatible_adjustments']
    assert record['certificate_indices'] == [(q - 1) * 8 + t for t in members]
    assert min(actual[(q, t)] for t in members) == bound
    for t in members:
        cover[(q, t)] = max(cover[(q, t)], bound)
    arity = mask.bit_count()
    clauses = math.comb(13, 14 - bound)
    literals = clauses * (14 - bound + arity)
    all_clauses += clauses
    all_literals += literals
    if arity == 1:
        prefix = mask.bit_length() - 1
        old.add((prefix, (value >> prefix) & 1, q, bound))
    else:
        new.append(record)
        new_clauses += clauses
        new_literals += literals
        distribution[(arity, bound)] += 1
assert old == {(r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word'], r['conditional_lower'])
               for r in objects['source_one_bit_certificate_sha256']['conditional_bounds']}
assert len(old) == certificate['old_scope_count'] == 342
assert len(new) == certificate['new_scope_count'] == 635
assert all(cover[cell] == bound for cell, bound in actual.items())
attaining = certificate['attaining_scope_indices']
assert len(attaining) == 2040
for cell_index, ((q, t), bound) in enumerate(actual.items()):
    assert cell_index == (q - 1) * 8 + t
    index = attaining[cell_index]
    assert 0 <= index <= 977
    if index == 977:
        assert lower[q] == bound
    else:
        record = scopes[index]
        assert record['coordinate_word'] == q and t in record['compatible_adjustments']
        assert record['lower'] == bound
assert distribution == {(2, 4): 12, (2, 5): 48, (3, 5): 3, (2, 6): 444, (3, 6): 128}
assert all_clauses == 1020474 and all_literals == 10359375
assert new_clauses == 776061 and new_literals == 7970820
print(json.dumps(dict(
    status='PASSED_NATIVE_EXACT_COMPACT_PREFIX_CUBE_COVERAGE',
    certificate_sha256=hashlib.sha256(raw).hexdigest(),
    unchanged_one_bit_scopes=342, additional_scopes=635,
    exact_selected_record_comparisons=2040,
    all_guarded_clauses=all_clauses, all_guarded_literals=all_literals,
    additional_variables=0, additional_clauses=new_clauses, additional_literals=new_literals,
    scope='Exact finite scope equivalence and source bindings; actual-field/gate/formula bridge is separate.'
), indent=2))
