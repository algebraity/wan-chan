#!/usr/bin/env python3
"""Check the actual active tight bounds, with immutable source bindings."""
from pathlib import Path
import hashlib
import json

directory = Path(__file__).resolve().parent
raw = (directory / 'certificate.json').read_bytes()
certificate = json.loads(raw)
source_raw = (directory.parent / 'output_quotient_tail_support/certificate.json').read_bytes()
witness_raw = (directory.parent / 'output_profile_witness/witness.json').read_bytes()
assert certificate['source_certificate_sha256'] == hashlib.sha256(source_raw).hexdigest()
assert certificate['profile_witness_sha256'] == hashlib.sha256(witness_raw).hexdigest()
assert certificate['field'] == 2 and certificate['coordinate_dimension'] == 8
rows = certificate['rows']
assert rows == json.loads(witness_raw)['rows']
assert len(rows) == 13 and sorted(set(rows)) == rows
assert all(0 < row < 256 for row in rows)
lower = {r['coordinate_word']: r['lower']
         for r in json.loads(source_raw)['all_nonzero_quotient_words']}
assert sorted(lower) == list(range(1, 256))
dot = lambda q, row: (q & row).bit_count() % 2
weights = {q: sum(dot(q, row) for row in rows) for q in range(1, 256)}
assert all(weights[q] >= lower[q] for q in weights)
records = certificate['active_tight_covectors']
assert len(records) == 13
for slot, record in enumerate(records):
    assert record['tail_index'] == slot and record['row_word'] == rows[slot]
    q = record['covector_word']
    assert 0 < q < 256
    assert record['active_dot_product'] == dot(q, rows[slot]) == 1
    assert record['actual_weight'] == weights[q] == record['lower'] == lower[q]
    deleted = rows.copy()
    deleted[slot] = 0
    assert sum(dot(q, row) for row in deleted) == lower[q] - 1
print(json.dumps({
    'status': 'PASSED_NATIVE_ACTUAL_ACTIVE_TIGHT_BOUNDS',
    'certificate_sha256': hashlib.sha256(raw).hexdigest(),
    'profile_witness_sha256': hashlib.sha256(witness_raw).hexdigest(),
    'source_certificate_sha256': hashlib.sha256(source_raw).hexdigest(),
    'actual_profile_support_checks': 255,
    'active_tight_rows': 13,
    'single_row_deletion_checks': 13,
    'scope': 'Finite active-tight-bound checks; analytic tensor implication and formal bridge are separate.'
}, indent=2))
