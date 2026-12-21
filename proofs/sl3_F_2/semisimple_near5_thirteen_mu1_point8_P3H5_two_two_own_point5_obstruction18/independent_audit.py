"""Independent complete reciprocal obstruction, using ambient tensor quotients.

No physical first complement is chosen for the reciprocal rank. Its rank
is dim(span(products,Snew tensor Tdual))-9 in the full 8-by-3 space.
Every retained frozen certificate is also checked on its original six slots.
"""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time

H=Path(__file__).resolve().parent
ROOT=H.parents[2]
P=ROOT/'proofs/sl3_F_2'
DATA='4b83aa5799933f5d594c6ced259d527cfb5c1540dd6ec3cb101a76f07b03d8c5'
SOURCE='51bbfe5a42e807236a4ebfa23a8119273639a0f694e1a234813f717b267ba077'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs):
    piv={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in piv:v^=piv[j]
            else:piv[j]=v;break
    return len(piv)
def lin(bs,z):
    value=0
    for i,b in enumerate(bs):
        if z>>i&1:value^=b
    return value
def basis(vs):
    out=[];ss={0}
    for v in sorted(vs):
        if v not in ss:out.append(v);ss|={v^z for z in tuple(ss)}
    return out
def pair(a,c):
    return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(a.bit_length())for j in range(3))
def coefficient_masks(ps,targets):
    # Independent elimination tracks actual six-slot coefficient masks.
    piv={}
    for i,p in enumerate(ps):
        m=1<<i
        while p:
            j=p.bit_length()-1
            if j in piv:
                p0,m0=piv[j];p^=p0;m^=m0
            else:piv[j]=(p,m);break
        assert p
    out=[]
    for t in targets:
        m=0
        while t:
            j=t.bit_length()-1
            assert j in piv
            p0,m0=piv[j];t^=p0;m^=m0
        out.append(m)
    return out


