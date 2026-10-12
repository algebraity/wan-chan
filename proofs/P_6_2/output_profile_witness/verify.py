#!/usr/bin/env python3
"""Direct actual-field support verification of the saved thirteen-row profile."""
from pathlib import Path
import collections,hashlib,json

directory=Path(__file__).resolve().parent
raw=(directory/'witness.json').read_bytes();witness=json.loads(raw)
source=(directory.parent/'output_quotient_tail_support/certificate.json').read_bytes()
assert witness['source_certificate_sha256']==hashlib.sha256(source).hexdigest()
assert witness['field']==2 and witness['coordinate_dimension']==8
rows=witness['rows'];assert len(rows)==13 and sorted(set(rows))==rows
assert all(0<x<256 for x in rows)
lower={r['coordinate_word']:r['lower'] for r in json.loads(source)['all_nonzero_quotient_words']}
assert sorted(lower)==list(range(1,256))
weights={q:sum((q&x).bit_count()%2 for x in rows) for q in range(1,256)}
assert all(weights[q]>=lower[q] for q in weights)
assert weights[84]==6
print(json.dumps(dict(status='PASSED_NATIVE_ACTUAL_PROFILE_WITNESS',
    witness_sha256=hashlib.sha256(raw).hexdigest(),
    source_certificate_sha256=hashlib.sha256(source).hexdigest(),
    nonzero_mask_checks=255,actual_dot_product_checks=255*13,
    actual_weight_distribution=dict(sorted(collections.Counter(weights.values()).items())),
    exact_lower_bound_masks=sum(weights[q]==lower[q] for q in weights),
    scope='Actual support-profile verification; no full emitted-CNF or tensor-formula claim.'),indent=2))
