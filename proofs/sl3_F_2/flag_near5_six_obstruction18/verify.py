"""Complete seven-slot quotient cover with scalar dual negatives; no solver."""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from functools import reduce
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
DATA_SHA='0d2a9ed88bbc984b64338abc23cf34e72dec1087d99e77db191288c5d2b70b99'
spec=importlib.util.spec_from_file_location('OwnedSmallGeometry',HERE.parent/'rank4_segre_geometry_F2/verify.py')
G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
ALT=[10,68,160]
ALPHA,GAMMA=1,2
MANDATORY=[(a,a^3) for a in range(1,8) if a not in (1,3)]
ZERO=[(a,c) for a,c in product(range(8),repeat=2) if not(a and c)]
ZERO_TRIPLES=[(a,b,c) for a,c in ZERO for b in range(1,8)]

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):return reduce(int.__xor__,xs,0)
def app(images,x):return xor(images[i] for i in range(len(images)) if x>>i&1)
def outer(a,b,n=3):return sum((a>>i&1)*(b>>j&1)<<(n*i+j) for i,j in product(range(3),range(n)))
def quotient(v,line):
    assert line in (1,2)
    return v>>1 if line==1 else ((v&1)|((v>>2&1)<<1))
def projected_alt(line):
    return [outer(1<<i,quotient(1<<j,line),2)^outer(1<<j,quotient(1<<i,line),2)
            for i,j in ((0,1),(0,2),(1,2))]

def candidates():
    # Every non-e group has common nonzero B sum h. There are only two
    #slots beyond the five required groups; sort whole terms within groups.
    for h in range(1,8):
        cache={n:[bs for bs in combinations_with_replacement(range(1,8),n) if xor(bs)==h]
               for n in (1,2,3)}
        for ns in product(range(1,4),repeat=5):
            used=sum(ns)
            if used>7:continue
            for ne in range(8-used):
                nz=7-used-ne
                for grouped in product(*(cache[n] for n in ns)):
                    mandatory=[(a,b,c) for (a,c),bs in zip(MANDATORY,grouped) for b in bs]
                    for es in combinations_with_replacement(range(1,8),ne):
                        e_terms=[(1,b,2) for b in es]
                        for zs in combinations_with_replacement(ZERO_TRIPLES,nz):
                            yield h,ns,ne,nz,mandatory+e_terms+list(zs)

def sigma(m):
    return sum((m>>j&1)<<i for i,j in enumerate([0,4,8])) | sum(((m>>a^m>>b)&1)<<i for i,(a,b) in enumerate([(1,3),(2,6),(5,7)],3))
def lift(q):return sum((q>>i&1)<<j for i,j in enumerate([0,4,8,1,2,5]))

