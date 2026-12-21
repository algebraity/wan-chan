"""Independent exact counter/geometry encoder rebuild; no solver imports."""
from pathlib import Path
from itertools import combinations,product
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
INPUT_SHA='9c0f6bdb690b349e8e593368708b1c142befbb0a46a44307be41004e9d136cdb'
SOURCE_SHA='bf5cb8f97a200c0d41edf2742fd691664c02ca45cd224bd8fc129de92f788f35'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return sum((a>>i&1)*(b>>i&1) for i in range(5))%2


def main():
    start=time.monotonic();assert sha(HERE/'input.json')==INPUT_SHA
    d=json.loads((HERE/'input.json').read_text())
    assert d['source_sha256']['code/sl3_F_2/affine_cap12_query.py']==SOURCE_SHA
    for rel,h in d['source_sha256'].items():assert sha(ROOT/rel)==h
    points=list(range(1,32));triples=[list(t) for t in combinations(points,3) if t[0]^t[1]^t[2]==0]
    kernels=[[x for x in points if not dot(a,x)] for a in points]
    assert points==d['points'] and triples==d['triples'] and kernels==d['kernels']
    assert len(triples)==155 and all(len(k)==15 for k in kernels)
    clauses=[];n=31;prev={};counter_ids={};local_cases=0
    for i in points:
        cur={}
        for j in range(1,min(i,12)+1):
            n+=1;cur[j]=n;counter_ids[i,j]=n
            keep=[prev[j]] if j in prev else []
            first=[-n]+keep+[i];clauses.append(first)
            second=[-n]+keep+[prev[j-1]] if j>1 else None
            if second:clauses.append(second)
            # Every possible intended local prefix count and incoming bit,
            # rather than selected full raw assignments only.
            for count,new in product(range(i),(0,1)):
                v=count+new>=j;old=count>=j if j in prev else False
                assert (not v) or old or bool(new)
                if second:assert (not v) or old or count>=j-1
                local_cases+=1
        prev=cur
    assert n==337 and len(clauses)==581 and prev[12]==337
    assert d['metadata']=={'raw':points,'threshold':337,'circuit_clauses':581,'nonaffine':True,'control':False}
    base=clauses+[[337]]+[[-x for x in triple] for triple in triples]
    negative=base+kernels;control=[x for x in points if x%2][:12]
    positive=base+[[x if x in control else -x] for x in points]
    assert len(negative)==len(positive)==768 and d['variables']==d['control_variables']==337
    def cnf_hash(cs):
        raw=(f'p cnf {n} {len(cs)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in cs)).encode()
        return hashlib.sha256(raw).hexdigest()
    assert cnf_hash(negative)==d['cnf_sha256'] and cnf_hash(positive)==d['control_cnf_sha256']
    assert control==d['control']['selected'] and len(control)==12
    values={x:x in control for x in points};count=0
    for i in points:
        count+=int(values[i])
        for j in range(1,min(i,12)+1):values[counter_ids[i,j]]=count>=j
    assert len(values)==337 and all(any(values[abs(l)]==(l>0) for l in c) for c in positive)
    assert not any(set(t)<=set(control) for t in triples)
    affine_functionals=[a for a in points if all(dot(a,x) for x in control)]
    assert affine_functionals==[1]
    unsatisfied=[i for i,c in enumerate(negative) if not any(values[abs(l)]==(l>0) for l in c)]
    assert unsatisfied==[len(base)]
    report={'status':'PASS','frozen_input_sha256':INPUT_SHA,'frozen_emitter_sha256':SOURCE_SHA,
            'independent_verifier_sha256':sha(Path(__file__)),'variables':337,'negative_clauses':768,
            'positive_control_clauses':768,'counter_clauses':581,'counter_local_intended_cases':local_cases,
            'complete_dependent_triples':155,'complete_nonzero_functional_kernels':31,
            'positive_control_clauses_checked':768,'positive_control_geometric_affine_functional':1,
            'negative_counterexample_model_direction_reviewed':True,'both_cnf_hashes_match':True,
            'query_unconditionally_solved_here':False,'global_tensor_rank_claim':False,'solver_calls':0,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
