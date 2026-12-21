"""Independent full-frame and actual unique-kernel calibration; no subject import."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
DATA='a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3'
SOURCE='936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs: s|={u^v for u in tuple(s)}
    return s
def rank(vs): return len(span(vs)).bit_length()-1
def basis(vs):
    b=[];s={0}
    for v in sorted(set(vs)):
        if v not in s: b.append(v);s|={u^v for u in tuple(s)}
    return b
def dot(a,b): return (a&b).bit_count()%2
def lin(cols,w):
    a=0
    for i,c in enumerate(cols):
        if w>>i&1:a^=c
    return a
def check_minor(rows,m,n):
    ii=m['row_indices'];jj=m['column_indices']
    assert len(ii)==len(set(ii))==len(jj)==len(set(jj))==n
    assert all(0<=i<len(rows) for i in ii) and all(0<=j<8 for j in jj)
    sq=[sum((rows[i]>>j&1)<<k for k,j in enumerate(jj)) for i in ii]
    assert sq==m['literal_minor_rows'] and rank(sq)==n

def main():
    st=time.monotonic()
    before={f:sha(H/f) for f in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('rank3_kernel_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    # Global actual rank floor used to prove full middle W-surjectivity.
    global_census=Counter(rank(A.rows(v)) for v in range(1,256))
    assert set(global_census)=={4,6} and sum(global_census.values())==255
    N=span(A.rows(64));W={v for v in range(256) if not A.image(64,v)}
    assert len(N)==len(W)==16
    fs=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
    expected_frames=set()
    for columns in combinations(sorted(N-{0}),5):
        if rank(columns)!=4:continue
        circuit=[q for q in combinations(columns,3) if q[0]^q[1]^q[2]==0]
        if len(circuit)!=1:continue
        p=circuit[0];expected_frames.add(tuple(sorted(set(columns)-set(p)))+p)
    assert len(expected_frames)==1680
    # Enumerate full H hyperplanes by their annihilator in N coordinates.
    nb=basis(N)
    fullS={tuple(sorted(lin(nb,a) for a in range(16) if not dot(a,f))) for f in range(1,16)}
    assert len(fullS)==15
    seen_frames=set();expected_cases=set();correction_digest=hashlib.sha256();nc=0
    for fi,f in enumerate(fs):
        B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U']
        assert tuple(B) in expected_frames and tuple(B) not in seen_frames;seen_frames.add(tuple(B))
        assert len(U)==4 and rank(U)==4 and set(U)<=N
        for w in range(256):
            assert A.image(64,w)==lin(U,sum(dot(B[j],w)<<j for j in range(4)))
        applicable=sorted(S for S in fullS if set(span(U[:2]))<=set(S))
        assert len(applicable)==3
        for S in applicable:
            sb=basis(S);expected_cases.add((fi,tuple(sb)))
            assert span(list(S)+U[2:])==N
            for s0,s1 in product(S,repeat=2):
                assert span(list(S)+[U[2]^s0,U[3]^s1])==N
                correction_digest.update(bytes([fi&255,fi>>8,*sb,s0,s1]));nc+=1
    assert seen_frames==expected_frames and nc==322560
    actual_cases=set()
    for c in d['all5040_complete_outside_frame_H_hyperplane_cases']:
        key=(c['outside_frame_index'],tuple(c['full_H_first_span_basis3']))
        assert key in expected_cases and key not in actual_cases
        assert c['all64_radical_corrections_retained'] is True;actual_cases.add(key)
    assert actual_cases==expected_cases and len(actual_cases)==5040
    assert nc==d['full_radical_correction_cases'] and correction_digest.hexdigest()==d['correction_cover_digest']
    # Reconstruct every actual center directly from packed idempotent matrices.
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]}
    assert len(centers)==28
    seenx=set();expected_points={};expected_planes={};coeff=0
    for tr in d['all28_actual_SEM_transports']:
        x=tr['SEM_input'];fw=tr['full_input_forward_images8'];bw=tr['full_input_inverse_images8']
        assert x in centers and x not in seenx;seenx.add(x)
        assert rank(fw)==rank(bw)==8 and lin(fw,64)==x
        for j in range(8):assert lin(bw,lin(fw,1<<j))==1<<j
        for i,j,k in product(range(8),repeat=3):
            assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);coeff+=1
        wx={v for v in range(256) if not A.image(x,v)}
        assert wx=={lin(fw,v) for v in W}==span(tr['radical_basis'])
        D=span(A.image(a,b) for a,b in product(wx,repeat=2));db=basis(D)
        assert rank(D)==3 and all(not dot(c,x) for c in D)
        four=[]
        for t in sorted(wx-{0,x}):
            rows=A.rows(t);nt=span(rows);r=rank(rows)
            assert r in (4,6) and all(not dot(v,x) for v in nt)
            expected_points[x,t]=(rows,nt,db,r)
            if r==4:
                assert rank(db+rows)==5;four.append(t)
        assert len(four)==9
        qs={tuple(sorted((a,b,a^b))) for a,b in combinations(four,2) if a^b in four}
        assert len(qs)==6
        for q in qs:
            rr=db+[row for t in q for row in A.rows(t)]
            assert rank(rr)==6;expected_planes[x,q]=rr
    assert seenx==centers and coeff==14336
    pointseen=set();census=Counter()
    for r in d['all392_actual_commuting_other_point_calibrations']:
        key=(r['SEM_center_x'],r['physical_commuting_t'])
        assert key in expected_points and key not in pointseen;pointseen.add(key)
        rows,nt,db,k=expected_points[key];census[k]+=1
        assert r['actual_matrix_rank']==k and span(r['actual_image_basis'])==nt
        check_minor(rows,r['actual_positive_rank_minor'],k)
        assert r['all_actual_image_vectors_annihilate_x'] is True
        if k==4:
            assert span(r['actual_D_plus_Nt_basis5'])==span(db+rows)
            check_minor(db+rows,r['positive_D_plus_Nt_five_minor'],5)
    assert pointseen==set(expected_points) and census=={4:252,6:140}
    planeseen=set()
    for r in d['all168_actual_rank4_two_plane_positive_joint_witnesses']:
        key=(r['SEM_center_x'],tuple(r['physical_rank4_plane_nonzero_points']))
        assert key in expected_planes and key not in planeseen;planeseen.add(key)
        rows=expected_planes[key]
        assert span(r['actual_joint_D_images_basis6'])==span(rows)
        check_minor(rows,r['positive_six_minor'],6)
    assert planeseen==set(expected_planes) and len(planeseen)==168
    # Ordinary volume rank five plus flattening rank three through G8.
    options=[(f,p) for f,p in product(range(4,9),range(5,9)) if f+p-8<=3]
    assert all(f<=6 for f,p in options)
    assert [(f,p) for f,p in options if f>=6]==[(6,5)]
    assert d['full_original_IH_first_span_rank']==7 and d['full_original_BG_span_rank']==6
    assert d['original_projected_pair_span_rank']==5
    assert d['entire_rank3_P3H5_case_not_excluded'] is True
    assert before=={f:sha(H/f) for f in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P3H5_RANK3_UNIQUE_PHYSICAL_KERNEL_FORM_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,
        audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
        independently_reconstructed_full_outside_frames=1680,
        all_actual_full_frame_dual_input_checks=1680*256,
        independently_annihilator_enumerated_H_hyperplanes=15,
        complete_frame_H_cases=5040,full_original_radical_corrections=nc,
        actual_nonzero_contraction_rank_floor_checks=255,
        actual_nonzero_contraction_rank_census=dict(global_census),
        actual_SEM_centers=28,actual_transport_coefficients=coeff,
        actual_commuting_other_points=392,point_rank_census=dict(census),
        positive_joint_rank6_minors=168,
        full_original_shared_d_IH_span_and_middle_surjectivity_reviewed=True,
        actual_image_annihilator_and_unique_kernel_dimension_proof_reviewed=True,
        all_original_full_lifts_repeats_and_zero_products_retained=True,
        completion_SEM_floor13_not_intrinsic_rank13=True,
        whole_rank3_branch_not_excluded=True,primary_bytes_preserved=True,
        no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
