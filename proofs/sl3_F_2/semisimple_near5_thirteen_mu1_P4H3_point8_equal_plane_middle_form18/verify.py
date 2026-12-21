"""Equal-active-plane own-eight full middle form; a necessary condition only."""
from pathlib import Path
from itertools import combinations, product
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
PINS={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/data.json':'dc2b84394b2d4e56773507590fb52806ec11713edb9b4fcfcbdef61a9ff29cf6',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/verify.py':'b422074bcf68f5ca16f23d2c51243b9433c66719daf017119fc1e08b67771285',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/data.json':'64ff9d79a045694aad889e9066aa6391678a3b74d2a84a4d37ba5c56c019d748',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/verify.py':'ccc65c34e789f94d55ad4e71267ed3e3a13df85dc7c86d2ea494634f48ae8fc5',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef',
}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    out={0}
    for v in vs:out|={w^v for w in out}
    return out
def rank(vs):
    piv={}
    for v in vs:
        while v:
            k=v.bit_length()-1
            if k in piv:v^=piv[k]
            else:piv[k]=v;break
    return len(piv)
def basis(vs):
    out=[]
    for v in sorted(vs):
        if rank(out+[v])>len(out):out.append(v)
    return out
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j) for i,j in product(range(3),repeat=2))
def lin(bs,v):
    z=0
    for i,b in enumerate(bs):
        if v>>i&1:z^=b
    return z
def abstract_cover():
    planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,8),2)})
    allr1={outer(a,c):(a,c) for a,c in product(range(1,8),repeat=2)}
    assert len(planes)==7 and len(allr1)==49
    ALT=[10,68,160];records=[];good=0;bad=0;contexts=0;frames=0;kernel_checks=0
    for points in planes:
        pb=basis(points);K=[outer(a,c) for a,c in product(pb,repeat=2)];PP=span(K)
        E0=span(ALT+K);assert len(PP)==16 and len(E0)==64
        r0={m for m in allr1 if m in E0}
        assert len(r0)==9 and span(r0)==PP
        cosets={frozenset({v^w for w in E0}) for v in range(512) if v not in E0}
        assert len(cosets)==7
        extensions=[]
        for coset in sorted(cosets,key=lambda s:min(s)):
            E=E0|set(coset);assert len(E)==128
            rr=[dict(matrix=m,first=a,third=c) for m,(a,c) in sorted(allr1.items()) if m in E]
            rrank=rank(r['matrix'] for r in rr)
            ext=dict(extra_matrix=min(coset),space_basis=basis(E),rankone_points=rr,rankone_span_rank=rrank)
            if rrank!=7:
                assert rrank==6 and len(rr)==17;bad+=1
                ext['rankone_generated']=False;extensions.append(ext);continue
            good+=1;assert len(rr)==13
            ext['rankone_generated']=True;fibres=[]
            for a in range(1,8):
                cs=[r['third'] for r in rr if r['first']==a]
                if a in points:assert set(cs)==set(points)
                else:assert len(cs)==1 and cs[0] not in points
                fibres.append(dict(first=a,all_permitted_nonzero_third=cs))
            ext['complete_first_factor_fibres']=fibres
            hrecords=[]
            for alpha in range(1,8):
                if alpha in points:
                    # Such H products remain in PP; R2 adds at most two.
                    assert all(outer(alpha,c) in PP for c in range(8) if outer(alpha,c) in E)
                    continue
                contexts+=1
                kappa=next(r['third'] for r in rr if r['first']==alpha)
                R1=sorted(r['matrix'] for r in rr)
                models=[]
                for r0,r1 in product(R1,repeat=2):
                    cs=[outer(alpha,kappa),0]+K+[r0,r1]
                    if rank(cs)!=7:continue
                    # All three nonzero/zero H patterns share the same span.
                    for lam,mu in [(0,kappa),(kappa,0),(kappa,kappa)]:
                        cols=[outer(alpha,lam),outer(alpha,mu)]+K+[r0,r1]
                        assert rank(cols)==7
                        ker=[v for v in range(256) if lin(cols,v)==0]
                        expected=1 if lam==0 else 2 if mu==0 else 3
                        assert ker==[0,expected];kernel_checks+=256
                        # The first coefficient is dv. A physical input
                        # annihilating D and evaluating dv=1 must exist.
                        allowed=[v for v in ker if v&1]
                        assert allowed==([] if mu==0 else [expected])
                        models.append(dict(lambda_mask=lam,mu_mask=mu,
                            original_R_outer_products=[r0,r1],outer_kernel_word=expected,
                            full_dv_nonzero_compatible=(mu!=0)))
                        frames+=1
                assert len(models)==18
                assert sum(z['full_dv_nonzero_compatible'] for z in models)==12
                hrecords.append(dict(alpha=alpha,unique_nonzero_third_kappa=kappa,
                    all18_rank7_supplied_outer_lists=models))
            assert len(hrecords)==4
            ext['all4_outside_alpha_contexts']=hrecords;extensions.append(ext)
        records.append(dict(equal_active_plane_points=list(points),plane_basis=pb,
            supplied_four_K_basis_products=K,Alt3_plus_P_squared_basis=basis(E0),
            all9_rankone_points_in_rank6_space=sorted(r0 for r0 in allr1 if r0 in E0),
            rank6_space_rankone_span_rank=4,all7_rank7_extensions=extensions))
    assert (good,bad,contexts,frames)==(28,21,112,2016)
    return records,dict(planes=7,all_rank7_extensions=49,positive_extensions=good,
        rejected_extensions=bad,outside_alpha_contexts=contexts,
        exact_supplied_outer_lists=frames,kernel_word_pairings=kernel_checks,
        excluded_wrong_single_zero_H_pattern=672,retained_outer_lists=1344)
