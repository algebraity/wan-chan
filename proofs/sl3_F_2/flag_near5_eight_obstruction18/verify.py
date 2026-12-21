"""Small rank-two plane and actual paired-input supports; no solver."""
from pathlib import Path
from itertools import combinations, product
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
DATA_SHA='1608ab70557b0324f41e9b9359af9015e2bc21708b7fd92b798da772126f596e'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_direct_geometry',GP)
G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
ALT=[10,68,160]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def matrix(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def sigma(m):
    return sum((m>>j&1)<<i for i,j in enumerate([0,4,8])) | sum(((m>>a^m>>b)&1)<<i for i,(a,b) in enumerate([(1,3),(2,6),(5,7)],3))
def input_type(x):
    mx=G.matrix(x)
    r=G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])
    return 'FLAG' if r==1 and G.mul(mx,mx)==G.matrix(0) else 'OTHER'
def actual_rank(x,b):
    return G.rank([sum(G.tau(G.matrix(x),a,c)<<j for j,c in enumerate(b)) for a in b])
def app(images,x):
    ans=0
    for i,q in enumerate(images):
        if x>>i&1:ans^=q
    return ans
def dependencies():
    names=['flag_near5_live_profile18','flag_near5_line_block18',
           'flag_near5_tight_four_obstruction18','flag_minimal_live13_pair_weights18',
           'cross_mode_rank4_pairs19','alternating_three_rank5_F2']
    return {name:{'data_sha256':sha(HERE.parent/name/'data.json'),
                  'source_sha256':sha(HERE.parent/name/'verify.py')} for name in names}

def main():
    started=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA
    d=json.loads((HERE/'data.json').read_text())
    assert d['dependencies']==dependencies() and d['actual_geometry_source_sha256']==sha(GP)
    S=G.span(ALT);assert {m for m in range(512) if sigma(m)==0}==S
    points=[(a,c,matrix(a,c)) for a,c in product(range(1,8),repeat=2)]
    planes=sorted({tuple(sorted(G.span(q))) for q in combinations(range(1,8),2)})
    assert len(planes)==7 and d['planes']==[list(p) for p in planes]
    intersection_rows=d['all_ordered_plane_intersections']
    assert [(tuple(r['P']),tuple(r['Q'])) for r in intersection_rows]==list(product(planes,repeat=2))
    for r in intersection_rows:
        P,Q=set(r['P']),set(r['Q'])
        block=G.span(matrix(a,c) for a,c in product(P,Q))
        intersection=sorted(block&S)
        assert len(block)==16 and r['alternating_intersection']==intersection
        assert len(intersection)==(2 if P==Q else 1)
    formal_rows=d['all_shared_plane_formal_preimages']
    assert [tuple(r['P']) for r in formal_rows]==planes
    for r in formal_rows:
        P=set(r['P']);block=G.span(matrix(a,c) for a,c in product(P,P))
        extension=G.span(ALT+list(block))
        formal_image={sigma(m) for m in block}
        assert len(extension)==64 and len(formal_image)==8
        assert extension=={m for m in range(512) if sigma(m) in formal_image}
        preimages=[{'a':a,'c':c,'matrix':m} for a,c,m in points if sigma(m) in formal_image]
        assert r['quadratic_image']==sorted(formal_image) and preimages==r['rankone_preimages']
        assert {(p['a'],p['c']) for p in preimages}==set(product(P-{0},repeat=2))
        assert G.span(p['matrix'] for p in preimages)==block and not S<=block
    for v in range(1,8):
        im=[sum(G.dot((m>>(3*i))&7,v)<<i for i in range(3)) for m in S]
        assert G.span(im)=={a for a in range(8) if not G.dot(a,v)}
        assert len(G.span(im))==4
    b=[G.matrix(1<<i) for i in range(8)]
    W,U=d['W_basis'],d['U_basis'];assert W==[1,2,32,64] and U==[2,32,64]
    assert all(G.tau(G.matrix(a),G.matrix(c),G.matrix(e))==0 for a,c,e in product(W,repeat=3))
    pairspace=[sum(G.tau(G.matrix(a),G.matrix(c),e)<<(3*i+j)
                   for i,a in enumerate(U) for j,c in enumerate(U)) for e in b]
    assert G.span(pairspace)==S
    canonical=d['canonical_paired_input_floors']
    assert [r['quotient_input'] for r in canonical]==list(range(1,8))
    allowed=[]
    for r in canonical:
        q=r['quotient_input'];y=app(U,q);pair=[y,y^1]
        ranks=[actual_rank(z,b) for z in pair]
        types=[input_type(z) for z in pair]
        assert r['physical_inputs']==pair and r['ranks']==ranks and r['types']==types
        if sum(ranks)<=8:
            assert ranks==[4,4] and types==['FLAG','FLAG'];allowed.append(q)
            assert [u for u in range(9) if u>=ranks[0] and 8-u>=ranks[1]]==[4]
    assert allowed==d['allowed_plane_annihilators']==[1,2]
    full=json.loads((HERE.parent/'flag_minimal_live13_pair_weights18/data.json').read_text())
    records=d['all_actual_FLAG_radical_pair_types']
    assert [r['x'] for r in records]==[r['x'] for r in full['flag_records']]
    pair_checks=0
    for r,old in zip(records,full['flag_records']):
        assert r['radical_basis']==old['radical_basis'] and len(r['pairs'])==len(old['pairs'])==7
        for pair,previous in zip(r['pairs'],old['pairs']):
            xs=previous['inputs'];rr=[actual_rank(z,b) for z in xs];types=[input_type(z) for z in xs]
            assert pair=={'inputs':xs,'ranks':rr,'types':types} and rr==previous['ranks']
            if sum(rr)<=8:assert rr==[4,4] and types==['FLAG','FLAG']
            pair_checks+=1
    scalar_rows=d['opposite_paired_weights']
    assert [(r['R_weight'],r['I_line_value']) for r in scalar_rows]==list(product(range(6),range(2)))
    for r in scalar_rows:
        j,e=r['R_weight'],r['I_line_value']
        assert r['weights']==[j+5*e,j+5*(1-e)] and min(r['weights'])<=5
        assert not all(w>=6 for w in r['weights'])
    rank_pairs=[[p,q] for p,q in product(range(2,4),repeat=2) if p+q<=4]
    assert rank_pairs==d['middle8_active_rank_pairs']==[[2,2]]
    report={'status':'FLAG_NEAR5_WEIGHT8_RANK_TWO_AND_POINT_OBSTRUCTION_PASS',
            'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
            'ordered_plane_pairs':49,'shared_plane_formal_preimage_cases':7,
            'rankone_formal_preimage_checks':343,'actual_radical_pairs':pair_checks,
            'allowed_canonical_annihilators':allowed,'opposite_scalar_cases':12,
            'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,
            'seconds':time.monotonic()-started}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
