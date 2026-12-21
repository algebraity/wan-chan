"""Separate maximal-pivot relation-map geometry and positive-certificate checks.
No primary helper, exploratory output, solver or negative module is imported.
"""
from itertools import combinations, product
from collections import Counter
import hashlib, json

def dot(a,b): return (a&b).bit_count()%2
def xor(rows,mask):
    out=0
    while mask:
        low=mask&-mask;out^=rows[low.bit_length()-1];mask^=low
    return out
def pivots(rows):
    p={}
    for v in rows:
        while v:
            k=v.bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    return p
def rank(rows):return len(pivots(rows))
def reduce(v,p):
    for k in sorted(p,reverse=True):
        if v>>k&1:v^=p[k]
    return v
def basis(rows):
    p=pivots(rows)
    return [p[k] for k in sorted(p,reverse=True)]
def kernel(rows,width):
    rows=list(rows);assert all(0<=v<1<<width for v in rows)
    p=pivots(rows);out=[]
    for free in range(width-1,-1,-1):
        if free in p:continue
        v=1<<free
        for k in sorted(p):
            if dot(v,p[k]):v^=1<<k
        assert all(not dot(v,r) for r in rows);out.append(v)
    assert len(out)==rank(out)==width-len(p)
    return out
def span(rows):
    out={0}
    for v in basis(rows):out|={w^v for w in tuple(out)}
    return out
def solver(rows):
    p={}
    for i,v in enumerate(rows):
        m=1<<i
        while v:
            k=v.bit_length()-1
            if k in p:v^=p[k][0];m^=p[k][1]
            else:p[k]=(v,m);break
    def solve(v):
        target=v;m=0
        for k in sorted(p,reverse=True):
            if v>>k&1:v^=p[k][0];m^=p[k][1]
        assert not v and xor(rows,m)==target
        return m
    return solve
def outer(a,b,width):return sum(b<<(width*i) for i in range(a.bit_length()) if a>>i&1)
def reverse4(v):return sum((v>>i&1)<<(3-i) for i in range(4))
def minor(rows,width,cert):
    rr,cc=cert['rows'],cert['columns']
    assert len(rr)==len(cc)==len(set(rr))==len(set(cc))
    assert all(0<=i<len(rows) for i in rr) and all(0<=j<width for j in cc)
    square=[sum((rows[i]>>j&1)<<k for k,j in enumerate(cc)) for i in rr]
    assert square==cert['square'] and rank(square)==len(rr) and cert['determinant_F2']==1
    return len(rr)
