"""Read-only corroborating check of actual T6 plane/minor data; no rank facts imported."""
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parent


def mul(a,b):
    out=0
    for i in range(6):
        if a>>i&1:out ^= (b<<i)&63
    return out


def apply(cols,x):
    out=0
    for j,c in enumerate(cols):
        if x>>j&1:out ^=c
    return out


def matrix(a):
    return [mul(a,1<<j) for j in range(6)]


def rank(cols):
    piv={}
    for x in cols:
        while x:
            p=x.bit_length()-1
            if p not in piv:piv[p]=x;break
            x ^=piv[p]
    return len(piv)


def check_minor(cols,w,q):
    rs,cs=w['rows'],w['columns']
    assert len(rs)==len(cs)==q
    assert len(set(rs))==len(set(cs))==q
    assert all(0<=i<6 for i in rs+cs)
    small=[sum(((cols[j]>>i)&1)<<k for k,i in enumerate(rs)) for j in cs]
    inv=w['inverse_columns']
    assert len(inv)==q and all(0<=i<1<<q for i in inv)
    assert [apply(small,c) for c in inv]==[1<<i for i in range(q)]


def main():
    data=json.loads((ROOT/'base_plane_certificate.json').read_text())
    assert data['ordinary_not_symmetric'] is True
    pairs=[[2,4],[1,4],[3,4],[1,2],[5,2],[1,6],[3,6]]
    seen=set(); normalized=[]
    for row in data['rows']:
        z,h=row['z'],row['hyperplane_mask']
        assert z in [8,24] and 1<=h<=7 and (z,h) not in seen
        seen.add((z,h))
        assert row['coordinate_basis_columns']==pairs[h-1]
        a,b=[apply([1,2,z],p) for p in pairs[h-1]]
        assert row['algebra_basis_columns']==[a,b]
        vecs=[a,b,a^b]
        assert row['nonzero_inputs']==vecs
        expected=[5,3,5] if h==1 else [6,3,6] if h in [2,3] else [6,5,6]
        assert row['contraction_ranks']==expected
        assert row['support_lower']==(7 if h==1 else 9)
        assert len(row['contraction_lower_minors'])==3
        for v,q,w in zip(vecs,expected,row['contraction_lower_minors']):
            assert rank(matrix(v))==q
            check_minor(matrix(v),w,q)
        if h in [2,3]:
            p=row['square_zero_pencil'];u=p['unit'];ui=p['unit_inverse'];n=p['normalized_nilpotent']
            assert u==a and mul(ui,u)==1 and n==mul(ui,b) and mul(n,n)==0
            C,A,B,N=matrix(ui),matrix(a),matrix(b),matrix(n)
            assert [apply(C,c) for c in A]==[1<<i for i in range(6)]
            assert [apply(C,c) for c in B]==N==p['nilpotent_matrix_columns']
            assert [apply(N,c) for c in N]==[0]*6
            check_minor(N,p['nilpotent_rank_lower_minor'],3)
            normalized.append((z,u,n))
        else:assert 'square_zero_pencil' not in row
    assert seen=={(z,h) for z in [8,24] for h in range(1,8)}
    assert sorted(normalized)==sorted([(8,1,8),(24,1,24),(8,3,56),(24,3,8)])
    print('Verified14 native base planes,42 invertible contraction minors, and4 ordinary square-zero normalizations with rank at least3.')


if __name__=='__main__':main()
