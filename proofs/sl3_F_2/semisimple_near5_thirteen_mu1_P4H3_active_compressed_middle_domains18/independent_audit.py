"""Independent compressed-middle/domain audit using flat array actual matrices."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='64ff9d79a045694aad889e9066aa6391678a3b74d2a84a4d37ba5c56c019d748'
SOURCE='ccc65c34e789f94d55ad4e71267ed3e3a13df85dc7c86d2ea494634f48ae8fc5'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def rank(vs):
    piv={}
    for v in vs:
        while v:
            k=(v&-v).bit_length()-1
            if k in piv:v^=piv[k]
            else:piv[k]=v;break
    return len(piv)
def span(vs):
    s={0}
    for v in vs:s|={w^v for w in s}
    return s
def dot(a,b):return (a&b).bit_count()%2
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j) for i,j in product(range(3),repeat=2))
def sigma(m):
    return ((m&1)|((m>>4&1)<<1)|((m>>8&1)<<2)|
        (((m>>1^m>>3)&1)<<3)|(((m>>2^m>>6)&1)<<4)|(((m>>5^m>>7)&1)<<5))
def spaces(s,k):
    return {frozenset(span(bs)) for bs in combinations(sorted(s-{0}),k) if rank(bs)==k}
def main():
    st=time.monotonic()
    assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HELPER_SHA
    d=read(HERE/'data.json')
    for path,pin in d['immutable_dependencies'].items():assert sha(ROOT/path)==pin
    spec=importlib.util.spec_from_file_location('array_actual_compressed_domains',HELPER)
    A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
    # Reclassify every 5-space containing Alt3 directly in its six-dimensional
    # ordinary symmetric-coefficient quotient, without reading the classifier.
    r1={outer(a,c):(a,c) for a,c in product(range(1,8),repeat=2)}
    assert len(r1)==49 and all(sigma(m) for m in r1)
    lines={frozenset((0,u)) for u in range(1,64)}
    assert all(rank(m for m in r1 if sigma(m) in line)<4 for line in lines)
    quotient_planes={frozenset((0,a,b,a^b)) for a,b in combinations(range(1,64),2)}
    assert len(quotient_planes)==651
    positive={q:{m for m in r1 if sigma(m) in q} for q in quotient_planes
        if rank(m for m in r1 if sigma(m) in q)==5}
    assert len(positive)==7
    stored=d['all7_P5_shared_first_factor_obstructions']
    assert len(stored)==7 and {frozenset(span(r['quotient_basis'])) for r in stored}==set(positive)
    for r in stored:
        q=frozenset(span(r['quotient_basis']));pts=r['all6_rankone_points']
        assert len(pts)==6 and {v['matrix'] for v in pts}==positive[q]
        for v in pts:
            assert r1[v['matrix']]==(v['left'],v['right'])
            assert sigma(v['matrix'])==v['quadratic_image']
        assert len({v['left'] for v in pts})==len({v['right'] for v in pts})==6
    sem={x for x in range(1,256) if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
    records=d['all28_actual_full_middle_domain_covers'];assert len(records)==28 and {r['SEM_input'] for r in records}==sem
    actual_cells=0;domain_count=0;extension_checks=0
    ALT=span([10,68,160])
    for r in records:
        x=r['SEM_input'];W=A.radical(x)
        assert span(r['W_basis'])==W and len(W)==16
        U=r['common_quotient_basis'];assert rank([x]+U)==4 and span([x]+U)==W
        N={c for c in range(256) if all(not dot(c,w) for w in W)}
        D=span(sum(A.tr(a,1<<j,c)<<j for j in range(8)) for a,c in product(U,repeat=2))
        assert D==span(r['full_D_basis']) and N==span(r['AnnW_basis'])
        assert len(D)==8 and len(N)==16 and D&N=={0}
        assert span(list(D)+list(N))=={c for c in range(256) if not dot(c,x)}
        mats=[sum(A.tr(U[i],1<<j,U[k])<<(3*i+k) for i,k in product(range(3),repeat=2)) for j in range(8)]
        assert mats==r['actual8_outer_slice_matrices_equal_Alt3_span'] and span(mats)==ALT
        actual_cells+=72
        planes=spaces(N,2);hyperplanes=spaces(N,3)
        assert len(planes)==35 and len(hyperplanes)==15
        ds=r['all15_full_dv_domain_records']
        assert len(ds)==15 and {v['nonzero_full_dv'] for v in ds}==N-{0}
        for v in ds:
            dv=v['nonzero_full_dv'];L=frozenset((0,dv))
            p2={s for s in planes if dv in s};p3={s for s in hyperplanes if dv in s}
            assert len(p2)==len(p3)==7
            assert span(v['exact_rank4_middle_domain_basis'])==span(list(D)+[dv])
            for key,need,dim,nkey in [('all7_rank5_upper_domains',p2,5,'N_plane_basis'),('all7_rank6_upper_domains',p3,6,'N_three_space_basis')]:
                rr=v[key];assert len(rr)==7 and {frozenset(span(z[nkey])) for z in rr}==need
                for z in rr:
                    e=span(z[nkey]);full=span(z['full_middle_domain_basis'])
                    assert full==span(list(D)+list(e)) and rank(z['full_middle_domain_basis'])==dim
                    assert full&N==e and D<=full and dv in full
                    domain_count+=1
            for e in {L}|p2:
                assert sum(e<=f for f in p2)==(7 if len(e)==2 else 1);extension_checks+=1
            for e in {L}|p2|p3:
                assert sum(e<=f for f in p3)=={2:7,4:3,8:1}[len(e)];extension_checks+=1
    assert domain_count==5880 and actual_cells==2016
    cases=d['all10_positive_active_rank_cases']
    expected={(k,p,q) for k in (6,7,8) for p,q in product(range(1,4),repeat=2) if p+q<=k-4}
    assert len(cases)==10 and {(r['selected_x_weight'],r['active_A_W_rank'],r['active_C_W_rank']) for r in cases}==expected
    compression_tests=0
    for r in cases:
        k,p,q=r['selected_x_weight'],r['active_A_W_rank'],r['active_C_W_rank'];n=12-k+p*q
        assert r['remaining_original_R_slots']==10-k and r['K_basis_pair_columns']==p*q
        assert r['total_compressed_columns']==n and r['full_middle_span_upper']==n-2
        assert r['full_middle_span_minimum_D_plus_dv']==4
        assert r['independent_H_second_factors_stronger_upper']==n-3
        assert r['independent_H_second_factors_excluded']==(n<7)
        assert r['general_case_excluded']==(n<6)
        # Universal one-slot distributive identity. Summing original slots and
        # checking each full middle coordinate gives exactly the claimed Q_uv.
        for ai,ci,l,g,b in product(range(1<<p),range(1<<q),range(1<<p),range(1<<q),range(2)):
            lhs=b*dot(ai,l)*dot(ci,g)
            rhs=sum(b*(ai>>u&1)*(ci>>v&1)*(l>>u&1)*(g>>v&1) for u,v in product(range(p),range(q)))%2
            assert lhs==rhs;compression_tests+=1
    assert d['original_individual_B_K_columns_not_claimed_in_compressed_span'] is True
    assert d['uses_analytic_SEM_live13_for_positive_active_rank'] is True
    assert d['no_selected_G_rank_bound_or_own4_premise'] is True
    out=dict(status='INDEPENDENT_P4H3_COMPRESSED_FULL_MIDDLE_DOMAINS_PASS',
        primary_data_sha256=DATA,primary_source_sha256=SOURCE,independent_source_sha256=sha(Path(__file__)),
        actual_helper_sha256=HELPER_SHA,actual_centers=28,actual_full_middle_cells=actual_cells,
        quotient_5space_cover=651,rankone_spanned_P5=7,rank4_pairspace_obstructions=63,
        complete_rank_cases=10,full_upper_domains=domain_count,extension_multiplicity_checks=extension_checks,
        universal_weighted_compression_scalar_checks=compression_tests,
        all_original_full_B_K_lifts_retained=True,individual_B_K_domain_bound_claimed=False,
        full_coordinate_span_rank_inequality_reviewed=True,formal_pending=True,
        global_rank_claim=None,primary_bytes_unchanged=True,solver_calls=0,seconds=time.monotonic()-st)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
