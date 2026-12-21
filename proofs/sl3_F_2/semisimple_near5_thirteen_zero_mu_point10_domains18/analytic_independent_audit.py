"""Independent full-output h10 domains, support ranks, and FLAG-kernel replay."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57'
SRC='813e2b25194f07511ec2d6addb67029a4d807b60401c78414a70af1cfdd986a7'
FLAG=P/'semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18'
FD='c6ea7b475c2b4f200446d1c47ae79cbd9666c755544c6e80b95bc96f39ab0d89'
FS='4cdd61956b05414d488401336a18716a7ab3b031997f2a23a2b243383406b3ac'
HELPER=P/'semisimple_near5_thirteen_balanced_quadratic_cover18/analytic_independent_audit.py'
HP='cc92915ccd6782e78a268e21ef159adf0569e4563ffb7950d8a98cbc53ee535a'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SRC
 assert sha(FLAG/'data.json')==FD and sha(FLAG/'verify.py')==FS and sha(HELPER)==HP
 spec=importlib.util.spec_from_file_location('owned_array_actual',HELPER);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 d=json.loads((HERE/'data.json').read_text());fd=json.loads((FLAG/'data.json').read_text())
 for dd in(d,fd):
  for p,h in dd['immutable_dependencies'].items():assert sha(ROOT/p)==h
 mats={v:A.rows(v)for v in range(256)}
 def im(a,b):return A.lin(mats[a],b)
 def tau(a,b,c):return A.dot(im(a,b),c)
 def rad(v):return{u for u in range(256)if all(not A.dot(q,u)for q in mats[v])}
 counts=Counter();matrices=0;minorchecks=0;retained_flags={}
 for r in d['all28_actual_SEM_records']:
  x=r['SEM_input'];W=r['W_basis'];ws=A.span(W);O=r['middle_input_basis4_complement_W']
  assert ws==rad(x)and len(O)==4 and A.rank(W+O)==8
  expected_planes={tuple(sorted((x,u,x^u)))for u in ws-{0,x}}
  assert{tuple(e['points'])for e in r['all7_active_kernel_planes']}==expected_planes and len(expected_planes)==7
  for e in r['all7_active_kernel_planes']:
   u=e['chosen_u'];z=x^u;E={0,x,u,z};assert tuple(sorted(E-{0}))==tuple(e['points'])
   D=A.span([im(a,b)for a,b in product([x,u],W)]);assert len(D)==4 and D==A.span(e['full_partial_output_image_basis2'])
   ax={q for q in range(256)if not A.dot(q,x)}
   spaces={tuple(sorted(A.span(list(D)+[q])))for q in ax-D}
   assert len(spaces)==31
   cases=e['all31_full_CG_superspaces'];assert{tuple(sorted(A.span(c['full_CG_three_space_basis'])))for c in cases}==spaces
   rr=[A.rank(mats[u]),A.rank(mats[z])];assert rr==e['point_ranks_at_u_xplusu']
   kind='SEM_SEM'if rr==[4,4]else'REG_REG'if rr==[6,6]else'FLAG_REG';assert kind==e['plane_type']
   f=None
   if kind=='FLAG_REG':f=next(v for v in(u,z)if A.mm(A.mat(v),A.mat(v))==[[0]*3 for _ in range(3)])
   for c in cases:
    S=A.span(c['full_CG_three_space_basis']);assert len(S)==8 and D<=S<=ax
    K={v for v in range(256)if all(not A.dot(q,v)for q in S)};L=c['third_input_basis4_complement_x_in_kerS'];assert len(L)==4 and A.span([x]+L)==K and len(K)==32
    ms=[[sum(tau(a,b,v)<<j for j,v in enumerate(L))for b in O]for a in(x,u,z)]
    rs=[A.rank(m)for m in ms];assert ms==c['matrix_rows4_at_x_u_xplusu']and rs==c['matrix_ranks'];matrices+=3
    for M,n,cert in zip(ms,rs,c['positive_rank_minors']):
     ii,jj=cert['row_indices'],cert['column_indices'];assert len(ii)==len(set(ii))==len(jj)==len(set(jj))==n and all(0<=k<4 for k in ii+jj)
     sub=[sum(((M[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii];assert A.rank(sub)==n;minorchecks+=1
    sizes=[n for n in range(6)if n>=rs[1]and 5-n>=rs[2]]
    assert sizes==c['possible_five_slot_u_support_sizes']and rs[1]+rs[2]==c['disjoint_support_length_lower']
    assert c['excluded_by_original_five_support']==(not sizes)
    counts['retained'if sizes else'rejected']+=1
    if f is not None:
     assert bool(sizes)==all(not A.dot(q,f)for q in S)
     if sizes:retained_flags.setdefault((x,f),[]).append(S)
 assert counts=={'rejected':2212,'retained':3864}and matrices==18228 and minorchecks==18228
 assert len(retained_flags)==84 and all(len(v)==15 for v in retained_flags.values())
 assert{(r['SEM_input'],r['FLAG_input'])for r in fd['all84_actual_FLAG_kernel_planes']}==set(retained_flags)
 for r in fd['all84_actual_FLAG_kernel_planes']:
  x,f,z=r['SEM_input'],r['FLAG_input'],r['regular_partner'];assert z==x^f and A.rank(mats[f])==4 and A.rank(mats[z])==6
  assert rad(z)=={0,x,f,z}and rad(z)<=rad(f)
  assert A.span(r['FLAG_radical_basis'])==rad(f)and A.span(r['regular_radical_basis'])==rad(z)
  for key,v in[('Ann_FLAG_basis',f),('Ann_regular_basis',z)]:assert A.span(r[key])=={q for q in range(256)if all(not A.dot(q,w)for w in rad(v))}
 frames=fd['all31_generic_outside_kernel_maps_including_units'];assert{r['outside_kernel']for r in frames}==set(range(1,32))
 markerchecks=0
 for r in frames:
  p=r['outside_kernel'];cols=r['generic_rank4_five_column_map'];assert A.rank(cols)==4 and{m for m in range(32)if A.lin(cols,m)==0}=={0,p}
  good=[]
  for m in range(32):
   valid=A.lin(cols,m&p)==0;assert valid==((m&p)in(0,p));markerchecks+=1
   if valid:good.append(m)
  assert good==r['all32_factor_evaluation_masks_uniform_on_kernel_support']
 assert markerchecks==992
 out={'status':'INDEPENDENT_H10_FULL31_DOMAINS_AND_FLAG_KERNEL_REFINEMENT_PASS',
      'data_sha256':DATA,'primary_source_sha256':SRC,'FLAG_data_sha256':FD,'FLAG_primary_source_sha256':FS,
      'audit_source_sha256':sha(Path(__file__)),'full_domain_cases':6076,'restricted_matrices_and_positive_minors':matrices,
      'rejected_domains':2212,'retained_open_domains':3864,'literal_FLAG_kernel_pairs':84,'full_kernel_marker_cases':markerchecks,
      'full_rank2_CG_spans_retained_by_extension_cover':True,'primary_receipts_unchanged':True,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');(FLAG/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
