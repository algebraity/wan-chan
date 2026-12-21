"""Agent4 independent full-output and complete rank-five kernel/orientation audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='dc82a80337285d770aaca54c04849b16d85a4516e4e3980baed2ca76072136fc'
SOURCE='b3f6b0dc6487b892f97dea31f48b6a44f8c062789302a73ead16f035f1b578c5'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def polynomial(a,b):
 terms=set()
 for i,j in product(range(2),repeat=2):
  if a>>i&1 and b>>j&1:
   exp=(int(i==0)+int(j==0),int(i==1)+int(j==1))
   if exp in terms:terms.remove(exp)
   else:terms.add(exp)
 monomials=[(2,0),(1,1),(0,2)]
 return sum(1<<i for i,e in enumerate(monomials)if e in terms)
def xor_columns(cols,mask):
 out=0
 for j,c in enumerate(cols):
  if mask>>j&1:out^=c
 return out
def main():
 st=time.monotonic()
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HELPER_PIN
 d=json.loads((HERE/'data.json').read_text())
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 assert d['source_sha256']==SOURCE
 assert d['uses_noFLAG5'] is d['uses_global_lower18'] is d['global_minimum_six_assumed'] is False
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 rs=d['all28_actual_SEM_records'];assert len(rs)==28 and {r['SEM_input']for r in rs}==sems
 actual_cells=eta_pairs=0
 for r in rs:
  x,W=r['SEM_input'],r['W_basis'];ws=A.span(W)
  assert len(W)==A.rank(W)==4 and ws==A.radical(x)
  coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  expected={alpha for alpha in range(1,16)if not A.dot(alpha,xc)}
  lines=r['all7_full_eta_records'];assert len(lines)==7 and {z['active_line_W4']for z in lines}==expected
  for z in lines:
   alpha=z['active_line_W4'];hb=z['H_basis_center_first']
   H={A.lin(W,u)for u in range(16)if not A.dot(alpha,u)}
   assert len(hb)==A.rank(hb)==3 and hb[0]==x and A.span(hb)==H
   eta=sum(A.tr(hb[1],hb[2],1<<i)<<i for i in range(8))
   assert eta==z['actual_full_eta8'] and eta and all(not A.dot(eta,h)for h in H)
   assert sum(A.dot(eta,w)<<i for i,w in enumerate(W))==alpha
   cells=[]
   for j,k,i in product(range(3),range(3),range(8)):
    actual=A.tr(hb[j],hb[k],1<<i)
    expect=int((j,k)in((1,2),(2,1)))*(eta>>i&1)
    assert actual==expect;cells.append(actual);actual_cells+=1
   assert z['restricted_target72']==cells
   # All 24 ordered bases of H/<x>, with either binary lift, give this
   # same FULL eta.  No preferred quotient basis is a hypothesis.
   pairs=[(a,b)for a,b in product(sorted(H),repeat=2)if A.rank([x,a,b])==3]
   assert len(pairs)==24
   for a,b in pairs:
    assert sum(A.tr(a,b,1<<i)<<i for i in range(8))==eta;eta_pairs+=1
 assert actual_cells==14112 and eta_pairs==4704
 fibres={f:{(a,b)for a,b in product(range(4),repeat=2)if polynomial(a,b)==f}for f in range(8)}
 fr=d['all8_formal_quadratic_fibres'];assert len(fr)==8 and {z['raw_quadratic3']for z in fr}==set(range(8))
 for z in fr:
  pairs=z['all_ordered_factor_pairs2'];assert len(pairs)==len({tuple(p)for p in pairs})
  assert {tuple(p)for p in pairs}==fibres[z['raw_quadratic3']]
 assert len(fibres[0])==7 and all(not a or not b for a,b in fibres[0])
 assert all(fibres[f]=={(a,a)}for f,a in [(1,1),(4,2),(5,3)])
 assert not fibres[7]
 assert all(len(fibres[f])==2 and fibres[f]=={(a,b),(b,a)}
            for f in (2,3,6)for a,b in fibres[f])
 # Every possible one-dimensional six-column kernel, including unit
 # kernels (a zero full column).  Each other rank-five map with that
 # kernel differs by an isomorphism of its image, so this loses no full lift.
 kernel_checks=orientations=nonzero_groups=coefficient_checks=0
 for lam in range(1,64):
  pivot=(lam&-lam).bit_length()-1
  other=[j for j in range(6)if j!=pivot]
  cols=[0]*6
  for i,j in enumerate(other):cols[j]=1<<i
  cols[pivot]=xor_columns(cols,lam)
  assert A.rank(cols)==5
  for row in range(64):
   assert (xor_columns(cols,row)==0)==(row in(0,lam));kernel_checks+=1
  groups=[g for g in range(64)if g&~lam==0]
  assert len(groups)==1<<lam.bit_count()
  for g in groups:
   h=lam^g;D1=xor_columns(cols,g);D2=xor_columns(cols,h)
   assert D1==D2 and bool(D1)==bool(g and h)
   orientations+=1;nonzero_groups+=bool(D1)
   for f in(2,3,6):
    u,v=next(iter(fibres[f]));assert u!=v and u and v
    for a,b in product(range(2),repeat=2):
     value=0
     for j,c in enumerate(cols):
      if g>>j&1:
       if u>>a&1 and v>>b&1:value^=c
      elif h>>j&1:
       if v>>a&1 and u>>b&1:value^=c
     wedge=((u>>a&1)*(v>>b&1))^((v>>a&1)*(u>>b&1))
     assert value==(D1 if wedge else 0)
     coefficient_checks+=1
 assert kernel_checks==4032 and orientations==728 and nonzero_groups==602 and coefficient_checks==8736
 out={'status':'INDEPENDENT_SEM12_RANK5_REMAINDER_FULL_ORIENTATION_PASS',
      'data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':HELPER_PIN,'actual_full_eta_covectors':196,'actual_full_restriction_cells':actual_cells,
      'all_quotient_basis_lift_pairs':eta_pairs,'unreduced_formal_products':16,'factor_fibres':8,
      'complete_rank5_kernel_relations':63,'kernel_row_checks':kernel_checks,
      'complete_ordered_orientation_partitions':orientations,'nonempty_both_groups':nonzero_groups,
      'full_column_sum_identity_checks':coefficient_checks,'full_output_covectors_pinned':True,
      'zero_projected_factor_pairs_retained':7,'unit_full_kernel_relations_retained':6,
      'Boolean_square_reduction_used':False,'rank_at_most_four_branches_closed':False,
      'mathematical_full_preimage_proof_review':'PASS','uses_noFLAG5':False,'uses_global_lower18':False,
      'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
