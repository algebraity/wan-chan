"""Independent full original-domain and Boolean-minor own8 unequal audit."""
from pathlib import Path
from itertools import product, combinations, permutations
from collections import Counter
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='946480e17a706a2443a6bbfb027c274dece821a6180c30b915e262c379c8f81f'
SOURCE='2527c196257305e4337b655c58fa392c056b0a28f3304052634cce09c12c096a'
CERT='62410375745bce2b36d1a2b6a9799fe63ac01200700bf3ed968fd0066f07ea2a'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
X=64;W=[1,4,64,128];U=[1,4,128];E=[4,64,128]
FIRST=[2,2,3,3,6,6,7,7,1,5];NEAR=[128,132,192,196]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def bits(v):
    while v:
        b=v&-v;yield b.bit_length()-1;v^=b
def xx(vs):
    out=0
    for v in vs:out^=v
    return out
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):return xx(bs[j] for j in bits(v))
def span(vs):
    out={0}
    for v in vs:out|={w^v for w in out}
    return out
def rank(vs):
    piv={}
    for v in vs:
        while v:
            j=(v&-v).bit_length()-1
            if j in piv:v^=piv[j]
            else:piv[j]=v;break
    return len(piv)
def basis(vs):
    out=[]
    for v in sorted(vs):
        if rank(out+[v])>len(out):out.append(v)
    return out
