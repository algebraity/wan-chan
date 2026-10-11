"""Read-only exact shifted-minor and functional-reversal check; no tensor rank imported."""
import json
from collections import Counter
from pathlib import Path

ROOT=Path(__file__).resolve().parent


def mul(a,b):
    out=0
    for i in range(6):
        if a>>i&1:out ^= (b<<i)&63
    return out


def apply(cols,x):
    out=0
    for i,c in enumerate(cols):
        if x>>i&1:out ^=c
    return out


def reverse(m):
    return sum(((m>>i)&1)<<(5-i) for i in range(6))


def parity(m):
    return m.bit_count()%2


def main():
    data=json.loads((ROOT/'certificate.json').read_text())
    assert data['algebra']=='T_6_2 = F_2[x]/(x^6)'
    assert data['ordinary_factors_independent'] is True
    seen=set();sizes=Counter()
    for row in data['rows']:
        a,d,n=row['input_mask'],row['least_set_bit'],row['rank_lower']
        assert 1<=a<64 and a not in seen;seen.add(a)
        assert 0<=d<6 and a>>d&1 and a% (1<<d)==0 and n==6-d
        u,v=row['unit_mask'],row['unit_inverse_mask']
        assert u==a>>d and 0<v<64 and u&1 and v&1 and mul(u,v)==1
        rs,cs=row['minor_rows'],row['minor_columns']
        assert rs==list(range(d,6)) and cs==list(range(n))
        C=[sum(((mul(a,1<<j)>>k)&1)<<i for i,k in enumerate(rs)) for j in cs]
        N=row['inverse_minor_columns']
        assert N==[(v<<j)&((1<<n)-1) for j in range(n)]
        assert [apply(C,x) for x in N]==[1<<i for i in range(n)]
        b=row['reversed_output_covector_mask']
        assert b==reverse(a) and reverse(b)==a
        assert row['reversed_output_rank_lower']==n==b.bit_length()
        for w in range(64):
            assert parity(reverse(w)&a)==parity(w&b)
        sizes[n]+=1
    assert seen==set(range(1,64))
    assert dict(sorted(sizes.items()))=={1:1,2:2,3:4,4:8,5:16,6:32}
    assert data['families_by_minor_size']=={str(k):v for k,v in sizes.items()}
    for i in range(6):
        for j in range(6):
            for k in range(6):
                assert (i+j==k)==(j+i==k)
                assert (i+j==k)==((5-k)+j==5-i)
    print('Verified63 actual shifted invertible minors, all63 reversed output thresholds,4032 functional evaluations, and216 exact slot-symmetry entries.')


if __name__=='__main__':main()
