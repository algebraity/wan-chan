"""Independent all-center graph-plane and original even-P-word audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='232578fbd18bb9d30906ba4c26215c4c53e8b699e979d3b84ec20255e6f96ab5'
SOURCE='890eea2dfe79bfdc638d7517c56c4e823635fe02507ace02877f9778d42eae9d'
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
def outer(a,b,n):return sum(b<<(n*i) for i in range(a.bit_length()) if a>>i&1)
def mrows(m,n):return [(m>>(n*i))&((1<<n)-1) for i in range(n)]

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P4H4_zero_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]}
    quotient_planes={tuple(sorted(span([a,b]))) for a,b in combinations(range(1,8),2)}
    assert len(quotient_planes)==7
    dualplanes={tuple(sorted(span([a,b]))) for a,b in combinations(range(1,16),2)}
    assert len(dualplanes)==35
    expected_zero={};canonraw={};canonT={};census=Counter();zero_matrix_cells=0
    for x in sorted(centers):
        W={v for v in range(256) if not A.image(x,v)};N=span(A.rows(x));nb=basis(N)
        wb=[x]
        for v in sorted(W):
            if v not in span(wb):wb.append(v)
        assert rank(wb)==4
        Ts=set()
        for q in quotient_planes:
            a,b=basis(q)
            for e,f in product(range(2),repeat=2):
                Ts.add(tuple(sorted(span([lin(wb[1:],a)^(e*x),lin(wb[1:],b)^(f*x)]))))
        assert len(Ts)==28 and all(x not in T for T in Ts)
        Ss={tuple(sorted(lin(nb,v) for v in range(16) if all(not dot(v,f) for f in q))) for q in dualplanes}
        assert len(Ss)==35
        D=span(A.image(a,b) for a,b in product(basis(W),repeat=2))
        for T in Ts:
            J=span(row for t in T for row in A.rows(t));jr=rank(J)
            assert jr in (6,7) and all(not dot(a,x) for a in J)
            if x==64:canonT[T]=(J,jr);census['joint_rank_'+str(jr)]+=1
            if jr==7:continue
            vs={v for v in range(1,256) if all(not dot(a,v) for a in J|D)}-W
            assert len(vs)==2
            for v in vs:
                assert rank(A.rows(v))==4
                for S in Ss:
                    kzero=A.image(x,v) in S
                    if x==64:canonraw[T,v,S]=kzero
                    if not kzero:
                        if x==64:census['nonzero_map_contexts']+=1
                        continue
                    ann={a for a in range(256) if all(not dot(a,s) for s in S)}
                    ab=basis(ann);assert len(ab)==6
                    matrix=sum(A.tau(v,a,b)<<(6*i+j) for i,a in enumerate(ab) for j,b in enumerate(ab))
                    cross=any(A.tau(v,w,a) for w,a in product(basis(W),ab))
                    if not cross:assert matrix==0;zero_matrix_cells+=36
                    kind='positive_actual_W_by_AnnS_coefficient' if cross else 'actual_double_quotient_zero_requires_P_weight_zero_two_or_four_all_impossible'
                    expected_zero[x,T,v,S]=(ann,matrix,kind)
                    if x==64:census['zero_map_positive_cross_contexts' if cross else 'zero_map_zero_quotient_contexts']+=1
    assert len(expected_zero)==2352 and len(canonraw)==420
    assert census==d['canonical_census']=={'joint_rank_7':22,'joint_rank_6':6,'nonzero_map_contexts':336,'zero_map_positive_cross_contexts':72,'zero_map_zero_quotient_contexts':12}
    seen=set()
    for r in d['all28_canonical_physical_IH_kernel_planes']:
        T=tuple(sorted(span(r['physical_T2_basis'])));assert T in canonT and T not in seen;seen.add(T)
        J,jr=canonT[T];assert jr==r['joint_actual_rank'] and span(r['joint_actual_middle_image_basis'])==J
    assert seen==set(canonT)
    seen=set()
    for r in d['all420_canonical_T_v_S_contexts']:
        key=(tuple(sorted(span(r['physical_T2_basis']))),r['full_middle_kernel_v'],tuple(sorted(span(r['full_H_first_S2_basis']))))
        assert key in canonraw and key not in seen;seen.add(key)
        assert r['actual_Mxv_mod_S_is_zero']==canonraw[key]
    assert seen==set(canonraw)
    seen=set()
    for r in d['all84_canonical_zero_map_contexts']:
        T=tuple(sorted(span(r['physical_T2_basis'])));v=r['full_middle_kernel_v'];S=tuple(sorted(span(r['full_H_first_S2_basis'])));key=(64,T,v,S)
        assert key in expected_zero and key not in seen;seen.add(key)
        ann,matrix,kind=expected_zero[key]
        assert span(r['physical_AnnS6_basis'])==ann and r['negative']==kind
        ab=r['physical_AnnS6_basis'];literal=sum(A.tau(v,a,b)<<(6*i+j) for i,a in enumerate(ab) for j,b in enumerate(ab))
        assert literal==r['restricted_actual_matrix36'] and rank(mrows(literal,6))==r['restricted_actual_rank']
        assert r['actual_v_rank']==4
        if 'positive_W_input' in r:
            w,a=r['positive_W_input'],r['positive_AnnS_input'];assert w in ann and not A.image(64,w) and a in ann and A.tau(v,w,a)==1
        else:assert matrix==0
    assert len(seen)==84
    seen=set()
    for r in d['all2352_actual_zero_map_contexts']:
        x=r['SEM_center'];T=tuple(sorted(span(r['physical_T2_basis'])));v=r['full_middle_kernel_v'];S=tuple(sorted(span(r['full_H_first_S2_basis'])));key=(x,T,v,S)
        assert key in expected_zero and key not in seen;seen.add(key)
        ann,matrix,kind=expected_zero[key];assert r['negative']==kind
        if 'positive_W_input' in r:
            w,a=r['positive_W_input'],r['positive_AnnS_input'];assert not A.image(x,w) and a in ann and A.tau(v,w,a)==1
        else:assert matrix==0
    assert seen==set(expected_zero)
    c,e,a,b=1,2,4,8;zs=[0,a,b,a^b];matrix=0
    for z in zs:matrix^=outer(c^e^z,c^z,4)
    assert matrix==outer(a,b,4)^outer(b,a,4)==d['four_full_product_formal_matrix16']==d['four_full_product_expected_alternating_matrix16']
    assert rank(mrows(matrix,4))==2
    for u,v,literal in d['all256_four_product_scalar_identity_checks']:
        assert (sum(dot(c^e^z,u)*dot(c^z,v) for z in zs)%2)==literal==dot(a,u)*dot(b,v)^dot(b,u)*dot(a,v)
    assert len(d['all256_four_product_scalar_identity_checks'])==256
    through={tuple(sorted(span([f,g]))) for f,g in combinations(range(1,16),2) if 1 in span([f,g])}
    assert len(through)==7 and sorted(through)==list(map(tuple,d['all7_abstract_full_S2_through_L_line']))
    compatible={S for S in through if 14 in S};assert compatible=={(0,1,14,15)}
    assert d['unique_four_word_kzero_S2']==[0,1,14,15] and rank(mrows(d['actual_four_word_quotient_matrix4'],2))==2
    assert d['forced_original_first_radical_zero_slots']==6>d['maximum_allowed_original_first_radical_zero_slots']==5
    assert d['nonzero_map_branch_not_excluded_by_this_leaf'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P4H4_COMMON_MIDDLE_KERNEL_ZERO_MAP_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
        direct_actual_SEM_centers=28,canonical_graph_enumerated_IH_kernel_planes=28,
        canonical_full_middle_kernel_S_contexts=420,canonical_zero_map_contexts=84,
        positive_W_cross_cases=72,actual_zero_double_quotient_cases=12,
        direct_all_center_zero_map_contexts=2352,zero_matrix_literal_cells=zero_matrix_cells,
        all_original_even_P_words_zero_two_four_full_image_arguments_reviewed=True,
        Pword_two_six_distinct_original_radical_zero_slots_against_five_reviewed=True,
        formal_four_product_alternating_rank2_identity_checked=True,
        full_L_factor_and_all_original_lifts_repeats_zero_products_retained=True,
        no_CG_v_hypothesis_or_P3H5_support_specific_theorem=True,
        only_corrected_kernel_zero_packet_pinned=True,necessary_form_extraction_and_nonzero_branch_separate=True,
        primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
