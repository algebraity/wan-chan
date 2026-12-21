#!/usr/bin/env python3
"""Read-only actual128-word kernel test for the stated native output projection."""
from pathlib import Path
import hashlib,json

if __name__=='__main__':
    source=Path(__file__).parents[1]/'low_degree_coupled_support/certificate.json'
    rows=json.loads(source.read_text())['output_projection_rows']
    assert rows==[109,54,10,40]
    expected=[0,21,42,63,65,84,107,126]
    observed=[a for a in range(128) if all((a&r).bit_count()%2==0 for r in rows)]
    assert observed==expected
    print(json.dumps(dict(status='PASSED_ACTUAL_NATIVE_PROJECTION_KERNEL',
                         projection_certificate_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                         actual_words=128,field_dot_evaluations=512,kernel=observed,
                         scope='Actual projection kernel only; support-cardinality and existential auxiliary semantics are separate proofs.'),indent=2))
