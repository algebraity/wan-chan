"""Universal actual paired point floors from full original P3 and G relations."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PD='b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9';PS='c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];ss={0}
 for v in vs:
  if v not in ss:bs.append(v);ss|={v^w for w in tuple(ss)}
 return bs
def compute():
 pp=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_pair_form18';hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py'
 pins={str((pp/'data.json').relative_to(ROOT)):PD,str((pp/'verify.py').relative_to(ROOT)):PS,str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('paired_point_graph',gp);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('paired_point_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=read(pp/'data.json');cases=[];census=Counter()
 for geo in d['all196_actual_physical_coordinate_cases']:
  x=geo['SEM_center_x'];u,v=geo['physical_U_mod_x_basis'];qpoints={1:u,2:v,3:u^v}
  for kappadir,q,alpha,c in product(range(1,4),range(1,4),range(2),range(2)):
   y=qpoints[q];z=x^y;ry=len(basis(A.rows(y)));rz=len(basis(A.rows(z)));R=ry+rz;delta=int(kappadir==q);assert R in(8,10,12)
   apoint=[ry+alpha+delta,rz+1-alpha+delta];cpoint=[ry+c+delta,rz+1-c+delta];paired=R+1+2*delta
   assert sum(apoint)==sum(cpoint)==paired
   amin=(paired-5+1)//2;cmin=(paired-8+1)//2
   assert amin==R//2-2+delta and cmin==R//2-3+delta
   assert min(g for g in range(9)if 5+2*g>=paired)==amin
   assert min(g for g in range(9)if 8+2*g>=paired)==cmin
   for g in range(9):
    assert (5+2*g>=paired)==(g>=amin);assert (8+2*g>=paired)==(g>=cmin)
   cases.append(dict(SEM_center_x=x,physical_U_mod_x_basis=[u,v],distinguished_kappa_direction=kappadir,paired_direction=q,physical_y=y,physical_z=z,actual_ranks_y_z=[ry,rz],independent_alpha_y_bit=alpha,independent_c_y_bit=c,independent_full_B_relation_counts_A_y_z=[alpha+delta,1-alpha+delta],independent_full_B_relation_counts_C_y_z=[c+delta,1-c+delta],point_A_lower=apoint,point_C_lower=cpoint,paired_A_and_C_lower=paired,original_AG_paired_direction_weight_lower=amin,original_CG_paired_direction_weight_lower=cmin))
   census[str(R)+'_'+str(delta)]+=1
 assert len(cases)==7056
 relations=[];Pword=(1<<2)|(1<<3)|(1<<4)
 for k in range(1,256):
  if k.bit_count()<2:continue
  kw=k<<10;assert Pword&kw==0 and len(span([Pword,kw]))==4
  relations.append(dict(original_P3_relation_word18=Pword,original_G_kappa_word8=k,original_G_relation_word18=kw,full_original_relations_independent=True))
 assert len(relations)==247
 support={'original_I5':list(range(5)),'original_P3':list(range(2,5)),'original_L2':[0,1],'original_H5':list(range(5,10)),'original_G8':list(range(10,18))}
 assert set(sum((support[k]for k in['original_I5','original_H5','original_G8']),[]))==set(range(18))
 return dict(scope='Universal original P3 plus kappa paired A/C point lower bounds in all precise point8 P3H5 active(2,2), including zero-k with independent alpha,c; not an exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  exact_original_slot_roles=support,all7056_actual_independent_role_and_point_cases=cases,actual_rank_pair_delta_census=dict(census),all247_original_full_relation_supports=relations,
  exact_first_paired_support_identity='5+2*wt(A_G(q))',exact_third_paired_support_identity='8+2*wt(C_G(q))',universal_AG_lower_formula='(rank(q)+rank(q+x))/2-2+delta_kappa',universal_CG_lower_formula='(rank(q)+rank(q+x))/2-3+delta_kappa',
  original_alpha_and_c_kept_independent=True,zero_k_stratum_included=True,all_original_full_factor_relations_used_not_only_projections=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_UNIVERSAL_PAIRED_POINT_LOWER_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_original_role_point_cases=7056,original_independent_relation_supports=247,seconds=time.monotonic()-st,zero_k_included=True,branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
