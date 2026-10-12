#!/usr/bin/env python3
"""Independently verify active tight labels of the exact displayed profile."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    cert = json.loads((HERE / 'certificate.json').read_text())
    source = ROOT / 'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    witness = ROOT / 'proofs/P_6_2/output_profile_witness/witness.json'
    displayed = ROOT / 'results/P_6_2/output_profile/profile_columns.json'
    assert cert['source_certificate_sha256'] == sha(source)
    assert cert['profile_witness_sha256'] == sha(witness)
    rows = cert['rows']
    assert rows == [2, 35, 53, 73, 107, 112, 131, 168, 184, 187, 205, 223, 247]
    # Bind the public displayed coordinates without depending on its JSON key names.
    public = json.loads(displayed.read_text())
    assert any(value == rows for value in public.values())
    lower = {r['coordinate_word']: r['lower'] for r in
             json.loads(source.read_text())['all_nonzero_quotient_words']}
    weights = {q: sum((q & row).bit_count() % 2 for row in rows) for q in range(1, 256)}
    assert all(weights[q] >= lower[q] for q in range(1, 256))
    assert len(cert['active_tight_covectors']) == 13
    for s, record in enumerate(cert['active_tight_covectors']):
        q = record['covector_word']
        assert record['tail_index'] == s and record['row_word'] == rows[s]
        assert (q & rows[s]).bit_count() % 2 == record['active_dot_product'] == 1
        assert weights[q] == lower[q] == record['actual_weight'] == record['lower']
        deleted = rows[:s] + rows[s + 1:]
        assert sum((q & row).bit_count() % 2 for row in deleted) == lower[q] - 1
    names = [str(p.relative_to(ROOT)) for p in [Path(__file__), HERE / 'certificate.json',
             HERE / 'proof.md', HERE / 'verify.py', source, witness, displayed]]
    result = {'status': 'INDEPENDENT_ACTUAL_PROFILE_ACTIVE_TIGHT_LABELS_PASSED',
              'artifact_sha256': {name: sha(ROOT / name) for name in names},
              'actual_profile_support_bounds_checked': 255, 'active_tight_labels_checked': 13,
              'single_row_zeroing_strict_support_deficits_checked': 13,
              'shape_preserving_single_tail_absorption_argument_reviewed': True,
              'consequence_applies_to_original_profile_without_replacing_it': True,
              'other_tail_outputs_retained_in_absorption': True,
              'global_rank_bound_or_fixed_factor_normalization_claimed': False,
              'scope': 'Literal active-tight support witnesses and mathematical review of the intrinsic prefix-product exclusion. Formal verification is separate; no fixed factor/selector completeness or global rank conclusion.'}
    out = HERE / 'agent4_review.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to replace a different historical review.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
