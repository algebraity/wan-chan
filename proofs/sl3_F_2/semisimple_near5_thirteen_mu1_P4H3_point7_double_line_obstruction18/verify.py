"""Own-seven active radical ranks (1,1) are impossible in precise P4/H3."""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PINS={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'proofs/sl3_F_2/alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'proofs/sl3_F_2/alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):
    z=0
    for i,b in enumerate(bs):
        if v>>i&1:z^=b
    return z
def span(vs):
    z={0}
    for v in vs:z|={w^v for w in z}
    return z
def rank(vs):
    p={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in p:v^=p[j]
            else:p[j]=v;break
    return len(p)
def basis(vs,initial=()):
    out=list(initial)
    for v in sorted(vs):
        if rank(out+[v])>len(out):out.append(v)
    return out
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j) for i,j in product(range(3),repeat=2))
def sigma(m):
    return ((m&1)|((m>>4&1)<<1)|((m>>8&1)<<2)|(((m>>1^m>>3)&1)<<3)|
        (((m>>2^m>>6)&1)<<4)|(((m>>5^m>>7)&1)<<5))
def det4(rows,cols):
    out=0
    for p in permutations(range(4)):
        z=1
        for i in range(4):z*=rows[i]>>cols[p[i]]&1
        out^=z
    return out
