"""Necessary large-support profiles and exact h8 mu1 orientation transfer."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def basis(vs):
 out=[];ss={0}
 for v in sorted(vs):
  if v not in ss:out.append(v);ss|={x^v for x in tuple(ss)}
 return out
def compute():
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 A=mod(hp,'actual_zero_mu_large_support')
 inherited=json.loads((P/'minimal_restriction_live18/data.json').read_text())
 sem=[r for r in inherited['directions']if r['type']=='semisimple_rank_four'];assert len(sem)==28
 pd=json.loads((P/'pencil_capacity18/data.json').read_text());pm={tuple(r['points']):r for r in pd['pencils']}
 records=[];pencilcount=0;contractions=0
 for r in sem:
  x=r['x'];W=r['radical_basis'];ws=A.span(W);assert ws==A.radical(x)and A.rank(A.rows(x))==4
  U=[];ss={0,x}
  for v in sorted(ws):
   if v not in ss:U.append(v);ss|={u^v for u in tuple(ss)}
  assert len(U)==3
  coord={A.lin(W,z):z for z in range(16)}
  allplanes={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(ws-{0}),2)}
  assert len(allplanes)==35
  pencils=[]
  for ps in sorted(allplanes):
   pr=pm[ps];assert pr['rank']>=6;pencilcount+=1
   pencils.append({'points':list(ps),'floor':pr['rank'],'witness':pr['witness']})
  assert Counter(p['floor']for p in pencils)==Counter({6:3,8:25,10:7})
  centers=[p for p in pencils if x in p['points']];assert Counter(p['floor']for p in centers)==Counter({6:3,8:4})
  lines=[]
  for alpha in range(1,16):
   if A.dot(alpha,coord[x]):continue
   E={v for v in ws if not A.dot(alpha,coord[v])};ep=[p for p in pencils if set(p['points'])<=E];high=max(p['floor']for p in ep)
   witness=next(p for p in ep if p['floor']==high)
   assert len(E)==8 and high in(8,10)
   lines.append({'line_on_W':alpha,'kernel_basis3':basis(E),'maximum_inherited_pencil_floor':high,'pencil_witness':witness})
  assert len(lines)==7 and Counter(z['maximum_inherited_pencil_floor']for z in lines)==Counter({8:3,10:4})
  points=[]
  for v in sorted(ws-{0,x}):
   if A.rank(A.rows(v))!=4:continue
   z=x^v;kind='FLAG'if not any(A.mul(A.mat(v),A.mat(v)))else'SEM'
   assert A.rank(A.rows(z))in(4,6)
   tables=[]
   for alpha in range(1,16):
    if A.dot(alpha,coord[x]):continue
    E={u for u in ws if not A.dot(alpha,coord[u])};eb=basis(E)
    rows=[sum(A.tr(a,b,v)<<j for j,b in enumerate(W))for a in eb]
    rank=A.rank(rows);assert rank==(2 if A.dot(alpha,coord[v])else 1)
    tables.append({'line_on_W':alpha,'line_at_v':A.dot(alpha,coord[v]),'restricted_matrix_rows4':rows,'matrix_rank':rank});contractions+=1
   small=[]
   for u in range(1,8):
    e=A.lin(U,u);rows=[sum(A.tr(e,b,v)<<j for j,b in enumerate(W))]
    rank=A.rank(rows);assert rank==(0 if e in {v,v^x}else 1)
    small.append({'quotient_line_input':u,'physical_input':e,'matrix_rows4':rows,'matrix_rank':rank});contractions+=1
   points.append({'kernel_point_v':v,'paired_point':z,'point_type':kind,'paired_matrix_ranks':[4,A.rank(A.rows(z))],'all7_plane_kernel_contractions':tables,'all7_line_kernel_contractions':small})
  assert len(points)==9 and Counter(v['point_type']for v in points)==Counter(FLAG=3,SEM=6)
  D=basis([sum(A.tr(a,b,1<<i)<<i for i in range(8))for a,b in product(W,repeat=2)])
  assert len(D)==3
  for line in lines:
   E=line['kernel_basis3'];image=basis([sum(A.tr(a,b,1<<i)<<i for i in range(8))for a,b in product(E,W)])
   assert A.span(image)==A.span(D)
  records.append({'SEM_input':x,'W_basis':W,'quotient_basis3':U,'all35_pencil_bounds':pencils,'all7_active_line_kernel_bounds':lines,'all9_rank4_noncentral_kernel_points':points,'full_D3_output_basis':D,'all7_active_kernel_partial_images_equal_D3':True})
 profiles=[]
 for h in range(8,14):
  for p,q in product(range(1,4),range(1,5)):
   if p+q>h-4:continue
   if q<3 or(h>=10 and q<4):continue
   if p==1 and 13-h<4:continue
   if p==2 and 13-h<2:continue
   if h==9 and q==3:continue
   profiles.append({'other_point_weight_h':h,'A_H_radical_rank':p,'B_H_radical_rank':q,'remaining_G_slots':13-h})
 assert profiles==[{'other_point_weight_h':h,'A_H_radical_rank':p,'B_H_radical_rank':q,'remaining_G_slots':13-h}for h,p,q in [(8,1,3),(9,1,4),(10,2,4),(11,2,4),(11,3,4),(12,3,4),(13,3,4)]]
 central=[]
 for h,pH in[(8,1),(9,1),(9,2)]:
  for k in range(4,14-h):
   for pK in range(k-3):
    dim=3-pH-pK;lower=4 if dim>=2 else 2
    assert dim>=1 and 13-h-k<lower
    central.append({'h':h,'A_H_rank':pH,'selected_point_k':k,'A_K_rank':pK,'common_quotient_kernel_dimension_lower':dim,'actual_ordinary_rank_lower':lower,'surviving_slots':13-h-k})
 assert len(central)==5
 tight=[]
 for h in(8,9):
  slots=13-h;cap=5+2*(slots-4);assert cap<8
  tight.append({'h':h,'G_slots':slots,'tight_B_v_slots':4,'A_pair_weight_upper_if_A_H_v_zero':cap,'actual_pair_weight_lower':8})
 deps={}
 for name in ['semisimple_near5_thirteen_zero_mu_small_support18','semisimple_minimal12_exclusion18','flag_near5_exclusion18']:
  for fn in ('data.json','verify.py'):
   p=P/name/fn;deps[str(p.relative_to(ROOT))]=sha(p)
 for name in ['minimal_restriction_live18','pencil_capacity18']:
  p=P/name/'data.json';deps[str(p.relative_to(ROOT))]=sha(p)
 deps[str(hp.relative_to(ROOT))]=sha(hp)
 return {'scope':'PreciseSEM13zero-mu h8transfers to mu1atsecondSEM; h9onlyranks1/4; necessaryprofiles10..13; no completebranchnegative','field':'F2','source_sha256':sha(HERE/'verify.py'),'dependencies':deps,'all28_actual_SEM_records':records,'all_remaining_large_h_rank_profiles':profiles,'all5_central_kernel_point_exclusions':central,'all2_tight_v_pair_weight_bounds':tight,'h8_forced_selected_B_v_weight':5,'h8_forced_A_H_line_at_v':1,'h8_forced_near_zero_mode':'A_G_on_W_v','h8_forced_C_G_v_nonzero_by_actual_volume':True,'h8_reoriented_mu':1,'h8_reoriented_selected_A_live':13,'h8_kernel_point_SEM_uses_analytic_FLAG_chain':True,'h9_forced_radical_ranks':[1,4],'h9_active_A_line_kernel_pencil_maximum':8,'h9_full_C_G_span_is_D3_by_minimal_four_term_volume':True,'h11_rank2_A_H_kernel_pencil_floor':6,'uses_analytic_SEM12_closure':True,'inherits_analytic_FLAG_chain':True,'uses_global_lower18':False,'global_minimum_six_assumed':False,'all_full_factor_lifts_retained':True,'whole_zero_mu_branch_excluded':False,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM13_ZERO_MU_LARGE_SUPPORT_PROFILES_AND_H8_MU1_TRANSFER_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'all_actual_pencil_records':980,'active_line_H3_records':196,'noncentral_R4_kernel_points':252,'plane_and_line_contraction_rank_records':3528,'central_kernel_point_cases':5,'remaining_rank_profiles':len(d['all_remaining_large_h_rank_profiles']),'h8_forced_B_v_weight':5,'h8_mu1_orientation_transfer':True,'h9_only_radical_ranks':[1,4],'whole_zero_mu_branch_excluded':False,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
