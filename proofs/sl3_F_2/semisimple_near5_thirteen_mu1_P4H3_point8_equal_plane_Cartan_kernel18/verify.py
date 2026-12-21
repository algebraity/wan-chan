"""Equal own-eight active planes force a Cartan kernel and two selected tight fours."""
from pathlib import Path
from itertools import product
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
PINS={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/data.json':'f843b1d33d3942d077b80d34c4c8fd0f0abd48872e824e6a7d14d0110327e4eb',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/verify.py':'2515fa862f204459f8cbd88f3a869f49016f7d86a44e773744a58140ad18df62',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def lin(bs,v):
    out=0
    for i,b in enumerate(bs):
        if v>>i&1:out^=b
    return out
def rank(vs):
    s={0}
    for v in vs:s|={z^v for z in s}
    return len(s).bit_length()-1
def dot(a,b):return (a&b).bit_count()%2
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j) for i,j in product(range(3),repeat=2))
def factors(m):
    return next((a,c) for a,c in product(range(1,8),repeat=2) if outer(a,c)==m)
def compute():
    for p,h in PINS.items():assert sha(ROOT/p)==h,p
    d=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/data.json')
    abstract=[];cells=0
    for pr in d['all7_equal_active_plane_extension_covers']:
        P=set(pr['equal_active_plane_points']);K=pr['supplied_four_K_basis_products']
        for ei,ext in enumerate(pr['all7_rank7_extensions']):
            if not ext['rankone_generated']:continue
            for ctx in ext['all4_outside_alpha_contexts']:
                alpha=ctx['alpha'];kappa=ctx['unique_nonzero_third_kappa']
                for mi,m in enumerate(ctx['all18_rank7_supplied_outer_lists']):
                    if not m['full_dv_nonzero_compatible']:continue
                    lam=m['lambda_mask'];mu=m['mu_mask'];R=m['original_R_outer_products']
                    cols=[outer(alpha,lam),outer(alpha,mu)]+K+R
                    assert rank(cols)==7 and rank(cols[1:])==7
                    inv={lin(cols[1:],v):v for v in range(128)};assert len(inv)==128
                    coefs=[inv[t] for t in [160,68,10]]
                    labels=[0]+[sum((coefs[j]>>i&1)<<j for j in range(3)) for i in range(7)]
                    beta,r0,r1=labels[1],labels[6],labels[7]
                    assert beta in P and r0 in P and r1 in P
                    assert beta^r0^r1==0 and len({beta,r0,r1})==3
                    ar0,cr0=factors(R[0]);ar1,cr1=factors(R[1])
                    assert rank([alpha,ar0,ar1])==rank([kappa,cr0,cr1])==3
                    for j in range(3):
                        got=0
                        for col,b in zip(cols,labels):
                            if b>>j&1:got^=col
                        assert got==[160,68,10][j];cells+=9
                    abstract.append(dict(equal_plane_points=sorted(P),extension_index=ei,
                        alpha=alpha,lambda_mask=lam,mu_mask=mu,context_model_index=mi,
                        original_R_outer_products=R,all8_full_D_coefficient_labels=labels,
                        beta=beta,original_R_D_labels=[r0,r1],full_D_sum_zero=True))
    assert len(abstract)==1344 and cells==36288
    hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    sp=importlib.util.spec_from_file_location('equal_plane_Cartan_array_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    phys=[];cartan=0;excluded=0
    planes=[r['equal_active_plane_points'] for r in d['all7_equal_active_plane_extension_covers']]
    for r in d['all28_physical_D_representative_records']:
        x=r['SEM_input'];Q=r['common_quotient_basis'];pp=[]
        for P in planes:
            u=next(v for v in range(1,8) if all(not dot(v,p) for p in P))
            y=lin(Q,u);z=x^y
            ry=rank(A.rows(y));rz=rank(A.rows(z));possible=ry+rz<=8
            assert all(a^b==c for a,b,c in zip(A.rows(y),A.rows(z),A.rows(x)))
            if possible:
                assert ry==rz==4
                assert A.mul(A.mat(y),A.mat(y))==A.mat(y) and A.mul(A.mat(z),A.mat(z))==A.mat(z)
                cartan+=1
            else:
                assert ry+rz in (10,12);excluded+=1
            pp.append(dict(equal_active_plane_points=P,kernel_quotient_input=u,
                actual_kernel_y=y,actual_partner_z=z,actual_point_ranks=[ry,rz],
                hypothetical_selected_weight_sum=8,retained_by_point_floor=possible,
                retained_selected_point_weights=[4,4] if possible else None))
        assert sum(t['retained_by_point_floor'] for t in pp)==3
        phys.append(dict(SEM_input=x,common_quotient_basis=Q,all7_kernel_pencil_tests=pp))
    assert len(phys)==28 and cartan==84 and excluded==112
    return dict(scope='Precise P4/H3 own8 equal active planes: beta_D plus two full original B_R is zero; all three restrict in the active plane. Its kernel pencil is SEM/SEM and selected weights at its two points are exactly4/4. Necessary condition only.',
        field='F2',source_sha256=sha(HERE/'verify.py'),immutable_dependencies=PINS,
        all1344_exact_D_part_coefficient_checks=abstract,actual_volume_coefficients=cells,
        all28_actual_equal_plane_kernel_covers=phys,retained_Cartan_pencils=cartan,
        excluded_regular_or_mixed_pencils=excluded,
        full_beta_D_plus_original_B_R_sum_zero=True,
        selected_supports_at_kernel_pair_partition_original_K8=True,
        all_full_B_K_and_opposite_lifts_retained=True,
        no_new_FLAG_SEM_live_optimality_or_minimum6_premise=True,
        solver_calls=0,own8_negative_claim=False,global_rank_claim=None,formal_pending=True)
def main():
    st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
    if args.freeze:
        assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:assert d==read(HERE/'data.json')
    out=dict(status='P4H3_OWN8_EQUAL_PLANE_CARTAN_KERNEL_PASS',source_sha256=sha(HERE/'verify.py'),
        data_sha256=sha(HERE/'data.json'),full_D_coefficient_models=1344,
        actual_volume_cells=36288,actual_kernel_pencils=196,retained_Cartan_pencils=84,
        excluded_pencils=112,forced_selected_kernel_weights=[4,4],own8_negative_claim=False,
        formal_pending=True,seconds=time.monotonic()-st)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