def main():
    start=time.monotonic()
    before={n:sha(H/n)for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    certificate=json.loads((H/'data.json').read_text())
    gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
    spec=importlib.util.spec_from_file_location('independent_B5_obstruction_bfs',gp)
    G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    pins,dag=G.independent_graph(certificate['immutable_dependencies'],certificate['full_schema_resolved_dependency_graph'])
    assert(len(dag),sum(map(len,dag.values())),len(pins))==(222,1164,422)
    prior=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point5_form18'
    assert sha(prior/'independent_audit.py')=='46d723737f97429edd4aa1df169a6e890bfd5c46340dbe4ea55076d876117e86'
    files={
        P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json':'98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef',
        P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point5_form18/data.json':'af54054225d966c148b805b447a4b9cc55edc05142660809eae6131a273ae276'}
    for path,pin in files.items():assert sha(path)==pin
    d=json.loads(next(iter(files)).read_text())
    helper=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(helper)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
    spec=importlib.util.spec_from_file_location('independent_B5_broad_actual',helper)
    A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
    x=64;wb=[1,4,64,128];W=span(wb)
    N={n for n in range(256)if not any(dot(n,w)for w in W)}
    Annx={n for n in range(256)if not dot(n,x)}
    factor={pair(a,c):(a,c)for a,c in product(range(1,16),range(1,8))}
    assert len(factor)==105
    geos=[r for r in d['all7840_full_original_S_c_physical_geometries']
          if r['reason']=='retained_complete_original_pair_space_and_kernel_domain'
          and r['actual_effective_pair_image_rank']==5]
    assert len(geos)==240
    s_cache={};tensor_kernels={};tally=Counter();residualranks=Counter();traces=[];basiskeys=set()
    for gi,geo in enumerate(geos):
        ab,tb=geo['physical_AnnS_mod_x_basis'],geo['physical_T_basis']
        annS=span([x]+ab);U=W&annS
        assert len(U)==8
        coords={lin([x]+ab,z):z>>1 for z in range(32)}
        w=min(W-annS)
        L=span(geo['original_C_L_plane_basis'])
        annL={v for v in range(256)if not any(dot(v,l)for l in L)}
        Q=span(A.image(x,v)for v in annL)
        assert len(Q)==4 and Q<=N
        qkey=tuple(sorted(Q))
        if qkey not in s_cache:
            allS={tuple(sorted(span([*Q,q])))for q in Annx-N}
            assert len(allS)==28
            assert all(len(ss)==8 and set(ss)&N==Q for ss in allS)
            s_cache[qkey]=allS
            for ss in allS:
                if ss not in tensor_kernels:
                    tensor_kernels[ss]=[pair(s,1<<j)for s in basis(ss)for j in range(3)]
                    assert rank(tensor_kernels[ss])==9
        rows=[sum(A.tau(a,1<<m,t)<<(3*i+j)for i,a in enumerate(ab)for j,t in enumerate(tb))for m in range(8)]
        zbase=[A.image(w,t)for t in tb]
        for ei,ext in enumerate(geo['complete_admissible_rankone_extensions']):
            tally['extensions']+=1
            for ps in combinations(sorted(ext['all_nonzero_rankone_points']),6):
                tally['six_subsets']+=1
                if rank(ps)!=6:continue
                masks=coefficient_masks(ps,rows)
                bs=[sum(((m>>i)&1)<<j for j,m in enumerate(masks))for i in range(6)]
                if any(not any(dot(b,u)for u in wb)for b in bs):continue
                assert all(not dot(b,x)for b in bs)and rank(bs)==5
                aa,cc=map(list,zip(*(factor[p]for p in ps)))
                assert all(cc)
                basiskeys.add((gi,ei,ps,tuple(bs)))
                tally['old_bases_with_live_B']+=1
                need=[not any(dot(a,coords[u])for u in U)for a in aa]
                full_products=[pair(b,c)for b,c in zip(bs,cc)]
                for bits in range(64):
                    if any(required and not(bits>>i&1)for i,required in enumerate(need)):continue
                    tally['first_W_profiles']+=1
                    z=[zbase[j]^lin(bs,sum(((bits>>i)&1)*((c>>j)&1)<<i for i,c in enumerate(cc)))for j in range(3)]
                    Smin=span([*Q,*z])
                    if len(Smin)==4:
                        candidates=s_cache[qkey]
                    elif len(Smin)==8 and Smin<=Annx and Smin&N==Q:
                        candidates={tuple(sorted(Smin))}
                        assert candidates<=s_cache[qkey]
                    else:continue
                    tally['residual_first_profiles_retained']+=1
                    residualranks[rank(Smin)]+=1
                    for ss in candidates:
                        tally['reciprocal_geometries_tried']+=1
                        reciprocal_rank=rank(tensor_kernels[ss]+full_products)-9
                        assert reciprocal_rank<6
                        tally[f'reciprocal_pair_rank_{reciprocal_rank}']+=1
                    traces.append((tuple(geo['full_original_AH_S_basis']),geo['original_c_W_coordinates'],ext['extension_extra_coset'],ps,bits,len(candidates)))
    expected={'extensions':468,'six_subsets':89526,'old_bases_with_live_B':2298,
              'first_W_profiles':50976,'residual_first_profiles_retained':648,
              'reciprocal_geometries_tried':3888,'reciprocal_pair_rank_4':1248,
              'reciprocal_pair_rank_5':2640}
    assert dict(tally)==expected
    assert residualranks=={2:120,3:528}
    primary_counts=dict(certificate['complete_unfiltered_counter_census'])
    primary_counts['reciprocal_geometries_tried']=primary_counts.pop('reciprocal_full_S_contexts')
    assert primary_counts==expected
    # Authenticate and independently verify all literal original reconstructions.
    old=certificate['all2298_old_original_full_B_R_basis_reconstructions']
    gotbasis=set()
    for r in old:
        gi,ei=r['old_geometry_index'],r['old_extension_index']
        g=geos[gi];e=g['complete_admissible_rankone_extensions'][ei]
        ps=tuple(r['original_R_pair_basis']);bs=r['unique_reconstructed_full_original_B_R']
        key=gi,ei,ps,tuple(bs)
        assert key in basiskeys and key not in gotbasis;gotbasis.add(key)
        assert rank(ps)==6 and set(ps)<=set(e['all_nonzero_rankone_points'])
        ac=[factor[p]for p in ps]
        assert r['original_A_R_AnnS_coordinates']==[a for a,c in ac]
        assert r['original_C_R_T_coordinates']==[c for a,c in ac]
        rows=[sum(A.tau(a,1<<m,t)<<(3*i+j)for i,a in enumerate(g['physical_AnnS_mod_x_basis'])for j,t in enumerate(g['physical_T_basis']))for m in range(8)]
        assert all(rows[m]==lin(ps,sum(((b>>m)&1)<<i for i,b in enumerate(bs)))for m in range(8))
        tc={lin([x]+g['physical_T_basis'],z):z>>1 for z in range(16)}
        assert r['full_original_C_R_W_codes']==[sum(dot(c,tc[u])<<j for j,u in enumerate(wb))for a,c in ac]
        assert r['physical_free_first_input_w']==min(W-span([x]+g['physical_AnnS_mod_x_basis']))
    assert gotbasis==basiskeys and len(old)==2298
    profiles=certificate['all648_complete_residual_first_profiles'];gottraces=[];positive_expected=set()
    for fi,r in enumerate(profiles):
        bi,bits=r['old_basis_index'],r['all6_original_A_R_w_bits']
        b=old[bi];g=geos[b['old_geometry_index']];e=g['complete_admissible_rankone_extensions'][b['old_extension_index']]
        bs=b['unique_reconstructed_full_original_B_R'];cc=b['original_C_R_T_coordinates'];w=b['physical_free_first_input_w']
        z=[A.image(w,t)^lin(bs,sum(((bits>>i)&1)*((c>>j)&1)<<i for i,c in enumerate(cc)))for j,t in enumerate(g['physical_T_basis'])]
        assert r['full_actual_residual_middle_covectors']==z
        LL=span(g['original_C_L_plane_basis']);al={a for a in range(256)if not any(dot(a,l)for l in LL)}
        Q=span(A.image(x,a)for a in al)
        assert span(r['reciprocal_original_missing_third_plane_Q'])==Q
        possible={ss for ss in s_cache[tuple(sorted(Q))]if all(q in ss for q in z)}
        actual={tuple(sorted(span(sb)))for sb in r['all_compatible_reciprocal_full_S_bases']}
        assert actual==possible and len(actual)==len(r['all_compatible_reciprocal_full_S_bases'])
        gottraces.append((tuple(g['full_original_AH_S_basis']),g['original_c_W_coordinates'],e['extension_extra_coset'],tuple(b['original_R_pair_basis']),bits,len(possible)))
        positive_expected|={(fi,ss)for ss in possible}
    assert len(profiles)==648 and len(set(gottraces))==648 and set(gottraces)==set(traces)
    positive_seen=set();positive_rank=Counter();literal=0
    for r in certificate['all3888_positive_reciprocal_original_six_slot_dependence_certificates']:
        fi=r['retained_first_profile_index'];ss=tuple(sorted(span(r['reciprocal_full_original_S_basis'])))
        key=fi,ss;assert key in positive_expected and key not in positive_seen;positive_seen.add(key)
        prof=profiles[fi];b=old[prof['old_basis_index']];g=geos[b['old_geometry_index']]
        nab=r['reciprocal_physical_first_basis'];ann={a for a in range(256)if not any(dot(a,s)for s in ss)}
        assert len(nab)==4 and len(span(nab))==16 and x not in span(nab)and span([x]+nab)==ann
        assert r['fixed_old_physical_T_basis']==g['physical_T_basis']
        np=[pair(sum(dot(bb,a)<<j for j,a in enumerate(nab)),c)for bb,c in zip(b['unique_reconstructed_full_original_B_R'],b['original_C_R_T_coordinates'])]
        assert np==r['six_original_reciprocal_pair_products']
        rel=r['nonzero_original_six_slot_relation'];assert 0<rel<64 and not lin(np,rel)
        rr=rank(np);assert rr==r['actual_reciprocal_pair_rank']and rr<r['required_original_pair_rank']==6
        positive_rank[rr]+=1;literal+=12
    assert positive_seen==positive_expected and len(positive_seen)==3888
    assert positive_rank=={4:1248,5:2640}
    cells=0
    bg=json.loads((P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json').read_text())
    for tr in bg['all28_actual_simultaneous_transports']:
        fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
        for i,j,k in product(range(8),repeat=3):
            assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
    assert cells==certificate['actual_transport_coefficient_checks']==14336
    for path,pin in files.items():assert sha(path)==pin
    assert before=={n:sha(H/n)for n in before}
    for field in ('all28_full_reciprocal_S_extensions_per_Q_tested','fixed_old_T_rank_equivalent_to_every_reciprocal_T',
                  'no_colored_profile_or_new_c_or_reciprocal_domain_filter_used','all_full_unknown_original_A_C_lifts_retained',
                  'selected_B_point5_excluded','selected_B_point_lower6_with_predecessor'):assert certificate[field]
    assert not certificate['whole_P3H5_branch_excluded']and certificate['global_rank_claim']is None
    out=dict(status='INDEPENDENT_COMPLETE_SCOPED_B5_RECIPROCAL_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        authenticated_file_pins=422,complete_JSON_vertices=222,complete_full_edges=1164,
        counters=dict(tally),
        actual_old_rank5_geometries=240,complete_all28_full_S_extensions_constructed_directly=True,
        residual_Q_plus_Z_rank_census={str(k):v for k,v in residualranks.items()},
        reciprocal_rank_computed_in_ambient_8_by3_quotient_without_physical_complement=True,
        original_full_B_R_reconstructed_by_independent_mask_elimination=True,
        all_original_first_W_extensions_and_invisible_full_N_lifts_retained=True,
        new_c_W_profile_and_colored_filters_not_used=True,
        original_reconstructions_profiles_and_positive_relations_cover_complete_independent_domain=True,
        positive_nonzero_original_six_slot_relations=3888,literal_relation_coefficients=literal,
        actual_simultaneous_transport_coefficients=cells,
        original_full_factor_Q_Z_containment_and_fixed_T_bridge_reviewed=True,
        all_frozen_primary_bytes_preserved=True,subject_verifier_not_imported=True,
        formal_pending=True,production_admitted=False,whole_P3H5_branch_excluded=False,
        selected_B_point5_excluded=True,global_rank_claim=None,seconds=time.monotonic()-start)
    dest=H/'independent_audit.json'
    dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()
