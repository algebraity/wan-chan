"""Independent frozen finite choices and actual flag bases; no solver."""
from pathlib import Path
from itertools import product
import hashlib
import importlib.util
import json

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXPECTED='7a84c28af4a3175eedd43e7726a033eb34b8b25355233931f0f612aebb9a6a29'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    assert sha(HERE/'data.json')==EXPECTED
    d=json.loads((HERE/'data.json').read_text())
    source=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
    assert sha(source)==d['source_sha256']
    records=[r for r in json.loads(source.read_text())['directions'] if r['type']=='flag']
    assert records==d['flag_directions'] and len(records)==21
    geom=ROOT/'proofs/sl3_F_2/selected_rank4_radical_live18/independent_audit.py'
    spec=importlib.util.spec_from_file_location('IndependentGeometry',geom)
    G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    actual_flags=set()
    for x in range(1,256):
        a=G.matrix(x)
        if G.rank([sum(a[i][j]<<j for j in range(3)) for i in range(3)])!=1:continue
        if G.multiply(a,a)!=[[0]*3 for _ in range(3)]:continue
        actual_flags.add(x)
    assert {r['x'] for r in records}==actual_flags
    for rec in records:
        a=G.matrix(rec['x'])
        W={y for y in range(256) if G.multiply(a,G.matrix(y))==G.multiply(G.matrix(y),a)}
        assert len(W)==16 and G.closure(rec['radical_basis'])==W
        assert rec['restriction_rank_lower']==13 and rec['slice_rank']==4
    assert d['nonzero_line_masks']==list(range(1,16))
    ranks={str(k):[[a,b] for a,b in product(range(1,5),repeat=2) if a+b<=k-4]
           for k in (6,7)}
    assert ranks==d['rank_pairs']=={'6':[[1,1]],'7':[[1,1],[1,2],[2,1]]}
    pairs=[[P,Q] for P,Q in product(range(1,64),repeat=2)
           if P.bit_count()>=2 and Q.bit_count()>=2 and (P&Q).bit_count()%2==0]
    assert pairs==d['weight6_support_pairs_with_necessary_parity'] and len(pairs)==1611
    assert d['weight6_each_active_nonzero_minimum']==2
    assert d['weight7_each_active_nonzero_minimum']==3
    assert d['weight6_full_opposite_ranks']==[5,5]
    report={'status':'PASS','data_sha256':EXPECTED,'independent_verifier_sha256':sha(Path(__file__)),
            'actual_flag_bases':21,'nonzero_lines':15,'weight6_rank_pairs':ranks['6'],
            'weight7_rank_pairs':ranks['7'],'weight6_support_patterns':1611,
            'scope':'unconditional flag6/7 implications at<=18 using rho13 and admitted strictlive14',
            'tensor_rank19_claim':False,'new_minimum6_premise':False,'solver_calls':0,
            'formal_composition_pending':True}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
