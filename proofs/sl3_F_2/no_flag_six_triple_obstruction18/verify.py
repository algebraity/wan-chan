"""Exact moment identities and small complete affine-cube geometry."""
from pathlib import Path
from fractions import Fraction as F
import hashlib,importlib.util,itertools,json,math,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);q=importlib.util.module_from_spec(s);s.loader.exec_module(q);return q
A=module('ActualPacked',ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py')
I=module('StaticAutomorphisms',ROOT/'proofs/sl3_F_2/triangle_free_code_point_cover18/independent_audit.py')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def kraw(n,j,w):return sum((-1)**h*math.comb(w,h)*math.comb(n-w,j-h) for h in range(max(0,j-(n-w)),min(j,w)+1))
def main():
 dep=ROOT/'proofs/sl3_F_2/residual_triangle_gap18/data.json';D=json.loads(dep.read_text());sem=set(D['semisimple_points']);allowed=D['allowed_covectors']
 mixed={x for e in D['eligible_no_flag_planes'] if sum(y in sem for y in e)==2 for x in e if x not in sem};assert len(mixed)==126
 order3={x for x in range(1,256) if A.mul(A.mul(A.actual(x),A.actual(x)),A.actual(x))==273};assert len(order3)==56
 regular={int(x) for x in D['eligible_vertex_degrees'] if int(x) not in sem};assert regular-mixed==order3
 bounds=[]
 for m in range(129):
  q,r=divmod(5*m,17);sq=(17-r)*q*q+r*(q+1)*(q+1);assert sq>=m*m+12*m-74
  bounds.append({'m':m,'balanced_square_sum':sq,'pair_lower':max(0,(sq-m*m-4*m+1)//2)})
 profiles=D['selected_column_class_profiles'];caps=[sum(n*v for n,v in zip(row,(12,13,14))) for row in profiles];assert caps==[222,223,224]
 enums=[]
 for t in (0,1):
  E={0:1,6:36+t,8:117-4*t,10:36+6*t,12:66-4*t,14:t};assert sum(E.values())==256 and sum(w*n for w,n in E.items())==2304
  B=[sum(n*kraw(18,j,w) for w,n in E.items())//256 for j in range(19)]
  assert all(sum(n*kraw(18,j,w) for w,n in E.items())==256*B[j] for j in range(19))
  assert B[1:4]==[0,0,0] and B[4]==t
  enums.append({'t':t,'primal':E,'dual':B})
 M=[128,1216,5440,15232]
 for r,d in itertools.product((0,1),repeat=2):
  value=20*M[0]-F(89,16)*M[1]+F(9,8)*M[2]-F(1,8)*(M[3]+16*r);assert value==12-2*r
 N12=[q['covector'] for q in allowed if q['flag_and_sem_count']==12];assert len(N12)==42 and 6 in N12
 canonical=sorted(x for x in order3 if not A.dot(6,x));assert len(canonical)==24
 independents=0
 for v in itertools.combinations(canonical,4):
  a,b,c,d=v
  if a^b^c^d==0:continue
  independents+=1;dirs=[a^b,a^c,a^d];cube={a^x for x in A.span(dirs)};assert len(cube)==8 and not cube<=set(canonical)
 maps=I.G.actual_automorphisms();transports=[]
 for q in N12:
  index=next(j for j,g in enumerate(maps) if sum(A.dot(6,g[i])<<i for i in range(8))==q)
  g=list(maps[index]);assert len(A.span(g))==256
  def act(x):
   y=0
   for i,v in enumerate(g):
    if x>>i&1:y^=v
   return y
  assert {act(x) for x in order3}==order3
  assert all(A.dot(q,x)==A.dot(6,act(x)) for x in range(256))
  transports.append({'covector':q,'images':g,'provider_index':index})
 out={'scope':'Selected minimum6/noflag6/any6triple impossible; oddsem6 branch open','source_residual_gap_sha256':sha(dep),'order3_points':sorted(order3),'excluded_regular_points_with_two_sem_neighbors':sorted(mixed),'coordinate_pair_bound':bounds,'column_class_caps':[12,13,14],'profile_total_incidence_caps':caps,'A6_upper':37,'possible_even_enumerators':enums,'conditional_moments':M,'conditional_incidence_identity':'m=12-2*r+d','canonical_class12_covector':6,'canonical_order3_annihilator_points':canonical,'four_subsets_checked':math.comb(24,4),'affinely_independent_four_subsets':independents,'affine_cube_hits':0,'class12_covector_transports':transports,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 report={'status':'NO_FLAG_SIX_TRIPLE_OBSTRUCTION_FINITE_DATA_VERIFIED','A6_upper':37,'remaining_even_cases':2,'cube_four_subsets':math.comb(24,4),'independent_four_subsets':independents,'covector_transports':42,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'lean_pending':True,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
