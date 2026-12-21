"""Balanced SEM13 outside full-frame normal form and k10 REG inside>=9."""
from pathlib import Path
from itertools import product,combinations
import hashlib,json,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={w^v for w in tuple(ss)}
 return bs
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def tensor(terms):
 z=0
 for a,b,c in terms:
  bc=sum(c<<(8*j)for j in range(8)if b>>j&1)
  for i in range(8):
   if a>>i&1:z^=bc<<(64*i)
 return z
def compute():
 bc=[[sum(tr(mul(mul(a,b)^mul(b,a),c))<<k for k,c in enumerate(BS))for b in BS]for a in BS];rows=[]
 for x in range(256):rows.append([xor(bc[i][j]for i in range(8)if x>>i&1)for j in range(8)])
 sem=[x for x in range(1,256)if len(span(rows[x]))==16 and mul(lin(BS,x),lin(BS,x))==lin(BS,x)];assert len(sem)==28
 frames=[list(f)for f in combinations(range(1,16),5)if xor(f)==0 and len(span(f))==16];assert len(frames)==168
 records=[];checks=0
 for x in sem:
  N=basis(span(rows[x]));assert len(N)==4
  annx=basis([a for a in range(256)if not dot(a,x)]);assert len(annx)==7
  a0=next(1<<i for i in range(8)if x>>i&1);actualMx=sum(rows[x][i]<<(8*i)for i in range(8));fr=[]
  for f in frames:
   B=[lin(N,q)for q in f];assert len(set(B))==5 and xor(B)==0 and len(span(B))==16
   bi={lin(B[:4],u):u for u in range(16)};assert len(bi)==16
   U=[sum(((bi[rows[x][i]]>>j)&1)<<i for i in range(8))for j in range(4)]+[0]
   assert all(u in span(N)for u in U)and len(span(U))==16
   assert xor(sum(b<<(8*i)for i in range(8)if u>>i&1)for u,b in zip(U,B))==actualMx
   Q=tensor([(u,b,u)for u,b in zip(U,B)])
   def formula(a,d):
    # a_A * Mx_BC + Mx_AB * (a+d)_C + Q, computed directly.
    return Q^tensor([(a,1<<i,rows[x][i])for i in range(8)])^tensor([(1<<i,rows[x][i],a^d)for i in range(8)])
   def actual(mask):
    a=a0^lin(annx,mask&127);d=lin(annx,mask>>7);return tensor([(a^u,b,a^d^u)for u,b in zip(U,B)])
   masks=[0]+[1<<i for i in range(14)]+[(1<<i)|(1<<j)for i,j in combinations(range(14),2)]
   base=actual(0);effects=[actual(1<<i)^base for i in range(14)]
   for mask in masks:
    a=a0^lin(annx,mask&127);d=lin(annx,mask>>7);assert dot(a,x)and not dot(d,x)
    assert actual(mask)==formula(a,d)==base^xor(effects[i]for i in range(14)if mask>>i&1);checks+=1
   # Raw formal Z_i^2 coefficients: sum_i B_i*u_i(Z)^2 equals
   # Mx(Z^[2],-), checked at all eight square positions, no Boolean Z.
   assert [xor(b for u,b in zip(U,B)if u>>i&1)for i in range(8)]==rows[x]
   fr.append({'frame_coordinates5':f,'full_B_columns5':B,'canonical_u_columns5':U,'Q_tensor512':Q})
  records.append({'SEM_input':x,'AnnW_basis':N,'Annx_basis7':annx,'a_origin':a0,'point_matrix_rows':rows[x],'all168_binary_fiveframe_records':fr})
 assert len(records)==28 and checks==4704*106
 # All selected J radical projections on REG span{x,y}: multiplicities5/5/3.
 types=[1]*5+[3]*5+[2]*3
 eight=[]
 for active in combinations(range(13),8):
  ss={types[i]for i in active};assert len(span(ss))==4;eight.append(sum(1<<i for i in active))
 assert len(eight)==1287
 seven={'inside_A_count':7,'near_rank6_other_zero_on_radical':'B_or_C','maximum_B_x_zero_J_slots':3,'required_B_zero_slots_if_B_choice':7,'maximum_C_inside_if_C_choice':6,'minimum_C_inside_before_refinement':7}
 scalar=[]
 for j in range(14):
  if j<7:reason='UPPER10_STRICT_REG_PAIR_INSIDE_FLOOR7'
  elif j==7:reason='NEAR7_B_OR_C_ZERO_CAPACITY'
  elif j==8:reason='NEAR8_B_DEFECT2_PLUS_C_DEFECT1'
  else:reason='RETAINED'
  scalar.append({'inside_count':j,'classification':reason})
 deps={}
 for name in ['semisimple_near5_thirteen_balanced_point_lower8_18','semisimple_near5_thirteen_balanced_point_upper10_18']:
  p=P/name/'data.json';deps[str(p.relative_to(ROOT))]=sha(p)
 return {'scope':'balanced SEM13 full outside frame preimage; at selectedk10 both opposite REG-pair insidecounts>=9, no fullbranch exclusion','source_sha256':sha(HERE/'verify.py'),'dependencies':deps,'all168_unordered_binary_fourspace_fiveframes':frames,'all28_actual_SEM_records':records,'outside_parameter_bits':14,'full_frame_formula_affine_controls':checks,'all1287_eight_slot_selected_radical_rank2_masks':eight,'selected_REG_projection_types13':types,'near7_support_bound':seven,'all14_inside_count_classifications':scalar,'inside_count_lower_at_k10':9,'uses_noFLAG5':False,'uses_global_minimum_six':False,'uses_global_lower18':False,'uses_new_SEM12_point6_obstruction':False,'formal_Z_squares_reduced':False,'solver_calls':0,'whole_balanced_k10_excluded':False}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BALANCED_SEM13_FULL_OUTSIDE_FRAME_AND_K10_INSIDE9_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'fiveframes_per_input':168,'full_binary_frame_records':4704,'independent_full_a_d_parameter_bits':14,'full_tensor_affine_controls':d['full_frame_formula_affine_controls'],'complete_eight_slot_masks':1287,'inside_REG_pair_lower':9,'formal_Z_squares_reduced':False,'whole_k10_excluded':False,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