def compute():
    for p,h in PINS.items():assert sha(ROOT/p)==h,p
    ALT=span([10,68,160]);allr1={outer(a,c):(a,c) for a,c in product(range(1,8),repeat=2)}
    assert {m for m in range(512) if sigma(m)==0}==ALT
    quotients={frozenset((0,a,b,a^b)) for a,b in combinations(range(1,64),2)};assert len(quotients)==651
    positive={q:{m for m in allr1 if sigma(m) in q} for q in quotients if rank(m for m in allr1 if sigma(m) in q)==5}
    assert len(positive)==7
    old=read(P/'alternating_three_rankone_superspaces_F2/data.json')
    oldpositive=[r for r in old['space_records'] if r['dimension']==5 and r['rankone_spanned']]
    assert {frozenset(span(r['quotient_basis'])) for r in oldpositive}==set(positive)
    spaces=[];cases=[];counts=Counter()
    for ps in sorted(positive,key=lambda q:tuple(sorted(q))):
        pts=positive[ps];pairs=sorted(allr1[m] for m in pts)
        offsets={a^c for a,c in pairs};assert len(offsets)==1
        m=next(iter(offsets));assert m and {a for a,c in pairs}==set(range(1,8))-{m}
        assert pairs==[(a,a^m) for a in sorted(set(range(1,8))-{m})]
        assert len(pts)==6 and rank(pts)==5
        assert all(rank(t)==5 for t in combinations(pts,5))
        assert not lin(sorted(pts),63)
        spaces.append(dict(nonzero_offset_m=m,quotient_plane_points=sorted(ps),
            all6_rankone_points=[dict(first=a,third=c,matrix=outer(a,c)) for a,c in pairs],
            all5_subsets_are_bases=True,unique_six_column_relation_word=63))
        available=sorted(set(range(1,8))-{m})
        for essential in permutations(available,5):
            alpha,a,*R=essential;t=next(iter(set(available)-set(essential)))
            kap=alpha^m;gamma=a^m
            u=next(v for v in range(1,8) if not dot(alpha,v) and not dot(a,v))
            v=next(z for z in range(1,8) if not dot(kap,z) and not dot(gamma,z))
            RA=[dot(r,u) for r in R];RC=[dot(r^m,u) for r in R]
            reverse=[dot(r^m,v) for r in R]
            if sum(RA)<=2:
                kind='FIRST_POINT';assert 1+sum(RA)<=3
            elif any(RC):
                kind='FIRST_TIGHT';assert RA==[1,1,1] and any(RC)
            else:
                kind='THIRD_POINT';assert RA==[1,1,1] and RC==[0,0,0]
                assert dot(m,u)==1 and t==alpha^a
                assert sum(reverse)<=2 and 1+sum(reverse)<=3
                assert (kap^gamma) in {r^m for r in R}
            counts[kind]+=1
            cases.append(dict(offset_m=m,H_first_alpha=alpha,H_third_kappa=kap,
                K_first_line=a,K_third_line=gamma,all3_original_R_first_covectors=R,
                missing_first=t,missing_third=t^m,first_kernel_quotient_input=u,
                first_original_R_A_values=RA,first_original_R_C_values=RC,
                third_kernel_quotient_input=v,third_original_R_C_values=reverse,
                contradiction=kind))
    assert len(spaces)==7 and {r['nonzero_offset_m'] for r in spaces}==set(range(1,8))
    assert len(cases)==5040 and counts==Counter(FIRST_POINT=3024,FIRST_TIGHT=1008,THIRD_POINT=1008)
    hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    sp=importlib.util.spec_from_file_location('own7_double_line_array_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    physical=[];actualcells=0
    for x in range(1,256):
        if rank(A.rows(x))!=4 or A.mul(A.mat(x),A.mat(x))!=A.mat(x):continue
        WB=basis(A.radical(x),[x]);assert len(WB)==4;Q=WB[1:]
        matrices=[]
        for j in range(8):
            mm=sum(A.tr(Q[i],1<<j,Q[k])<<(3*i+k) for i,k in product(range(3),repeat=2))
            assert mm in ALT;matrices.append(mm);actualcells+=9
        assert span(matrices)==ALT
        D=span(sum(A.tr(Q[i],1<<j,Q[k])<<j for j in range(8)) for i,k in product(range(3),repeat=2))
        N=span(A.rows(x));assert len(D)==8 and len(N)==16 and D&N=={0}
        physical.append(dict(SEM_input=x,W_basis=WB,common_quotient_basis=Q,
            all8_full_middle_slice_matrices=matrices,full_D_basis=basis(D),N_basis=basis(N)))
    assert len(physical)==28 and actualcells==2016
    minors=[]
    for x in range(1,256):
        rows=A.rows(x);rr=[];ris=[]
        for i,r in enumerate(rows):
            if rank(rr+[r])>len(rr):rr.append(r);ris.append(i)
            if len(rr)==4:break
        assert len(rr)==4
        cs=[];cis=[]
        for j in range(8):
            c=sum((rows[i]>>j&1)<<k for k,i in enumerate(ris))
            if rank(cs+[c])>len(cs):cs.append(c);cis.append(j)
            if len(cs)==4:break
        assert det4([rows[i] for i in ris],cis)==1 and all(not dot(r,x) for r in rows)
        minors.append(dict(nonzero_input=x,positive4minor_rows=ris,positive4minor_columns=cis,determinant=1))
    return dict(scope='Precise mu1 point7 P4/H3 with own B(x)=7 cannot have active opposite W restriction ranks(1,1). Rank pairs(1,2)/(2,1) remain separate.',
        field='F2',source_sha256=sha(HERE/'verify.py'),immutable_dependencies=PINS,
        complete_quotient_two_plane_count=651,all7_rankone_generated_P5_spaces=spaces,
        all5040_ordered_essential_product_cases=cases,case_census=dict(counts),
        all28_actual_SEM_double_W_records=physical,actual_full_middle_cells=actualcells,
        all255_actual_nonzero_point_positive4minors=minors,
        full_supplied_pair_span_rank=5,full_middle_coefficient_span_rank=4,
        supplied_columns_H2_K1_R3=6,unique_supplied_relation_first_H_coefficient=1,
        retained_H_patterns=['lambda=0,mu=kappa','lambda=mu=kappa'],
        all_original_full_N_lifts_and_zero_weighted_K_coefficients_retained=True,
        no_new_FLAG_SEM_live_optimality_or_minimum6_after_precise_form_and_rank_hypothesis=True,
        active_rank_pair_1_1_excluded=True,own7_complete_negative_claim=False,
        solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
    st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
    if args.freeze:
        assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:assert d==read(HERE/'data.json')
    out=dict(status='P4H3_OWN7_DOUBLE_LINE_IMPOSSIBLE_PASS',source_sha256=sha(HERE/'verify.py'),
        data_sha256=sha(HERE/'data.json'),rankone_P5_spaces=7,ordered_essential_cases=5040,
        case_census=d['case_census'],actual_middle_cells=2016,actual_point_positive4minors=255,
        active_ranks_1_1_excluded=True,own7_complete_negative_claim=False,
        formal_pending=True,seconds=time.monotonic()-st)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
