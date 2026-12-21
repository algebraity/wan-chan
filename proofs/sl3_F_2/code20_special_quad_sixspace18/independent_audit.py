"""Read-only19 shape-certificate replay and hook checks; no analytic generator."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='a52f621c8d476f1d8cedb855efb83b366a11bfbdde8ddb24676c2a2d2595460d'
SOURCE_SHA='5ea297e0232bfec264f8e867019b8b3550dbd2ea02e3efa62d7e3a8dcf7cae25'
p=HERE.parent/'code19_tight_domain_obstruction18/independent_audit.py'
s=importlib.util.spec_from_file_location('IndependentTensorArrays',p)
C=importlib.util.module_from_spec(s);s.loader.exec_module(C)


def xor(values):
    v=0
    for w in values:v^=w
    return v


def main():
    start=time.monotonic()
    assert C.sha(HERE/'data.json')==DATA_SHA and C.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text());cp=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    assert C.sha(cp)==d['source_code_sha256']
    Q=json.loads(cp.read_text())['canonical_codes'][1]['factor_columns'];assert Q==d['code_columns']
    E=d['exceptional_inputs'];assert E==[1,3,29,225]
    p,l=d['parity_covector'],d['second_common_covector'];assert (p,l)==(120,1)
    assert p==xor(Q) and l==Q[5]
    U={x for x in range(256) if not C.dot(p,x) and not C.dot(l,x)}
    ub=d['sixspace_basis'];HB=d['hook_input_basis'];z=d['sum_input']
    assert C.rank(ub)==C.rank(HB)==6 and C.span(ub)==C.span(HB)==U
    assert HB==[4,2,40,30,100,254] and HB[-1]==z==xor(E)==254
    assert all(not C.dot(p,e) and C.dot(l,e) for e in E)
    Y={x for x in range(1,256) if sum(C.dot(q,x) for q in Q)==6}
    retained=Y-set(E);assert len(Y)==20 and retained<=U
    assert d['retained_rank6_input_for_nonzero_lambda']==4 in retained
    generators=[];descriptions=[]
    for t,rec in enumerate(d['slot_domains']):
        active=sorted(y for y in retained if C.dot(Q[t],y))
        assert rec['slot']==t and active==rec['retained_active_inputs']
        assert C.span(rec['support_span_basis'])==C.span(active)
        D={b for b in range(256) if all(not C.dot(b,y) for y in active)}
        B=rec['domain_basis'];assert C.span(B)==D==set(rec['domain_elements'])
        assert C.rank(B)==len(B)==(8 if t in (2,5) else 3) and C.span([p,l])<=D
        for b,c in product(B,repeat=2):
            generators.append(C.outer(Q[t],b,c));descriptions.append({'slot':t,'b':b,'c':c})
    assert len(d['slot_domains'])==18 and len(generators)==272 and descriptions==d['matrix_generators']
    labels=C.equations([0]*512)[1];assert labels==d['necessary_equation_labels']
    bits=[C.equations(g)[0] for g in generators]
    rows=[sum(v[j]<<t for t,v in enumerate(bits)) for j in range(1088)]
    assert rows==d['necessary_source_rows']
    triples=list(combinations(range(6),3));anchor=tuple(d['lambda_anchor_triple'])
    hook_nonzero={tuple(v) for v in d['hook_nonzero_triples']}
    assert anchor==(0,1,2) and hook_nonzero=={(0,1,2),(0,3,4)}
    def functional(tri):
        a,b,c=(HB[i] for i in tri)
        return sum(C.dot(Q[g['slot']],a)*C.dot(g['b'],b)*C.dot(g['c'],c)<<t for t,g in enumerate(descriptions))
    fa=functional(anchor);certs=d['restriction_shape_certificates']
    assert len(certs)==19 and {tuple(c['triple_indices']) for c in certs}==set(triples)-{anchor}
    for cert in certs:
        tri=tuple(cert['triple_indices']);h=int(tri in hook_nonzero)
        assert cert['lambda_coefficient']==h
        target=functional(tri)^(fa if h else 0)
        ids=cert['source_row_indices'];assert len(ids)==len(set(ids)) and all(0<=i<1088 for i in ids)
        assert xor(rows[i] for i in ids)==cert['coefficient_mask']==target and cert['rhs']==0
    H=[[[0]*6 for _ in range(6)] for _ in range(6)]
    for tri in hook_nonzero:
        for i,j,k in permutations(tri):H[i][j][k]=1
    hook_ranks={}
    for mask in range(64):
        M=[sum((sum(H[i][j][k]*(mask>>i&1) for i in range(6))%2)<<k for k in range(6)) for j in range(6)]
        hook_ranks[xor(HB[i] for i in range(6) if mask>>i&1)]=C.rank(M)
    assert Counter(v for x,v in hook_ranks.items() if x)==Counter({4:32,2:30,0:1})
    assert sorted(x for x,v in hook_ranks.items() if not v)==d['hook_radical_elements']==[0,z]
    retained_hist=Counter(hook_ranks[y] for y in retained)
    assert retained_hist==Counter({4:16})
    half={y for y,v in hook_ranks.items() if v==4}
    pairs={tuple(sorted((y,y^z))) for y in half}
    assert len(half)==32 and len(pairs)==16
    assert all(len(set(pair)&retained)==1 for pair in pairs)
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'independent_verifier_sha256':C.sha(Path(__file__)),'slot_domains':18,'matrix_generators':272,
            'necessary_equations':1088,'scalar_shape_certificates':19,'hook_basis':HB,
            'hook_rank_census':dict(Counter(v for x,v in hook_ranks.items() if x)),
            'retained_low_inputs':16,'retained_hook_slice_rank_histogram':dict(retained_hist),
            'retained_one_per_radical_pair':True,'restricted_rank4_radical_pairs':16,
            'hook_radical':[0,z],'gaussian_image_completeness_assumed':False,
            'zero_six_block_rank_upper':4,'retained_required_full_rank':6,
            'generic_linear_scope':'characteristic2 with the stated fixed-code tight and nonzero rank premises',
            'classification_extended_to_F2bar':False,'global_rank18_excluded':False,
            'formal_pending':True,'solver_calls':0,'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