def digest(value):return hashlib.sha256(json.dumps(value,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def equations(bs,lb,D=None,ann=None):
    if D is None:D=kernel([sum((b>>k&1)<<i for i,b in enumerate(bs)) for k in range(4)],11)
    if ann is None:ann=kernel(lb,24)
    assert len(D)==7 and rank(D)==7 and len(ann)==rank(ann)==17
    assert all(not xor(bs,d) for d in D) and all(not dot(a,v) for a in ann for v in lb)
    rows=[sum(sum(dot(f,outer(b,1<<k,6))<<k for k in range(6))<<(6*i)
              for i,b in enumerate(bs) if d>>i&1) for d in D for f in ann]
    assert len(rows)==119 and all(0<=r<1<<66 for r in rows)
    return D,ann,rows
def induced(bs,D,c):return [xor([outer(b,(c>>(6*i))&63,6) for i,b in enumerate(bs)],d) for d in D]

def membership(rec,own):
    """Changed W/R coordinates and reverse whole-H order; direct primary XOR checks."""
    bs=list(reversed([reverse4(b) for b in rec['B']]))
    lb,actual=own['lb'],own['actual']
    D,ann,rows=equations(bs,lb);solutions=kernel(rows,66)
    images=[induced(bs,D,c) for c in solutions]
    union=basis(v for values in images for v in values)
    cert=rec['membership_certificate'];pb=rec['B'];plb=own['published']['L_basis']
    pd,pa,pr=equations(pb,plb,cert['original_D_basis'],cert['actual_ann_L_basis'])
    if rank(union)<7:
        ell=next(v for v in kernel(union,24) if any(dot(v,t) for t in lb))
        target=next(v for v in lb if dot(v,ell));solve=solver(rows);masks=[]
        for d in D:
            r=sum(sum(dot(ell,outer(b,1<<k,6))<<k for k in range(6))<<(6*i)
                  for i,b in enumerate(bs) if d>>i&1)
            m=solve(r);assert m<1<<119 and xor(rows,m)==r;masks.append(m)
        assert cert['route']=='PROPER_IMAGE'
        e=cert['output_separator'];t=cert['actual_nonzero_target'];assert 0<=e<1<<24
        assert t in span(plb) and dot(e,t)
        assert len(cert['all7_membership_row_XOR_masks'])==7
        for d,m in zip(pd,cert['all7_membership_row_XOR_masks']):
            m=int(m,16);assert 0<=m<1<<119
            expected=sum(sum(dot(e,outer(b,1<<k,6))<<k for k in range(6))<<(6*i)
                         for i,b in enumerate(pb) if d>>i&1)
            assert xor(pr,m)==expected
        return None,dict(route='PROPER_IMAGE',own_separator=ell,own_target=target,own_masks=masks)
    assert cert['route']=='UNIQUE_ORIGINAL_AH' and len(solutions)==7 and rank(union)==7
    gauges=[sum((1<<k)<<(6*i) for i in range(11)) for k in range(6)]
    assert rank(gauges)==6 and all(not any(induced(bs,D,g)) for g in gauges)
    chosen=next(c for c in reversed(solutions) if rank(induced(bs,D,c))==7)
    im=induced(bs,D,chosen);assert rank(gauges+[chosen])==7
    firstrows=[xor(D,solver(im)(v)) for v in actual]
    ah=[sum((row>>i&1)<<k for k,row in enumerate(firstrows)) for i in range(11)]
    assert rank(ah)==7 and all(a and not a&64 for a in ah)
    canonical={reverse4(b):a for b,a in zip(bs,ah)}
    assert [canonical[b] for b in pb]==cert['full_original_AH']
    pg=cert['all6_common_C_gauges'];pc=cert['nonzero_induced_C_assignment']
    assert len(pg)==6 and rank(pg+[pc])==7 and all(0<=v<1<<66 for v in pg+[pc])
    assert all(not dot(v,r) for v in pg+[pc] for r in pr)
    assert all(not any(induced(pb,pd,g)) for g in pg)
    pim=induced(pb,pd,pc);assert pim==cert['all7_independent_relation_images'] and rank(pim)==7
    assert minor(pr,66,cert['positive_E_rank59_minor'])==59
    assert minor(pim,24,cert['positive_induced_map_rank7_minor'])==7
    fr=cert['all8_original_first_value_rows'];assert len(fr)==8
    assert [sum((r>>i&1)<<k for k,r in enumerate(fr)) for i in range(11)]==cert['full_original_AH']
    for r,value in zip(fr,own['published']['actual_first_images']):
        assert r in span(pd) and xor([outer(b,(pc>>(6*i))&63,6) for i,b in enumerate(pb)],r)==value
    return canonical,dict(route='UNIQUE_ORIGINAL_AH',own_D=D,own_C=chosen,own_AH=canonical)

def capacities():
    spaces={frozenset([0,a,b,a^b]) for a,b in combinations(range(15,0,-1),2)}
    spaces|={frozenset(v for v in range(16) if not dot(v,f)) for f in range(15,0,-1)}
    assert Counter(len(s) for s in spaces)=={4:35,8:15}
    spaces=sorted(spaces,key=lambda s:tuple(sorted(s)),reverse=True)
    result={}
    for n in (9,11):
        supports=[sum(1<<(b-1) for b in row) for row in combinations(range(15,0,-1),n)]
        masks=[]
        for U in spaces:
            um=sum(1<<(b-1) for b in U if b);buckets=[0]*8
            for i,s in enumerate(supports):buckets[(s&um).bit_count()]|=1<<i
            values=[0]*8;above=0
            for k in range(7,-1,-1):values[k]=above;above|=buckets[k]
            assert above==(1<<len(supports))-1;masks.append(values)
        result[n]=(supports,masks)
    return spaces,result
def projected(v,quot):
    rows=[v>>(6*i)&63 for i in range(4)]
    return sum(xor(rows,f)<<(6*j) for j,f in enumerate(quot))

def geometry(G,T,data):
    published=data['all2667_actual_cross_domains'];assert len(published)==2667
    byq={tuple(r['Q_nonzero']):(i,r) for i,r in enumerate(published)};assert len(byq)==2667
    points=sorted(G.ann([64])-{0},reverse=True)
    planes={tuple(sorted([a,b,a^b])) for a,b in combinations(points,2)};assert set(byq)==planes
    Uspaces,capacity=capacities();out={};split=Counter();supports=0;failures=0;pool_count=0
    for q in sorted(planes,reverse=True):
        qi,r=byq[q];qb=G.greedy(q);R=G.greedy(G.ann(q));assert len(R)==6
        actual=[sum(G.dot(T[a][w],c)<<(6*i+k) for i,w in enumerate(G.W) for k,c in enumerate(R)) for a in G.U]
        lb=basis(actual);ls=span(lb);j=len(lb)
        canonR=r['R_basis'];assert G.span(canonR)==G.ann(q) and len(canonR)==6
        assert G.span(r['Q_basis'])=={0,*q} and len(r['Q_basis'])==2
        coords={G.combo(R,i):i for i in range(64)};ca=[coords[c] for c in canonR]
        def move(v):return sum(dot(v>>(6*(3-i))&63,c)<<(6*i+k) for i in range(4) for k,c in enumerate(ca))
        canonical=[move(v) for v in actual]
        assert canonical==r['actual_first_images'] and span(map(move,lb))==span(r['L_basis'])
        assert len(r['L_basis'])==rank(r['L_basis'])==j and minor(canonical,24,r['positive_L_rank_minor'])==j
        r1=set()
        for m in ls:
            rows=[m>>(6*i)&63 for i in range(4)]
            if rank(rows)==1:
                cm=move(m);cr=[cm>>(6*i)&63 for i in range(4)];c=next(v for v in cr if v)
                b=sum(bool(v)<<i for i,v in enumerate(cr));assert cm==outer(b,c,6);r1.add((b,c))
        pf=r['all15_complete_rankone_fibers'];assert len(pf)==15
        assert all(len(cs)==len(set(cs)) for cs in pf)
        assert {(b,c) for b,cs in enumerate(pf,1) for c in cs}==r1
        free=not r1;assert r['rankone_free']==free;split[j,free]+=1
        own=dict(q=q,Q=qb,R=R,actual=actual,lb=lb,published=r,index=qi)
        if free:
            n=j+4;ss,masks=capacity[n];covered=0
            for ui,U in enumerate(Uspaces):
                quot=kernel(U,4);cols=[projected(v,quot) for v in lb]
                t=rank(cols);threshold=(len(U).bit_length()-1)+j-t
                if threshold<7:covered|=masks[ui][threshold]
            remain=((1<<len(ss))-1)^covered
            kept={sum(1<<(reverse4(b)-1) for b in range(1,16) if ss[i]>>(b-1)&1)
                  for i in range(len(ss)) if remain>>i&1}
            assert kept==set(r['surviving_supports']) and r['full_support_count']==len(ss)
            assert r['covered_failure_count']==covered.bit_count()
            # Every published pooled minor is checked in its own literal physical coordinates.
            ps=data['all50_middle_U_and_exact_quotients'];assert len(ps)==50
            primary_cover=0;canonical_supports=data['complete_distinct_supports_'+str(n)]
            assert len(canonical_supports)==len(ss) and len(set(canonical_supports))==len(ss)
            assert set(canonical_supports)=={sum(1<<(b-1) for b in row) for row in combinations(range(1,16),n)}
            for ui,rm,cm in r['positive_capacity_minor_pool']:
                assert 0<=ui<50;u=ps[ui];ub=u['basis'];quot=u['quotient_rows']
                assert span(ub)==set(u['points']) and len(ub) in (2,3)
                assert len(quot)==rank(quot)==4-len(ub) and {v for v in range(16) if all(not dot(v,f) for f in quot)}==set(u['points'])
                assert u['support_mask']==sum(1<<(b-1) for b in u['points'] if b)
                cols=[projected(v,quot) for v in r['L_basis']]
                rows=[sum((v>>k&1)<<i for i,v in enumerate(cols)) for k in range(6*len(quot))]
                ri=[i for i in range(len(rows)) if rm>>i&1];ci=[i for i in range(j) if cm>>i&1]
                assert 0<=rm<1<<len(rows) and 0<=cm<1<<j and len(ri)==len(ci)
                square=[sum((rows[i]>>k&1)<<z for z,k in enumerate(ci)) for i in ri]
                assert rank(square)==len(ri);threshold=len(ub)+j-len(ri)
                # Convert U to reversed own W coordinates; incidence order differs entirely.
                ownU=frozenset(reverse4(b) for b in u['points']);ownui=Uspaces.index(ownU)
                primary_cover|=masks[ownui][threshold]
                pool_count+=1
            assert primary_cover==covered
            own['kept']=kept;supports+=len(ss);failures+=covered.bit_count()
        out[qi]=own
    assert split=={(5,True):2,(6,False):7,(7,True):1818,(7,False):840}
    assert supports==2491580 and failures==2490746
    return out,dict(domains=len(out),census={str(k):v for k,v in sorted(split.items())},support_tests=supports,
                    capacity_failures=failures,published_positive_minor_pool_checks=pool_count,
                    exact_survivor_pairs=sum(len(r.get('kept',[])) for r in out.values()))

def same_g(G,T,rec,canonical,radicals):
    pb=rec['B'];AH=[canonical[b] for b in pb];q=rec['Q_basis'];R=rec['R_basis']
    s=rec['same_original_G_and_positive_witnesses'];assert rec['membership_certificate']['full_original_AH']==AH
    # Own quotient reverses W and H order and uses greatest rather than least pivots.
    ownh=list(reversed([(a,reverse4(b)) for a,b in zip(AH,pb)]))
    pp=[outer(a,b,4) for a,b in ownh];kp=pivots(pp)
    assert len(kp)==10 and not xor(pp,2047)
    ownz=[reduce(sum(G.dot(T[a][w],c)<<(4*i+k) for i,a in enumerate(G.U) for k,w in enumerate(G.W)),kp) for c in G.U]
    assert rank(ownz)==2 and all(not xor(ownz,v) for v in R)
    triples=set();ownfibers={}
    for c,d in combinations(sorted(span(q)-{0},reverse=True),2):
        e1=next(v for v in range(255,-1,-1) if dot(c,v)==1 and dot(d,v)==0)
        e2=next(v for v in range(255,-1,-1) if dot(c,v)==0 and dot(d,v)==1)
        targets=[xor(ownz,e1),xor(ownz,e2)];assert rank(targets)==2
        assert all(ownz[i]==((targets[0] if c>>i&1 else 0)^(targets[1] if d>>i&1 else 0)) for i in range(8))
        fibers=[[],[]]
        for a in range(255,0,-1):
            if a&64:continue
            for b in range(15,0,-1):
                v=reduce(outer(a,b,4),kp)
                for k,t in enumerate(targets):
                    if v==t:fibers[k].append((a,reverse4(b)))
        ownfibers[c,d]=fibers
        for (a,b),(e,f) in product(*fibers):triples.add(tuple(sorted([(a,b,c),(e,f,d)])))
    # Validate the primary's different quotient as a literal linear operator.
    original=[outer(a,b,4) for a,b in zip(AH,pb)];pk=pivots(original)
    assert span(s['KH_basis'])==span(original) and len(s['KH_basis'])==10
    assert minor(original,32,s['positive_KH_rank10_minor'])==10
    units=s['exact_quotient_on_all32_units'];assert len(units)==32 and rank(units)==22
    assert all(not reduce((1<<i)^v,pk) for i,v in enumerate(units))
    assert all(not xor(units,v) for v in original)
    zp=[xor(units,sum(G.dot(T[a][w],c)<<(4*i+k) for i,a in enumerate(G.U) for k,w in enumerate([1,4,64,128]))) for c in G.U]
    assert zp==s['full_third_quotient_slices'] and rank(zp)==2
    sections=s['same_Q_sections'];assert len(sections)==2
    assert [sum(dot(v,c)<<k for k,c in enumerate(q)) for v in sections]==[1,2]
    targets=[xor(zp,v) for v in sections];targets.append(targets[0]^targets[1])
    assert targets==s['independent_directions']
    fibers=[[],[],[]]
    for a in range(1,256):
        if a&64:continue
        for b in range(1,16):
            v=xor(units,outer(a,b,4))
            for k,t in enumerate(targets):
                if v==t:fibers[k].append([a,b])
    assert fibers==s['complete_rankone_fibers']
    seen=set();counts=Counter();actualranks={v:rank(T[v][u] for u in G.U) for v in range(256)}
    for v in s['all_canonical_G_pairs']:
        first,middle,cg=v['full_original_A'],v['original_b'],v['coupled_full_CG']
        assert first[:11]==AH and middle[:11]==pb and len(first)==len(middle)==13 and len(cg)==2
        tr=tuple(sorted((first[11+k],middle[11+k],cg[k]) for k in range(2)))
        assert tr in triples and tr not in seen;seen.add(tr)
        assert all(not a&64 and a for a in first) and all(middle)
        assert rank(cg)==2 and span(cg)==span(q)
        assert all((xor(units,outer(first[11],middle[11],4)) if cg[0]>>i&1 else 0)^
                   (xor(units,outer(first[12],middle[12],4)) if cg[1]>>i&1 else 0)==zp[i] for i in range(8))
        ownrad=[]
        for point,typ,wb in radicals:
            zeros=[i for i,a in enumerate(first) if all(not dot(a,w) for w in wb)]
            if len(zeros)>=(6 if typ=='SEM' else 5):ownrad.append(point)
        witness=v['positive_first_family_witness'];kind=witness['kind'];counts[kind]+=1
        if ownrad:
            assert kind=='RADICAL_LIVENESS'
            point=witness['point'];typ,wb=next((typ,wb) for u,typ,wb in radicals if u==point)
            assert witness['type']==typ and span(witness['radical_basis'])==span(wb)
            indices=witness['same_original_zero_indices'];required=6 if typ=='SEM' else 5
            assert len(indices)==len(set(indices))==required and all(0<=i<13 for i in indices)
            assert all(not dot(first[i],w) for i in indices for w in wb)
        else:
            assert kind=='EXACT_ACTIVITY_PAIR'
            # Independently search the complete pair domain, rather than assuming its point.
            pairs=[u for u in range(255,-1,-1) if 5+2*sum(dot(a,u) for a in first)<actualranks[u]+actualranks[u^64]]
            assert pairs and witness['point'] in pairs
            point,shift=witness['point'],witness['shifted_point'];live=sum(dot(a,point) for a in first)
            assert point^shift==64 and witness['known_live']==live==3 and witness['exact_whole_activity_sum']==11
            minors=witness['positive_actual_slice_minors'];assert len(minors)==2
            for u,m in zip([point,shift],minors):
                assert m['point']==u
                assert minor([T[u][a] for a in G.U],8,m)==6
        assert v['ordered_G_slot_maps']==[list(range(13)),list(range(11))+[12,11]]
        assert v['whole_G_slot_swap_covers_second_order']
        for order in v['ordered_G_slot_maps']:
            ordered=[first[i] for i in order]
            if kind=='RADICAL_LIVENESS':
                assert all(not dot(ordered[order.index(i)],w) for i in witness['same_original_zero_indices'] for w in witness['radical_basis'])
            else:assert sum(dot(a,point) for a in ordered)==3
    assert seen==triples
    return dict(complete_physical_G_triples=sorted(triples),fiber_sizes=[list(map(len,f)) for f in ownfibers.values()],witness_counts=dict(counts))
