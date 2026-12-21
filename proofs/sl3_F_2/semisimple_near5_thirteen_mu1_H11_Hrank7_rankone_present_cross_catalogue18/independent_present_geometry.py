"""Separate physical geometry, fixed reverse-order multiplicities and actual maps.
No packet producer/helper or exploratory result is imported.
"""
from itertools import combinations,product
from collections import Counter

def decode(word,n):
    assert isinstance(word,str) and len(word)==n
    v=int(word,16);bs=tuple(v>>(4*i)&15 for i in range(n))
    assert v<1<<(4*n) and all(bs) and bs==tuple(sorted(bs))
    return bs

def project(L,v,quot):
    rows=[v>>(6*i)&63 for i in range(4)]
    return sum(L.xor(rows,f)<<(6*i) for i,f in enumerate(quot))

def to_primary(L,v,ca):
    return sum(L.dot(v>>(6*(3-i))&63,c)<<(6*i+k) for i in range(4) for k,c in enumerate(ca))

def all_spaces(L):
    sets={frozenset([0,b]) for b in range(1,16)}
    sets|={frozenset([0,a,b,a^b]) for a,b in combinations(range(1,16),2)}
    sets|={frozenset(v for v in range(16) if not L.dot(v,f)) for f in range(1,16)}
    out=sorted(sets,key=lambda s:tuple(sorted(s)),reverse=True)
    assert len(out)==65 and Counter(len(u) for u in out)=={2:15,4:35,8:15}
    return out

def multisets(L,spaces,caps,n):
    """Every multiplicity0..bound; physical order differs from the producer."""
    directions=list(range(15,0,-1));pointcap={next(iter(u-{0})):cap for u,cap in zip(spaces,caps) if len(u)==2}
    higher=[(u,c) for u,c in zip(spaces,caps) if len(u)>2]
    budget=[c for _,c in higher];incidence={b:[i for i,(u,_) in enumerate(higher) if b in u] for b in directions}
    suffix=[0]*16
    for i in range(14,-1,-1):suffix[i]=suffix[i+1]+pointcap[directions[i]]
    multiplicity=[0]*16;leaves=set();nodes=0
    def visit(i,left):
        nonlocal nodes
        nodes+=1
        if left==0:
            physical=tuple(sorted(L.reverse4(b) for b in range(1,16) for _ in range(multiplicity[b])))
            assert len(physical)==n and L.rank(physical)==4 and physical not in leaves
            leaves.add(physical);return
        if i==15 or left>suffix[i]:return
        b=directions[i];indices=incidence[b];upper=min(left,pointcap[b],*(budget[k] for k in indices))
        for count in range(upper+1):
            if left-count>suffix[i+1]:continue
            multiplicity[b]=count
            for k in indices:budget[k]-=count;assert budget[k]>=0
            visit(i+1,left-count)
            for k in indices:budget[k]+=count
        multiplicity[b]=0
    visit(0,n)
    return leaves,nodes

