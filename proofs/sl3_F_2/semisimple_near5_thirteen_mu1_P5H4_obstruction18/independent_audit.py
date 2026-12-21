"""Separate original-slot/rank/physical-plane and actual GL3 composition audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={'verify.py':'65e2cf67803c97eedf6b55171c6569c50eea17f80a02ef5fab9e91528f38d33b','data.json':'bd57b40130ea1e71f687b47cafa7536638d2d5862175ee2df34a2279a38d5f57','README.md':'f621edbe7c32754173f5f4b92ab5f9a074828294bf5c0e77b1fab236b620ecb2'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('P5H4_separate_full_schema',ROOT/gp);ps,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('P5H4_separate_sparse_actual',ROOT/mp);T,_=M.actual()
 x=64;WB=[128,64,4,1];W=M.span(WB);N=M.ann(W);D=M.span([128,4,1]);AX=M.ann([x]);assert len(AX)==128 and N&D=={0}and M.span(list(N)+list(D))==AX
 # Descending physical pair enumeration; no image-rank domain filter.
 planes={tuple(sorted((a,b,a^b),reverse=True))for a in sorted(AX-{0},reverse=True)for b in sorted(AX-{0},reverse=True)if a>b};assert len(planes)==2667
 subject={tuple(sorted(r['full_original_AH_plane_nonzero_vectors'],reverse=True)):r for r in d['all2667_original_full_H_planes_and_completed_leaf_maps']};assert set(subject)==planes
 labels=['HIGHER_OTHER_C9_ACTIVE_FIRST_LINE','UNCONDITIONAL_ACTUAL_RESTRICTION_RANK10_LINE','UNCONDITIONAL_ACTUAL_RESTRICTION_RANK10_NON_D','ORIGINAL_COMMON_OUTSIDE_C_CANCELLATION'];census=Counter();ownsets={label:set()for label in labels};fulloddchecks=0
 for s in planes:
  space={0,*s};inter=M.rank(space&N);sw=[sum(M.dot(a,w)<<j for j,w in enumerate(WB))for a in s];sr=M.rank(sw);assert sr==2-inter
  label=labels[0]if inter==2 else labels[1]if inter==1 else labels[3]if space<=D else labels[2]
  r=subject[s];assert r['full_S_intersection_N_dimension']==inter and r['original_S_W_rank']==sr and r['original_C_active_first_rank']==1+sr and r['completed_original_factor_leaf']==label and r['original_G_slots']==9
  census[label]+=1;ownsets[label].add(s)
  for a5 in range(255,-1,-1):
   if not M.dot(a5,x):continue
   aw=sum(M.dot(a5,w)<<j for j,w in enumerate(WB));assert M.rank([aw]+sw)==1+sr
   assert all(M.rank([aw]+sw+[aw^z])==1+sr for z in M.span(sw));fulloddchecks+=1
 assert [census[label]for label in labels]==[35,840,1785,7]and census==d['full_original_S_plane_geometric_census']and fulloddchecks==341376
 leafnames=[('semisimple_AnnS2_radical_restriction_rank10_F2','all840_complete_actual_restrictions_and_quotient_covers',labels[1]),('semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2','all1785_complete_actual_restrictions_and_quotient_covers',labels[2]),('semisimple_near5_thirteen_mu1_P5H4_D2_common_C_obstruction18','all7_actual_contexts_and14_positive_contractions',labels[3])]
 cells=0;contexts=0
 for name,key,label in leafnames:
  leaf=json.loads((H.parent/name/'data.json').read_text());found=set()
  for c in leaf[key]:
   s=tuple(sorted(M.span(c['full_S_basis'])-{0},reverse=True));assert s in ownsets[label]and s not in found;found.add(s);ab=c['physical_AnnS_mod_x_basis'];assert len(ab)==5 and M.span([x]+ab)==M.ann(s)
   mw=c.get('physical_middle_W_basis',c.get('physical_W_basis'));assert M.span(mw)==W
   cols=[sum(((T[a][w]>>k)&1)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(mw))for k in range(8)];assert cols==c['all8_actual_third_slice_matrices20'];cells+=160;contexts+=1
  assert found==ownsets[label]
 assert cells==421120 and contexts==2632 and d['completed_leaf_literal_actual_coefficients_checked']==cells
 arithmetic=d['all60_original_H_and_defect_rank_arithmetic'];seen=set();survivors=[]
 for r in arithmetic:
  s,b,z=r['full_original_AH_rank'],r['original_BH_W_rank'],r['full_defect_rank'];seen.add((s,b,z));valid=z<=s and s+b<=4 and b>=2
  if valid:survivors.append([s,b,z])
  reason=r['conclusion'];assert {'DEFECT_NOT_IN_H_FIRST_IMAGE':z>s,'ORIGINAL_H_RELATION_SYLVESTER':s+b>4,'COMMON_H_LINE_FORCES_H3':b==1,'FORCED_S2_B2_D2':valid}[reason]
 assert seen==set(product(range(5),range(1,5),range(2,5)))and survivors==[[2,2,2]]and d['unique_necessary_full_H_rank_selected_H_rank_defect_rank']==[2,2,2]
 supports={tuple(r['original_H']):r for r in d['all715_original_inside_H_support_maps']};count=0
 for mask in range(1<<13):
  if mask.bit_count()!=4:continue
  h=tuple(5+i for i in range(13)if mask>>i&1);r=supports[h];ii=set(range(5));hh=set(h);gg=set(range(18))-ii-hh;assert r['original_I']==sorted(ii)and r['original_G']==sorted(gg)and r['original_C_x_active_slots']==sorted(ii|hh)and len(gg)==len(ii|hh)==9;count+=1
 assert count==len(supports)==715
 # Build the actual conjugation universe independently with descending packed
 # GL3 matrices; compare the primary maps as physical transformations.
 prim=[M.matrix_rows(v)for v in[2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(M.lin([p[j]for p in prim],v)for j in range(3))
 coords={matrix(v):v for v in range(256)};ident=(1,2,4);gl=[M.matrix_rows(v)for v in range(511,0,-1)if M.rank(M.matrix_rows(v))==3];assert len(gl)==168
 conjugations=set();normalized=set()
 for g in gl:
  inv=next(v for v in gl if M.multiply(g,v)==ident);imgs=tuple(coords[M.multiply(M.multiply(g,p),inv)]for p in prim);conjugations.add(imgs)
  normalized.add(next(v for v in range(256)if M.lin(imgs,v)==x))
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and M.rank(T[v])==4};assert normalized==centers and len(centers)==28
 transportcells=dualchecks=0;found=set()
 for r in d['all28_actual_simultaneous_transports']:
  xx=r['original_actual_SEM_center'];imgs=r['physical_input_images'];inv=r['inverse_input_images'];dual=r['full_covector_images'];assert xx in centers and xx not in found and tuple(imgs)in conjugations and M.lin(imgs,xx)==x;found.add(xx)
  assert all(M.lin(inv,M.lin(imgs,v))==v for v in range(256))and set(r['original_actual_radical'])=={v for v in range(256)if T[xx][v]==0}
  for a in range(256):
   for j in range(8):assert M.dot(M.lin(dual,a),imgs[j])==M.dot(a,1<<j);dualchecks+=1
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[imgs[i]][imgs[j]],imgs[k])==M.dot(T[1<<i][1<<j],1<<k);transportcells+=1
 assert found==centers and transportcells==14336 and dualchecks==57344
 for name in d['mathematical_predecessor_packages']:assert name not in {'semisimple_near5_thirteen_mu1_point8_P5H3_first_three_J7_obstruction18','semisimple_near5_thirteen_mu1_point8_P5H3_first_two_obstruction18','semisimple_near5_thirteen_mu1_point8_two_two_obstruction18'}
 assert d['common_H_only_necessary_H3_form_used_not_pending_common_H_negative']and d['whole_precise_mu1_P5H4_branch_excluded']and not d['whole_general_SEM13_excluded']and d['global_rank_claim']is None and not d['production_admitted']and d['solver_calls']==0
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_MU1_P5H4_ORIGINAL_FACTOR_COMPOSITION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],authenticated_unique_file_pins=len(pins),all2667_full_original_S_planes_independently_partitioned=True,physical_plane_census=dict(census),all341376_full_odd_A5_and_original_S_rank_checks=fulloddchecks,all2632_leaf_domains_match_and_same_actual_coefficients_checked=cells,all60_original_H_defect_rank_cases_checked=True,unique_full_H_selected_H_defect_ranks=[2,2,2],all715_original_H_supports_and_G9_C9_maps_checked=True,all168_actual_GL3_conjugations_independently_rebuilt=True,all28_actual_center_transports_checked=True,literal_transport_tensor_coefficients_checked=transportcells,full_covector_dual_checks=dualchecks,complete_dependency_graph=graph,no_pending_common_H_negative_or_C8_master_needed=True,original_full_factors_roles_projected_zeros_repetitions_and_invisible_lifts_retained=True,whole_precise_mu1_P5H4_branch_excluded=True,whole_other_C9_excluded=False,whole_SEM13_excluded=False,no_subject_verifier_helper_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
