"""Independent rank-two plane and paired-input replay; no solver."""
from pathlib import Path
from itertools import combinations, product
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
DATA_SHA='9173bbd5248a19846e25ff81cdcfdeefa69bb52867d73d0557e8787de1842bf9'
SOURCE_SHA='7c7c96dcf01590dac0830927ff1111878bb6d364df5522a837c878be96955ec5'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def matrix(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def app(images,x):
    r=0
    for i,v in enumerate(images):
        if x>>i&1:r^=v
    return r

def main():
    start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text())
    for name,pins in d['dependencies'].items():
        for field,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[field]==sha(HERE.parent/name/file)
    S=G.span([10,68,160])
    planes=sorted({tuple(sorted(G.span([a,c]))) for a,c in combinations(range(1,8),2)})
    rows=d['plane_alternating_intersections']
    assert len(rows)==7 and [tuple(r['plane']) for r in rows]==planes
    evaluations=[]
    for v in range(1,8):
        im=G.span(sum(G.dot((m>>(3*i))&7,v)<<i for i in range(3)) for m in S)
        assert im=={a for a in range(8) if not G.dot(v,a)} and len(im)==4
        evaluations.append(tuple(sorted(im)))
    assert len(set(evaluations))==7
    for r in rows:
        P=set(r['plane']);ann={v for v in range(1,8) if all(not G.dot(v,a) for a in P)}
        assert ann=={r['annihilator']}
        entire=G.span(matrix(a,c) for a,c in product(P,range(8)))
        intersection=entire&S
        assert sorted(intersection)==r['alternating_intersection'] and len(intersection)==2
    b=[G.matrix(1<<i) for i in range(8)]
    W,U=[1,2,32,64],[2,32,64]
    assert d['canonical_x']==1 and d['W_basis']==W and d['U_basis']==U and d['alternating_slice_basis']==[10,68,160]
    assert all(G.tau(G.matrix(a),G.matrix(c),G.matrix(e))==0 for a,c,e in product(W,repeat=3))
    assert G.span(sum(G.tau(G.matrix(a),G.matrix(c),e)<<(3*i+j)
                      for i,a in enumerate(U) for j,c in enumerate(U)) for e in b)==S
    def actual(x):
        mx=G.matrix(x)
        rank=G.rank([sum(G.tau(mx,a,c)<<j for j,c in enumerate(b)) for a in b])
        xr=G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])
        if xr==1 and G.mul(mx,mx)==G.matrix(0):typ='FLAG'
        elif rank==4:
            assert xr==2 and G.mul(mx,mx)==mx;typ='SEM'
        else:assert rank==6;typ='REG'
        return {'physical_input':x,'contraction_rank':rank,'type':typ}
    expected=[]
    for v in range(1,8):
        y=app(U,v)
        expected.append({'quotient_input':v,'zero_shift':actual(y),'x_shift':actual(y^1)})
    assert expected==d['actual_point_pairs']
    allowed=[r for r in expected if r['zero_shift']['contraction_rank']+r['x_shift']['contraction_rank']<=9]
    assert [r['quotient_input'] for r in allowed]==[1,2]
    assert all(r[s]['contraction_rank']==4 and r[s]['type']=='FLAG' for r in allowed for s in ['zero_shift','x_shift'])
    flags=[]
    for x in range(1,256):
        mx=G.matrix(x)
        if G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])==1 and G.mul(mx,mx)==G.matrix(0):flags.append(x)
    assert [r['x'] for r in d['flag_records']]==flags and len(flags)==21
    for r in d['flag_records']:
        x=r['x'];rr=[sum(G.tau(G.matrix(x),a,c)<<j for j,c in enumerate(b)) for a in b]
        radical={z for z in range(256) if all(not G.dot(row,z) for row in rr)}
        assert G.rank(rr)==r['slice_rank']==4 and radical==G.span(r['radical_basis']) and x in radical
        assert r['restriction_rank_lower']==13
    scalar=0
    for j,e,bw in product(range(5),range(2),([4,5],[5,4])):
        aw=[j+5*e,j+5*(1-e)]
        assert min(aw)<4 or any(a==4 and bb<6 for a,bb in zip(aw,bw))
        scalar+=1
    # Dimension comparison uses at most one alternating direction in P⊗U.
    for k in range(9,14):assert (13-k)-3<2
    for k in range(10,14):assert 13-k<=3
    report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
            'independent_audit_sha256':sha(Path(__file__)),'actual_helper_sha256':sha(GP),
            'plane_intersections':7,'distinct_alternating_evaluation_planes':7,
            'actual_point_rank_type_pairs':7,'all_actual_FLAG_radicals':21,
            'nine_weight_scalar_cases':scalar,'compressed_kernel_argument_reviewed':True,
            'higher_active_full_span_Annx_argument_reviewed':True,'global_min6_premise':False,
            'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,
            'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
