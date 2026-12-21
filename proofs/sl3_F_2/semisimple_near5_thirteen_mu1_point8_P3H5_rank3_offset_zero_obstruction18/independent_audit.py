"""Independent count-adjusted G8/H5 offset-zero obstruction audit."""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
import hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
DATA='ea77ebe3cb43ea07064aee37e38a9cd164bbccbef93739cd9ed4c2fd2753d15c'
SOURCE='d5c11c6b76ec53a7d8781f1cc12d5d96f29881b4d55243b1e52bca0d4f6c93b3'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs): return len(span(vs)).bit_length()-1
def basis(vs):
    b=[];s={0}
    for v in sorted(set(vs)):
        if v not in s:b.append(v);s|={v^w for w in tuple(s)}
    return b
def dot(a,b):return (a&b).bit_count()%2
def lin(vs,w):
    a=0
    for i,v in enumerate(vs):
        if w>>i&1:a^=v
    return a
def xor(vs):
    a=0
    for v in vs:a^=v
    return a
def outer(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def diagonal_rows(pairs):
    coeff=[sum(((p>>(3*i+i))&1)<<j for j,p in enumerate(pairs)) for i in range(3)]
    coeff += [sum((((p>>(3*i+k))^(p>>(3*k+i)))&1)<<j for j,p in enumerate(pairs)) for i,k in combinations(range(3),2)]
    return coeff

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P3H5_m0_packed_independent',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    expected_profiles={};point_count=0;zero_extension_checks=0;grouptensor=0
    for m in range(1,8):
        pts=[a for a in range(1,8) if a!=m]
        products=[outer(a,a^m) for a in pts]
        assert rank(products)==5 and xor(products)==0
        # Full group-section identity and unique six-point relation.
        for i,j,k in product(range(3),repeat=3):
            val=xor((a>>i&1)*(a>>j&1)*((a^m)>>k&1) for a in pts)
            assert val==int(len({i,j,k})==3);grouptensor+=1
        for multiset in combinations_with_replacement(range(7),8):
            ns=[multiset.count(j) for j in range(7)]
            if sum(n>0 for n in ns[:6]) not in (5,6):continue
            aa=[a for a,n in zip(pts,ns[:6]) for _ in range(n)]
            ps=[outer(a,a^m) for a in aa]+[0]*ns[6]
            code=span(diagonal_rows(ps));assert len(code)==4
            assert all(w>>len(aa)==0 for w in code)
            rows=[]
            for t in range(1,8):
                if dot(m,t):continue
                active=sum(dot(a,t)<<j for j,a in enumerate(aa))
                supp=sorted(w for w in code-{0} if w&~active==0)
                assert len(supp)==1
                inactive=[j for j,a in enumerate(aa) if not dot(a,t)]
                assert inactive
                pos=next(j for j in range(len(aa)) if supp[0]>>j&1)
                assert dot(aa[pos],t)==dot(aa[pos]^m,t)==1
                for free in range(1<<ns[6]):
                    extended=active | (free<<len(aa))
                    assert [w for w in code-{0} if w&~extended==0]==supp
                    zero_extension_checks+=1
                rows.append(dict(quotient_t=t,
                    unique_original_active_supported_middle_relation=supp[0],
                    positive_diagonal_original_slot=pos,
                    all_nonzero_product_inactive_original_slots=inactive))
                point_count+=1
            key=(m,tuple(ns[:6]),ns[6])
            assert key not in expected_profiles
            expected_profiles[key]=dict(offset_m=m,ordered_six_point_multiplicities=ns[:6],
                original_zero_product_slots=ns[6],all_three_original_full_middle_relation_words=sorted(code-{0}),
                all3_offsetzero_point_contexts=rows)
    assert len(expected_profiles)==2548 and point_count==7644
    seen=set()
    for r in d['all2548_original_G8_P5_multiplicity_code_contexts']:
        key=(r['offset_m'],tuple(r['ordered_six_point_multiplicities']),r['original_zero_product_slots'])
        assert key in expected_profiles and key not in seen and r==expected_profiles[key];seen.add(key)
    assert seen==set(expected_profiles) and d['all7644_offsetzero_profile_point_contexts']==7644
    # H5 row-code words and literal original Z point words, with the new counts.
    hc=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json')
    codes={tuple(r['full_H_relation_code']) for r in hc['all_complete_H_code_leaves'] if r['outcome']=='RETAINED_ALL_THREE_TYPES'}
    assert len(codes)==25
    expected_words={}
    for code in codes:
        for h in code:
            for k,zsize in ((5,3),(6,2)):
                for z in range(1<<zsize):
                    b=h.bit_count()+z.bit_count()
                    if b<4:why='actual_matrix_floor'
                    elif b==4:
                        assert h;why='tight4_has_original_odd_CH'
                    elif b==5:
                        assert h and z;why='near5_forces_extra_AZ_radical_zero_beyond_H5'
                    elif k==5:
                        assert b in (6,7);why='positive_inactive_P5_group_and_Sylvester_Cspan5'
                    else:
                        assert b==6 and h.bit_count()==4 and z==3
                        assert [w for w in code if w&~h==0]==[0,h]
                        why='weight4_H_spans_S3_and_sixterm_Sylvester_Cspan5'
                    expected_words[k,code,h,z]=(b,why)
    seen=set()
    for r in d['all1200_original_H5_Z_middle_point_cases']:
        key=(r['original_A_t_weight'],tuple(r['full_H_kernel_code']),r['original_H_Bx_word'],r['original_Z_Bx_word'])
        assert key in expected_words and key not in seen;seen.add(key)
        assert expected_words[key]==(r['full_B_x_weight'],r['complete_negative_reason'])
    assert seen==set(expected_words) and len(seen)==1200
    # Regenerate every unconditional E-prime geometry directly from the tensor.
    expected_geo={};census=Counter();nrank4=0
    centers=[x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]]
    for x in centers:
        Wx={v for v in range(256) if not A.image(x,v)};wb=basis(Wx)
        Nx=span(A.rows(x));D=span(A.image(a,b) for a,b in product(Wx,repeat=2))
        for t in sorted(Wx-{0,x}):
            Nt=span(A.rows(t))
            if rank(Nt)!=4:continue
            Wt={v for v in range(256) if not A.image(t,v)};tb=basis(Wt)
            es={tuple(sorted(lin(tb,a) for a in range(16) if not dot(a,f))) for f in range(1,16)}
            es={e for e in es if x in e and t not in e}
            assert len(es)==4
            for E in es:
                L=span(A.image(a,b) for a,b in product(wb,basis(E)))
                rr=rank(L);assert rr in (4,5,6);census[rr]+=1
                if rr==4:
                    assert L==Nx
                    annE={a for a in range(256) if all(not dot(a,e) for e in E)}
                    assert annE==span(list(D)+list(Nt)) and len(annE)==32;nrank4+=1
                if rr==5:assert rank(L&Nx)==3
                expected_geo[x,t,E]=(L,rr)
    assert len(expected_geo)==1008 and census=={4:252,5:588,6:168}
    raw=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json')['all1008_actual_Eprime_cross_image_certificates']
    rawseen=set()
    for r in raw:
        key=(r['SEM_center_x'],r['actual_IH_common_kernel_t'],tuple(sorted(span(r['full_input_Eprime_basis3']))))
        assert key in expected_geo and key not in rawseen;rawseen.add(key)
        L,rr=expected_geo[key]
        assert rr==r['actual_first_image_rank'] and span(r['positive_full_image_columns'])==L
        assert [A.image(a,b) for a,b in r['positive_independent_input_pairs']]==r['positive_full_image_columns']
    assert rawseen==set(expected_geo)
    paired=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18/data.json')['all588_positive_actual_paired_slice_nonmembership_witnesses']
    lookup={}
    for r in paired:
        x,t=r['old_SEM_x'],r['original_IH_kernel_t'];L=span(r['full_H_plus_Z_first_span_L_basis5'])
        f,w=r['positive_physical_test_f_annihilating_L'],r['positive_literal_My_input_w']
        assert r['paired_point_y']==x^t and all(not dot(a,f) for a in L)
        gamma=A.image(x^t,w)
        assert gamma==r['positive_actual_image_covector_gamma'] and dot(gamma,f)==A.tau(x^t,w,f)==1
        key=(x,t,tuple(sorted(L)));assert key not in lookup;lookup[key]=r
    seen=set();paired_count=0
    for r in d['all1008_unconditional_physical_cross_calibrations_with_updated_counts']:
        key=(r['old_SEM_x'],r['actual_IH_kernel_t'],tuple(sorted(span(r['physical_Eprime_basis3']))))
        assert key in expected_geo and key not in seen;seen.add(key)
        L,rr=expected_geo[key]
        assert r['unconditional_cross_first_rank']==rr
        assert r['updated_original_survivor_first_span_bound']=='3+(8-k)=11-k'
        assert r['rank4_image_equals_old_Nx']==(rr==4)
        assert r['rank5_paired_slice_positive_witness_verified']==(rr==5)
        if rr==5:
            assert (key[0],key[1],tuple(sorted(L))) in lookup;paired_count+=1
    assert seen==set(expected_geo) and paired_count==len(lookup)==588
    assert d['entire_remaining_P3H5_Hrank3_offsetzero_excluded'] is True and d['offsetone_not_excluded'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P3H5_HRANK3_OFFSET_ZERO_COMPLETE_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        packed_actual_helper_sha256=HELP,independently_multiset_enumerated_G8_profiles=2548,
        complete_offsetzero_profile_points=point_count,arbitrary_zero_product_first_evaluation_controls=zero_extension_checks,
        formal_actual_quotient_group_section_coefficients=grouptensor,complete_H5_Z_middle_word_cases=1200,
        freshly_generated_actual_Eprime_cross_contexts=1008,actual_cross_rank_census=dict(census),
        rank4_full_AnnE_equals_D_plus_Nt_checks=nrank4,positive_full_paired_coefficients=paired_count,
        exact_original_G8_full_middle_kernel_code_and_group_sums_reviewed=True,
        all_k_at_least7_k6_rank4_rank5_and_k5_H5_support_bridges_reviewed=True,
        only_unconditional_actual_geometry_reused_no_old_whole_stratum_theorem=True,
        all_original_full_lifts_repeats_zero_product_slots_retained=True,
        offsetone_retained=True,primary_bytes_preserved=True,no_subject_import=True,
        formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
