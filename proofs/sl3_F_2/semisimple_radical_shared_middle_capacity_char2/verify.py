"""Actual binary centralizer capacities and original-factor middle bounds."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
ACTUAL='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
ACTUAL_SHA='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
GRAPH_SHA='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
WB=[1,4,64,128];UNITS=[1<<i for i in range(8)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return (a&b).bit_count()&1
def lin(bs,word):
 v=0
 for i,b in enumerate(bs):
  if word>>i&1:v^=b
 return v
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in p:v^=p[k]
   else:p[k]=v;break
 return len(p)
def subspaces(d):
 seen=set()
 for ps in combinations(range(4),d):
  free=[(i,j)for i,p in enumerate(ps)for j in range(p+1,4)if j not in ps]
  for word in range(1<<len(free)):
   rows=[1<<p for p in ps]
   for k,(i,j)in enumerate(free):
    if word>>k&1:rows[i]|=1<<j
   bs=[lin(WB,v)for v in rows];key=tuple(sorted(span(bs)))
   assert len(key)==1<<d and key not in seen;seen.add(key)
   yield bs
 assert len(seen)=={1:15,2:35,3:15,4:1}[d]
def minor(rows,r):
 selected=[];indices=[]
 for i,v in enumerate(rows):
  if rank(selected+[v])>len(selected):selected.append(v);indices.append(i)
  if len(selected)==r:break
 assert len(selected)==r
 for cs in combinations(range(8),r):
  small=[sum((v>>c&1)<<j for j,c in enumerate(cs))for v in selected]
  if rank(small)==r:return dict(row_indices=indices,column_indices=list(cs),literal_rows=small,determinant_F2=1)
 raise AssertionError('No positive actual centralizer minor')
def transports(M,T):
 bs=[M.matrix_rows(v)for v in [2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(lin([b[j]for b in bs],v)for j in range(3))
 coords={matrix(v):v for v in range(256)};gl=[M.matrix_rows(v)for v in range(512)if rank(M.matrix_rows(v))==3]
 assert len(gl)==168
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and rank(T[v])==4};assert len(centers)==28
 out={}
 for g in gl:
  inv=next(a for a in gl if M.multiply(g,a)==(1,2,4))
  images=[coords[M.multiply(M.multiply(g,b),inv)]for b in bs]
  back=[coords[M.multiply(M.multiply(inv,b),g)]for b in bs];x=lin(back,64)
  if x in out:continue
  dual=[sum((back[j]>>i&1)<<j for j in range(8))for i in range(8)]
  assert x in centers and lin(images,x)==64 and all(lin(back,lin(images,v))==v for v in range(256))
  assert {lin(images,v)for v in range(256)if not T[x][v]}==span(WB)
  assert all(dot(lin(dual,a),images[j])==dot(a,1<<j)for a in range(256)for j in range(8))
  assert all(dot(T[images[i]][images[j]],images[k])==dot(T[1<<i][1<<j],1<<k)for i,j,k in product(range(8),repeat=3))
  out[x]=dict(actual_SEM_center=x,physical_input_images=images,inverse_input_images=back,full_covector_dual_images=dual)
 assert set(out)==centers
 return [out[x]for x in sorted(out)]
def compute():
 pins={ACTUAL:ACTUAL_SHA,str((HERE/'dependency_graph.py').relative_to(ROOT)):GRAPH_SHA}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 M=load('shared_middle_actual_sparse_matrix',ROOT/ACTUAL);T,_=M.actual();W=span(WB)
 assert {v for v in range(256)if not T[64][v]}==W
 assert all(dot(T[a][b],c)==dot(T[b][c],a)==dot(T[c][a],b)for a,b,c in product(UNITS,repeat=3))
 mats=[M.matrix_rows(v)for v in [2,4,8,32,64,128,17,272]]
 gram=[sum(M.trace(M.multiply(a,b))<<j for j,b in enumerate(mats))for a in mats];assert rank(gram)==8
 rows=[];census=Counter();floors={1:4,2:6,3:7,4:7};bounds={1:4,2:2,3:1,4:1}
 for dim in range(1,5):
  for U in subspaces(dim):
   labels=[[u,a]for u in U for a in UNITS];actual=[T[u][a]for u,a in labels];r=rank(actual)
   K={q for q in range(256)if all(not dot(v,q)for v in actual)}
   assert len(K)==1<<(8-r) and 8-r<=bounds[dim] and 64 in K
   if dim>=3:assert K=={0,64}
   witness=minor(actual,floors[dim]);census[(dim,8-r)]+=1
   rows.append(dict(full_original_U_basis=U,full_U_subspace=sorted(span(U)),U_dimension=dim,
                    all_actual_first_second_labels=labels,all_actual_full_third_covectors=actual,
                    observed_joint_adjoint_image_rank=r,actual_full_common_centralizer=sorted(K),
                    common_centralizer_dimension_upper=bounds[dim],positive_actual_rank_minor=witness))
 assert len(rows)==66 and census=={(1,4):10,(1,2):5,(2,2):13,(2,1):22,(3,1):15,(4,1):1}
 r_cases=[]
 for r in range(9):
  b=4 if r>=5 else 3 if r>=3 else 2 if r>=2 else 0
  r_cases.append(dict(physical_R_dimension_lower=r,joint_middle_image_dimension_lower=b))
 counts=[]
 for h in range(14):
  g=13-h;r=max(0,8-g);b=r_cases[r]['joint_middle_image_dimension_lower']
  for s in range(min(h,7)+1):
   counts.append(dict(original_H_slots=h,original_G_slots=g,full_original_AH_rank=s,
                      Ann_full_original_CG_dimension_lower=r,joint_middle_BH_rank_lower=b,
                      same_original_H_zero_relation_middle_rank_upper=h-s,excluded_by_capacity=(b>h-s)))
 maxima={}
 for h in (7,8,9,10):
  allowed=[q['full_original_AH_rank']for q in counts if q['original_H_slots']==h and not q['excluded_by_capacity']]
  maxima[str(h)]=max(allowed)
 assert maxima=={'7':5,'8':5,'9':6,'10':6}
 maps=transports(M,T);graph=load('shared_middle_full_provenance',HERE/'dependency_graph.py').compute(pins)
 assert not graph['errors']and graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Binary finite actual radical capacities plus written characteristic-two block centralizer proof: same original I middlezero/G<=6,5,3 forces H middle rank>=2,3,4. With Hzero relation excludes corresponding full AH ranks.',
          source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=sha(HERE/'README.md'),immutable_dependencies=pins,
          mathematical_negative_predecessor_packages=[],actual_helper_used_only_for_literal_matrix_trace=True,
          full_actual_trace_Gram_rows=gram,actual_trace_pairing_rank=8,
          complete_binary_U_subspace_counts={'1':15,'2':35,'3':15,'4':1},all66_actual_common_centralizer_minor_certificates=rows,
          observed_complete_centralizer_dimension_census={str(k):v for k,v in census.items()},
          all_joint_middle_capacity_dimension_implications=r_cases,all_original_H_G_A_rank_count_cases=counts,
          precise_mu1_H7_H8_H9_H10_full_AH_rank_upper=maxima,
          full_original_CG_annihilator_kept_without_pair_independence=True,same_H_supplies_entire_common_kernel_tensor=True,
          no_restricted_tensor_rank_common_C_or_point_weight_premise=True,
          characteristic_two_arbitrary_field_block_proof_written_before_code=True,
          finite_binary_gate_not_an_extension_field_proof=True,
          all28_actual_input_and_covector_transports=maps,actual_transport_trace_coefficients=14336,full_dual_covector_pairings=57344,
          full_schema_resolved_dependency_graph=graph,formal_pending=True,production_admitted=False,solver_calls=0,
          whole_higher_H_or_global_rank_claim=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 result=dict(status='ACTUAL_RADICAL_SHARED_MIDDLE_CAPACITY_AND_ORIGINAL_COUNT_PROFILES_PASS',source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=sha(HERE/'README.md'),
             all_actual_U_subspaces=66,positive_actual_minor_certificates=66,actual_centers=28,precise_full_AH_rank_upper=d['precise_mu1_H7_H8_H9_H10_full_AH_rank_upper'],
             formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(result,preflight_only=True),indent=2));return
 if a.freeze:assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 result['data_sha256']=sha(HERE/'data.json')
 if a.freeze:(HERE/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps(result,indent=2))
if __name__=='__main__':main()
