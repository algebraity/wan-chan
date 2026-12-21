"""Independent full G group-sum and formal-relation-code audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
D='4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70';V='eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b'
HPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def rank(vs):
 b={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in b:v^=b[k]
   else:b[k]=v;break
 return len(b)
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def quad(a,c):
 return [((a>>i)&1)*((c>>i)&1)for i in range(3)]+[(((a>>i)&1)*((c>>j)&1))^(((a>>j)&1)*((c>>i)&1))for i,j in((0,1),(0,2),(1,2))]
def main():
 st=time.monotonic();assert sha(H/'data.json')==D and sha(H/'verify.py')==V;d=read(H/'data.json')
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HPIN;s=importlib.util.spec_from_file_location('P5_group_independent_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 profiles=set()
 for bars in combinations(range(15),6):
  q=(-1,)+bars+(15,);n=tuple(q[i+1]-q[i]-1 for i in range(7));assert sum(n)==9
  if sum(v>0 for v in n[:6])>=5:profiles.add(n)
 assert len(profiles)==840 and Counter(sum(v>0 for v in n[:6])for n in profiles)=={5:756,6:84}
 expected={(m,n)for m in range(1,8)for n in profiles};seen=set();cells=0
 for r in d['all5880_multiplicity_full_middle_code_contexts']:
  m=r['offset_m'];n=tuple(r['multiplicities_at_ordered_six_points'])+(r['zero_product_slots'],);key=(m,n);assert key in expected and key not in seen;seen.add(key)
  points=[a for a in range(1,8)if a!=m];groups=[];slots=[]
  for a,k in zip(points,n[:6]):groups.append(list(range(len(slots),len(slots)+k)));slots.extend([(a,a^m)]*k)
  nz=len(slots);slots.extend([(0,0)]*n[6]);B=r['ordered_full_middle_normal_form_vectors7'];assert len(B)==9 and rank(B)==7
  reps={g[-1]for g in groups if g};extras=[j for j in range(9)if j not in reps];assert extras==r['free_excess_original_slot_indices']
  t=r['common_t_in_symbolic_full_coordinates'];occupied=sum(bool(g)for g in groups);assert occupied==r['occupied_points']
  if occupied==5:
   missing=points[next(i for i,g in enumerate(groups)if not g)];assert t==missing==r['missing_point'] and rank([a^t for a,g in zip(points,groups)if g])==3
  else:assert t==8 and r['missing_point']is None
  for a,g in zip(points,groups):assert xx(B[j]for j in g)==a^t
  K={z for z in range(512)if not xx(B[j]for j in range(9)if z>>j&1)}
  qr=[sum(quad(a,c)[i]<<j for j,(a,c)in enumerate(slots))for i in range(6)];assert qr==r['formal_quadratic_coefficient_rows6'] and span(qr)==K and len(K)==4
  assert sorted(K-{0})==r['all_three_full_B_relation_words'] and all(z.bit_count()>=3 for z in K-{0})
  assert all(not(z>>j&1)for z in K for j in range(nz,9))
  for i,j,k in product(range(3),range(7),range(3)):
   z=xx(((a>>i)&1)*((b>>j)&1)*((c>>k)&1)for(a,c),b in zip(slots,B));assert z==int(j<3 and len({i,j,k})==3);cells+=1
 assert seen==expected and cells==5880*63
 actualcells=0
 for r in d['all28_actual_full_D_section_records']:
  Q=r['common_physical_quotient_basis3'];secs=r['full_D_sections_in_covector_order'];assert len(Q)==3 and len(secs)==8 and rank(secs)==3
  assert [sum(dot(b,q)<<j for j,q in enumerate(Q))for b in secs]==list(range(8))
  for m in range(1,8):
   for i,j,k in product(range(3),range(8),range(3)):
    z=xx(((a>>i)&1)*dot(secs[a],1<<j)*(((a^m)>>k)&1)for a in range(1,8)if a!=m)
    assert z==A.tr(Q[i],1<<j,Q[k]);actualcells+=1
 assert actualcells==14112
 out=dict(status='INDEPENDENT_FULL_P3H4_G_P5_GROUP_AND_RELATION_CODE_PASS',subject_data_sha256=D,subject_verifier_sha256=V,audit_sha256=sha(H/'independent_audit.py'),
  all_multiplicity_contexts=5880,independent_formal_middle_cells=cells,actual_tensor_cells=actualcells,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