def compute():
    for path,pin in PINS.items():assert sha(ROOT/path)==pin,path
    records,stats=abstract_cover()
    hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    sp=importlib.util.spec_from_file_location('equal_plane_array_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    parent=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/data.json')
    physical=[]
    for r in parent['all28_actual_SEM_quotient_cubes']:
        x=r['SEM_input'];W=span(r['W_basis']);U=r['quotient_basis']
        D=span(sum(A.tr(a,1<<j,c)<<j for j in range(8)) for a,c in product(U,repeat=2))
        N={v for v in range(256) if all(not A.dot(v,w) for w in W)}
        assert len(D)==8 and len(N)==16 and D&N=={0}
        reps=[]
        for beta in range(1,8):
            bd=[v for v in D if sum(A.dot(v,u)<<i for i,u in enumerate(U))==beta]
            assert len(bd)==1
            reps.append(dict(beta_on_common_quotient=beta,unique_full_beta_D=bd[0]))
        physical.append(dict(SEM_input=x,W_basis=r['W_basis'],common_quotient_basis=U,
            actual_full_middle_D_basis=basis(D),all7_beta_full_representatives=reps))
    assert len(physical)==28
    return dict(scope='Precise P4/H3 own8 with equal active opposite quotient planes: alpha lies outside that plane; only two H patterns; all original B_R and weighted Q_uv lie in actual full D3. Necessary condition only.',
        field='F2',source_sha256=sha(HERE/'verify.py'),immutable_dependencies=PINS,
        abstract_cover_counts=stats,all7_equal_active_plane_extension_covers=records,
        all28_physical_D_representative_records=physical,
        forced_supplied_outer_pair_rank=7,forced_compressed_full_middle_rank=4,
        full_middle_span_exact_D_plus_dv=True,
        allowed_H_patterns=[dict(lambda_zero=True,lambda_equals_mu=False,
            c_W_equals='h1_W',full_b='beta_D',all_full_B_R_and_Q_uv_in='D'),
            dict(lambda_zero=False,lambda_equals_mu=True,
            c_W_equals='h2_W',full_b='beta_D+dv',all_full_B_R_and_Q_uv_in='D')],
        individual_original_B_K_not_bounded_by_D=True,
        all_full_factor_lifts_and_zero_weighted_coefficients_retained=True,
        no_global_optimality_or_minimum6_premise=True,
        no_own4_or_small_full_G_rank_premise=True,
        solver_calls=0,own8_negative_claim=False,global_rank_claim=None,formal_pending=True)
def main():
    st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
    if args.freeze:
        assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:assert d==read(HERE/'data.json')
    out=dict(status='P4H3_OWN8_EQUAL_PLANE_FULL_MIDDLE_FORM_PASS',source_sha256=sha(HERE/'verify.py'),
        data_sha256=sha(HERE/'data.json'),**d['abstract_cover_counts'],actual_centers=28,
        full_middle_rank=4,original_B_R_and_weighted_Q_uv_in_D=True,
        individual_B_K_in_D_claimed=False,own8_negative_claim=False,
        formal_pending=True,seconds=time.monotonic()-st)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
