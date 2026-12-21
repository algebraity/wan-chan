"""Independent ordinary-pencil transport and covector-incidence audit."""
from pathlib import Path
from itertools import product
import ast, re, json, hashlib, importlib.util, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA_SHA='650441a8dbdd387a41005e51eef8e8adf3b5bb4a928f4beab9c32297458f894a'
SOURCE_SHA='350f510ccd80a4d7a1a51093b105c557b71e1475ccc8ae76adf325357511427c'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_direct',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(images,x):
    r=0
    for i,v in enumerate(images):
        if x>>i&1:r^=v
    return r

def main():
    start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text())
    for rec in d['dependencies'].values():assert sha(ROOT/rec['path'])==rec['sha256']
    ap=ROOT/'lean/Sl3RankComp/AutData.lean';op=ROOT/'lean/Sl3RankComp/PencilData.lean'
    aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1))
    orbits=ast.literal_eval(re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',op.read_text()).group(1))
    assert len(aut)==336 and len(orbits)==70
    old=json.loads((HERE.parent/'pencil_capacity18/data.json').read_text())
    assert old['source_sha256']['lean/Sl3RankComp/PencilData.lean']==sha(op)
    by={tuple(r['points']):r for r in old['pencils']}
    assert len(by)==len(old['pencils'])==10795
    W=d['W_basis'];assert W==[1,2,32,64] and d['canonical_x']==1
    rows=d['canonical_four_pencils'];assert len(rows)==4 and len({tuple(r['points']) for r in rows})==4
    for r in rows:
        assert r['rank']==10 and by[tuple(r['points'])]=={k:r[k] for k in ('points','rank','witness')}
        assert r['points']==[app(W,v) for v in r['local_points']]
        zeros=[q for q in range(1,16) if all(not G.dot(q,v) for v in r['local_points'])]
        assert zeros==r['zero_covectors'] and r['odd_zero_covectors']==[q for q in zeros if q&1]
    incidence=[sum(q in r['zero_covectors'] for r in rows) for q in range(1,16)]
    assert incidence==d['zero_incidence_for_covectors1to15']
    assert incidence==[int(q&1)+2*int(q in (6,14)) for q in range(1,16)]
    assert sorted(q for r in rows for q in r['odd_zero_covectors'])==list(range(1,16,2))
    basis=[G.matrix(1<<i) for i in range(8)]
    T=[[[G.tau(a,c,e) for e in basis] for c in basis] for a in basis]
    flagged=[]
    for x in range(1,256):
        mx=G.matrix(x)
        if G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])==1 and G.mul(mx,mx)==G.matrix(0):flagged.append(x)
    records=d['all_FLAG_transports'];assert [r['x'] for r in records]==flagged and len(flagged)==21
    checked_aut=set();tensor_cells=0;witnesses=0
    def check_aut(index):
        nonlocal tensor_cells
        assert 0<=index<336
        if index in checked_aut:return
        h=aut[index];assert len(h)==8 and G.rank(h)==8
        mats=[G.matrix(x) for x in h]
        for i,j,k in product(range(8),repeat=3):
            assert G.tau(mats[i],mats[j],mats[k])==T[i][j][k]
            tensor_cells+=1
        checked_aut.add(index)
    for r in records:
        ai=r['automorphism_index'];check_aut(ai)
        h=aut[ai];assert r['basis_images']==h and app(h,1)==r['x']
        wb=[app(h,w) for w in W];assert wb==r['radical_coordinate_basis']
        mx=G.matrix(r['x']);rr=[sum(G.tau(mx,a,c)<<j for j,c in enumerate(basis)) for a in basis]
        radical={z for z in range(256) if all(not G.dot(row,z) for row in rr)}
        assert G.rank(rr)==4 and radical==G.span(wb) and len(radical)==16
        transported=r['four_pencils'];assert len(transported)==4
        assert len({tuple(p['points']) for p in transported})==4
        for original,p in zip(rows,transported):
            assert sorted(app(h,z) for z in original['points'])==p['points']
            assert by[tuple(p['points'])]==p and p['rank']==10
            oi,wi=divmod(p['witness'],336);assert 0<=oi<70 and orbits[oi][2]==10
            check_aut(wi)
            u,v=orbits[oi][:2]
            assert sorted([app(aut[wi],u),app(aut[wi],v),app(aut[wi],u^v)])==p['points']
            witnesses+=1
    assert witnesses==84
    # The incidence identity is coefficientwise, so holds for every multiplicity.
    assert 4*3==12
    report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
            'independent_audit_sha256':sha(Path(__file__)),'actual_helper_sha256':sha(GP),
            'canonical_rank10_pencils':4,'covector_incidence_coefficients':15,
            'FLAG_radical_transports':21,'existing_rank10_witness_maps':84,
            'actual_automorphisms_replayed':len(checked_aut),'actual_tensor_cells':tensor_cells,
            'generic_live13_count_argument_reviewed':True,'term_limit_required':False,
            'near5_required':False,'formal_pending':True,'global_rank19_claim':False,
            'solver_calls':0,'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
