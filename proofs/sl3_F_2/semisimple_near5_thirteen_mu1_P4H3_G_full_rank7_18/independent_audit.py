"""Independent all-kernel-plane replay; subject verifier is not imported."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DPIN='606921842a76d6b087149499bda0ca015623a9efae65aed2830bc2f8252444b5'
VPIN='2523eea36d8fb8bc22e145f563e2263db2b839fb1916ecef66d8ebf67b8939e9'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DPIN and sha(H/'verify.py')==VPIN
 f=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 assert sha(f)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 sp=importlib.util.spec_from_file_location('rank7_independent_actual',f);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 rows={v:A.rows(v)for v in range(1,256)}
 rad={v:{w for w in range(256)if all(not A.dot(q,w)for q in rows[v])}for v in rows}
 sem={v for v in rows if A.rank(rows[v])==4 and A.mul(A.lin(A.BS,v),A.lin(A.BS,v))==A.lin(A.BS,v)}
 assert len(sem)==28 and sem=={r['SEM_input']for r in d['all28_actual_common_kernel_plane_covers']}
 total=Counter();witnesses=0;positive=0
 for ctx in d['all28_actual_common_kernel_plane_covers']:
  x=ctx['SEM_input'];W=rad[x]
  DD=A.span(A.image(w,z)for w,z in product(A.basis(W),repeat=2))
  assert len(DD)==8 and A.span(ctx['D_basis'])==DD and A.span(ctx['W_basis'])==W
  O={v for v in range(256)if all(not A.dot(q,v)for q in DD)}
  assert len(O)==32 and O&W=={0,x}
  allplanes={tuple(sorted((u,v,u^v)))for u,v in combinations(sorted(O-{0}),2)}
  expected={ps for ps in allplanes if x not in ps}
  records={tuple(r['kernel_plane_points']):r for r in ctx['all140_possible_common_kernel_planes']}
  assert len(allplanes)==155 and len(expected)==140 and set(records)==expected
  hist=Counter()
  for ps,r in records.items():
   assert all(v not in W for v in ps)
   ranks=[A.rank(rows[v])for v in ps]
   assert ranks==r['actual_point_ranks']
   floor=pm[ps]['rank'];assert floor==r['ordinary_pencil_lower'] and pm[ps]['witness']==r['pencil_witness']
   if floor==10:
    assert r['obstruction']=='MORE_THAN_EIGHT_REMAINING_TERMS';hist['pencil10']+=1;continue
   assert floor==8
   common=set.intersection(*(rad[v]for v in ps))
   assert sorted(common)==r['common_radical_points']
   if ranks==[4,4,4]:
    assert r['obstruction']=='MINIMAL_EIGHT_COMMON_RADICAL_OUTSIDE_W'
    p=r['common_radical_witness_outside_W'];i=r['actual_Mx_nonzero_coefficient_index']
    assert len(common)==4 and common&W=={0}and p in common and p not in W
    assert A.dot(A.image(x,1<<i),p)==1
    for y in ps:
     assert all(A.dot(A.image(y,p),1<<j)==0 for j in range(8))
    witnesses+=1;hist['common_radical']+=1
   else:
    assert sorted(ranks)==[4,4,6]and r['obstruction']=='REGULAR_EIGHT_AND_TWO_TIGHT_FOURS_FORCE_u0_ZERO'
    v=r['regular_input'];u,w=r['rank4_inputs'];assert {u,v,w}==set(ps) and A.rank(rows[v])==6
    assert [A.rank(rows[u]),A.rank(rows[w])]==[4,4]
    assert len(rad[v]&W)==2 and sorted(rad[v]&W)==r['regular_radical_intersection_W']
    assert len(common)==2 and common<=W
    bs=r['positive_radical_sum_basis8'];assert A.rank(bs)==8 and A.span(bs)==set(range(256))
    membership=[[int(z in W),int(z in rad[u]),int(z in rad[w])]for z in bs]
    assert membership==r['basis_radical_memberships']and all(any(m)for m in membership)
    positive+=1;hist['regular_two_tight']+=1
  assert hist==Counter(ctx['case_census'])=={'pencil10':96,'common_radical':8,'regular_two_tight':36}
  total.update(hist)
 assert dict(total)==d['all_actual_plane_case_census']=={'pencil10':2688,'common_radical':224,'regular_two_tight':1008}
 masks=[m for m in range(32)if m.bit_count()==2 and (m>>1).bit_count()%2==0]
 assert masks==d['all6_tight_two_I_evaluation_masks']and all(not(m&1)for m in masks)
 cc=[]
 for a,u in product(range(1,4),repeat=2):
  if a==u:continue
  vals=[u,a,u^a]
  assert len(set(vals))==3 and all(u in A.span([vals[i],vals[j]])for i,j in combinations(range(3),2))
  cc.append(vals)
 assert cc==[r['AH_coordinate_columns']for r in d['all6_full_AH_circuit_coordinates']]
 assert [r['B_weight']for r in d['regular_H_support_cases']]==[5,6,7,8]
 assert [r['H_active']for r in d['regular_H_support_cases']]==[0,1,2,3]
 out={'status':'INDEPENDENT_P4H3_FULL_G_RANK_AT_LEAST7_PASS','subject_data_sha256':DPIN,'subject_source_sha256':VPIN,
      'audit_source_sha256':sha(H/'independent_audit.py'),'actual_inputs':28,'complete_plane_cases':3920,
      'case_census':dict(total),'literal_outside_radical_coefficient_witnesses':witnesses,
      'positive_eight_vector_witnesses':positive,'all_low_selected_ranks_covered':True,
      'rank7_and_rank8_remain_open':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
