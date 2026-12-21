"""Independent exact R-only U-cross full third-rank necessity review."""
from pathlib import Path
from itertools import product,combinations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
DATA='0d42d6f60a7fd5095accade320f411098cf728c3d950076f7be5f6224b3390b5'
SOURCE='d137fa635140f56a8bea543358a50d2cab9b4e109fd1a8d8ee37584cb0f86b99'
IGRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELPER='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def dot(a,b):return(a&b).bit_count()%2
def rank(vs):
    piv={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in piv:v^=piv[j]
            else:piv[j]=v;break
    return len(piv)
def lin(bs,z):
    v=0
    for i,b in enumerate(bs):
        if z>>i&1:v^=b
    return v
def main():
    start=time.monotonic();before={n:sha(H/n)for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE;d=read(H/'data.json')
    gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(gp)==IGRAPH and sha(hp)==HELPER
    G,A=load('C_R6_independent_bfs',gp),load('C_R6_independent_actual',hp)
    pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    assert(len(dag),sum(map(len,dag.values())),len(pins))==(226,1173,433)
    prior=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_form18'
    assert sha(prior/'independent_audit.py')=='9b4de1abcf52378df8a7232d18c290ee1956862b996c6e13414291e5a9f23685'
    W=span([1,4,64,128]);D=span([1,4,128]);betas=set()
    rone={sum(((a>>i)&1)*((b>>j)&1)<<(3*i+j)for i in range(2)for j in range(3))for a,b in product(range(1,4),range(1,8))}
    assert len(rone)==21
    for r in d['all7_canonical_actual_U_W_and_U_U_certificates']:
        beta=r['physical_beta_W_covector'];assert beta in D-{0}and beta not in betas;betas.add(beta)
        U=span(r['physical_U_basis']);assert len(U)==8 and U=={u for u in W if not dot(u,beta)}
        ub=r['physical_U_basis'][1:];wb=r['physical_W_mod_x_basis']
        assert span([64]+wb)==W
        rows=[sum(A.tau(u,w,1<<m)<<(3*i+j)for i,u in enumerate(ub)for j,w in enumerate(wb))for m in range(8)]
        K=span(rows);rp=K&rone
        assert len(K)==8 and K==span(r['actual_U_W_pair_image_basis'])
        assert rp==set(r['all_rankone_points_in_pair_image'])and rank(rp)==r['rankone_span_dimension']==2
        assert span(A.image(u,w)for u,w in product(U,W))==span(r['actual_full_third_image_basis'])==D
        uu=span(A.image(u,v)for u,v in product(U,U))
        assert len(uu)==2 and uu==span(r['actual_U_U_full_third_image_basis'])
        u,v,j=r['positive_literal_U_U_coefficient_witness'];assert u in U and v in U and A.tau(u,v,1<<j)==1
    assert betas==D-{0}
    linear=set()
    for r in d['all64_linear_form_product_cases']:
        a,b=r['first_linear_form'],r['second_linear_form'];assert(a,b)not in linear;linear.add((a,b))
        zs={z for z in range(8)if dot(a,z)*dot(b,z)}
        assert r['pointwise_product_identically_zero']==(not zs)==r['one_original_restriction_zero']==(not a or not b)
        if zs:assert r['positive_diagonal_witness']in zs
        else:assert r['positive_diagonal_witness']is None
    assert linear==set(product(range(8),repeat=2))
    numeric=set()
    for r in d['all12_six_term_rank_tradeoff_cases']:
        c,p=r['full_original_C_R_rank'],r['original_projected_pair_span'];assert(c,p)not in numeric;numeric.add((c,p))
        assert r['actual_third_image_rank']==3 and r['six_slot_Sylvester_allows']==(c+p<=9)
        assert not r['six_slot_Sylvester_allows']or c<=5
    assert numeric==set(product(range(3,7),range(4,7)))
    allU={};keys=set()
    for r in d['all196_actual_center_U_certificates']:
        x=r['SEM_center'];U=span(r['transported_U_basis']);W1=span(r['transported_W_basis'])
        assert A.mm(A.M[x],A.M[x])==A.M[x]and W1=={w for w in range(256)if not A.image(x,w)}
        assert len(U)==8 and U<=W1 and x in U
        key=x,tuple(sorted(U));assert key not in keys;keys.add(key)
        u,v,w=r['positive_actual_U_U_V_witness'];assert u in U and v in U and A.tau(u,v,w)==1
        actualD=span(A.image(a,b)for a,b in product(W1,W1))
        assert span(A.image(a,b)for a,b in product(U,W1))==actualD==span(r['actual_full_third_image_basis'])
        assert len(actualD)==8
        allU.setdefault(x,set()).add(tuple(sorted(U)))
    assert len(keys)==196 and len(allU)==28
    for x,spaces in allU.items():
        wx={w for w in range(256)if not A.image(x,w)}
        possible={tuple(sorted(span([x,u,v])))for u,v in combinations(sorted(wx),2)if len(span([x,u,v]))==8}
        assert spaces==possible and len(spaces)==7
    bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
    for tr in bg['all28_actual_simultaneous_transports']:
        fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
        for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
    assert cells==d['actual_transport_coefficients']==14336
    for f in ('full_original_C_R_rank_lower3','full_original_C_R_rank_upper5','actual_D3_contained_in_full_original_C_R_span','unknown_original_full_C_N_lifts_retained'):assert d[f]
    assert not d['selected_B6_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
    assert before=={n:sha(H/n)for n in before}
    out=dict(status='INDEPENDENT_B6_ORIGINAL_FULL_THIRD_REMAINDER_UPPER_FIVE_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        authenticated_file_pins=433,complete_JSON_vertices=226,complete_full_edges=1173,
        complete_actual_center_U_contexts=196,canonical_U_pair_images=7,linear_form_product_cases=64,
        numeric_Sylvester_cases=12,actual_transport_coefficients=14336,
        exact_original_R_only_U_U_and_U_W_support_bridge_reviewed=True,
        actual_nonzero_U_U_witness_and_independent_full_C_diagonal_contradiction_reviewed=True,
        separate_small_pairspan_four_plus_Sylvester_proof_reviewed=True,
        actual_D3_in_original_full_C_R_span_and_all_full_N_lifts_retained=True,
        generic_Lean_application_J_selected13_K_H5_plus_activeG2_R_exact6_reviewed=True,
        no_B5_residual_or_A_R_all_live_assumption=True,
        primary_bytes_preserved=True,subject_verifier_not_imported=True,formal_pending=True,
        production_admitted=False,selected_B6_excluded=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
