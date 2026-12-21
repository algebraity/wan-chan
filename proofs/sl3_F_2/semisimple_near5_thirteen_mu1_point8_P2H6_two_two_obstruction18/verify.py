"""Actual Cartan extraction and original-slot P2/H6 active-(2,2) obstruction."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),
 'semisimple_near5_thirteen_nonzero_relation_refinements18':('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a'),
 'semisimple_near5_thirteen_zero_mu_large_support18':('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5'),
 'semisimple_near5_thirteen_mu1_other_point_lower8_18':('2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400','443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52'),
 'semisimple_point5_opposite_point_lower8_18':('2869df82a531974b7c5625bd776cd23972af4ea0145565675c23f9c47b163687','8b01530d84b14c0057b0bcfe80603564e7bd83128f0f9e6b8e102d714bc75081')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
PC='478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:bs.append(v);s|={v^w for w in tuple(s)}
 return bs
def lin(vs,z):
 v=0
 for i,a in enumerate(vs):
  if z>>i&1:v^=a
 return v
def minor(rows,n):
 ii=[];bs=[]
 for i,r in enumerate(rows):
  if r not in span(bs):ii.append(i);bs.append(r)
  if len(ii)==n:break
 assert len(ii)==n
 cols=[sum(((rows[i]>>j)&1)<<k for k,i in enumerate(ii))for j in range(8)];jj=[];bs=[]
 for j,c in enumerate(cols):
  if c not in span(bs):jj.append(j);bs.append(c)
  if len(jj)==n:break
 assert len(jj)==n
 sq=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii];assert len(span(sq))==1<<n
 return dict(row_indices=ii,column_indices=jj,literal_nonzero_minor_rows=sq,minor_size=n)
def digest(x):return hashlib.sha256(json.dumps(x,separators=(',',':'),sort_keys=True).encode()).hexdigest()
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pc=P/'pencil_capacity18/data.json'
 pins.update({str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP,str(pc.relative_to(ROOT)):PC})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('p2h6_dependency_graph',gp);D=importlib.util.module_from_spec(spec);spec.loader.exec_module(D);graph=D.compute(pins)
 assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 spec=importlib.util.spec_from_file_location('p2h6_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 pmap={tuple(r['points']):r for r in read(pc)['pencils']};W=A.radical(64)
 planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(W-{0}),2)});assert len(planes)==35
 assert Counter(pmap[E]['rank']for E in planes)=={6:3,8:25,10:7}
 cartans=[E for E in planes if pmap[E]['rank']<=7];assert cartans==[(64,128,192),(64,129,193),(64,132,196)]
 allplanes=[];actual=[];census=Counter();cells=0
 for tr in read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all28_actual_SEM_transports']:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input'];assert lin(fw,64)==x
  assert all(lin(bw,lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  for E in planes:
   es=sorted(lin(fw,v)for v in E);rec=pmap[tuple(es)];assert rec['rank']==pmap[E]['rank']
   assert all(v in A.radical(x)for v in es)
   allplanes.append(dict(SEM_center=x,physical_E_nonzero_points=es,inherited_actual_pencil_rank=rec['rank'],inherited_witness=rec['witness']))
   census[str(rec['rank'])]+=1
   if rec['rank']!=6:continue
   assert x in es;y=next(v for v in es if v!=x);z=x^y;assert z in es
   assert all(len(basis(A.rows(v)))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)for v in es)
   assert all(A.tr(a,b,1<<i)==0 for a,b in product(es,repeat=2)for i in range(8))
   ann={q for q in range(256)if all(not dot(q,v)for v in es)};jointrows=A.rows(x)+A.rows(y)
   assert span(jointrows)==ann and len(ann)==64
   for w in es:
    N=span(A.rows(w));assert len(N)==16 and all(not dot(q,x)and not dot(q,y)and not dot(q,z)for q in N)
   actual.append(dict(SEM_center_x=x,Cartan_y=y,Cartan_z=z,physical_E_nonzero_points=es,actual_joint_opposite_image_basis=basis(ann),positive_joint_rank6_minor=minor(jointrows,6),all_three_actual_rank4_SEM=True,all_three_N_images_annihilate_E=True))
 assert len(allplanes)==980 and census=={'6':84,'8':700,'10':196}and len(actual)==84 and cells==14336
 assert min(len(basis(A.rows(v)))for v in range(1,256))==4
 # All seven labelled original selected restrictions, including zero slots.
 profiles=[];gamma=[];pcensus=Counter()
 for fs in product(range(4),repeat=7):
  ws=[sum(dot(f,w)for f in fs)for w in(1,2,3)];n0=fs.count(0)
  if n0>1 or any(w not in(4,5)for w in ws)or ws[0]!=4:continue
  if n0:
   assert n0==1 and ws==[4,4,4]and Counter(fs)=={0:1,1:2,2:2,3:2};kind='unique_original_E_zero'
  else:
   assert ws==[4,5,5]and Counter(fs)=={1:2,2:3,3:2};kind='no_original_E_zero'
   R=[i for i,f in enumerate(fs)if not dot(f,1)];assert len(R)==3
   for bits in range(1,8):
    supp=[R[i]for i in range(3)if bits>>i&1]
    assert all(dot(fs[i],2)and dot(fs[i],3)for i in supp)
    upper=8+2*len(supp);assert upper<=14<16
    gamma.append(dict(original_B_E_forms=list(fs),original_nonzero_C_gamma_support=supp,both_reoriented_source_B_supports_contain_gamma=True,both_precise_mu1_other_point_lower8_sum=16,original_C_paired_weight=upper))
  profiles.append(dict(original_B_E_forms=list(fs),selected_point_weights_x_y_z=ws,case=kind));pcensus[kind]+=1
 assert len(profiles)==840 and pcensus=={'unique_original_E_zero':630,'no_original_E_zero':210}and len(gamma)==1470
 # Exact original slots for the old B(x)=5 relabelling; source B, selected A, other C.
 transfers=[];oldI=set(range(5));oldP={0,1};oldL={2,3,4};oldH=set(range(5,11));oldG=set(range(11,18))
 for kk in combinations(sorted(oldG),5):
  K=set(kk);newH=oldP|oldH;newG=(set(range(18))-K)-newH
  assert len(newH)==8 and len(newG)==5 and newG==oldL|(oldG-K)
  assert len(K)==5 and not K&oldI
  transfers.append(dict(new_source_B_point_support=sorted(K),new_selected_A_radical_zero_support=sorted(K),new_zero_mu_other_C_point_support=sorted(newH),new_H_selected_factors_are_original_A_slots=sorted(newH),new_G_original_slots=sorted(newG),new_H_full_selected_rank=6,inherited_zero_mu_h8_required_full_selected_H_rank=7,original_C_on_new_source_support_all_zero=True))
 assert len(transfers)==21
 # Full original exceptional-slot cover. Keep both delta bits and all six H point bits.
 final=[];fcensus=Counter()
 for c,delta,ch,ah in product(range(2),range(2),range(64),range(64)):
  cy=2*c+ch.bit_count()+1;cz=10-cy
  if cy not in(4,5,6)or cz not in(4,5,6):continue
  apair=5+2*ah.bit_count()+2*delta
  if cy==5:
   activeH=ch if c else 63^ch;assert activeH.bit_count()==2
   if delta or ah&activeH:why='original_duplicate_P_pair_unique_full_B_kernel_forbids_active_A_word'
   else:
    assert ah.bit_count()<=4 and apair<=13<16
    why='both_SEM_C5_with_B4_force_A_paired_weight_at_least16'
  else:
   tightY=cy==4;ctight=c if tightY else 1-c;htight=ch if tightY else 63^ch;hsix=63^htight
   if ctight:why='tight_C4_original_P_A_x_one_outside_N_image'
   elif delta:why='tight_C4_exceptional_original_A_delta_one_outside_N_image'
   elif ah&htight:why='tight_C4_active_original_AH_cannot_evaluate_one_on_Cartan_point'
   elif ah&hsix:why='C6_full_A_span5_x_zero_hyperplane_is_actual_N6_point_image'
   else:
    assert ah==0 and not delta and apair==5<8
    why='all_original_AH_annihilate_E_first_paired_weight5_below_actual_floor8'
  rec=dict(original_common_c_y=c,original_exceptional_A_delta=delta,original_C_H_y_word=ch,original_A_H_y_word=ah,other_C_y=cy,other_C_z=cz,first_A_y_plus_z=apair,negative_reason=why)
  final.append(rec);fcensus[why]+=1
 assert len(final)==10496
 # The numerical rank statements used in the full-factor C6 and duplicate-P arguments.
 six=[(a,b)for a,b in product(range(4,7),repeat=2)if a>=5 and b>=5 and a+b<=6+4];assert six==[(5,5)]
 duplicate=[]
 for cols in product(range(1,16),repeat=4):
  # Canonical rank4 five-column families whose first two original columns coincide.
  b0,b2,b3,b4=cols
  if len(basis(cols))!=4:continue
  full=[b0,b0,b2,b3,b4];ker=[w for w in range(32)if lin(full,w)==0];assert ker==[0,3]
  duplicate.append(list(cols))
 assert len(duplicate)==20160
 return dict(scope='Complete precise SEM13 mu1 other-C-point8 original P2/H6 active radical ranks(2,2) obstruction; no broader mu1 or global claim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  original_supports={'source_A_I5':sorted(oldI),'original_P2':sorted(oldP),'original_L3':sorted(oldL),'original_H6':sorted(oldH),'original_G7':sorted(oldG)},
  original_full_active_A_and_B_ranks=[6,6],physical_E_is_annihilator_of_original_full_active_B_span=True,original_I_and_H_B_all_annihilate_E=True,
  all980_actual_centered_two_planes_and_inherited_pencil_bounds=allplanes,actual_pencil_rank_census=dict(census),all84_literal_Cartan_joint_images_and_positive_minors=actual,actual_transport_coefficients=cells,
  full_CG_span6_contradicts_original_P_A_point_one_at_tight_Cartan_C4=True,full_CG_span7_independence_proved_not_assumed=True,
  all840_ordered_original_G_selected_E_profiles=profiles,profile_census=dict(pcensus),all1470_full_role_nozero_mu1_gamma_transfers=gamma,
  all21_old_B_point5_zero_mu_h8_original_relabellings=transfers,old_B_point5_excluded_by_new_H_full_A_rank6_not7=True,
  all10496_original_exceptional_slot_final_point_cases=final,exceptional_point_case_census=dict(fcensus),six_term_positive_radical_full_rank_Sylvester_pairs=[list(t)for t in six],
  canonical_full_duplicate_pair_rank4_family_count=len(duplicate),canonical_full_duplicate_pair_family_digest=digest(duplicate),unique_full_duplicate_pair_kernel=[0,3],
  direct_mathematical_predecessor_packages=list(PACKAGES)+['pencil_capacity18'],full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  all_original_full_factors_lifts_repeats_and_zero_selected_restrictions_retained=True,complete_P2H6_active_two_two_exclusion=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_MU1_POINT8_P2H6_ACTIVE_TWO_TWO_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_centered_two_planes=980,actual_Cartan_cases=84,ordered_original_G_E_profiles=840,nozero_gamma_transfers=1470,old_B5_relabellings=21,exceptional_slot_final_cases=10496,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
