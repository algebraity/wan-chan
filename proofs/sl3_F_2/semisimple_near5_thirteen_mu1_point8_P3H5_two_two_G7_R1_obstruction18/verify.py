"""Positive quotient and full-third certificates for original K7/R1."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
    PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
    PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
    PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
}
HP='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695'
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
    s=importlib.util.spec_from_file_location(tag,p)
    m=importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m
def dot(a,b):return (a&b).bit_count()&1
def xor(vs):
    z=0
    for v in vs:z^=v
    return z
def lin(bs,z):return xor(v for i,v in enumerate(bs)if z>>i&1)
def span(vs):
    S={0}
    for v in vs:S|={v^w for w in tuple(S)}
    return S
def rank(vs):
    piv={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in piv:v^=piv[j]
            else:piv[j]=v;break
    return len(piv)
def minor(columns,r,width=8):
    selected=[]
    for i,v in enumerate(columns):
        if rank([columns[j]for j in selected]+[v])>len(selected):selected.append(i)
        if len(selected)==r:break
    assert len(selected)==r
    coords=next(js for js in combinations(range(width),r)
                if rank(sum((columns[i]>>j&1)<<k for k,j in enumerate(js))for i in selected)==r)
    square=[[columns[i]>>j&1 for j in coords]for i in selected]
    assert rank(sum(v<<j for j,v in enumerate(row))for row in square)==r
    return dict(column_indices=selected,coordinate_indices=list(coords),positive_literal_square=square)

def compute():
    assert all(v is not None for v in PACKAGES.values()),'Dependency pins must be frozen first'
    pins={str((P/n/f).relative_to(ROOT)):digest for n,hs in PACKAGES.items()
          for f,digest in zip(('data.json','verify.py'),hs)}
    hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py'
    gp=H/'dependency_graph.py'
    pins[str(hp.relative_to(ROOT))]=HP
    pins[str(gp.relative_to(ROOT))]=GP
    for p,digest in pins.items():assert sha(ROOT/p)==digest,p
    graph=load('K7R1_dependency_graph',gp).compute(pins)
    assert not graph['errors'],graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    table=load('K7R1_actual',hp).actual()
    WB=[1,4,64,128]
    VQ=[1,4,128]
    W,D,N=span(WB),span(VQ),span([2,8,16,32])
    planes=sorted({tuple(sorted(span(ps)))for ps in combinations(sorted(D-{0}),2)})
    assert len(planes)==7
    calibrations=[]
    for beta in sorted(D-{0}):
        ub=[];seen={0,64}
        for u in sorted(v for v in W if not dot(beta,v)):
            if u not in seen:ub.append(u);seen=span([64]+ub)
        assert len(ub)==2
        for gamma in planes:
            z=next(t for t in sorted(W-{0,64})if all(not dot(g,t)for g in gamma))
            columns=[table[u][z]for u in ub]
            r=rank(columns)
            rec=dict(beta=beta,Gamma=list(gamma),physical_U_mod_x_basis=ub,
                     physical_third_quotient_input=z,actual_full_middle_columns=columns,
                     actual_full_middle_rank=r)
            if beta in gamma:
                assert r==1 and span(columns)=={0,beta}
                rec['reason']='unique_original_R_full_middle_factor_beta'
            else:
                assert r==2
                rec['reason']='positive_actual_quotient_rank2_above_single_R_term'
                rec['positive_two_by_two_minor']=minor(columns,2)
            calibrations.append(rec)
    assert len(calibrations)==49
    fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
    rows=[];count=Counter()
    for gi,g in enumerate(fc):
        if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
        S=span(g['full_original_AH_S_basis'])
        beta=next(b for b in D-{0}if any((b^n)in S for n in N))
        ab=g['physical_AnnS_mod_x_basis']
        assert len(ab)==4 and rank(ab+[64])==5
        assert all(not dot(a,s)for a in ab+[64]for s in S)
        T=span(g['physical_T_basis'])
        assert len(T)==8 and 64 not in T
        mx=[table[a][64]for a in ab]
        assert rank(mx)==2
        for gamma in planes:
            if beta not in gamma:continue
            t0=next(t for t in sorted(T-{0})if all(not dot(v,t)for v in gamma))
            columns=[table[a][t0]for a in ab]
            J=span(columns);jr=rank(columns)
            assert beta in J
            rec=dict(physical_geometry_index=gi,beta=beta,Gamma=list(gamma),
                     physical_first_AnnS_mod_x_basis=ab,physical_T_basis=g['physical_T_basis'],
                     physical_R_only_T0_input=t0,actual_R_only_full_middle_columns=columns,
                     actual_R_only_middle_rank=jr,actual_middle_x_full_third_columns=mx)
            if not J<={0,beta}:
                i=next(i for i,v in enumerate(columns)if v not in {0,beta})
                b=next(b for b in range(1,256)if not dot(beta,b)and dot(columns[i],b))
                assert dot(table[ab[i]][b],t0)==1
                rec.update(reason='positive_actual_coefficient_where_required_original_R_middle_beta_vanishes',
                           positive_physical_first_input=ab[i],positive_physical_full_middle_input=b,
                           positive_actual_coefficient_one=1,necessary_original_middle_value_zero=True)
                count['positive_R_only_full_middle_beta_failures']+=1
            else:
                assert J=={0,beta}
                third=[table[a][w]for a,w in product(ab,WB)]
                assert rank(third)==7
                rec.update(reason='positive_actual_full_third_rank7_above_K_upper5_plus_R_upper1',
                           actual_full_third_columns16=third,positive_seven_by_seven_minor=minor(third,7),
                           necessary_original_K_full_third_span_upper5=5,
                           single_original_R_flattening_rank_upper1=1,
                           positive_actual_K_full_third_rank_lower6=6)
                count['positive_actual_full_third_rank7_failures']+=1
            count['actual_R_only_middle_rank_'+str(jr)]+=1
            rows.append(rec)
    assert len(rows)==3456
    assert count=={'positive_R_only_full_middle_beta_failures':3366,
                  'positive_actual_full_third_rank7_failures':90,
                  'actual_R_only_middle_rank_1':90,
                  'actual_R_only_middle_rank_2':1182,
                  'actual_R_only_middle_rank_3':2184},count
    bg=read(P/(PRE+'G_rank7_form18')/'data.json')
    cells=0
    for tr in bg['all28_actual_simultaneous_transports']:
        fw=tr['full_input_forward_images8']
        assert lin(fw,64)==tr['SEM_center']
        for i,j,k in product(range(8),repeat=3):
            assert dot(table[fw[i]][fw[j]],fw[k])==dot(table[1<<i][1<<j],1<<k)
            cells+=1
    assert cells==14336
    out=dict(scope='Generic originalK7/R1 with first-U span2 and third-W span2 insidepreciseP3H5active22. No complete selectedB9supporttheorem.',
             source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
             all49_full_middle_third_quotient_calibrations=calibrations,
             all3456_complete_original_physical_cases=rows,complete_obstruction_census=dict(count),
             actual_transport_coefficients=cells,all_original_R_first_S_and_full_third_N_lifts_retained=True,
             no_original_R_factor_enumeration_or_K_basis_filter=True,
             original_K_first_AnnS_rank4_and_full_C_upper5_from_same_Mx=True,
             generic_original_K7_R1_excluded=True,whole_selected_B9_excluded=False,
             whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,
             solver_calls=0,formal_pending=True,production_admitted=False,
             global_rank_claim=None,global_certified_interval=[18,19])
    assert json.loads(json.dumps(out))==out,'Complete payload must be JSON normalized'
    return out

def main():
    tick=time.monotonic()
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
    d=compute()
    if args.freeze:
        assert not(H/'data.json').exists()
        (H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:assert d==read(H/'data.json')
    out=dict(status='GENERIC_ORIGINAL_K7_R1_FULL_MIDDLE_AND_THIRD_OBSTRUCTION_PASS',
             source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
             actual_quotient_calibrations=49,complete_physical_cases=3456,
             positive_middle_beta_failures=3366,positive_actual_seven_by_seven_minors=90,
             seconds=time.monotonic()-tick,generic_original_K7_R1_excluded=True,
             whole_selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
    if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__=='__main__':main()
