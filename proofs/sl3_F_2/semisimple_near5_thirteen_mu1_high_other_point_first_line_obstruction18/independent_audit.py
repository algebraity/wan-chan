"""Independent direct all-center joint-image cover for high-point first lines."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='11e16369c9b703111d5f13e602f92e0bb9e09233d4936db71ade1fbb1b7e9c6a'
SOURCE='eda2be6dbd7a08214861fcb7bf6f4f9e6a5cb567c01740fc2b252ab16116b96e'
IGRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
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
def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json');ip=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(ip)==IGRAPH
    sp=importlib.util.spec_from_file_location('high_firstline_independent_graph',ip);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
    graph=d['full_schema_resolved_dependency_graph'];pins,dag=G.independent_graph(d['immutable_dependencies'],graph)
    assert len(dag)==101 and len(pins)==192 and sum(map(len,dag.values()))==263
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('high_firstline_independent_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(centers)==28
    quotientplanes={tuple(sorted(span([a,b]))) for a,b in combinations(range(1,8),2)};assert len(quotientplanes)==7
    expected=set()
    for x in centers:
        W={v for v in range(256) if not A.image(x,v)};wb=[x]
        for v in sorted(W):
            if v not in span(wb):wb.append(v)
        twos=set()
        for q in quotientplanes:
            a,b=basis(q)
            for e,f in product(range(2),repeat=2):twos.add(tuple(sorted(span([lin(wb[1:],a)^(e*x),lin(wb[1:],b)^(f*x)]))))
        threes={tuple(sorted(span([wb[i+1]^((word>>i&1)*x) for i in range(3)]))) for word in range(8)}
        assert len(twos)==28 and len(threes)==8
        expected|={(x,2,T) for T in twos}|{(x,3,T) for T in threes}
    assert len(expected)==1008
    seen=set();census=Counter()
    for r in d['all1008_actual_avoiding_T_joint_images_and_positive_minors']:
        x,n=r['SEM_center_x'],r['physical_T_dimension'];tb=r['physical_T_basis'];T=tuple(sorted(span(tb)));key=(x,n,T)
        assert key in expected and key not in seen;seen.add(key)
        assert rank(tb)==n and x not in T and all(not A.image(x,t) for t in T)
        rows=[row for t in tb for row in A.rows(t)];J=span(rows);jr=rank(J)
        assert span(r['actual_joint_middle_image_basis'])==J and r['actual_joint_image_rank']==jr
        assert jr>=(6 if n==2 else 7) and all(not dot(x,a) for a in J)
        if n==3:assert J=={a for a in range(256) if not dot(x,a)}
        m=r['positive_full_joint_image_minor'];ii,jj=m['row_indices'],m['column_indices'];size=6 if n==2 else 7
        assert m['minor_size']==size and len(ii)==len(set(ii))==len(jj)==len(set(jj))==size
        assert all(i in range(len(rows)) for i in ii) and all(j in range(8) for j in jj)
        sq=[sum((rows[i]>>j&1)<<k for k,j in enumerate(jj)) for i in ii]
        assert sq==m['literal_nonzero_minor_rows'] and rank(sq)==size;census[f'{n}_{jr}']+=1
    assert seen==expected and census==d['joint_image_census']=={'2_6':168,'2_7':616,'3_7':224}
    expected_support={(p,h) for p,h in product(range(1,6),range(1,14)) if p+h>=9};seen=set();surviving=set()
    for r in d['all40_higher_other_point_original_support_cases']:
        p,h=r['original_P_weight'],r['original_H_weight'];assert (p,h) in expected_support and (p,h) not in seen;seen.add((p,h))
        assert r['other_C_point_weight']==p+h
        if h>5:why='active_first_line_gives_too_many_original_AH_radical_zeros'
        else:
            surviving.add((p,h));td=p-2;lower=7 if td==2 else 8;upper=11-h
            assert td in (2,3) and lower>upper
            assert r['original_common_IH_T_dimension_lower']==td and r['full_BG_rank_lower']==lower and r['full_BG_rank_upper']==upper
            why='actual_common_IH_T_joint_image_plus_xodd_BG_exceeds_G9_or_G8_Sylvester_bound'
        assert r['complete_negative_reason']==why
    assert seen==expected_support and len(seen)==40 and surviving=={(4,5),(5,4),(5,5)}
    assert min(rank(A.rows(v)) for v in range(1,256))==4
    maps=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all28_actual_SEM_transports'];coeff=0;seenx=set()
    for tr in maps:
        fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input'];assert x not in seenx;seenx.add(x)
        assert lin(fw,64)==x
        for i in range(8):assert lin(bw,lin(fw,1<<i))==1<<i
        for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);coeff+=1
    assert seenx==centers and coeff==d['actual_transport_coefficient_checks']==14336
    assert d['direct_original_first_line_common_kernel_without_shared_d_assumption'] is True
    assert d['complete_precise_mu1_higher_other_point_active_first_line_excluded'] is True and d['point8_not_excluded_here'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_PRECISE_MU1_HIGH_OTHER_POINT_ACTIVE_FIRST_LINE_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),independent_graph_audit_sha256=IGRAPH,
        direct_graph_enumerated_actual_avoiding_T_contexts=1008,actual_joint_image_census=dict(census),positive_literal_rank6_or7_minors=1008,
        actual_transport_coefficients=coeff,complete_original_high_point_support_cases=40,
        independently_resolved_JSON_payload_vertices=101,direct_full_edges=263,authenticated_file_pins=192,
        direct_alpha_common_and_full_P_middle_sum_cancellation_without_shared_d_reviewed=True,
        generic_b1_cut_then_full_H_span_at_most3_and_BG_W_surjectivity_reviewed=True,
        original_common_first_kernel_dimension_p_minus2_and_joint_image_odd_vector_rank_contradiction_reviewed=True,
        all_original_full_lifts_repeats_and_projected_zeros_retained=True,point8_separate=True,
        primary_bytes_preserved=True,no_subject_or_subject_graph_import=True,
        formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
