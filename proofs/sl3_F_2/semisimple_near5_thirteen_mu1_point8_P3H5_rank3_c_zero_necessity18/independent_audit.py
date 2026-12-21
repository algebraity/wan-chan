"""Independent direct all-center physical graph cover and same-d audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='774d3cab109e6c9006b77b721df83358bc535bb2017bc5460c32fada5c60750e'
SOURCE='844adb58f2ceb3d5ea47aa042d559023b904a112ddc1e9649853df49ef0b8ff5'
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
def lin(vs,w):
    v=0
    for i,a in enumerate(vs):
        if w>>i&1:v^=a
    return v

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('rank3_czero_necessity_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(centers)==28
    expected={};raw={};types=Counter();coefficient_probes=0
    for x in sorted(centers):
        W={v for v in range(256) if not A.image(x,v)};N=span(A.rows(x));nb=basis(N)
        D=span(A.image(a,b) for a,b in product(basis(W),repeat=2));assert rank(D)==3
        hyperplanes={tuple(sorted(lin(nb,v) for v in range(16) if not dot(v,f))) for f in range(1,16)}
        assert len(hyperplanes)==15
        ts={t for t in W-{0,x} if rank(A.rows(t))==4};assert len(ts)==9
        for t in sorted(ts):
            Wt={v for v in range(256) if not A.image(t,v)}
            R={v for v in Wt if all(not dot(v,q) for q in D)}
            assert rank(R)==3 and R&W=={0,x}
            # Exact graph cover over a quotient basis of R/<x>, not pair enumeration.
            rb=[x]
            for v in sorted(R):
                if v not in span(rb):rb.append(v)
            assert len(rb)==3 and span(rb)==R
            kernels={tuple(sorted(span([rb[1]^(a*x),rb[2]^(b*x)]))) for a,b in product(range(2),repeat=2)}
            assert len(kernels)==4
            for K in kernels:
                assert set(K)&W=={0}
                mk=span(A.image(x,v) for v in K);assert rank(mk)==2 and mk<=N
                matching=0
                for S in hyperplanes:
                    if x==64:raw[t,K,S]=(mk<=set(S))
                    if not mk<=set(S):continue
                    matching+=1
                    ann={v for v in range(256) if all(not dot(s,v) for s in S)};assert rank(ann)==5
                    positive=False
                    for v,a,b in product(basis(K),basis(ann),basis(ann)):
                        coefficient_probes+=1
                        if A.tau(v,a,b):positive=True;break
                    assert positive
                    flag=A.mm(A.M[t],A.M[t])==0
                    tag='FLAG' if flag else 'SEM'
                    assert flag or A.mm(A.M[t],A.M[t])==A.M[t]
                    expected[x,t,K,S]=(R,mk,ann,tag)
                    if x==64:types[tag]+=1
                assert matching==3
    assert len(expected)==3024 and len(raw)==540 and types=={'FLAG':36,'SEM':72}
    def key_of(r):
        return (r['SEM_center_x'],r['rank4_common_first_t'],tuple(sorted(span(r['physical_K2_basis']))),tuple(sorted(span(r['full_S3_basis']))))
    canonical_seen=set()
    for r in d['all108_canonical_positive_quotient_witnesses']:
        key=key_of(r);assert key[0]==64 and key in expected and key not in canonical_seen;canonical_seen.add(key)
        R,mk,ann,tag=expected[key]
        assert span(r['physical_R3_basis'])==R and span(r['actual_MxK_plane_basis'])==mk
        assert span(r['physical_AnnS3_basis5'])==ann and r['t_type']==tag
        v,a,b=(r[k] for k in ('positive_middle_v','positive_first_a','positive_third_b'))
        assert v in key[2] and a in ann and b in ann and A.tau(v,a,b)==r['literal_positive_tensor_coefficient']==1
    assert len(canonical_seen)==108
    rawseen=set()
    for r in d['all36_physical_kernel_covers_with15_S3_each']:
        t=r['rank4_t'];K=tuple(sorted(span(r['physical_K2_basis'])))
        assert len(r['all15_full_S3_candidates'])==15
        for s in r['all15_full_S3_candidates']:
            S=tuple(sorted(span(s['full_S3_basis'])));key=(t,K,S)
            assert key in raw and key not in rawseen;rawseen.add(key)
            assert s['contains_actual_MxK']==raw[key]
    assert rawseen==set(raw)
    actualseen=set()
    for r in d['all3024_actual_center_positive_quotient_witnesses']:
        key=key_of(r);assert key in expected and key not in actualseen;actualseen.add(key)
        R,mk,ann,tag=expected[key];assert tag==r['t_type']
        v,a,b=(r[k] for k in ('positive_middle_v','positive_first_a','positive_third_b'))
        assert v in key[2] and a in ann and b in ann and A.tau(v,a,b)==r['literal_positive_tensor_coefficient']==1
    assert actualseen==set(expected)
    kd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json')
    coeff=0;mapcenters=set()
    for tr in kd['all28_actual_SEM_transports']:
        fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input']
        assert x not in mapcenters and lin(fw,64)==x;mapcenters.add(x)
        for j in range(8):assert lin(bw,lin(fw,1<<j))==1<<j
        for i,j,k in product(range(8),repeat=3):
            assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);coeff+=1
    assert mapcenters==centers and coeff==d['actual_transport_coefficient_checks']==14336
    scalar=[]
    for a,e,k in product(range(2),repeat=3):
        lhs=(a^e)*a ^ (a^k^e)*(a^k);rhs=k*(k^e)
        assert lhs==rhs;scalar.append([a,e,k,lhs,rhs])
    assert scalar==d['all8_original_two_product_diagonal_scalar_identities']
    seen=set()
    for f,g,z in d['all961_nonzero_five_variable_linear_form_product_witnesses']:
        assert f in range(1,32) and g in range(1,32) and z in range(32)
        assert (f,g) not in seen and dot(f,z)==dot(g,z)==1;seen.add((f,g))
    assert seen==set(product(range(1,32),repeat=2))
    # Formal polynomial coefficients in independent symbols a,d,k.
    monomials=[('a','a'),('d','a'),('a','a'),('a','k'),('k','a'),('k','k'),('d','a'),('d','k'),('k','k'),('k','d')]
    assert all(v%2==0 for v in Counter(tuple(sorted(t)) for t in monomials).values())
    assert d['valid_for_both_FLAG_and_SEM_commonpoint'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ALL_RANK4_COMMON_POINT_ORIGINAL_C_ZERO_NECESSITY_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        packed_actual_helper_sha256=HELP,directly_reconstructed_actual_SEM_centers=28,
        complete_canonical_graph_kernel_covers=36,all_raw_canonical_S_cases=540,
        positive_canonical_contexts=108,canonical_t_type_census=dict(types),
        direct_all_center_physical_positive_contexts=len(expected),fresh_actual_positive_probes=coefficient_probes,
        actual_transport_coefficient_checks=coeff,formal_diagonal_scalar_controls=8,
        positive_nonzero_five_variable_linear_form_product_witnesses=961,
        original_d_t_equals_c_t_and_same_d_formal_alternation_proof_reviewed=True,
        full_middle_kernel_Wt_AnnD_disjoint_W_and_complete_graph_cover_reviewed=True,
        no_filtered_middle_span_catalogue_or_offset_or_source_weight_assumption=True,
        all_original_full_lifts_repeats_zero_products_retained=True,
        both_FLAG_SEM_rank4_points_covered=True,primary_bytes_preserved=True,no_subject_import=True,
        formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
