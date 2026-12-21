"""Agent2 direct actual-matrix and complete balanced-point cover audit."""
from pathlib import Path
from itertools import product,combinations
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
sp=importlib.util.spec_from_file_location('independent_flat',HERE.parent/'semisimple_minimal12_rank7_common_remainder_span18/analytic_independent_audit.py');M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();pd='a8afb69f6062a6a3d9acbd2b7412b29feec8a36fca1f2f4c32cffa835cb2ca63';ps='5518fb4ccfe64202028f5097b0699f441d45c7540faee4e4f96431504bca77ba';assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps;d=json.loads((HERE/'data.json').read_text())
 old=dict(d);old['source_sha256']='5d4ef0e91ba4251f5d2137f8f994307d8e0ec038a4eb9eab8dcf71ee17f0f9e1';assert hashlib.sha256((json.dumps(old,indent=2)+'\n').encode()).hexdigest()=='8fc04f02c69a1087db33d829fefd10cb857c827856621d274234c763ffcf297e'
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 mats=[M.lin(M.BS,u)for u in range(256)]
 bc=[[sum(M.tr(M.mul(M.mul(a,b)^M.mul(b,a),c))<<i for i,c in enumerate(M.BS))for b in M.BS]for a in M.BS]
 contractions=[]
 for x in range(256):
  rs=[]
  for j in range(8):
   q=0
   for i in range(8):
    if x>>i&1:q^=bc[i][j]
   rs.append(q)
  contractions.append(rs)
 ranks=[len(M.span(rs)).bit_length()-1 for rs in contractions];sem={x for x in range(1,256)if ranks[x]==4 and M.mul(mats[x],mats[x])==mats[x]};assert len(sem)==28
 records=d['all28_actual_SEM_records'];assert len(records)==28 and {r['SEM_input']for r in records}==sem;totals={'modes':0,'equal':0,'distinct':0,'complementary':0}
 for r in records:
  x=r['SEM_input'];W={u for u in range(256)if all(not M.dot(q,u)for q in contractions[x])};wb=r['W_basis'];assert M.span(wb)==W and len(W)==16;co={M.lin(wb,u):u for u in range(16)};xc=co[x]
  normals={n for n in range(1,16)if M.dot(n,xc)};an={n for n in range(1,16)if not M.dot(n,xc)};planes={tuple(sorted(M.span([a,b])-{0}))for a,b in combinations(an,2)};assert len(normals)==8 and len(planes)==7
  ms=r['all56_single_source_mode_choices'];assert len(ms)==56 and {(z['outside_H_normal_W4'],tuple(z['active_plane_nonzero_W4']))for z in ms}==set(product(normals,planes))
  for z in ms:
   n=z['outside_H_normal_W4'];p=z['active_plane_nonzero_W4'];H={w for w in W if not M.dot(n,co[w])};K={w for w in W if all(not M.dot(a,co[w])for a in p)};assert M.span(z['outside_H_basis'])==H and M.span(z['active_common_kernel_basis'])==K
   assert len(H)==8 and len(K)==4 and x not in H and x in K;yy=(H&K)-{0};assert yy=={z['kernel_point_y']}and ranks[z['kernel_point_y']]==z['point_rank']
  keep={i for i,z in enumerate(ms)if z['point_rank']==4};assert len(keep)==36 and set(r['all36_rank4_mode_indices'])==keep
  equal={(i,j)for i,j in product(keep,repeat=2)if ms[i]['kernel_point_y']==ms[j]['kernel_point_y']};distinct=set(product(keep,repeat=2))-equal;complement={(i,j)for i,j in distinct if ms[i]['kernel_point_y']^ms[j]['kernel_point_y']==x}
  assert len(equal)==144 and len(distinct)==1152 and len(complement)==96
  for key,expect in [('all144_equal_point_pairs_excluded',equal),('all1152_distinct_point_pairs_retained',distinct),('all96_complementary_point_pairs_retained',complement)]:assert len(r[key])==len(expect)and {tuple(p)for p in r[key]}==expect
  for i,j in complement:
   a,b=mats[ms[i]['kernel_point_y']],mats[ms[j]['kernel_point_y']];assert M.mul(a,b)==M.mul(b,a)
  totals['modes']+=56;totals['equal']+=144;totals['distinct']+=1152;totals['complementary']+=96
 outer={(a,c)for a,c in product(range(32),repeat=2)if a.bit_count()>=4 and c.bit_count()>=4 and not(a.bit_count()==4 and a&c)and not(c.bit_count()==4 and a&c)};assert outer=={(31,31)}and {tuple(p)for p in d['five_slot_outer_supports_after_tight4']}==outer
 assert d['all70_selected_eight_slot_y_supports_at_equal_points']==[i for i in range(256)if i.bit_count()==4]
 out={'status':'AGENT2_INDEPENDENT_BALANCED_SEM13_POINT8_DISTINCT_POINTS_PASS','primary_data_sha256':pd,'primary_source_sha256':ps,'audit_source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'full_single_source_modes':totals['modes'],'equal_point_pairs_excluded':totals['equal'],'distinct_point_pairs_retained':totals['distinct'],'complementary_pairs_explicitly_retained':totals['complementary'],'solver_calls':0,'whole_branch_excluded':False,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
