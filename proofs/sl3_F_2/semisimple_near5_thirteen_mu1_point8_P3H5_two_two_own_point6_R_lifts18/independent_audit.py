"""Independent complete B6 original R-frame and full C48 affine cover."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
DATA='cd6870ab0782930490d9761e2650b008754194de721d8bf0016315e61ceb260d'
SOURCE='a0d645276b42d91889c6cdf528c2d7a27e1b3ab74cef138f50ea91da603a98e2'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
    start=time.monotonic();before={n:sha(H/n)for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE;d=read(H/'data.json')
    gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    bp=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point5_obstruction18/independent_audit.py'
    assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
    assert sha(hp)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
    assert sha(bp)=='fbde9c99bc7f2804721da8d8d0e6dd95870eb60fd1dbd190e5514af4d6e6bfcc'
    G,A,B=load('R_lifts_independent_bfs',gp),load('R_lifts_independent_actual',hp),load('R_lifts_independent_linear_helpers',bp)
    pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    assert(len(dag),sum(map(len,dag.values())),len(pins))==(227,1175,436)
    span,rank,dot,lin,pair=B.span,B.rank,B.dot,B.lin,B.pair
    cross=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
    gs=[g for g in cross['all7840_full_original_S_c_physical_geometries']
        if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'and g['actual_effective_pair_image_rank']==5]
    assert len(gs)==240
    wb=[1,4,64,128];W=span(wb);D=span([1,4,128]);N={n for n in range(256)if not any(dot(n,w)for w in W)}
    nb=B.basis(N);dmap={sum(dot(c,w)<<i for i,w in enumerate(wb)):c for c in D}
    factors={pair(a,c):(a,c)for a,c in product(range(1,16),range(1,8))}
    byQ=defaultdict(lambda:defaultdict(list));rows=[];tensor_kernels={}
    for ni,g in enumerate(gs):
        ss=tuple(sorted(span(g['full_original_AH_S_basis'])))
        byQ[tuple(sorted(span(g['original_C_L_plane_basis'])))][ss].append(ni)
        rows.append([sum(A.tau(a,1<<m,t)<<(3*i+j)for i,a in enumerate(g['physical_AnnS_mod_x_basis'])for j,t in enumerate(g['physical_T_basis']))for m in range(8)])
        if ss not in tensor_kernels:tensor_kernels[ss]=[pair(s,1<<j)for s in B.basis(ss)for j in range(3)]
    def key(r):return(r['old_geometry_index'],r['old_extension_index'],tuple(r['old_original_R_six_pair_basis']),r['original_A_R_w_bits'],r['new_geometry_index'])
    stored={key(r):r for r in d['all972_complete_original_R_full_lift_families']}
    deps={ (r['old_geometry_index'],r['old_extension_index'],tuple(r['old_original_six_pair_basis']),r['original_A_R_w_bits'],r['new_geometry_index']):r
          for r in d['all6048_positive_original_reciprocal_dependence_certificates']}
    assert len(stored)==972 and len(deps)==6048
    tally=Counter();seendep=set();seenframes=set();pergeo=[];literalrelations=0
    for gi,g in enumerate(gs):
        previous=Counter(tally);ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis']
        annS=span([64]+ab);w=min(W-annS);S=span(g['full_original_AH_S_basis']);L=span(g['original_C_L_plane_basis'])
        al={a for a in range(256)if not any(dot(a,l)for l in L)};Q=span(A.image(64,a)for a in al)
        candidates=byQ[tuple(sorted(Q))]
        tc={lin([64]+tb,z):z>>1 for z in range(16)}
        zbase=[A.image(w,t)for t in tb]
        for ei,ex in enumerate(g['complete_admissible_rankone_extensions']):
            tally['extensions']+=1
            for ps in combinations(sorted(ex['all_nonzero_rankone_points']),6):
                tally['six_subsets']+=1
                if rank(ps)!=6:continue
                masks=B.coefficient_masks(ps,rows[gi])
                bs=[sum(((m>>i)&1)<<j for j,m in enumerate(masks))for i in range(6)]
                if any(not any(dot(b,u)for u in wb)for b in bs):continue
                assert rank(bs)==5 and D<=span(bs)
                aa,cc=map(list,zip(*(factors[p]for p in ps)))
                cw=[sum(dot(c,tc[u])<<j for j,u in enumerate(wb))for c in cc]
                ds=[dmap[c]for c in cw];assert all(cw)
                full_products=[pair(b,c)for b,c in zip(bs,cc)]
                tally['old_bases_with_live_B']+=1
                for bits in range(64):
                    # All 64 choices, with no A_R W-live filter.
                    tally['first_W_profiles']+=1
                    z=[zbase[j]^lin(bs,sum(((bits>>i)&1)*((c>>j)&1)<<i for i,c in enumerate(cc)))for j in range(3)]
                    minimum=tuple(sorted(span([*Q,*z])))
                    if len(minimum)==4:news=[ni for ns in candidates.values()for ni in ns]
                    elif len(minimum)==8:news=candidates.get(minimum,[])
                    else:continue
                    if not news:continue
                    tally['residual_first_profiles_retained']+=1
                    for ni in news:
                        ng=gs[ni];ss=tuple(sorted(span(ng['full_original_AH_S_basis'])))
                        reciprocal_rank=rank(tensor_kernels[ss]+full_products)-9
                        nab,ntb=ng['physical_AnnS_mod_x_basis'],ng['physical_T_basis']
                        nc=[sum(dot(d,t)<<j for j,t in enumerate(ntb))for d in ds]
                        np=[pair(sum(dot(b,u)<<j for j,u in enumerate(nab)),c)for b,c in zip(bs,nc)]
                        assert rank(np)==reciprocal_rank
                        tally['reciprocal_geometries_tried']+=1;tally[f'reciprocal_pair_rank_{reciprocal_rank}']+=1
                        kk=(gi,ei,ps,bits,ni)
                        if reciprocal_rank<6:
                            assert kk in deps and kk not in seendep;seendep.add(kk);rec=deps[kk]
                            assert np==rec['six_original_reciprocal_pair_products']and reciprocal_rank==rec['actual_reciprocal_pair_rank']
                            rel=rec['nonzero_original_six_slot_relation'];assert 0<rel<64 and not lin(np,rel)
                            literalrelations+=12;continue
                        assert reciprocal_rank==6 and kk in stored and kk not in seenframes;seenframes.add(kk)
                        amasks=B.coefficient_masks(np,rows[ni])
                        afull=[sum(((m>>i)&1)<<j for j,m in enumerate(amasks))for i in range(6)]
                        assert all(sum(dot(a,u)<<j for j,u in enumerate(ab))==a0 for a,a0 in zip(afull,aa))
                        assert all(dot(a,w)==((bits>>i)&1)and not dot(a,64)for i,a in enumerate(afull))
                        assert rank(afull)==5 and D<=span(afull)
                        r=stored[kk]
                        assert r['full_reconstructed_original_A_R']==afull and r['full_reconstructed_original_B_R']==bs
                        assert r['original_C_R_W_codes']==cw and r['positive_old_pair_basis']==list(ps)and r['positive_new_pair_basis']==np
                        assert r['old_full_original_S_basis']==g['full_original_AH_S_basis']and r['old_original_c_W']==g['original_c_W_coordinates']
                        assert r['new_full_original_S_basis']==ng['full_original_AH_S_basis']and r['new_active_C_W_line']==ng['original_c_W_coordinates']
                        assert r['old_physical_free_input_w']==w
                        tally['new_pair_bases']+=1;tally['reciprocal_compatible_bases']+=1
                        U=annS&W;ub,vq=r['original_R_U_mod_x_basis'],r['original_R_W_mod_x_basis']
                        assert len(ub)==2 and span([64]+ub)==U and span([64]+vq)==W
                        pab=[sum(dot(a,u)*dot(b,v)<<(3*i+j)for i,u in enumerate(ub)for j,v in enumerate(vq))for a,b in zip(afull,bs)]
                        pr=rank(pab);ker={k for k in range(64)if not lin(pab,k)}
                        assert pab==r['original_R_U_W_AB_pair_columns']and pr==r['AB_pair_rank']in(4,5)
                        assert ker==span(r['complete_six_slot_AB_kernel_basis'])and len(ker)==1<<(6-pr)
                        packed=sum(d<<(8*i)for i,d in enumerate(ds));gens=r['complete_full_C_family_generators48']
                        assert ds==r['unique_original_C_D_parts']and packed==r['complete_full_C_family_base48']
                        expectedgens=[sum((n if k>>i&1 else 0)<<(8*i)for i in range(6))for k,n in product(r['complete_six_slot_AB_kernel_basis'],nb)]
                        assert span(gens)==span(expectedgens)and rank(gens)==len(gens)==4*(6-pr)
                        eq=[(u<<(8*i),(c>>j)&1)for i,c in enumerate(cw)for j,u in enumerate(wb)]
                        eq += [(sum(dot(a,u)*dot(b,v)<<(8*i+j)for i,(a,b)in enumerate(zip(afull,bs))),A.tau(u,v,1<<j))for u,v,j in product(ub,vq,range(8))]
                        assert len(eq)==72 and [list(e)for e in eq]==r['all72_literal_full_C_equations']
                        er=rank(row for row,h in eq);assert rank(row|(h<<48)for row,h in eq)==er
                        assert er==r['full48_variable_equation_rank']==48-len(gens)
                        assert all(dot(row,packed)==h for row,h in eq)and all(not dot(row,z)for row,h in eq for z in gens)
                        assert r['full_affine_parameter_count']==len(gens)and r['full_local_C_lift_family_size']==1<<len(gens)
                        az=sum((not any(dot(a,u)for u in wb))<<i for i,a in enumerate(afull))
                        assert az==r['original_A_R_W_zero_word']and az.bit_count()in(1,2)
                        tally[f'A_R_W_zero_count_{az.bit_count()}']+=1;tally[f'AB_U_W_pair_rank_{pr}']+=1;tally[f'full_C_equation_rank_{er}']+=1
        pergeo.append(dict(old_geometry_index=gi,complete_counter_increment=dict(tally-previous)))
    assert seendep==set(deps)and seenframes==set(stored)
    assert dict(tally)==d['complete_census']and pergeo==d['all240_old_geometry_complete_counter_records']
    assert len(seenframes)==972 and len(seendep)==6048 and literalrelations==72576
    cells=0;bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
    for tr in bg['all28_actual_simultaneous_transports']:
        fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
        for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
    assert cells==d['actual_transport_coefficients']==14336
    for f in ('no_original_A_R_W_live_filter','no_colored_or_independent_alpha_equals_c_filter',
        'actual_reciprocal_T_used_for_full_A_reconstruction','full_original_C_N_affine_families_exhaustive_for_R_only_block',
        'all_other_original_H_I_K_equations_pending'):assert d[f]
    assert not d['selected_B6_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
    assert before=={n:sha(H/n)for n in before}
    out=dict(status='INDEPENDENT_COMPLETE_B6_ORIGINAL_R_FULL_LIFT_DOMAIN_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        authenticated_file_pins=436,complete_JSON_vertices=227,complete_full_edges=1175,counters=dict(tally),
        complete_full_original_R_frames=972,complete_positive_dependent_reciprocal_cases=6048,
        positive_original_relation_coefficients=72576,exact_full_C48_affine_systems=972,
        actual_transport_coefficients=14336,
        original_full_B_and_A_reconstructed_by_independent_mask_elimination=True,
        reciprocal_pair_ranks_checked_by_ambient_tensor_quotient=True,
        actual_new_T_used_for_original_full_A_coefficients=True,
        all_64_first_W_choices_and_invisible_full_N_lifts_retained=True,
        complete_C48_families_verified_by_rank_nullity_and_all_literal_equations=True,
        no_original_A_R_all_live_or_colored_or_zero_k_alpha_c_filter=True,
        primary_bytes_preserved=True,subject_verifier_not_imported=True,formal_pending=True,
        production_admitted=False,selected_B6_excluded=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