def outer(a,c,n=8):return sum(((a>>i&1)*(c>>j&1))<<(n*i+j) for i,j in product(range(n),repeat=2))
def compositions(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for z in compositions(n-a,k-1):yield (a,)+z
def pull(q,iv):return sum(dot(q,w)<<i for i,w in enumerate(iv))
def affine(rows,n,free):
    """Different pivot order, complete RREF with the announced free variables."""
    assert len(free)==len(set(free)) and free==sorted(free) and set(free)<=set(range(n))
    work=list(rows);mask=(1<<n)-1;pivcols=[i for i in range(n) if i not in set(free)]
    pivotrows={};r=0
    for col in pivcols:
        at=next((j for j in range(r,len(work)) if work[j]>>col&1),None)
        assert at is not None,('nonfree pivot missing',col)
        work[r],work[at]=work[at],work[r]
        for j in range(len(work)):
            if j!=r and work[j]>>col&1:work[j]^=work[r]
        pivotrows[col]=r;r+=1
    assert all(z==0 for z in work[r:]), 'free coordinates are not a full affine bijection'
    vals=[0]*n
    for j,col in enumerate(free):vals[col]=1<<(j+1)
    for col,ri in pivotrows.items():
        z=work[ri];assert (z&mask)&sum(1<<j for j in pivcols)==1<<col
        vals[col]=(z>>n)&1
        for j,f in enumerate(free):
            if z>>f&1:vals[col]^=1<<(j+1)
    for z in rows:assert xx(vals[i] for i in bits(z&mask))==z>>n
    assert len(pivcols)+len(free)==n
    return vals
def apoly(v):return ({0} if v&1 else set())|{1<<j for j in bits(v>>1)}
def pmul(a,b):
    z=set()
    for u,v in product(a,b):
        q=u|v  # F2 coordinates: parameter squares reduce to the parameter.
        if q in z:z.remove(q)
        else:z.add(q)
    return z
def minor_polys(vals,ab,cb,offsets):
    ps=[]
    for aa,cc,o in zip(ab,cb,offsets):
        nc=len(cc)
        for i,j in combinations(range(len(aa)),2):
            for k,l in combinations(range(nc),2):
                ps.append(pmul(apoly(vals[o+i*nc+k]),apoly(vals[o+j*nc+l]))^
                    pmul(apoly(vals[o+i*nc+l]),apoly(vals[o+j*nc+k])))
    return ps
def pxor(ps,h):
    z=set()
    for j in bits(h):z^=ps[j]
    return z
def compose(v,sub):return (v&1)^xx(sub[j] for j in bits(v>>1))

def main():
    start=time.monotonic()
    assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT
    assert sha(HELPER)==HELPER_SHA
    d=read(HERE/'data.json');g=d['geometry']
    for path,pin in d['immutable_dependencies'].items():assert sha(ROOT/path)==pin
    sp=importlib.util.spec_from_file_location('independent_unequal_actual_array',HELPER)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    source_counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
    allcounts=list(compositions(10,7));assert len(allcounts)==8008
    rebuilt=[]
    for cls in source_counts['canonical_profile_classes3']:
        eb=cls['E_basis'];floors=[rank(A.rows(lin(eb,v))) for v in range(1,8)]
        assert floors==cls['point_rank_floors']
        pencil=cls['pencil_rank_floors_by_normal']
        good=[]
        for ns in allcounts:
            ws=[sum(n*dot(q,v) for q,n in enumerate(ns,1)) for v in range(1,8)]
            if any(w<f for w,f in zip(ws,floors)):continue
            if any(10-n<f for n,f in zip(ns,pencil)):continue
            good.append(dict(first_counts_q1_to7=list(ns),all7_point_weights=ws,center_weight=ws[cls['center_coordinate']-1]))
        assert good==cls['all_necessary_ten_term_first_profiles']
        rebuilt.append(good)
    assert [len(v) for v in rebuilt]==[281,6,21]
    assert [max(r['center_weight'] for r in v) for v in rebuilt]==[8,4,6]
    own8=[(i,r) for i,r in enumerate(rebuilt[0]) if r['center_weight']==8]
    assert [i for i,r in own8]==[15,67,162]
    for z,(i,r) in zip(g['all3_complete_own8_low_center_profiles'],own8):
        assert z['profile_index']==i
        assert all(z[k]==v for k,v in r.items())
        rr=[q for q,n in enumerate(r['first_counts_q1_to7'],1) for _ in range(n) if not dot(q,2)]
        assert z['two_R_restrictions_on_E']==rr
        assert z['R_restrictions_distinct']==(rr[0]!=rr[1])
    assert g['only_unequal_plane_profile_index']==67
    sortedfirst=[q for q,n in enumerate(rebuilt[0][67]['first_counts_q1_to7'],1) for _ in range(n)]
    perm=g['whole_term_sort_to_K8_then_R_types1_and5']
    assert sorted(perm)==list(range(10)) and [sortedfirst[j] for j in perm]==FIRST
    assert g['ordered_G_first_restrictions_on_E']==FIRST
    planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,8),2)})
    blocks=g['all49_quotient_block_ranks'];assert len(blocks)==49
    assert {(tuple(z['first_plane']),tuple(z['third_plane'])) for z in blocks}==set(product(planes,repeat=2))
    for z in blocks:
        pp=z['first_plane'];qq=z['third_plane'];BB=[outer(a,c,3) for a,c in product(basis(pp),basis(qq))]
        rr=rank(BB+[10,68,160])-rank(BB)
        assert z['middle_flattening_rank_mod_block']==rr==(2 if pp==qq else 3)
    forbidden_rr=next(p for p in planes if all(not dot(q,7) for q in p))
    forbidden_mixed=next(p for p in planes if all(not dot(q,2) for q in p))
    allowed=[p for p in planes if p not in (forbidden_rr,forbidden_mixed)]
    assert g['forbidden_RR_active_plane']==list(forbidden_rr)
    assert g['forbidden_selected_tight_REG_active_plane']==list(forbidden_mixed)
    assert g['all5_retained_active_planes']==list(map(list,allowed))
    assert A.radical(68)==span([4,64]) and rank(A.rows(68))==6
    for z in g['all7_actual_selected_point_records']:
        t=z['local_input'];v=lin(E,t);w=sum(dot(q,t) for q in FIRST)
        assert z==dict(local_input=t,physical_input=v,selected_weight=w,actual_rank=rank(A.rows(v)))
        if v in NEAR:assert w==5 and rank(A.rows(v))==4
    assert {v for v in range(256) if all(v in A.radical(e) for e in E)}=={0,X}
    flatten=[sum(A.tr(e,1<<i,1<<j)<<(8*k+j) for k,e in enumerate(E) for j in range(8)) for i in range(8)]
    assert rank(flatten)==g['actual_G_opposite_flattening_rank']==7
    # Recover all actual inner GL3 actions from independent array products.
    recovered=set();expected_low=set()
    for cols in product(range(1,8),repeat=3):
        if rank(cols)!=3:continue
        imat=[cols[j]>>i&1 for i,j in product(range(3),repeat=2)]
        ivcols=[next(v for v in range(1,8) if lin(cols,v)==1<<i) for i in range(3)]
        ivmat=[ivcols[j]>>i&1 for i,j in product(range(3),repeat=2)]
        im=[A.coord(A.mul(A.mul(imat,A.mat(1<<i)),ivmat)) for i in range(8)]
        iv=[A.coord(A.mul(A.mul(ivmat,A.mat(1<<i)),imat)) for i in range(8)]
        recovered.add(tuple(im));expected_low.add((lin(im,X),pull(1,iv)))
    assert len(recovered)==168 and len(expected_low)==84
    physical=g['all84_low_central_actual_transports'];assert len(physical)==84
    seen=set();transportcells=0;pullchecks=0
    for r in physical:
        im,iv=r['forward_images8'],r['inverse_images8'];assert tuple(im) in recovered and rank(im)==rank(iv)==8
        assert all(lin(im,lin(iv,1<<i))==lin(iv,lin(im,1<<i))==1<<i for i in range(8))
        x=lin(im,X);beta=pull(1,iv);assert (x,beta) not in seen;seen.add((x,beta))
        assert r['SEM_input']==x and r['full_beta_D']==beta
        assert r['central_E_basis']==[lin(im,e) for e in E]
        assert r['W_basis']==[lin(im,w) for w in W] and span(r['W_basis'])==A.radical(x)
        assert span(r['central_E_basis'])=={w for w in A.radical(x) if not dot(beta,w)}
        assert r['selected_tight_REG_input']==lin(im,68)
        assert r['all4_selected_near_SEM_inputs']==[lin(im,v) for v in NEAR]
        assert r['all5_allowed_active_plane_full_D_sections']==[[pull(lin(U,q),iv) for q in pp] for pp in allowed]
        for i,j,k in product(range(8),repeat=3):
            assert A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k);transportcells+=1
        for q,w in product(range(256),W):assert dot(pull(q,iv),lin(im,w))==dot(q,w);pullchecks+=1
    assert seen==expected_low and transportcells==43008
    # Full original rectangular domains, including zero and every Ann(W) lift.
    annx={v for v in range(256) if not dot(v,X)}
    annrad={v:{q for q in range(256) if all(not dot(q,z) for z in A.radical(v))} for v in [68]+NEAR}
    target=sum(A.tr(1<<i,e,1<<j)<<(64*k+8*i+j) for k,e in enumerate(E) for i,j in product(range(8),repeat=2))
    def system(pp,qq,word):
        aa=[];cc=[]
        for j,q in enumerate(FIRST):
            ab=set(annx);cb=set(annx)
            if j<8:
                ab={v for v in ab if sum(dot(v,u)<<i for i,u in enumerate(U)) in {0,*pp}}
                cb={v for v in cb if sum(dot(v,u)<<i for i,u in enumerate(U)) in {0,*qq}}
            for v in [68]+NEAR:
                t=next(t for t in range(1,8) if lin(E,t)==v)
                if not dot(q,t):continue
                if v==68:ab&=annrad[v];cb&=annrad[v]
                elif word>>NEAR.index(v)&1:cb&=annrad[v]
                else:ab&=annrad[v]
            aa.append(basis(ab));cc.append(basis(cb))
            assert span(aa[-1])==ab and span(cc[-1])==cb
        gens=[];off=[]
        for q,ab,cb in zip(FIRST,aa,cc):
            off.append(len(gens))
            for a,c in product(ab,cb):
                ac=outer(a,c);gens.append(xx(ac<<(64*k) for k in range(3) if q>>k&1))
        n=len(gens)
        rows=[sum((z>>r&1)<<i for i,z in enumerate(gens))|((target>>r&1)<<n) for r in range(192)]
        return aa,cc,rows,n,off
    cert=read(HERE/'certificates.json');keys=[(i,j,w) for i,j in product(range(5),repeat=2) if i!=j for w in range(16)]
    assert len(cert)==320 and [(z['first_plane_index'],z['third_plane_index'],z['near_orientation_word']) for z in cert]==keys
    stats=Counter()
    for z,(i,j,w) in zip(cert,keys):
        aa,cc,rows,n,off=system(allowed[i],allowed[j],w);stats['full_slot_domains']+=20
        if z['leaf']=='LINEAR':
            h=int(z['dual'],16);assert h and h.bit_length()<=192 and xx(rows[t] for t in bits(h))==1<<n
            stats['original_linear_duals']+=1;continue
        assert z['leaf']=='MINOR';stats['minor_chains']+=1
        vals=affine(rows,n,z['initial_free_coordinates']);m=len(z['initial_free_coordinates']);stats['complete_affine_preimages']+=1
        for ri,r in enumerate(z['rounds']):
            assert r['parameters']==m
            ps=minor_polys(vals,aa,cc,off);assert r['minor_count']==len(ps)
            stats['minor_rounds']+=1;stats['full_slot_minors']+=len(ps)
            if 'constant_one_hint' in r:
                assert ri==len(z['rounds'])-1
                h=int(r['constant_one_hint'],16);assert h and h.bit_length()<=len(ps) and pxor(ps,h)=={0}
                stats['polynomial_XOR_hints']+=1;break
            ls=r['linear_consequences'];assert ls
            for v in ls:
                h=int(v['hint'],16);q=int(v['linear'],16)
                assert h and h.bit_length()<=len(ps) and q and q.bit_length()<=m+1
                assert pxor(ps,h)==apoly(q);stats['polynomial_XOR_hints']+=1
            eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m) for v in ls]
            ff=r['remaining_free_coordinates'];sub=affine(eq,m,ff);assert len(ff)<m
            vals=[compose(v,sub) for v in vals];m=len(ff);stats['complete_affine_preimages']+=1
        else:raise AssertionError('no constant-one contradiction')
    assert stats['original_linear_duals']==318 and stats['minor_chains']==2
    assert stats['complete_affine_preimages']==6 and stats['polynomial_XOR_hints']==42
    out=dict(status='INDEPENDENT_P4H3_OWN8_UNEQUAL_PLANES_IMPOSSIBLE_PASS',
        primary_data_sha256=DATA,primary_source_sha256=SOURCE,primary_certificates_sha256=CERT,
        independent_source_sha256=sha(Path(__file__)),actual_helper_sha256=HELPER_SHA,
        fresh_first_compositions_per_class=8008,fresh_three_class_profile_counts=[281,6,21],
        complete_low_center8_profiles=[15,67,162],only_unequal_profile=67,
        recovered_actual_GL3_maps=168,exact_low_central_transports=84,
        actual_transport_cells=transportcells,full_covector_pullback_checks=pullchecks,
        complete_ordered_near_plane_cases=320,counters=dict(stats),
        independent_RREF_uses_different_pivot_order=True,Boolean_polynomials_use_monomial_sets=True,
        all_full_factor_preimages_and_individual_B_K_lifts_preserved=True,
        unequal_planes_excluded=True,whole_own8_needs_separate_equal_obstruction=True,
        primary_bytes_unchanged=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-start)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
