"""Exact small matrix identities and genuine actual control diagnostics."""
from collections import Counter
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent/'minimal_restriction_live18/independent_audit.py'
spec=importlib.util.spec_from_file_location('independent_actual_tensor',P)
Q=importlib.util.module_from_spec(spec)
spec.loader.exec_module(Q)
A=Q.A


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pack(values):
    return sum(int(v)<<i for i,v in enumerate(values))


def main():
    cases=0
    for m in range(1,7):
        ones=(1<<m)-1
        even=[v for v in range(1<<m) if v.bit_count()%2==0]
        for ar,c0,c1 in itertools.product(range(1<<m),even,even):
            h=A.rank([ones,ar],m)
            matrix=[A.dot(ones,c0)|(A.dot(ones,c1)<<1),A.dot(ar,c0)|(A.dot(ar,c1)<<1)]
            assert A.rank(matrix,2)<=h-1
            cases+=1
    assert cases==74898
    example_rows=[262016,8000,58144,75536,27912,86788,109058,54785]
    example_words=A.span(example_rows)
    assert len(example_words)==256 and min(w.bit_count() for w in example_words if w)==6
    example_cols=[sum(((r>>j)&1)<<i for i,r in enumerate(example_rows)) for j in range(18)]
    assert all(example_cols)
    duplicate_pairs=[list(pair) for pair in itertools.combinations(range(18),2)
                     if example_cols[pair[0]]==example_cols[pair[1]]]
    assert duplicate_pairs==[[7,17]] and example_cols[7]==example_cols[17]==1
    parity=0
    for c in example_cols:
        parity^=c
    assert parity==1
    example_lows=0
    for msg in range(256):
        word=A.combine(example_rows,msg)
        assert word.bit_count()%2==A.dot(parity,msg)
        if word.bit_count()==6:
            example_lows+=1
            assert A.dot(1,msg)==0
    assert example_lows==44
    counterexample=dict(generator_rows=example_rows,dimension=8,minimum=6,full_support=True,
                       duplicate_pairs=duplicate_pairs,duplicate_column=1,parity_column=1,
                       weight6_words=44,weight6_duplicate_active_inputs=0,codeword_checks=256,
                       no_tensor_decomposition_claim=True)
    source=HERE.parent/'minimal_restriction_live18/data.json'
    directions=json.loads(source.read_text())['directions']
    gram=[]
    for i in range(8):
        row=0
        for j in range(8):
            product=A.matrix_product(Q.matrix(1<<i),Q.matrix(1<<j))
            row|=(product[0]^product[4]^product[8])<<j
        gram.append(row)
    paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'))
    reports=[]
    types=Counter()
    strict=Counter()
    examples=[]
    for path in paths:
        terms=[]
        for t in json.loads(path.read_text())['terms']:
            a,b,c=[pack(t[key]) for key in ('a','b','c')]
            terms.append((a,b,sum(A.dot(g,c)<<i for i,g in enumerate(gram))))
        assert len(terms)==19
        for i,j,k in itertools.product(range(8),repeat=3):
            assert sum(((a>>i)&1)*((b>>j)&1)*((c>>k)&1) for a,b,c in terms)%2==A.TAU[i][j][k]
        local=improved=repeat=0
        for q in directions:
            x,W,rho=q['x'],q['radical_basis'],q['restriction_rank_lower']
            assert A.span(W)=={z for z in range(256) if A.apply(A.contraction(x),z)==0}
            for mode in range(3):
                I=[i for i,t in enumerate(terms) if A.dot(t[mode],x)]
                for opposite in range(3):
                    if opposite==mode:
                        continue
                    third=3-mode-opposite
                    restrictions={i:pack(A.dot(terms[i][opposite],w) for w in W) for i in I}
                    if A.rank(restrictions.values())!=1:
                        continue
                    active=[i for i in I if restrictions[i]]
                    assert len({restrictions[i] for i in active})==1
                    full_a=[terms[i][mode] for i in active]
                    full_c=[terms[i][third] for i in active]
                    assert A.combine(full_c,(1<<len(full_c))-1)==0
                    h=A.rank(full_a)
                    matrix=[0]*8
                    for a,c in zip(full_a,full_c):
                        matrix=A.xor_rows(matrix,A.outer(a,c))
                    rank_f=A.rank(matrix)
                    assert rank_f<=h-1
                    live=sum(any(A.dot(t[opposite],w) for w in W) for t in terms)
                    bound=rho+len(active)-h+1
                    assert live>=bound
                    assert live>=rho+len(active)-rank_f
                    local+=1
                    types[q['type']]+=1
                    if h<len(active):
                        improved+=1
                        strict[q['type']]+=1
                    repeated=[(i,j) for i,j in itertools.combinations(active,2) if terms[i][mode]==terms[j][mode]]
                    if repeated:
                        repeat+=1
                        assert live>=rho+2
                    if h<len(active) and len(examples)<24:
                        examples.append(dict(path=str(path.relative_to(ROOT)),x=x,type=q['type'],
                            first_mode=mode,opposite_mode=opposite,first_weight=len(I),
                            active_block=active,block_length=len(active),first_block_rank=h,
                            pair_product_rank=rank_f,required_live=bound,actual_live=live,
                            repeated_first_pairs=[list(pair) for pair in repeated]))
        reports.append(dict(path=str(path.relative_to(ROOT)),sha256=sha(path),
            actual512cells_checked=True,rank1_blocks=local,dependent_blocks=improved,repeated_blocks=repeat))
    out=dict(status='PASS',scope='Generic rank1 block compression; actual flag6/7 use still inherits rank and term-limit premises',
             small_matrix_cases=cases,block_lengths=list(range(1,7)),actual19_controls=reports,
             rank1_blocks_by_type=dict(types),dependent_blocks_by_type=dict(strict),
             strengthened_examples=examples,inherited_source_sha256=sha(source),
             code_activation_counterexample=counterexample,
             proof_sha256=sha(HERE/'README.md'),no_global_rank_claim=True,formalization_pending=True)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='strengthened_examples'}))


if __name__=='__main__':
    main()