def build(G,L,T,data):
    domains=data['all2667_actual_cross_domains'];assert len(domains)==2667
    expected={tuple(sorted([a,b,a^b])) for a,b in combinations(sorted(G.ann([64])-{0},reverse=True),2)}
    assert len(expected)==2667 and {tuple(r['Q_nonzero']) for r in domains}==expected
    spaces=all_spaces(L);published_spaces=data['all65_middle_subspaces_and_exact_quotients'];assert len(published_spaces)==65
    physical_spaces=[]
    for r in published_spaces:
        u=frozenset(r['points']);assert G.span(r['basis'])==set(u) and len(r['basis']) in (1,2,3)
        quot=r['quotient_rows'];assert len(quot)==L.rank(quot)==4-len(r['basis'])
        assert {v for v in range(16) if all(not L.dot(v,f) for f in quot)}==set(u)
        assert r['support_mask']==sum(1<<(b-1) for b in u if b)
        physical_spaces.append(u)
    assert set(physical_spaces)=={frozenset(L.reverse4(b) for b in u) for u in spaces}
    out={};census=Counter();leafcounts=Counter();nodes=minorchecks=0
    for i,r in enumerate(domains):
        assert r['index']==i;Q=tuple(r['Q_nonzero']);assert len(Q)==len(set(Q))==3
        R=G.greedy(G.ann(Q));assert len(R)==6 and 64 in G.span(R)
        actual=[sum(G.dot(T[a][w],c)<<(6*j+k) for j,w in enumerate(G.W) for k,c in enumerate(R)) for a in G.U]
        lb=L.basis(actual);j=len(lb);ls=L.span(lb)
        assert G.span(r['Q_basis'])=={0,*Q} and len(r['Q_basis'])==2
        assert G.span(r['R_basis'])==G.ann(Q) and len(r['R_basis'])==6
        coords={G.combo(R,k):k for k in range(64)};ca=[coords[c] for c in r['R_basis']]
        assert [to_primary(L,v,ca) for v in actual]==r['actual_first_images']
        assert {to_primary(L,v,ca) for v in ls}==L.span(r['L_basis']) and len(r['L_basis'])==L.rank(r['L_basis'])==j
        assert L.minor(r['actual_first_images'],24,r['positive_L_rank_minor'])==j
        fibers=set()
        for v in ls:
            rows=[v>>(6*k)&63 for k in range(4)]
            if L.rank(rows)==1:
                m=to_primary(L,v,ca);rr=[m>>(6*k)&63 for k in range(4)];c=next(z for z in rr if z)
                b=sum(bool(z)<<k for k,z in enumerate(rr));assert m==L.outer(b,c,6);fibers.add((b,c))
        pf=r['all15_complete_rankone_fibers'];assert len(pf)==15 and all(len(cs)==len(set(cs)) for cs in pf)
        assert {(b,c) for b,cs in enumerate(pf,1) for c in cs}==fibers
        present=bool(fibers);assert r['rankone_present']==present;census[j,present]+=1
        own=dict(index=i,Q=Q,R=R,actual=actual,lb=lb,ca=ca,published=r)
        if present:
            caps=[]
            for u in spaces:
                quot=L.kernel(u,4);t=L.rank(project(L,v,quot) for v in lb)
                caps.append(len(u).bit_length()-1+j-t)
            descriptors=r['all65_positive_quotient_minor_descriptors'];assert len(descriptors)==65
            assert len(r['all65_capacity_upper_bounds'])==65
            for ui,(tag,rm,cm) in enumerate(descriptors):
                assert tag==ui;u=published_spaces[ui];quot=u['quotient_rows']
                cols=[project(L,v,quot) for v in r['L_basis']]
                rows=[sum((v>>k&1)<<t for t,v in enumerate(cols)) for k in range(6*len(quot))]
                assert 0<=rm<1<<len(rows) and 0<=cm<1<<j
                rr=[k for k in range(len(rows)) if rm>>k&1];cc=[k for k in range(j) if cm>>k&1]
                square=[sum((rows[a]>>b&1)<<k for k,b in enumerate(cc)) for a in rr]
                assert len(rr)==len(cc)==L.rank(square)
                bound=len(u['basis'])+j-len(rr)
                ownu=frozenset(L.reverse4(b) for b in u['points']);ownui=spaces.index(ownu)
                assert bound==caps[ownui]==r['all65_capacity_upper_bounds'][ui];minorchecks+=1
            leaves,count=multisets(L,spaces,caps,j+4);nodes+=count
            primary=[decode(s,j+4) for s in r['minimal_multisets_packed_hex']]
            assert len(primary)==len(set(primary)) and set(primary)==leaves
            own['leaves']=leaves;leafcounts[j]+=len(leaves)
        out[i]=own
    assert census=={(5,False):2,(6,True):7,(7,False):1818,(7,True):840}
    assert leafcounts=={6:192,7:119179} and minorchecks==847*65
    return out,dict(census={str(k):v for k,v in sorted(census.items())},physical_multisets=dict(leafcounts),
                    complete_recursive_nodes=nodes,published_positive_capacity_minors=minorchecks)

