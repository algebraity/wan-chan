"""Independent original P4 frames, full H code and physical pencil cover."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='5662bbb248ec631aafbcba83e36c226b71f520a292148c96e016129a1e23d190'
SOURCE='3ac775600d70f181c868480c96982e0c673edb49b56b37d3446a3a6bc9bf6f81'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs):return len(span(vs)).bit_length()-1
def basis(vs):
    b=[];s={0}
    for v in sorted(set(vs)):
        if v not in s:b.append(v);s|={v^w for w in tuple(s)}
    return b
def dot(a,b):return(a&b).bit_count()%2
def lin(vs,z):
    v=0
    for i,a in enumerate(vs):
        if z>>i&1:v^=a
    return v
def xor(vs):
    v=0
    for w in vs:v^=w
    return v

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P4H4_kernel_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    x=64;W={v for v in range(256) if not A.image(x,v)};N=span(A.rows(x));nb=basis(N)
    dualplanes={tuple(sorted(span([a,b]))) for a,b in combinations(range(1,16),2)}
    Ss=sorted({tuple(sorted(lin(nb,v) for v in range(16) if all(not dot(v,f) for f in q))) for q in dualplanes})
    assert len(Ss)==35
    frames_expected=set()
    for q in combinations(sorted(N-{0}),5):
        if rank(q)!=4:continue
        circuit=[p for p in combinations(q,4) if xor(p)==0]
        if len(circuit)==1:
            p=circuit[0];frames_expected.add((next(b for b in q if b not in p),*p))
    assert len(frames_expected)==840
    frame_seen=set();frame_S=set();digest=hashlib.sha256();corrections=0
    for fi,f in enumerate(d['all840_original_full_P4_outside_frames']):
        B=f['full_B_I_one_L_then_P4'];U=f['actual_full_dual_U']
        assert tuple(B) in frames_expected and tuple(B) not in frame_seen;frame_seen.add(tuple(B))
        assert rank(B)==rank(U)==4 and set(U)<=N and xor(B[1:])==0
        for w in range(256):assert A.image(x,w)==lin(U,sum(dot(b,w)<<j for j,b in enumerate(B[:4])))
        subs=[S for S in Ss if U[0] in S];assert len(subs)==7
        for S in subs:
            assert span(list(S)+U[1:])==N;frame_S.add((fi,tuple(basis(S))))
            for shifts in product(S,repeat=3):
                assert span(list(S)+[a^b for a,b in zip(U[1:],shifts)])==N
                digest.update(bytes([fi&255,fi>>8,*basis(S),*shifts]));corrections+=1
    assert frame_seen==frames_expected and len(frame_S)==5880 and corrections==376320
    seen=set()
    for r in d['all5880_original_frame_full_H_plane_cases']:
        key=(r['original_outside_frame_index'],tuple(r['full_AH_plane_basis2']))
        assert key in frame_S and key not in seen and r['all64_original_full_S_corrections_retained'];seen.add(key)
    assert seen==frame_S and corrections==d['all_original_full_S_correction_cases'] and digest.hexdigest()==d['correction_span_digest']
    # Reconstruct every full rank2 four-column map and its exact coefficient kernel.
    kernels={};fibres=Counter()
    for cols in product(range(4),repeat=4):
        if rank(cols)!=2:continue
        code=tuple(w for w in range(16) if xor(cols[i] for i in range(4) if w>>i&1)==0)
        kernels.setdefault(code,cols);fibres[code]+=1
    assert len(kernels)==35 and set(fibres.values())=={6}
    expected_H={};census=Counter()
    for code,cols in kernels.items():
        if 0 in cols or any(all(not(w>>i&1) for w in code) for i in range(4)):continue
        nz=[w for w in code if w];a,b=nz[:2]
        typ=[(a>>i&1)|((b>>i&1)<<1) for i in range(4)];mult=sorted([typ.count(t) for t in (1,2,3)],reverse=True)
        rec=dict(full_AH_relation_code=list(code),selected_BH_radical_basis_words=[a,b],selected_radical_column_types=typ,sorted_type_multiplicities=mult)
        if mult==[2,2,0]:
            word=next(w for w in nz if w.bit_count()==2);ij=[i for i in range(4) if word>>i&1];i,j=ij
            assert cols[i]==cols[j]!=0 and typ[i]==typ[j]!=0
            rec.update(outcome='EXACT_TWO_SLOT_ABSORPTION_TO_SELECTED_LIVE12',equal_full_A_equal_selected_B_original_pair=ij);census['excluded_two_types']+=1
        else:
            assert mult==[2,1,1] and sorted(w.bit_count() for w in nz)==[2,3,3]
            rec.update(outcome='RETAINED_THREE_TYPES',all_selected_H_point_word_weights=[0,2,3]);census['retained_three_types']+=1
        expected_H[code]=rec
    assert len(expected_H)==9 and census==d['H_code_census']=={'excluded_two_types':3,'retained_three_types':6}
    hseen=set()
    for record in d['all9_complete_full_H_relation_code_cases']:
        code=tuple(record['full_AH_relation_code']);assert code in expected_H and code not in hseen;hseen.add(code)
        got=dict(record);want=dict(expected_H[code])
        if record['outcome']=='EXACT_TWO_SLOT_ABSORPTION_TO_SELECTED_LIVE12':
            i,j=got.pop('equal_full_A_equal_selected_B_original_pair');want.pop('equal_full_A_equal_selected_B_original_pair')
            assert i!=j and (1<<i)^(1<<j) in code
            cols=kernels[code];typ=record['selected_radical_column_types']
            assert cols[i]==cols[j]!=0 and typ[i]==typ[j]!=0
        assert got==want
    assert hseen==set(expected_H)
    assert len(d['all32_exact_full_two_slot_scalar_identities'])==32
    for a,b,c,e,f,lhs,rhs in d['all32_exact_full_two_slot_scalar_identities']:
        assert lhs==a*b*e ^ a*c*f and rhs==a*b*(e^f) ^ a*(b^c)*f and lhs==rhs
    D=span(A.image(a,b) for a,b in product(basis(W),repeat=2));assert rank(D)==3
    Ts={tuple(sorted(span([a,b]))) for a,b in combinations(sorted(W-{0}),2) if x not in span([a,b])}
    assert len(Ts)==28;expected_context={};jointc=Counter();seen=set();pencils=read(P/'pencil_capacity18/data.json')['pencils']
    pindex={tuple(r['points']):r for r in pencils};pencil_ids=[]
    for r in d['all28_physical_T_plane_actual_joint_images']:
        T=tuple(sorted(span(r['physical_T_basis2'])));assert T in Ts and T not in seen;seen.add(T)
        J=span(row for t in T for row in A.rows(t));jr=rank(J);assert jr in (6,7) and all(not dot(a,x) for a in J)
        assert span(r['joint_actual_image_basis'])==J and jr==r['joint_actual_image_rank'];jointc['joint_rank'+str(jr)]+=1
        if jr!=6:continue
        assert D<=J
        cat=pindex[tuple(sorted(set(T)-{0}))];assert cat['rank']==8 and cat==r['unconditional_actual_rank8_pencil_record'];pencil_ids.append(cat['witness'])
        vs={v for v in range(1,256) if all(not dot(v,a) for a in J)}-W;assert len(vs)==2
        for v in vs:
            assert rank(A.rows(v))==4
            assert {w for w in W if not A.image(v,w)}==set(T)
            assert J=={a for a in range(256) if not dot(a,x) and not dot(a,v)}
            for S in Ss:expected_context[T,v,S]=A.image(x,v)
    assert seen==Ts and jointc==d['physical_T_joint_image_census']=={'joint_rank7':22,'joint_rank6':6}
    assert pencil_ids==d['all6_unconditional_actual_rank8_pencil_witness_ids'] and len(expected_context)==420
    seen=set();nonzero=0
    for r in d['all420_physical_full_H_plane_T_kernel_contexts']:
        key=(tuple(sorted(span(r['physical_T_basis2']))),r['unique_full_G_middle_kernel_v'],tuple(sorted(span(r['full_AH_plane_basis2']))))
        assert key in expected_context and key not in seen;seen.add(key);k=expected_context[key]
        assert k==r['actual_Mx_v_covector'] and r['nonzero_mod_S']==(k not in key[2]) and r['actual_v_point_rank']==4
        w=r['positive_physical_input_in_AnnS']
        if k not in key[2]:assert w is not None and all(not dot(w,s) for s in key[2]) and dot(k,w)==1;nonzero+=1
        else:assert w is None
    assert seen==set(expected_context) and nonzero==336
    coeff=positive=0;centers=set()
    for tr in d['all28_actual_SEM_transports']:
        fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];xx=tr['SEM_input'];assert xx not in centers;centers.add(xx)
        assert lin(fw,64)==xx
        for j in range(8):assert lin(bw,lin(fw,1<<j))==1<<j
        for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);coeff+=1
        for r in d['all420_physical_full_H_plane_T_kernel_contexts']:
            if r['nonzero_mod_S']:
                assert A.tau(xx,lin(fw,r['unique_full_G_middle_kernel_v']),lin(fw,r['positive_physical_input_in_AnnS']))==1;positive+=1
    assert len(centers)==28 and coeff==d['actual_transport_coefficient_checks']==14336 and positive==d['positive_nonzero_kernel_coefficients_all_centers']==9408
    assert d['whole_P4H4_not_excluded'] is True and d['all_original_H_point_weights_zero_two_three_only'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P4H4_FULL_FRAME_H_CODE_AND_KERNEL_FORM_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
        independently_five_subset_enumerated_original_P4_frames=840,full_dual_physical_input_checks=840*256,
        full_original_frame_H_plane_cases=5880,all_original_full_S_corrections=corrections,
        abstract_full_H_maps_examined=256,full_rank_H_kernel_codes=35,fullsupport_nonzero_column_codes=9,H_code_census=dict(census),
        actual_original_IH_T_planes=28,surviving_unconditional_rank8_pencils=6,physical_full_middle_kernel_H_plane_contexts=420,
        nonzero_quotient_contexts=336,zero_quotient_contexts=84,actual_transport_coefficients=coeff,positive_allcenter_nonzero_coefficients=positive,
        full_defect_shared_original_d_and_IH_span_N_plus_e_c_d_reviewed=True,
        exact_H_code_absorption_and_zero_H_point_word_retained=True,
        full_BG_surjectivity_rank7_and_actual_pencil_images_reviewed=True,
        all_original_full_lifts_repeats_and_projected_zeros_retained=True,
        unconditional_pencil_data_only_no_old_support_specific_negative=True,
        necessary_form_not_whole_branch_negative=True,primary_bytes_preserved=True,no_subject_import=True,
        formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
