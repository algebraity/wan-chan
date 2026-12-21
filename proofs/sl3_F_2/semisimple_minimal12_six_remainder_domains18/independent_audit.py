"""Agent4 full-image reconstruction and exhaustive subspace-preimage cover."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='5b9f457d3bce1da6161cf3572f4d9e3d15432caa6f4cbdf6e3c33b4dd73d98c1'
SOURCE='1e4ec629ce99a66f32a615bc42fd2d1383f236ab7f09f2b3a932967361081551'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def cov(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def main():
 st=time.monotonic()
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HELPER_PIN
 d=json.loads((HERE/'data.json').read_text())
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 assert d['source_sha256']==SOURCE and d['full_remainder_rank_range']==[3,5]
 assert d['uses_noFLAG5'] is d['uses_global_lower18'] is d['global_minimum_six_assumed'] is False
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 rs=d['all28_actual_SEM_records'];assert len(rs)==28 and {r['SEM_input']for r in rs}==sems
 expected_planes={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)}
 assert len(expected_planes)==35
 cp=d['all35_coordinate_two_planes'];assert len(cp)==35 and {tuple(p)for p in cp}==expected_planes
 assert all(sum(q in p for p in expected_planes)==7 for q in range(1,16))
 image_checks=covector_checks=space_checks=preimage_checks=0
 preimage_rank_hist=Counter();extension_hist=Counter()
 for r in rs:
  x,W=r['SEM_input'],r['W_basis'];ws=A.span(W)
  assert len(W)==A.rank(W)==4 and ws==A.radical(x)
  D=A.span([cov(a,b)for a,b in product(W,repeat=2)])
  N={q for q in range(256)if all(not A.dot(q,w)for w in W)}
  ax={q for q in range(256)if not A.dot(q,x)}
  assert len(D)==8 and len(N)==16 and D&N=={0}
  assert {a^b for a,b in product(D,N)}==ax and len(ax)==128
  assert A.span(r['fixed_actual_D3_basis'])==D and len(r['fixed_actual_D3_basis'])==A.rank(r['fixed_actual_D3_basis'])==3
  nb=r['AnnW_basis'];assert len(nb)==A.rank(nb)==4 and A.span(nb)==N
  assert len({sum(A.dot(q,w)<<i for i,w in enumerate(W))for q in D})==8
  coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  ims=r['all7_full_image_checks'];assert len(ims)==7
  assert {z['active_line_W4']for z in ims}=={a for a in range(1,16)if not A.dot(a,xc)}
  for z in ims:
   H={A.lin(W,u)for u in range(16)if not A.dot(z['active_line_W4'],u)}
   hb=z['H_basis'];assert len(hb)==A.rank(hb)==3 and A.span(hb)==H
   cs=[cov(a,b)for a,b in product(W,hb)]
   assert z['all12_full_output_covectors']==cs and A.span(cs)==D
   assert len(z['image_basis'])==A.rank(z['image_basis'])==3 and A.span(z['image_basis'])==D
   image_checks+=1;covector_checks+=len(cs)
  domains=r['all35_full_remainder_domains'];assert len(domains)==35
  assert {tuple(z['N_plane_local_points'])for z in domains}==expected_planes
  complete=[]
  for z in domains:
   ps=z['N_plane_local_points'];E={0}|{A.lin(nb,q)for q in ps};S={a^e for a,e in product(D,E)}
   assert len(E)==4 and len(S)==32 and S<=ax and S&N==E
   assert len(z['E_full_basis'])==A.rank(z['E_full_basis'])==2 and A.span(z['E_full_basis'])==E
   assert len(z['full_five_space_basis'])==A.rank(z['full_five_space_basis'])==5
   assert A.span(z['full_five_space_basis'])==S
   assert len(z['full_five_space_vectors'])==32 and set(z['full_five_space_vectors'])==S
   complete.append((E,S));space_checks+=1
  assert len({frozenset(S)for E,S in complete})==35
  # Exhaust every possible actual full span containing D, of rank3,4,5.
  # This is the full preimage correspondence S=D+(S intersect N), not
  # an assumption that a rank-five domain is attained by the six columns.
  es=[{0}]+[{0,A.lin(nb,q)}for q in range(1,16)]+[E for E,S in complete]
  assert len(es)==51 and len({frozenset(E)for E in es})==51
  for E in es:
   S={a^e for a,e in product(D,E)}
   assert S&N==E and D<=S<=ax
   rank=len(S).bit_length()-1
   hits=[big for EE,big in complete if S<=big]
   assert len(hits)=={3:35,4:7,5:1}[rank]
   assert all(E<=EE for EE,big in complete if S<=big)
   assert all((s in S)==(any(s==a^e for a,e in product(D,E)))for s in ax)
   preimage_rank_hist[rank]+=1;extension_hist[len(hits)]+=1;preimage_checks+=1
 assert image_checks==196 and covector_checks==2352 and space_checks==980 and preimage_checks==1428
 assert preimage_rank_hist=={3:28,4:420,5:980}
 out={'status':'INDEPENDENT_SEM12_FULL_REMAINDER_35_DOMAIN_COVER_PASS',
      'data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':HELPER_PIN,'actual_SEM_inputs':28,'full_partial_images':image_checks,
      'full_output_covectors':covector_checks,'five_space_domain_records':space_checks,
      'all_full_subspace_preimages_rank3_to5':preimage_checks,'preimage_rank_histogram':dict(preimage_rank_hist),
      'extension_count_histogram':dict(extension_hist),'domains_each_opposite':35,
      'opposite_domains_identified':False,'all_full_factors_and_lower_ranks_retained':True,
      'mathematical_full_image_and_preimage_proof_review':'PASS','uses_noFLAG5':False,
      'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0,
      'whole_point6_branch_excluded':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