def verify_map(G,T,r):
    g=tuple(r['conjugator']>>i&1 for i in range(9));gi=tuple(r['inverse_conjugator']>>i&1 for i in range(9))
    identity=(1,0,0,0,1,0,0,0,1);assert G.mm(g,gi)==G.mm(gi,g)==identity
    units=[]
    for a in G.U:
        m=G.mm(G.mm(g,G.mat(a)),gi)
        if r['transpose']:m=tuple(m[3*j+i] for i in range(3) for j in range(3))
        units.append(G.coord(m))
    inputs=[G.combo(units,v) for v in range(256)];assert len(set(inputs))==256
    inv={v:i for i,v in enumerate(inputs)};back=[inv[v] for v in range(256)]
    cov=[sum(G.dot(a,back[u])<<i for i,u in enumerate(G.U)) for a in range(256)]
    assert r['inputs']==inputs and r['inverse_inputs']==back and r['covectors']==cov and r['center']==inputs[64]
    for a,b,c in product(G.U,repeat=3):assert G.dot(T[inputs[a]][inputs[b]],inputs[c])==G.dot(T[a][b],c)
    for c,u in product(range(256),G.U):assert G.dot(cov[c],inputs[u])==G.dot(c,u)
    return tuple(inputs)

def orbits(G,L,T,data,domains):
    maps=data['all12_actual_x_fixing_maps'];assert len(maps)==12
    own={tuple(G.combo(r['images'],v) for v in range(256)) for r in G.physical_automorphisms(T)}
    assert {verify_map(G,T,r) for r in maps}==own and all(r['center']==64 for r in maps)
    normals=data['all28_actual_source_normalizations'];assert len(normals)==28
    sems={v for v in range(1,256) if G.mm(G.mat(v),G.mat(v))==G.mat(v)}
    assert {r['center'] for r in normals}==sems and len({verify_map(G,T,r) for r in normals})==28
    qindex={tuple(r['Q']):i for i,r in domains.items() if 'leaves' in r};remaining=set(qindex);ownorbits=set()
    while remaining:
        q=max(remaining);orb=set()
        for inputs in own:
            inv={v:i for i,v in enumerate(inputs)}
            cov=lambda a:sum(G.dot(a,inv[u])<<k for k,u in enumerate(G.U))
            orb.add(tuple(sorted(cov(a) for a in q)))
        assert orb<=remaining;remaining-=orb;ownorbits.add(frozenset(qindex[a] for a in orb))
    assert len(ownorbits)==105
    records=data['all105_exact_actual_Q_orbits'];assert len(records)==105;seen=set();reps=[];representative_cases=0
    for r in records:
        ri=r['representative_domain'];rep=domains[ri];members=r['members'];ids=frozenset(m['target_domain'] for m in members)
        assert ids in ownorbits and ids not in seen;seen.add(ids);reps.append(ri)
        assert r['representative_multiset_count']==len(rep['leaves']);representative_cases+=len(rep['leaves'])
        assert len(members)==len(ids)
        for binding in members:
            move=maps[binding['actual_map']];target=domains[binding['target_domain']]
            assert tuple(sorted(move['covectors'][a] for a in rep['Q']))==target['Q']
            wc={G.combo([1,4,64,128],i):i for i in range(16)}
            rows=[wc[move['inverse_inputs'][w]] for w in [1,4,64,128]]
            bc=[sum(G.dot(b,row)<<i for i,row in enumerate(rows)) for b in range(16)]
            assert sorted(bc)==list(range(16)) and bc==binding['middle_covector_map']
            coordinates={G.combo(rep['published']['R_basis'],i):i for i in range(64)}
            rc=[coordinates[move['inverse_inputs'][v]] for v in target['published']['R_basis']]
            assert rc==binding['R_inverse_coordinate_rows']
            moved={tuple(sorted(bc[b] for b in bs)) for bs in rep['leaves']}
            assert moved==target['leaves'] and binding['exact_transported_multiset_count']==len(moved)
    assert seen==ownorbits and representative_cases==17078
    return reps,dict(actual_orbits=105,all_physical_domain_bindings=847,representative_multiset_cases=representative_cases,
                     physical_multiset_cases=sum(len(r['leaves']) for r in domains.values() if 'leaves' in r),
                     actual_x_fixing_maps=12,actual_source_maps=28)
