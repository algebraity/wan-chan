"""Direct actual-matrix and six-control replay, without analytic imports."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXPECTED='062354aa526ca70e8ae7879bcc75f22f917a7ffa2b4597174b107679710cac57'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    start=time.monotonic()
    assert sha(HERE/'data.json')==EXPECTED
    d=json.loads((HERE/'data.json').read_text())
    source=ROOT/d['inherited_source']
    assert sha(source)==d['inherited_source_sha256']
    assert json.loads(source.read_text())['directions']==d['directions']
    p=HERE.parent/'selected_rank4_radical_live18/independent_audit.py'
    spec=importlib.util.spec_from_file_location('IndependentMatrices',p)
    G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    matrices=[G.matrix(x) for x in range(256)]
    basis=[matrices[1<<i] for i in range(8)]
    def tr(a):return sum(a[i][i] for i in range(3))%2
    def tau(a,b,c):
        ab,ba=G.multiply(a,b),G.multiply(b,a)
        return tr(G.multiply([[ab[i][j]^ba[i][j] for j in range(3)] for i in range(3)],c))
    T=[[[tau(a,b,c) for c in basis] for b in basis] for a in basis]
    gram=[sum(tr(G.multiply(a,b))<<j for j,b in enumerate(basis)) for a in basis]
    assert G.rank(gram)==8
    pencil=json.loads((HERE.parent/'pencil_capacity18/data.json').read_text())
    pencils={tuple(r['points']):r for r in pencil['pencils']}
    groups={}
    types=Counter()
    for rec in d['directions']:
        x=rec['x'];a=matrices[x]
        W={y for y,b in enumerate(matrices) if G.multiply(a,b)==G.multiply(b,a)}
        rank=8-(len(W).bit_length()-1)
        assert rank==rec['slice_rank'] and x in W
        assert G.closure(rec['radical_basis'])==W
        rho=rec['restriction_rank_lower']
        assert 19<rho+2*rank
        if rank==6:
            row=pencils[tuple(sorted(W-{0}))]
            assert rho==row['rank'] and rec['pencil_witness']==row['witness']
        else:
            assert rank==4 and rho==(13 if rec['type']=='flag' else 12)
        key=(tuple(rec['radical_basis']),rho)
        groups.setdefault(key,[]).append(x)
        types[rec['type']]+=1
    assert len(d['directions'])==255 and len(groups)==190
    assert types==Counter({'flag':21,'semisimple_rank_four':28,'other_rank_six':182,'plane65':24})
    assert len(d['radical_groups'])==190
    for rec in d['radical_groups']:
        key=(tuple(rec['radical_basis']),rec['restriction_rank_lower'])
        assert rec['directions']==groups[key] and rec['strict_live_threshold']==key[1]+1
    frozen=json.loads((HERE/'verification.json').read_text())['controls']
    controls=[]
    def pack(v):return sum(int(b)<<i for i,b in enumerate(v))
    for control in frozen:
        path=ROOT/control['path'];assert sha(path)==control['sha256']
        terms=[]
        for term in json.loads(path.read_text())['terms']:
            c=pack(term['c'])
            terms.append((pack(term['a']),pack(term['b']),
                          sum(((g&c).bit_count()%2)<<i for i,g in enumerate(gram))))
        assert len(terms)==19
        for i,j,k in product(range(8),repeat=3):
            assert sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2==T[i][j][k]
        histogram=Counter();pairs=0
        for rec in d['directions']:
            wb=rec['radical_basis'];rho=rec['restriction_rank_lower']
            live=[sum(any((t[m]&w).bit_count()%2 for w in wb) for t in terms) for m in range(3)]
            assert all(n>=rho for n in live)
            for m,n in ((0,1),(0,2),(1,2)):
                assert live[m]>rho or live[n]>rho
                pairs+=1
            histogram[sum(n==rho for n in live)]+=1
        assert pairs==765
        assert {str(k):v for k,v in histogram.items()}==control['number_of_minimum_live_families_histogram']
        controls.append({'path':control['path'],'tensor_cells':512,'pair_conditions':pairs})
    assert len(controls)==6
    out={'status':'PASS','source_data_sha256':EXPECTED,'independent_verifier_sha256':sha(Path(__file__)),
         'construction':'direct 3x3 centralizers and trace tensor','directions':255,'shared_radicals':190,
         'shared_types':{str(k):v for k,v in Counter((len(b),rho) for b,rho in groups).items()},
         'controls':controls,'control_tensor_cells':3072,'control_pair_conditions':4590,
         'scope':'arbitrary-field symmetric tensor; r<rho+2d; actual r<=19',
         'tight_trigger_required':False,'original_nonzero_minimality_required':False,
         'global_rank_bound_changed':False,'formal_composition_pending':True,
         'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__=='__main__':main()
