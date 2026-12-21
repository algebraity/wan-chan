"""Separate direct-trace, descending-basis original K6/R2 audit.

Does not import the subject verifier or its actual-tensor helper.  The final
rank-one intersection is independently computed in Mat(4,2), using physical
Gamma dual inputs, rather than the subject's Mat(4,3) T coordinates.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter, deque
import hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SS='154c81913b04390636697e3f3de9abd171c0174ea0bbeb976437b6e1b29f0f65'
DD='5e2d8c01534d23d0bbeb6481c22878d3f9fccb8a54a1b91086950e7dffb9e70e'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p)
    m=importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m
def dot(a,b): return (a&b).bit_count()&1
def xor(xs):
    z=0
    for x in xs: z^=x
    return z
def lin(bs,z): return xor(b for i,b in enumerate(bs) if z>>i&1)
def span(xs):
    out={0}
    for x in xs: out|={x^z for z in tuple(out)}
    return out
def rank(xs):
    piv={}
    for x in xs:
        while x:
            b=x&-x
            if b in piv: x^=piv[b]
            else:
                piv[b]=x
                break
    return len(piv)
def basis(xs):
    out=[]
    for x in sorted(set(xs),reverse=True):
        if rank(out+[x])>len(out): out.append(x)
    return out
def outer(a,c,n=2,w=3):
    return xor(c<<(w*i) for i in range(n) if a>>i&1)
def minor_check(cols,certificate,r):
    ii,jj,square=certificate
    assert len(ii)==len(set(ii))==len(jj)==len(set(jj))==r
    actual=[sum((cols[i]>>j&1)<<k for k,j in enumerate(jj)) for i in ii]
    assert actual==square and rank(actual)==r
def evaluate_form(z,bs,v):
    coords={lin(bs,c)^s:c for c in range(1<<len(bs)) for s in (0,64)}
    return dot(z,coords[v])

def audit():
    started=time.monotonic()
    assert sha(H/'verify.py')==SS and sha(H/'data.json')==DD
    hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
    assert sha(hp)==HP
    A=load('independent_K6_plane_actual_trace',hp)
    units=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8)) for j in range(8)] for i in range(8)]
    rs=[[0]*256 for _ in range(8)]
    for i in range(8):
        for z in range(1,256):
            b=z&-z
            rs[i][z]=rs[i][z^b]^units[i][b.bit_length()-1]
    table=[[0]*256 for _ in range(256)]
    for z in range(1,256):
        b=z&-z
        table[z]=[a^c for a,c in zip(table[z^b],rs[b.bit_length()-1])]

    subject=read(H/'data.json')
    fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
    WB=[1,4,64,128]
    VQ=[1,4,128]
    W=span(WB)
    D=span(VQ)
    N=span([2,8,16,32])
    planes=sorted({tuple(sorted(span([a,b]))) for a,b in combinations(D-{0},2)},reverse=True)
    small_r1={outer(a,c) for a,c in product(range(1,4),range(1,8))}
    reduced_r1={outer(a,c,4,2) for a,c in product(range(1,16),range(1,4))}
    assert len(planes)==7 and len(small_r1)==21 and len(reduced_r1)==45

    # Independently generate all full S3 and all odd c restrictions, then join
    # only to the previously reviewed full-cross necessary domain.
    Ls={tuple(sorted(span([a,b]))) for a,b in combinations(N-{0},2)}
    Ss={tuple(sorted(span(list(L)+[beta^n]))) for L in Ls for beta in D-{0} for n in N}
    assert len(Ls)==35 and len(Ss)==980
    index={}
    for gi,g in enumerate(fc):
        key=(tuple(sorted(span(g['full_original_AH_S_basis']))),g['original_c_W_coordinates'])
        assert key not in index
        index[key]=(gi,g)
    assert len(index)==7840
    cnt=Counter()
    pointcnt=Counter()
    independent_frames={}
    independent_finals={}
    contexts={}
    gammas={}
    bases={}
    small={}

    for beta in sorted(D-{0},reverse=True):
        ub=[]
        for u in sorted(W,reverse=True):
            if not dot(beta,u) and rank([64]+ub+[u])>len(ub)+1: ub.append(u)
        vals=[table[u][w] for u,w in product(ub,VQ)]
        rows=[sum((v>>j&1)<<i for i,v in enumerate(vals)) for j in range(8)]
        K0=span(rows)
        # All 63 ambient vectors are tried, not just rank-one coset leaders.
        spaces={tuple(sorted(span(list(K0)+[v]))) for v in range(64) if v not in K0}
        spaces=[set(s) for s in spaces if rank(set(s)&small_r1)==4]
        assert len(ub)==2 and len(K0)==8 and len(spaces)==3
        small[beta]=(ub,rows,spaces)

    for S0 in sorted(Ss,reverse=True):
        S=set(S0)
        ann={a for a in range(256) if all(not dot(a,s) for s in S)}
        ab=[]
        for a in sorted(ann,reverse=True):
            if rank([64]+ab+[a])>len(ab)+1: ab.append(a)
        assert len(ab)==4
        beta=next(b for b in D-{0} if any((b^n) in S for n in N))
        ub,smallrows,spaces=small[beta]
        coords={lin(ab,z)^s:z for z in range(16) for s in (0,64)}
        Q=span(table[a][64] for a in ab)
        assert len(Q)==4 and Q<=N
        for cw in range(16):
            if not cw>>2&1: continue
            gi,g=index[S0,cw]
            cnt['all_independently_generated_full_S_c_keys']+=1
            T={lin(WB,z) for z in range(16) if not dot(cw,z)}
            assert T==span(g['physical_T_basis']) and len(T)==8 and 64 not in T
            if g['reason']!='retained_complete_original_pair_space_and_kernel_domain': continue
            cnt['all_actual_S_c_contexts']+=1
            tb=basis(T)
            third=[table[a][w] for a,w in product(ab,WB)]
            tr=rank(third)
            contexts[gi]=(ab,tb,third,tr,S,beta,Q)
            cnt['actual_third_rank_'+str(tr)]+=1
            if tr==7: continue
            assert tr==5 and span(third)==span(list(Q)+list(D))
            for Gamma0 in planes:
                Gamma=set(Gamma0)
                t0=max(t for t in T-{0} if all(not dot(c,t) for c in Gamma))
                jc=[table[a][t0] for a in ab]
                J=span(jc)
                jr=rank(jc)
                gammas[gi,Gamma0]=(t0,jc,jr)
                cnt['Gamma_T0_rank_'+str(jr)]+=1
                if jr>2: continue
                assert jr==2 and beta in Gamma
                for bb0 in combinations(sorted(J-{0},reverse=True),2):
                    bb=sorted(bb0)
                    key=(gi,Gamma0,tuple(bb))
                    if any(b in N for b in bb):
                        bases[key]=False
                        cnt['positive_R_middle_W_zero_bases']+=1
                        continue
                    bases[key]=True
                    cnt['retained_R_middle_bases']+=1
                    bcoords={lin(bb,z):z for z in range(4)}
                    ar=[sum((bcoords[v]>>j&1)<<i for i,v in enumerate(jc)) for j in range(2)]
                    assert rank(ar)==2
                    au=[dot(a,coords[ub[0]])|(dot(a,coords[ub[1]])<<1) for a in ar]
                    ccchoices=sorted((c for c in D if dot(c,t0)),reverse=True)
                    assert len(ccchoices)==4
                    for cc0 in product(ccchoices,repeat=2):
                        cc=list(cc0)
                        ps=[outer(a,sum(dot(c,w)<<j for j,w in enumerate(VQ))) for a,c in zip(au,cc)]
                        res=[v^xor(p for p,b in zip(ps,bb) if b>>j&1) for j,v in enumerate(smallrows)]
                        allowed=[]
                        for PP in spaces:
                            if not set(ps)<=PP: continue
                            eligible={outer(a,z) for a,z in product(range(1,4),range(1,8)) if lin(VQ,z) in Gamma and outer(a,z) in PP}
                            if all(v in span(eligible) for v in res): allowed.append(PP)
                        fkey=(gi,Gamma0,tuple(bb),tuple(cc))
                        assert fkey not in independent_frames
                        cnt['all_original_R_restriction_frames']+=1
                        independent_frames[fkey]=(ar,ab,bool(allowed))
                        if not allowed:
                            cnt['positive_no_small_pair_domain_frames']+=1
                            continue
                        cnt['retained_small_pair_frames']+=1
                        cols=[table[a][t]^xor(b for av,b,c in zip(ar,bb,cc) if (av>>i&1) and dot(c,t)) for i,a in enumerate(ab) for t in tb]
                        assert rank(cols+bb)==5
                        rr=rank(cols)
                        if rr==5:
                            cnt['positive_actual_pair_rank5_middle_deficit_frames']+=1
                            continue
                        assert rr==4
                        # Restrict to physical Gamma-dual vectors.  This is a
                        # faithful Mat(4,2) representation since K vanishes t0.
                        gb=basis(Gamma)
                        td=[max(t for t in T if [dot(c,t) for c in gb]==[int(i==j) for j in range(2)]) for i in range(2)]
                        reduced=[table[a][t]^xor(b for av,b,c in zip(ar,bb,cc) if (av>>i&1) and dot(c,t)) for i,a in enumerate(ab) for t in td]
                        assert rank(reduced)==4
                        rows=[sum((v>>j&1)<<i for i,v in enumerate(reduced)) for j in range(8)]
                        PS=span(rows)
                        points=PS&reduced_r1
                        pr=rank(points)
                        pointcnt[len(points),pr]+=1
                        if pr<4:
                            assert pr==3
                            cnt['positive_complete_rankone_generation_frames']+=1
                        else:
                            assert len(points)==5
                            rel=[z for z in range(1,32) if not lin(sorted(points),z)]
                            assert len(rel)==1 and rel[0].bit_count()==3
                            cnt['positive_triangle_plus_two_six_slot_parity_frames']+=1
                        independent_finals[fkey]=(len(points),pr)
    assert cnt=={'all_independently_generated_full_S_c_keys':7840,'all_actual_S_c_contexts':1152,
        'actual_third_rank_7':1092,'actual_third_rank_5':60,'Gamma_T0_rank_2':132,
        'Gamma_T0_rank_3':216,'Gamma_T0_rank_4':72,'positive_R_middle_W_zero_bases':192,
        'retained_R_middle_bases':204,'all_original_R_restriction_frames':3264,
        'positive_no_small_pair_domain_frames':288,'retained_small_pair_frames':2976,
        'positive_actual_pair_rank5_middle_deficit_frames':2544,'positive_complete_rankone_generation_frames':312,
        'positive_triangle_plus_two_six_slot_parity_frames':120},cnt
    assert pointcnt=={(4,3):192,(5,3):120,(5,4):120}

    # Bind independent reconstruction to every literal primary certificate.
    primary_contexts=subject['all1152_separate_original_S_c_contexts']
    assert len(primary_contexts)==len(contexts)==1152
    pctx={r['physical_context_index']:r for r in primary_contexts}
    checked=Counter()
    for ci,r in pctx.items():
        gi=r['prior_fullcross_physical_geometry_index']
        ab=r['physical_first_AnnS_mod_x_basis']
        tb=r['physical_T_basis']
        oa,ot,third,tr,S,beta,Q=contexts[gi]
        assert ci==r['physical_context_index'] and span([64]+ab)==span([64]+oa)
        assert span(tb)==span(ot) and span(r['full_original_AH_S_basis'])==S and beta==r['beta']
        vals=[table[a][w] for a,w in product(ab,WB)]
        assert vals==r['all16_actual_full_third_columns'] and rank(vals)==tr==r['actual_full_third_rank']
        mx=[table[a][64] for a in ab]
        assert mx==r['actual_middle_x_full_third_columns'] and span(mx)==Q==span(r['intrinsic_full_Q2_basis'])
        assert span([64]+ab[:2])=={w for w in W if not dot(beta,w)}
        p2=span(sum((v>>j&1)<<i for i,v in enumerate(mx)) for j in range(8))
        assert p2==set(r['intrinsic_first_P2_kernel'].values())=={0,4,8,12}
        if tr==7:
            minor_check(vals,r['positive_actual_seven_minor'],7)
            checked['positive_rank7_minors']+=1
    assert len({r['prior_fullcross_physical_geometry_index'] for r in pctx.values()})==1152
    for r in subject['all420_complete_original_Gamma_T0_cases']:
        c=pctx[r['physical_context_index']]
        gi=c['prior_fullcross_physical_geometry_index']
        Gamma0=tuple(r['full_even_third_W_plane'])
        t0,jc,jr=gammas[gi,Gamma0]
        vals=[table[a][t0] for a in c['physical_first_AnnS_mod_x_basis']]
        assert vals==r['all4_actual_full_middle_columns'] and jr==r['actual_R_only_full_middle_rank']
        assert t0==r['physical_T0_nonzero_input'] and (c['beta'] in Gamma0)==r['beta_in_Gamma']
        if jr>2:
            minor_check(vals,r['positive_actual_middle_minor'],jr)
            checked['positive_T0_rank_minors']+=1
    bseen=set()
    for r in subject['all396_complete_original_R2_middle_basis_cases']:
        c=pctx[r['physical_context_index']]
        key=(c['prior_fullcross_physical_geometry_index'],tuple(r['full_even_third_W_plane']),tuple(r['full_original_B_R']))
        assert key not in bseen and key in bases
        bseen.add(key)
        assert bases[key]==(r['reason']=='retained_original_R2_full_middle_basis')
    assert bseen==set(bases)
    fseen=set()
    pfinal={}
    full_r1={outer(a,c,4,3) for a,c in product(range(1,16),range(1,8))}
    assert len(full_r1)==105
    for fi,r in enumerate(subject['all3264_complete_original_R2_restriction_frames']):
        c=pctx[r['physical_context_index']]
        gi=c['prior_fullcross_physical_geometry_index']
        Gamma0=tuple(r['full_even_third_W_plane'])
        bb=r['full_original_B_R']
        cc=r['original_C_R_W_representatives']
        aa=r['original_A_R_AnnS_coordinates']
        ab=c['physical_first_AnnS_mod_x_basis']
        tb=c['physical_T_basis']
        fkey=(gi,Gamma0,tuple(bb),tuple(cc))
        assert fi==r['original_R_frame_index'] and fkey not in fseen
        fseen.add(fkey)
        oa,oab,allowed=independent_frames[fkey]
        coord={lin(oab,z)^s:z for z in range(16) for s in (0,64)}
        assert aa==[sum(dot(a,coord[w])<<i for i,w in enumerate(ab)) for a in oa]
        gg=subject['all7_actual_small_U_geometries'][str(c['beta'])]
        ub=gg['physical_U_mod_x_basis']
        assert span([64]+ub)==span([64]+ab[:2])
        vals=[table[u][w] for u,w in product(ub,VQ)]
        smallrows=[sum((v>>j&1)<<i for i,v in enumerate(vals)) for j in range(8)]
        assert vals==gg['actual_small_full_middle_columns'] and smallrows==gg['all8_actual_small_pair_rows']
        ps=[outer(a&3,sum(dot(cv,w)<<j for j,w in enumerate(VQ))) for a,cv in zip(aa,cc)]
        assert ps==r['original_R_small_products']
        res=[v^xor(p for p,b in zip(ps,bb) if b>>j&1) for j,v in enumerate(smallrows)]
        primary_allowed=[]
        for pc in r['all_three_complete_original_small_pair_cases']:
            PP=set(pc['provided_small_pair_space'])
            K0=span(smallrows)
            assert len(PP)==16 and K0<=PP and rank(PP&small_r1)==4
            eligible={outer(a,z) for a,z in product(range(1,4),range(1,8)) if lin(VQ,z) in Gamma0 and outer(a,z) in PP}
            assert eligible==set(pc['all_eligible_nonzero_original_K_rankone_points'])
            EE=span(eligible)
            why=pc['reason']
            if why=='positive_original_R_small_product_outside_provided_four_space':
                v=ps[pc['original_R_slot']]
                f=pc['separating_functional6']
                assert dot(f,v) and all(not dot(f,z) for z in PP)
                checked['positive_small_separating_functionals']+=1
            elif why=='positive_actual_residual_row_outside_all_eligible_K_product_span':
                v=res[pc['full_middle_coordinate']]
                f=pc['separating_functional6']
                assert dot(f,v) and all(not dot(f,z) for z in EE)
                checked['positive_small_separating_functionals']+=1
            else:
                assert why=='retained_complete_original_small_pair_domain'
                assert set(ps)<=PP and all(v in EE for v in res)
                primary_allowed.append(PP)
        assert bool(primary_allowed)==allowed
        if not allowed: continue
        cols=[table[a][t]^xor(b for av,b,cv in zip(aa,bb,cc) if (av>>i&1) and dot(cv,t)) for i,a in enumerate(ab) for t in tb]
        assert cols==r['all12_actual_R_subtracted_K_full_middle_columns']
        assert rank(cols)==r['actual_K_pair_rank'] and rank(cols+bb)==5
        assert span(cols+bb)==span(r['complete_original_BR_plus_JK_rank5_basis'])
        if rank(cols)==5:
            minor_check(cols,r['positive_actual_five_minor'],5)
            checked['positive_rank5_minors']+=1
            continue
        rows=[sum((v>>j&1)<<i for i,v in enumerate(cols)) for j in range(8)]
        PS=span(rows)
        points=sorted(PS&full_r1)
        pr=rank(points)
        assert rows==r['all8_actual_pair_image_rows'] and sorted(PS)==r['complete_actual_pair_four_space']
        assert points==r['all_nonzero_actual_rankone_points'] and pr==r['rankone_point_span_rank']
        assert independent_finals[fkey]==(len(points),pr)
        pfinal[fkey]=(len(points),pr)
        checked['complete_rankone_intersections']+=1
        if pr==4:
            rel=[z for z in range(1,32) if not lin(points,z)]
            assert rel==[r['unique_original_five_point_relation']] and rel[0].bit_count()==3
            checked['unique_weight3_relations']+=1
    assert fseen==set(independent_frames) and pfinal==independent_finals
    assert checked['positive_rank7_minors']==1092 and checked['positive_T0_rank_minors']==288
    assert checked['positive_rank5_minors']==2544 and checked['complete_rankone_intersections']==432 and checked['unique_weight3_relations']==120

    # Exhaust the six-slot parity calibration, allowing original zeros/repeats.
    parity=Counter()
    for choices in product([0,1,2,3,4,8],repeat=6):
        if not xor(choices):
            rr=rank(choices)
            assert rr<4
            parity[rr]+=1
    assert {str(k):v for k,v in sorted(parity.items())}==subject['all46656_ordered_triangle_plus_two_six_slot_zero_sum_rank_census']
    subsets={tuple(r['original_K_slots']) for r in subject['all28_original_K6_R2_index_subsets']}
    assert subsets==set(combinations(range(8),6))
    for r in subject['all28_original_K6_R2_index_subsets']:
        assert set(r['original_R_slots'])==set(range(8))-set(r['original_K_slots'])
    transport=read(P/(PRE+'G_rank7_form18')/'data.json')['all28_actual_simultaneous_transports']
    cells=0
    for r in transport:
        fw=r['full_input_forward_images8']
        assert lin(fw,64)==r['SEM_center']
        for i,j,k in product(range(8),repeat=3):
            assert dot(table[fw[i]][fw[j]],fw[k])==dot(table[1<<i][1<<j],1<<k)
            cells+=1
    assert cells==14336==subject['actual_simultaneous_transport_coefficients']
    graph=subject['full_schema_resolved_dependency_graph']
    gp=H/'dependency_graph.py'
    assert sha(gp)==GP and load('independent_K6_plane_graph',gp).compute(subject['immutable_dependencies'])==graph
    for p,h in graph['allpins'].items(): assert sha(ROOT/p)==h,p
    indeg={v:0 for v in graph['full_dag']}
    for v,edges in graph['full_dag'].items():
        for w in edges:
            assert w in indeg
            indeg[w]+=1
    q=deque(v for v,n in indeg.items() if not n)
    done=0
    while q:
        v=q.popleft()
        done+=1
        for w in graph['full_dag'][v]:
            indeg[w]-=1
            if not indeg[w]: q.append(w)
    assert done==len(indeg)==graph['data_nodes'] and graph['all_transitive_shortcuts_redundant']
    assert sha(H/'verify.py')==SS and sha(H/'data.json')==DD
    out=dict(status='INDEPENDENT_GENERIC_ORIGINAL_K6_TWO_FIRST_THIRD_PLANE_OBSTRUCTION_PASS',
        subject_source_sha256=SS,subject_data_sha256=DD,audit_source_sha256=sha(H/'independent_audit.py'),
        independent_census=dict(cnt),direct_primary_certificate_census=dict(checked),
        final_rankone_census=[dict(points=p,span_rank=r,count=n) for (p,r),n in sorted(pointcnt.items())],
        independently_generated_all980_full_S_and7840_c_keys=True,
        independent_actual_direct_trace_helper_sha256=HP,
        no_subject_verifier_or_subject_actual_helper_import=True,
        independent_descending_annihilator_bases_and_Mat4x2_Gamma_duals=True,
        complete_original_frame_set_equal_under_coordinate_transport=True,
        all_original_zero_repeated_products_and_invisible_full_lifts_retained=True,
        actual_simultaneous_transport_coefficients=cells,
        dependency_JSON_vertices=graph['data_nodes'],dependency_edges=graph['all_edges'],file_pins=graph['unique_file_pins'],
        independent_Kahn_acyclic=True,generic_K6_two_first_third_plane_excluded=True,
        whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,
        global_rank_claim=None,seconds=time.monotonic()-started)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__=='__main__': audit()
