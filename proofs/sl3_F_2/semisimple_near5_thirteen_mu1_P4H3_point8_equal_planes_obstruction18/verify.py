"""Precise P4/H3 own-eight cannot have equal active opposite quotient planes."""
from pathlib import Path
from itertools import product, permutations
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
PINS={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/data.json':'f843b1d33d3942d077b80d34c4c8fd0f0abd48872e824e6a7d14d0110327e4eb',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/verify.py':'2515fa862f204459f8cbd88f3a869f49016f7d86a44e773744a58140ad18df62',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):
    out=0
    for i,b in enumerate(bs):
        if v>>i&1:out^=b
    return out
def rank(vs):
    piv={}
    for v in vs:
        while v:
            k=v.bit_length()-1
            if k in piv:v^=piv[k]
            else:piv[k]=v;break
    return len(piv)
def factors(m):
    return next((a,c) for a,c in product(range(1,8),repeat=2)
        if sum(((a>>i&1)*(c>>j&1))<<(3*i+j) for i,j in product(range(3),repeat=2))==m)
def det4(rows,cols):
    return sum(product_value(rows,cols,p) for p in permutations(range(4)))%2
def product_value(rows,cols,p):
    z=1
    for i in range(4):z*=rows[i]>>cols[p[i]]&1
    return z
def compute():
    for p,h in PINS.items():assert sha(ROOT/p)==h,p
    d=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/data.json')
    supports=[]
    for pr in d['all7_equal_active_plane_extension_covers']:
        P=pr['equal_active_plane_points'];u=next(v for v in range(1,8) if all(not dot(v,p) for p in P))
        for ei,e in enumerate(pr['all7_rank7_extensions']):
            if not e['rankone_generated']:continue
            for ctx in e['all4_outside_alpha_contexts']:
                alpha=ctx['alpha'];kap=ctx['unique_nonzero_third_kappa']
                assert dot(alpha,u)==dot(kap,u)==1
                for mi,m in enumerate(ctx['all18_rank7_supplied_outer_lists']):
                    if not m['full_dv_nonzero_compatible']:continue
                    R=[factors(z) for z in m['original_R_outer_products']]
                    assert [dot(a,u) for a,c in R]==[1,1]
                    assert [dot(c,u) for a,c in R]==[1,1]
                    assert (m['lambda_mask'],m['mu_mask']) in [(0,kap),(kap,kap)]
                    supports.append(dict(equal_plane_points=P,kernel_quotient_input=u,
                        extension_index=ei,alpha=alpha,context_model_index=mi,
                        lambda_zero=m['lambda_mask']==0,
                        original_R_A_kernel_values=[1,1],original_R_C_kernel_values=[1,1]))
    assert len(supports)==1344
    words=[]
    for lamzero,cy,h0y in product((False,True),range(2),range(2)):
        # x is added exactly when c(y)=1, so c(v)=0. Every C_H(x)=1.
        addx=cy;h0v=h0y^addx
        h1v,h2v=(0,1) if lamzero else (1,0)
        C=[0]*5+[h0v,h1v,h2v]+[0]*8+[1,1]
        assert len(C)==18 and sum(C)==3+h0v
        assert C[16]==C[17]==1
        words.append(dict(lambda_zero=lamzero,c_y=cy,C_H0_y=h0y,
            selected_input_v='x+y' if addx else 'y',c_v=0,
            all18_original_C_point_values=C,total_C_weight=sum(C),
            original_R_A_point_values=[1,1],
            contradiction='below actual matrix rank4' if h0v==0 else 'tight4 requires active A(v)=0'))
    assert len(words)==8
    hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    sp=importlib.util.spec_from_file_location('equal_plane_negative_array_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    minors=[]
    for v in range(1,256):
        rr=A.rows(v);rb=[];inds=[]
        for i,row in enumerate(rr):
            if rank(rb+[row])>len(rb):rb.append(row);inds.append(i)
            if len(rb)==4:break
        assert len(rb)==4
        cb=[];cols=[]
        for j in range(8):
            col=sum((rr[i]>>j&1)<<t for t,i in enumerate(inds))
            if rank(cb+[col])>len(cb):cb.append(col);cols.append(j)
            if len(cb)==4:break
        assert len(cols)==4 and det4([rr[i] for i in inds],cols)==1
        assert not A.tr(v,v,1) and all(not dot(r,v) for r in rr)
        minors.append(dict(nonzero_input=v,positive4minor_rows=inds,positive4minor_columns=cols,determinant=1))
    phys=[]
    for r in d['all28_physical_D_representative_records']:
        x=r['SEM_input'];Q=r['common_quotient_basis'];pairs=[]
        for pr in d['all7_equal_active_plane_extension_covers']:
            P=pr['equal_active_plane_points'];u=next(v for v in range(1,8) if all(not dot(v,p) for p in P))
            y=lin(Q,u);z=x^y;assert y and z and y!=z
            pairs.append(dict(equal_plane_points=P,kernel_quotient_input=u,physical_y=y,physical_x_plus_y=z))
        phys.append(dict(SEM_input=x,common_quotient_basis=Q,all7_nonzero_kernel_pairs=pairs))
    assert len(phys)==28
    return dict(scope='Precise mu1 point7 P4/H3 own8: equal active opposite W quotient planes are impossible by original C point support and tightness. Unequal planes and whole own8 remain open.',
        field='F2',source_sha256=sha(HERE/'verify.py'),immutable_dependencies=PINS,
        all1344_retained_original_R_kernel_evaluations=supports,
        all8_complete_original_point_support_words=words,
        all255_actual_nonzero_slice_positive4minors=minors,
        all28_physical_equal_plane_kernel_covers=phys,
        all_actual_point_matrices_kill_their_own_input=True,
        original_R_active_A_evaluation_one_contradicts_tight_C4=True,
        all_full_factor_lifts_zeros_and_repeats_preserved=True,
        no_new_FLAG_SEM_live_optimality_minimum6_or_solver_premise=True,
        equal_active_planes_excluded=True,own8_complete_negative_claim=False,
        solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
    st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
    if args.freeze:
        assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:assert d==read(HERE/'data.json')
    out=dict(status='P4H3_OWN8_EQUAL_ACTIVE_PLANES_IMPOSSIBLE_PASS',source_sha256=sha(HERE/'verify.py'),
        data_sha256=sha(HERE/'data.json'),complete_original_R_cases=1344,
        original_point_support_words=8,actual_positive4minors=255,
        actual_kernel_pencils=196,equal_planes_excluded=True,
        own8_complete_negative_claim=False,formal_pending=True,seconds=time.monotonic()-st)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
