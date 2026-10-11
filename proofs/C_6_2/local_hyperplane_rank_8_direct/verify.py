#!/usr/bin/env python3
"""Check the direct seven-pattern lower bound's explicit finite certificates."""
import itertools
import json
from pathlib import Path

def field_mul(a,b):
    c=0
    for i in range(2):
        if a>>i&1:c^=b<<i
    if c&4:c^=7
    return c

def mul(x,y):
    a,b=x&3,x>>2;c,d=y&3,y>>2
    return field_mul(a,c)|((field_mul(a,d)^field_mul(b,c))<<2)

def rank(vs):
    base={}
    for x in vs:
        while x:
            p=x.bit_length()-1
            if p in base:x^=base[p]
            else:base[p]=x;break
    return len(base)

def xorsum(vs):
    a=0
    for v in vs:a^=v
    return a

def main():
    root=Path(__file__).resolve().parent
    units=[1,2,3,5,6,7]
    As=[[[mul(x,1<<j)>>s&1 for j in range(4)] for s in range(4)] for x in (1,2,8)]
    assert [[mul(x,1<<j) for j in range(4)] for x in (1,2,8)]==[[1,2,4,8],[2,3,8,12],[8,12,0,0]]
    for x in units:assert rank([mul((x&3)|((x&4)<<1),1<<j) for j in range(4)])==4
    assert rank([mul(8,1<<j) for j in range(4)])==2
    total=0
    for extra in range(1,8):
        d=json.loads((root/f'pattern_{extra}.json').read_text())
        first=[h for h in range(1,8) for _ in range(1-int(bool(h&4))+int((h&extra).bit_count()%2))]
        assert d['extra_input']==extra and d['first_forms']==first and len(first)==7
        supports={x:sum(1<<j for j,h in enumerate(first) if (x&h).bit_count()%2) for x in range(1,8)}
        assert d['supports']=={str(x):s for x,s in supports.items()}
        weights=[supports[x].bit_count() for x in range(1,8)]
        assert weights==[(2 if x==4 else 4)+2*int(x==extra) for x in range(1,8)]
        unit4=[x for x in units if supports[x].bit_count()==4]
        assert d['basis_units']==unit4
        chosen=unit4[0];assert d['normalize_unit']==chosen
        norm=[i for i in range(7) if supports[chosen]>>i&1]
        free=[i for i in range(7) if i not in norm]
        assert d['normalized_indices']==norm and d['free_indices']==free and len(free)==3
        def columns(abc):
            cols=[0]*7
            for k,i in enumerate(norm):cols[i]=1<<k
            for x,i in zip(abc,free):cols[i]=x
            return cols
        def admissible(abc):
            cols=columns(abc)
            return all(rank([cols[i] for i in range(7) if supports[x]>>i&1])==4 for x in unit4)
        expected={abc for abc in itertools.product(range(16),repeat=3) if admissible(abc)}
        cases=d['cases'];actual={tuple(c['free_columns']) for c in cases}
        count=40 if extra==4 else 144
        assert len(expected)==len(cases)==len(actual)==count and expected==actual
        for case in cases:
            cols=columns(case['free_columns'])
            V=[sum(((c>>i)&1)<<j for j,c in enumerate(cols)) for i in range(4)]
            K=[b&supports[x] for x in (1,2,4) for b in V]
            relations=case['left_relations'];assert len(relations)==5
            for ell in relations:
                assert 0<=ell<1<<12
                assert xorsum(K[i] for i in range(12) if ell>>i&1)==0
            equations=[]
            for ell in relations:
                for j in range(4):
                    eq=0
                    for r in range(4):
                        for s in range(4):
                            bit=sum(((ell>>(i*4+r))&1)*As[i][s][j] for i in range(3))%2
                            eq|=bit<<(4*r+s)
                    equations.append(eq)
            combos=case['radical_entry_combinations'];assert len(combos)==8
            for combo,target in zip(combos,[1<<(4*r+s) for r in range(4) for s in (2,3)]):
                assert 0<=combo<1<<20
                assert xorsum(equations[i] for i in range(20) if combo>>i&1)==target
        total+=count
        print(f'Pattern extra at {extra}: all 4096 normalized column triples covered by {count} cases; all force M to kill J.')
    assert total==904
    print('All seven patterns verified: 904 cases, no invertible M; no nullspace solver trusted.')

if __name__=='__main__':main()
