"""Read-only domain and32 kernel-equation certificates; no Gaussian generator."""
from pathlib import Path
from itertools import product
import hashlib
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='a1a6eb32427e3d8e7f0845c80f116eb08f387f99f3b46f577bb920b69e8cf291'
SOURCE_SHA='a0d324d93db957103670a0dab291d4b8a2acb270b8590af46c11f8b1b1c11264'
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
    d=json.loads((HERE/'data.json').read_text())
    cp=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    assert C.sha(cp)==d['code_source_sha256']
    Q=json.loads(cp.read_text())['canonical_codes'][1]['factor_columns']
    assert Q==d['code_columns'];E=set(d['exceptional_set']);assert E=={4,6,24,26}
    low=sorted(y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6)
    assert low==d['weight6_inputs'] and d['retained_slice_input']==1 in set(low)-E
    generators=[];descriptions=[]
    assert len(d['slot_domains'])==18
    for t,rec in enumerate(d['slot_domains']):
        active=sorted(y for y in set(low)-E if C.dot(Q[t],y))
        assert active==rec['retained_active_inputs'] and rec['slot']==t
        assert C.span(rec['support_span_basis'])==C.span(active)
        D={b for b in range(256) if all(not C.dot(b,y) for y in active)}
        B=rec['domain_basis']
        assert D==set(rec['domain_elements'])==C.span(B) and C.rank(B)==len(B)
        for b,c in product(B,repeat=2):
            generators.append(C.outer(Q[t],b,c));descriptions.append({'slot':t,'b':b,'c':c})
    assert descriptions==d['matrix_generators'] and len(generators)==156
    labels=C.equations([0]*512)[1]
    assert labels==d['necessary_equation_labels'] and len(labels)==1088
    bitrows=[C.equations(g)[0] for g in generators]
    rows=[sum(v[j]<<t for t,v in enumerate(bitrows)) for j in range(1088)]
    assert rows==d['necessary_source_rows']
    K=d['kernel_vectors'];assert K==[1,2,28,224] and C.rank(K)==4
    assert sorted(C.span(K))==d['kernel_independence_span']
    certs=d['contraction_kernel_certificates']
    assert len(certs)==32 and {(c['matrix_row'],c['kernel_vector']) for c in certs}==set(product(range(8),K))
    for cert in certs:
        i,k=cert['matrix_row'],cert['kernel_vector']
        # Slice input1 selects first tensor coordinate0. Compute each row's
        # action on k directly from the independent512-entry arrays.
        target=sum((sum(g[8*i+j]*(k>>j&1) for j in range(8))%2)<<t
                   for t,g in enumerate(generators))
        ids=cert['source_row_indices']
        assert len(ids)==len(set(ids)) and all(0<=j<1088 for j in ids)
        assert xor(rows[j] for j in ids)==cert['coefficient_mask']==target
        assert cert['rhs']==0
    assert d['certified_slice_rank_upper']==4 and d['required_slice_rank']==6
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'independent_verifier_sha256':C.sha(Path(__file__)),'slot_domains':18,
            'matrix_generators':156,'necessary_equations':1088,'scalar_kernel_certificates':32,
            'independent_kernel_vectors':K,'retained_input':1,'rank_upper':4,'required_rank':6,
            'gaussian_completeness_assumed':False,'matrix_relaxation_contains_actual_products':True,
            'generic_linear_scope':'characteristic2 with the fixed retained tight inputs',
            'classification_extended_to_algebraic_closure':False,'global_rank18_excluded':False,
            'formal_pending':True,'solver_calls':0,'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
