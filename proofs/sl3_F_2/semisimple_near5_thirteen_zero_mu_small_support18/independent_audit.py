"""Independent actual volume/pencil, raw determinant and support-case audit."""
from pathlib import Path
from itertools import product, combinations, permutations
import importlib.util, hashlib, json, time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c';SOURCE='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def planes(points):return {tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(set(points)-{0}),2)if a^b in points}
def poly_multiply(a,b):
 # Rectangular exponent positions retain all formal squares and cubes.
 out=0
 for i in range(16):
  if a>>i&1:
   x,y=divmod(i,4)
   for j in range(16):
    if b>>j&1:
     u,v=divmod(j,4);assert x+u<4 and y+v<4;out^=1<<(4*(x+u)+y+v)
 return out
def form(mask):return (1<<4 if mask&1 else 0)^(1<<1 if mask&2 else 0)
def monomials(p):return [[i//4,i%4]for i in range(16)if p>>i&1]
def det(m0,m1):
 out=0
 for pi in permutations(range(3)):
  p=1
  for i,j in enumerate(pi):p=poly_multiply(p,form(m0[i][j]|(m1[i][j]<<1)))
  out^=p
 return out
def volume(a,b,c):return sum((a>>p[0]&1)*(b>>p[1]&1)*(c>>p[2]&1)for p in permutations(range(3)))%2
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 A=mod(hp,'independent_zero_mu_actual');d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 assert sha(P/'semisimple_minimal12_exclusion18/data.json')=='025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945'
 pc=json.loads((P/'pencil_capacity18/data.json').read_text());pm={tuple(r['points']):r for r in pc['pencils']}
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=d['all28_actual_SEM_records'];assert len(records)==28 and {r['SEM_input']for r in records}==sem
 imagechecks=avoiding=hyper=nonzero=multiplicity=0
 for r in records:
  x=r['SEM_input'];W=r['W_basis'];U=r['quotient_basis'];eta=r['three_full_output_covectors'];ws=A.span(W)
  assert len(W)==A.rank(W)==4 and ws==A.radical(x)
  assert len(U)==3 and A.rank([x]+U)==4 and A.span([x]+U)==ws and x not in A.span(U)
  assert eta==[sum(A.tr(U[i],U[j],1<<k)<<k for k in range(8))for i,j in [(1,2),(0,2),(0,1)]]and A.rank(eta)==3
  for a,b in product(range(16),repeat=2):
   u=A.lin([x]+U,a);v=A.lin([x]+U,b);output=sum(A.tr(u,v,1<<i)<<i for i in range(8))
   expected=A.lin(eta,sum(volume(a>>1,b>>1,1<<i)<<i for i in range(3)))
   assert output==expected;imagechecks+=1
  expected_planes={p for p in planes(ws)if x not in p};av=r['all28_avoiding_pencils']
  assert len(expected_planes)==len(av)==28 and {tuple(z['points'])for z in av}==expected_planes
  for z in av:
   p=pm[tuple(z['points'])];assert z['lower']==p['rank']in(8,10)and z['witness']==p['witness'];avoiding+=1
  coords={A.lin(W,v):v for v in range(16)};hs=r['all8_avoiding_hyperplane_rank10_witnesses'];assert len(hs)==8
  assert {z['normal_on_W']for z in hs}=={q for q in range(1,16)if A.dot(q,coords[x])}
  for z in hs:
   q=z['normal_on_W'];space={v for v in ws if not A.dot(q,coords[v])};ps=tuple(z['rank10_pencil'])
   assert len(space)==8 and x not in space and set(ps)<=space
   assert pm[ps]['rank']==10 and pm[ps]['witness']==z['witness'];hyper+=1
  # Every nonzero selected quotient covector has an avoiding plane in its
  # kernel, including q(x)=0; odd q also has its complete H3 witness.
  for q in range(1,16):
   space={v for v in ws if not A.dot(q,coords[v])}
   assert any(set(ps)<=space for ps in expected_planes);multiplicity+=1
  qq={A.lin(U,v):v for v in range(8)};wits=r['all49_two_plane_nonzero_volume_witnesses']
  expect={(a,b)for a,b in product(planes(range(8)),repeat=2)}
  assert len(wits)==49 and {(tuple(z['first_quotient_plane']),tuple(z['second_quotient_plane']))for z in wits}==expect
  for z in wits:
   a,b,c=z['first_input'],z['second_input'],z['third_input']
   assert qq[a]in z['first_quotient_plane']and qq[b]in z['second_quotient_plane']
   assert z['actual_value']==A.tr(a,b,c)==1;nonzero+=1
 formal=d['formal_Alt3_rank_certificates'];ps=formal['all7_first_plane_restrictions'];assert len(ps)==7 and {tuple(r['plane'])for r in ps}==planes(range(8))
 for r in ps:
  bs=r['basis'];assert A.span(bs)-{0}==set(r['plane'])and len(bs)==A.rank(bs)==2
  mats=[[[volume(a,1<<i,1<<j)for j in range(3)]for i in range(3)]for a in bs]
  assert mats==r['two_slice_matrices']
  rows=[sum(row[j]<<j for j in range(3))for m in mats for row in m]
  cols=[sum(m[i][j]<<i for i in range(3))for m in mats for j in range(3)]
  assert A.rank(rows)==A.rank(cols)==3 and r['both_other_flattening_ranks']==[3,3]
  assert det(*mats)==0 and r['formal_determinant_monomials']==[]and r['ordinary_rank_lower']==4
 prod=formal['all27_nonzero_form_products'];assert len(prod)==27 and {tuple(r['linear_form_masks'])for r in prod}==set(product(range(1,4),repeat=3))
 for r in prod:
  p=1
  for a in r['linear_form_masks']:p=poly_multiply(p,form(a))
  assert p and monomials(p)==r['formal_product_monomials']
 assert monomials(poly_multiply(poly_multiply(form(1),form(2)),form(3)))==formal['binary_point_vanishing_control_XY_XplusY_monomials']==[[1,2],[2,1]]
 lines=formal['all7_first_line_restrictions'];assert len(lines)==7 and {r['first_input']for r in lines}==set(range(1,8))
 for r in lines:
  rows=[sum(volume(r['first_input'],1<<i,1<<j)<<j for j in range(3))for i in range(3)]
  assert rows==r['actual_rows']and A.rank(rows)==r['matrix_rank']==2
 assert formal['squares_reduced']is False
 case=d['scalar_case_cover'];five=[];seven=[]
 for k in range(4,9):
  for p,q in product(range(4),repeat=2):
   if p<1 or p+q>k-4 or(k>=6 and q<1):continue
   if p<=2:lower=4 if p==1 else 2;why='first_factor_kernel_Alt3';assert 8-k<lower
   else:assert(k,p,q)==(8,3,1);lower=1;why='two_quotient_planes_have_nonzero_volume'
   five.append({'selected_k':k,'A_K_W_rank':p,'C_K_W_rank':q,'remaining_R_slots':8-k,'contradiction':why,'required_rank_lower':lower})
 for k in range(4,7):
  for p,q in product(range(4),repeat=2):
   if p+q>k-4 or(k>=6 and q<1):continue
   lower=4 if p==0 else 2;assert p<=1 and 6-k<lower
   seven.append({'selected_k':k,'A_K_W_rank':p,'C_K_W_rank':q,'A_H_plus_A_K_rank_upper':1+p,'remaining_R_slots':6-k,'required_Alt3_rank_lower':lower})
 assert five==case['weight5_after_zero_qx_and_defect']and seven==case['weight7_after_B_H_rank2_and_k_at_most6']
 assert any(r['A_K_W_rank']==0 for r in seven)
 assert case['weight6_positive_rank_pairs']==[{'A_H_W_rank':1,'B_H_W_rank':1}]
 assert case['weight7_positive_rank_pairs']==[{'A_H_W_rank':p,'B_H_W_rank':q}for p,q in product(range(1,4),repeat=2)if p+q<=3]
 assert d['excluded_other_point_weights']==[4,5,6,7]and d['selected_W_covector_multiplicity_upper']==5 and d['selected_W_covector_multiplicity_upper_if_qx_one']==3
 assert d['uses_analytic_SEM12_closure']and d['inherits_analytic_FLAG_no5']and not d['uses_global_lower18']and not d['global_minimum_six_assumed']and d['zero_and_repeated_full_factors_allowed']and d['solver_calls']==0
 assert mod(HERE/'verify.py','zero_mu_primary_roundtrip').compute()==d
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_SEM13_ZERO_MU_OTHER_POINT_LOWER8_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'full_output_quotient_pair_checks':imagechecks,'complete_avoiding_pencils':avoiding,'complete_avoiding_H3_rank10_witnesses':hyper,'all_nonzero_q_multiplicity_kernel_checks':multiplicity,'two_plane_nonzero_volume_witnesses':nonzero,'formal_alt3_determinants':7,'formal_nonzero_linear_products':27,'squares_reduced':False,'weight5_rank_cases':len(five),'weight7_rank_cases_including_A_K_zero':len(seven),'analytic_SEM12_master_premise_explicit':True,'arbitrary_two_fives_balanced_corollary':False,'all_original_full_lifts_retained':True,'primary_normal_roundtrip_pass':True,'primary_receipt_unchanged':True,'solver_calls':0,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
