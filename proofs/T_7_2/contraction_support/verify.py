#!/usr/bin/env python3
"""Check every saved minor against the actual ordinary T7 coefficient tensor."""
from pathlib import Path
import collections
import hashlib
import json

def verify(path, residual=False):
    data=json.loads(path.read_text())
    assert data['schema']=='T72_actual_contraction_minors_v1'
    assert data['tensor_dimensions']==([6,6,7] if residual else [7,7,7])
    assert [r['mask'] for r in data['inputs']]==list(range(1,64 if residual else 128))
    assert [r['mask'] for r in data['outputs']]==list(range(1,128))
    checks=0
    for slot in ['inputs','outputs']:
        for r in data[slot]:
            mask=r['mask'];n=r['bound'];rows=r['rows'];cols=r['columns'];inv=r['inverse_columns']
            assert 1<=n<=7 and len(rows)==len(cols)==len(inv)==n
            assert len(set(rows))==len(set(cols))==n
            assert all(0<=c<(1<<n) for c in inv)
            if slot=='inputs':
                d=(mask&-mask).bit_length()-1
                assert r['least_index']==d and n==(min(6,7-d) if residual else 7-d)
                assert rows==list(range(d,d+n)) and cols==list(range(n))
                assert all(i<7 for i in rows) and all(j<(6 if residual else 7) for j in cols)
                matrix=[[sum(((mask>>t)&1) for t in range(7) if t+j==i)%2
                         for j in cols] for i in rows]
            else:
                e=mask.bit_length()-1
                assert r['highest_index']==e
                if residual and e==6:
                    b=[(mask>>i)&1 for i in range(7)]
                    delta=b[0]^b[3]^b[4]^b[5]^(b[4]&b[5])^(b[2]&b[5])
                    assert r['delta']==delta and n==5+delta
                    assert rows==cols==(list(range(6)) if delta else list(range(1,6)))
                else:
                    assert n==e+1 and rows==cols==list(range(n))
                assert all(i<(6 if residual else 7) for i in rows+cols)
                matrix=[[sum(((mask>>k)&1) for k in range(7) if i+j==k)%2
                         for j in cols] for i in rows]
            inverse=[[(inv[j]>>i)&1 for j in range(n)] for i in range(n)]
            for left,right in [(matrix,inverse),(inverse,matrix)]:
                for i in range(n):
                    for j in range(n):
                        assert sum(left[i][k]*right[k][j] for k in range(n))%2==(i==j)
                        checks+=1
    return dict(status='PASSED_ACTUAL_INVERSE_MINOR_CHECKS',
                certificate_sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                input_masks=len(data['inputs']),output_masks=len(data['outputs']),
                inverse_entries=checks,
                input_bounds=dict(sorted(collections.Counter(r['bound'] for r in data['inputs']).items())),
                output_bounds=dict(sorted(collections.Counter(r['bound'] for r in data['outputs']).items())),
                scope='Saved actual field minors only; ordinary rank/support and Boolean bridges are separate mathematical proofs.')

if __name__=='__main__':
    print(json.dumps(verify(Path(__file__).with_name('certificate.json')),indent=2))
