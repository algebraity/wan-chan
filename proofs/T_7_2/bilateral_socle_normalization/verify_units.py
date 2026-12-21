#!/usr/bin/env python3
"""Read-only actual quotient/unit/isotopy checks; no solver or rank premise."""
from pathlib import Path
import hashlib,json

def product(a,b):
    c=0
    for i in range(7):
        for j in range(7-i):
            if ((a>>i)&1) and ((b>>j)&1):c^=1<<(i+j)
    return c

if __name__=='__main__':
    path=Path(__file__).with_name('unit_table.json')
    data=json.loads(path.read_text());rows=data['rows']
    assert data['schema']=='T72_actual_unit_normalization_v1'
    assert [r['selected_mask'] for r in rows]==list(range(64,128))
    table=[[product(a,b) for b in range(128)] for a in range(128)]
    evaluations=0;isotopies=0
    for r in rows:
        h=r['selected_mask'];z=r['unit_mask'];u=r['inverse_mask']
        assert z==sum(((h>>i)&1)<<(6-i) for i in range(7))
        assert 0<=z<128 and 0<=u<128 and z&1 and u&1
        assert table[z][u]==table[u][z]==1
        assert table[z][64]==64
        for a in range(128):
            ua=table[u][a]
            assert (h&ua).bit_count()%2==((a>>6)&1)
            assert ua&1==a&1
            evaluations+=1
            for b in range(128):
                assert table[z][table[ua][b]]==table[a][b]
                isotopies+=1
    print(json.dumps(dict(status='PASSED_ACTUAL_UNIT_ISOTOPY_CHECKS',
                         certificate_sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                         unit_rows=64,evaluation_cases=evaluations,ordered_isotopy_cases=isotopies,
                         scope='Actual field unit and isotopy identities; full ordinary normalization and Boolean extension remain separate proofs.'),indent=2))