def main():
    started=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA
    d=json.loads((HERE/'data.json').read_text())
    dep={'actual_geometry_helper':HERE.parent/'rank4_segre_geometry_F2/verify.py',
         'near5_profile':HERE.parent/'flag_near5_live_profile18/data.json',
         'weight6_lines':HERE.parent/'flag_slack_lines18/data.json',
         'Alt3_rank5':HERE.parent/'alternating_three_rank5_F2/data.json',
         'Alt3_superspaces':HERE.parent/'alternating_three_rankone_superspaces_F2/data.json'}
    assert d['dependencies']=={k:sha(p) for k,p in dep.items()}
    assert d['FLAG_input']==1 and d['W_basis']==[1,2,32,64] and d['U_basis']==[2,32,64]
    mats=[G.matrix(1<<i) for i in range(8)]
    T=[[[G.tau(a,b,c) for c in mats] for b in mats] for a in mats]
    W,U=d['W_basis'],d['U_basis']
    assert all(G.tau(G.matrix(a),G.matrix(b),G.matrix(c))==0 for a,b,c in product(W,repeat=3))
    covectors=[sum(G.tau(G.matrix(U[i]),G.matrix(U[j]),mats[k])<<k for k in range(8))
               for i,j in ((0,1),(0,2),(1,2))]
    assert covectors==d['pairwise_bracket_covectors']==[4,16,8] and G.rank(covectors)==3
    # A nonzero Alt3 contraction has rank two. A proper B_R span would
    #make such a contraction lie in a single K line, which is impossible.
    for v in range(1,8):
        rows=[sum(G.dot(v,(m>>(3*i))&7)<<i for i in range(3)) for m in ALT]
        assert G.rank(rows)==2
    # Rebuild all dimension-five superspaces through formal quadratic images.
    assert {m for m in range(512) if sigma(m)==0}==G.span(ALT)
    points=[(a,c,outer(a,c)) for a,c in product(range(1,8),repeat=2)]
    assert len({m for a,c,m in points})==49
    assert {m for a,c,m in points}=={m for m in range(1,512) if G.rank([(m>>(3*i))&7 for i in range(3)])==1}
    spaces=sorted({tuple(sorted(G.span(q))) for q in combinations(range(1,64),2) if G.rank(q)==2})
    assert len(spaces)==651
    positive=[]
    for qs in spaces:
        inside=[(a,c,m) for a,c,m in points if sigma(m) in qs]
        if G.rank([m for a,c,m in inside])==5:
            assert len(inside)==6
            missing=set(range(1,8))-{a for a,c,m in inside};assert len(missing)==1
            shift=next(iter(missing))
            assert {a for a,c,m in inside}=={c for a,c,m in inside}
            assert all(c==a^shift for a,c,m in inside)
            assert xor(m for a,c,m in inside)==0
            assert all(G.rank([inside[i][2] for i in ids])==5 for ids in combinations(range(6),5))
            positive.append((shift,inside))
    assert len(positive)==7 and {s for s,_ in positive}==set(range(1,8))
    gl=[list(h) for h in product(range(1,8),repeat=3) if G.rank(h)==3]
    assert d['GL3_basis_images']==gl and len(gl)==168
    for h in gl:
        transformed=[outer(app(h,1<<i),app(h,1<<j))^outer(app(h,1<<j),app(h,1<<i))
                     for i,j in ((0,1),(0,2),(1,2))]
        assert G.span(transformed)==G.span(ALT)
    transports=d['ordered_line_pair_transports']
    assert {(r['alpha'],r['gamma']) for r in transports}=={(a,c) for a,c in product(range(1,8),repeat=2) if a!=c}
    assert len(transports)==42
    for rec in transports:
        h=rec['basis_images'];assert h in gl and h[:2]==[rec['alpha'],rec['gamma']]
        assert {(app(h,a),app(h,c)) for a,c in MANDATORY+[(1,2)]}=={
            (a,a^rec['alpha']^rec['gamma']) for a in range(1,8) if a!=rec['alpha']^rec['gamma']}
    assert d['canonical_mandatory_AC_pairs']==[list(p) for p in MANDATORY]
    assert d['zero_AC_pairs']==[list(p) for p in ZERO] and len(ZERO)==15
    S_A,S_C=projected_alt(1),projected_alt(2)
    assert d['projected_Alt3_after_A_line_quotient']==S_A
    assert d['projected_Alt3_after_C_line_quotient']==S_C
    certs=d['candidate_separators'];counts=Counter();shapes=Counter()
    for idx,(h,ns,ne,nz,terms) in enumerate(candidates()):
        assert idx<len(certs)
        assert len(terms)==7 and all(0<=a<8 and 0<b<8 and 0<=c<8 for a,b,c in terms)
        assert ns.count(1)+ns.count(2)+ns.count(3)==5 and sum(ns)+ne+nz==7
        for a,c in MANDATORY:
            assert xor(b for aa,b,cc in terms if (aa,cc)==(a,c))==h
        mode,dual,target=certs[idx]
        assert mode in (0,1) and 0<dual<64 and target in (0,1,2)
        line=1 if mode==0 else 2;S=S_A if mode==0 else S_C
        pp=[outer(b,quotient(a if mode==0 else c,line),2) for a,b,c in terms]
        assert all(not G.dot(dual,p) for p in pp)
        assert G.dot(dual,S[target])==1
        counts['scalar_dual_checks']+=8
        counts['AB_separators' if mode==0 else 'BC_separators']+=1
        shapes[(ne,nz)]+=1
        if mode==1:
            assert set(S_A)<=G.span([outer(b,quotient(a,1),2) for a,b,c in terms])
            counts['complete_AB_partial_controls']+=1
        counts['candidates']+=1
    assert counts['candidates']==len(certs)==57071
    assert dict(counts)==d['counts']
    assert [{'e_slots':e,'zero_AC_slots':z,'candidates':n} for (e,z),n in sorted(shapes.items())]==d['shape_counts']
    report={'status':'COMPLETE_FLAG_NEAR5_SIX_PROJECTED_OBSTRUCTION_PASS',
            'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
            'counts':dict(counts),'dimension5_superspaces_rebuilt':651,
            'positive_six_point_spaces':7,'ordered_line_pair_transports':42,
            'GL3_maps_checked':168,'zero_AC_types_included':15,
            'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,
            'seconds':time.monotonic()-started}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
