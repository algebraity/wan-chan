"""Binary63-form necessary cover and explicitly conditional rank1 cuts."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import argparse, hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def matrix(h):
 rows=[((h>>i)&1)<<i for i in range(3)]
 for bit,(i,j)in enumerate(combinations(range(3),2),3):
  if h>>bit&1:rows[i]|=1<<j;rows[j]|=1<<i
 return rows
def pair_value(rows,p,q):return xor(dot(p,1<<i)&dot(q,r)for i,r in enumerate(rows))
def coefficients(p,q):return [((p>>i)&1)*((q>>i)&1)for i in range(3)]+[((p>>i)&1)*((q>>j)&1)^((p>>j)&1)*((q>>i)&1)for i,j in combinations(range(3),2)]
def rank1_mask(u):return sum(((u>>i)&1)<<i for i in range(3))+sum((((u>>i)&1)*((u>>j)&1))<<bit for bit,(i,j)in enumerate(combinations(range(3),2),3))
def compute():
 helper=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(helper)==HELPER
 spec=importlib.util.spec_from_file_location('independent_actual_quadratic_calibration',helper);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 gl=[bs for bs in product(range(1,8),repeat=3)if A.rank(bs)==3];assert len(gl)==168
 forms=[];polynomial_pairings=0
 for h in range(1,64):
  H=matrix(h);rank=A.rank(H);alternating=all(not(H[i]>>i&1)for i in range(3));allowed=[]
  for p,q in product(range(8),repeat=2):
   g=coefficients(p,q);assert len(g)==6
   assert pair_value(H,p,q)==dot(h,sum(c<<i for i,c in enumerate(g)));polynomial_pairings+=1
   if not pair_value(H,p,q):allowed.append([p,q])
  nz=[(p,q)for p,q in allowed if p and q]
  assert len(allowed)=={1:48,2:40,3:36}[rank]and len(nz)=={1:33,2:25,3:21}[rank]
  products=[sum(((p>>i&1)*(q>>j&1))<<(3*i+j)for i,j in product(range(3),repeat=2))for p,q in nz]
  assert A.rank(products)==8
  orbit={tuple(sum(pair_value(H,bs[i],bs[j])<<j for j in range(3))for i in range(3))for bs in gl}
  assert len(orbit)=={(1,False):7,(2,True):7,(2,False):21,(3,False):28}[(rank,alternating)]
  forms.append({'mask6':h,'symmetric_rows3':H,'rank':rank,'alternating':alternating,'all_zero_retaining_allowed_pairs':allowed,'nonzero_pair_count':len(nz),'rank_one_pair_span':8,'intrinsic_congruence_orbit_size':len(orbit)})
 assert polynomial_pairings==4032
 assert Counter((r['rank'],r['alternating'])for r in forms)==Counter({(1,False):7,(2,True):7,(2,False):21,(3,False):28})
 actual=[]
 for x in range(1,256):
  if A.mul(A.mat(x),A.mat(x))!=A.mat(x)or A.rank(A.rows(x))!=4:continue
  W=A.radical(x);Q=[];ss={0,x}
  for v in sorted(W):
   if v not in ss:Q.append(v);ss|={w^v for w in tuple(ss)}
  assert len(Q)==3 and len(ss)==16 and x not in A.span(Q)
  points=[];kinds=Counter()
  for u in range(1,8):
   y=A.lin(Q,u);z=y^x;ranks=[A.rank(A.rows(y)),A.rank(A.rows(z))]
   nil=[v for v in (y,z)if not any(A.mul(A.mat(v),A.mat(v)))]
   if nil:
    assert len(nil)==1 and sorted(ranks)==[4,6];kind='FLAG_REG';flag=nil[0]
    assert x in A.radical(flag)
   elif ranks==[6,6]:kind='REG_REG';flag=None
   else:assert ranks==[4,4];kind='SEM_SEM';flag=None
   h=rank1_mask(u);assert matrix(h)==[u if u>>i&1 else 0 for i in range(3)]
   for p,q in product(range(8),repeat=2):assert pair_value(matrix(h),p,q)==(dot(p,u)&dot(q,u))
   points.append({'quotient_input':u,'physical_pair':[y,z],'contraction_ranks':ranks,'kind':kind,'FLAG_input':flag,'rank1_form_mask':h});kinds[kind]+=1
  assert kinds==Counter(FLAG_REG=3,REG_REG=1,SEM_SEM=3)
  flags=[r['FLAG_input']for r in points if r['kind']=='FLAG_REG'];assert xor(flags)==x
  reg=next(r for r in points if r['kind']=='REG_REG')
  actual.append({'SEM_input':x,'quotient_basis3':Q,'radical_basis4':Q+[x],'all7_rank1_physical_cases':points,'excluded_REG_rank1_mask':reg['rank1_form_mask'],'remaining_symmetric_form_masks':[h for h in range(1,64)if h!=reg['rank1_form_mask']]})
 assert len(actual)==28
 counts=[];retained=[]
 for ea,ec,a,c in product(range(2),range(2),range(14),range(14)):
  if a<(7 if ea else 6)or c<(7 if ec else 6)or a+c>13:continue
  if ea==ec==0:
   assert (a,c)in[(6,6),(6,7),(7,6)]
   ra=a-1;rc=c-1;unused=13-a-c;cap=ra+rc-4+unused;assert cap==7
   counts.append({'outside_FLAG_bits':[ea,ec],'inside_counts':[a,c],'kind':'FULL_SELECTED_SPAN_AT_MOST7','active_selected_rank_upper':[ra,rc],'unused_J_slots':unused,'common_image_dimension':4,'selected_full_span_upper':cap})
  else:
   assert ea!=ec and (a,c)==((7,6)if ea else(6,7))
   row={'outside_FLAG_bits':[ea,ec],'inside_counts':[a,c],'kind':'RETAINED','outside_difference_FLAG_bit':1};counts.append(row);retained.append(row)
 assert len(counts)==5 and len(retained)==2
 deps={}
 for name in ['semisimple_near5_thirteen_fullspan18','semisimple_near5_thirteen_balanced_ten_normal_forms18','flag_near5_exclusion18','flag_slack_lines18']:
  for filename in ('data.json','verify.py'):
   f=P/name/filename;deps[str(f.relative_to(ROOT))]=sha(f)
 deps[str(helper.relative_to(ROOT))]=HELPER
 return {'scope':'binary necessary63 symmetric-H cover for balancedSEM13; atpoint10 excludeREG rank1; FLAG rank1 refinement conditionalonanalyticFLAGno5/live14; no branchnegative','source_sha256':sha(HERE/'verify.py'),'dependencies':deps,'formal_quadratic_monomials':['Z0^2','Z1^2','Z2^2','Z0*Z1','Z0*Z2','Z1*Z2'],'formal_squares_reduced':False,'all63_symmetric_forms':forms,'all28_actual_SEM_rank1_calibrations':actual,'all_rank1_FLAG_scalar_cases_after_floor_and_disjointness':counts,'rank1_FLAG_retained_cases':retained,'generic_selected_full_rank':8,'selected_J_size':13,'selected_full_kernel_dimension':5,'formal_quadratic_coefficient_rows':6,'nonzero_form_exists_by_rank_nullity':True,'intrinsic_congruences_are_physical_transports':False,'zero_quotient_factors_retained':True,'full_factor_lifts_fixed':False,'FLAG_refinement_uses_analytic_FLAG_chain':True,'basic63_cover_uses_analytic_FLAG_chain':False,'REG_rank1_exclusion_uses_analytic_FLAG_chain':False,'solver_calls':0,'global_minimum_six_assumed':False,'whole_balanced_point10_excluded':False,'formal_composition_pending':True,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BALANCED_SEM13_NECESSARY63_QUADRATIC_FORMS_AND_RANK1_REFINEMENTS_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'symmetric_forms':63,'actual_SEM_inputs':28,'rank1_physical_cases':196,'formal_squares_reduced':False,'REG_rank1_cases_excluded':28,'FLAG_rank1_scalar_retained':2,'FLAG_refinement_conditional_on_analytic_FLAG_chain':True,'whole_point10_excluded':False,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
