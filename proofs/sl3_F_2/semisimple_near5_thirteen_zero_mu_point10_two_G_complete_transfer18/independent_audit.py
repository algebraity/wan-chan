"""Independent semantic-composition and complete support audit, Agent2."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DPIN='2f6edc08e581d5be31472407a5a6cdb8e7ff35b552d91ecb4fbc87731c9d6026'
VPIN='e5bdf1f55b238f1fb50ae8f541d0679a2514d4f8f556dee6c30bd78576fb0210'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DPIN and sha(H/'verify.py')==VPIN
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 f=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 assert sha(f)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 sp=importlib.util.spec_from_file_location('j2_independent_actual',f);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=json.loads((P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json').read_text())
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.lin(A.BS,x),A.lin(A.BS,x))==A.lin(A.BS,x)}
 radical={x:{u for u in range(256)if not A.image(x,u)}for x in sem}
 expected={(x,z)for x,z in product(sem,repeat=2)if x!=z and z in radical[x]}
 assert len(expected)==168
 assert expected=={(r['SEM_x'],r['SEM_z'])for r in old['all168_actual_ordered_Cartan_records']}
 actual_cells=0
 for r in old['all168_actual_ordered_Cartan_records']:
  x,z=r['SEM_x'],r['SEM_z'];bb,cc=r['B_matching_axes'],r['C_matching_axes']
  assert A.span(bb+[z])==radical[x]and A.span(cc+[x])==radical[z]
  assert all(A.image(b,c)==0 for b,c in zip(bb,cc))
  images=[A.image(bb[i],cc[j])for i,j in product(range(3),repeat=2)if i!=j]
  assert A.rank(images)==6 and images==r['six_independent_offdiagonal_cross_images']
  for u,v in product(range(8),repeat=2):
   literal=A.image(A.lin(bb,u),A.lin(cc,v))
   packed=0
   for i,j in product(range(3),repeat=2):
    if i!=j and(u>>i&1)and(v>>j&1):packed^=A.image(bb[i],cc[j])
   assert literal==packed;actual_cells+=1
 # All r/s support patterns, including the one uncovered position.
 R=(1<<10)-1;ALL=(1<<11)-1
 expected_masks={ALL}|{ALL^(1<<i)for i in range(11)}
 records=d['critical_new_other_point_masks12'];assert len(records)==12 and {r['B_z_weight_mask_s']for r in records}==expected_masks
 census=Counter()
 for r in records:
  s=r['B_z_weight_mask_s'];cover=(R|s)==ALL
  assert r['C_x_weight_mask_r']==R and r['new_other_weight']==s.bit_count()and r['weight_supports_cover_all11']==cover
  assert (s==R)==(not cover)
  if cover:
   assert r['outcome']=='WEIGHTED_COVER_CARTAN_CODE_CONTRADICTION';census['covered']+=1
   for j in range(11):
    rr=(R>>j)&1;ss=(s>>j)&1;assert rr or ss
    for b,c in product(range(2),repeat=2):
     if rr*b==ss*c:assert b*c==rr*b # equality of raw product with matched binary word
  else:
   assert r['outcome']=='TEN_MAIN_TERMS_PLUS_ONE_FULL_FIRST_IMAGE_LINE_CONTRADICTION';census['one_residual']+=1
 assert census=={'covered':11,'one_residual':1}
 markers=[]
 for tight in range(32):
  if tight.bit_count()!=2:continue
  near=31^tight
  for p in range(1,32):
   if p&~near:continue
   markers.append((tight,near,p,p))
 actual={(r['tight_I_mask'],r['near_I_mask'],r['outside_kernel_P'],r['new_kernel_on_three_near_I_slots'])for r in d['all70_c_one_transfer_kernel_markers']}
 assert len(markers)==70 and set(markers)==actual
 assert d['c_zero_B_zero_orientation_paired_bounds']==[
 {'inactive_G_third_point_value':0,'C_u_plus_C_z':10,'C_z_upper_from_other_actual_rank4':6},
 {'inactive_G_third_point_value':1,'C_u_plus_C_z':12,'C_z_upper_from_other_actual_rank4':8}]
 # Independent GL3 graph census calibrates the small-residual branch.
 graphs=[bs for bs in product(range(1,8),repeat=3)if A.rank(bs)==3];assert len(graphs)==168
 gh=Counter()
 for bs in graphs:
  output=[]
  for u in range(1,8):
   v=A.lin(bs,u)
   output.append(sum(((u>>i&1)*(v>>j&1))<<k for k,(i,j)in enumerate((i,j)for i,j in product(range(3),repeat=2)if i!=j)))
  gh[A.rank(output)]+=1
 assert gh=={3:1,4:18,5:87,6:62}
 weighted=json.loads((P/'semisimple_Cartan_cross_kernel_weighted_obstruction_F2/data.json').read_text())
 assert {r['rank']:r['maps']for r in weighted['cross_image_span_rank_census']}==dict(gh)
 assert d['one_uncovered_slot_cross_residual_first_image_upper']==1<3
 assert d['full_AH_effective_rank']==6 and d['weighted_radical_codes_both_rank']==4
 out={'status':'INDEPENDENT_H10_ALL_TWO_ACTIVE_G_TRANSFER_PASS','subject_data_sha256':DPIN,'subject_source_sha256':VPIN,
      'audit_source_sha256':sha(H/'independent_audit.py'),'actual_ordered_Cartan_pairs':168,'actual_cross_coefficients':actual_cells,
      'critical_support_cases':dict(census),'complete_c_one_markers':70,'invertible_quotient_graph_census':dict(gh),
      'all_original_full_factors_retained':True,'whole_h10_negative':False,'mu1_targets_open':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
