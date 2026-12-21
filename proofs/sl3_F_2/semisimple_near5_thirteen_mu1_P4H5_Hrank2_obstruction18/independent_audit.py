"""Separate full P4 frame/plane/support implementation; conceptual overlap disclosed."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={'verify.py':'5bfe61b21637b908a23f728bb89226f6ec50c51e1338afa7026b607bee94e93c','data.json':'0b9b3c7383d3207044775f92009c2d0bf7413e389275acd2fe49737b38f61d48','README.md':'404ad3ec4b8d45c88e70b23f24f70b08e2c2e9d85216f1da8ef5911911e6efa1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('P4H5_separate_full_graph',ROOT/gp);ps,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('P4H5_separate_sparse_actual',ROOT/mp);T,_=M.actual();x=64;W=M.span([128,64,4,1]);N=M.ann(W);AX=M.ann([x]);mx=[T[1<<i][x]for i in range(8)];packed=sum(v<<(8*i)for i,v in enumerate(mx));assert M.span(mx)==N
 frame=json.loads((H.parent/d['universal_original_P4_frame_calibration_package']/'data.json').read_text());old={tuple(r['full_outside_basis_N']):r for r in frame['all20160_full_original_outside_frames']}
 own={b for b in product(sorted(N-{0},reverse=True),repeat=4)if M.rank(b)==4};assert len(own)==20160 and set(old)==own;missing=Counter();framechecks=0
 for bs in sorted(own,reverse=True):
  r=old[bs];zs=[next(z for z in sorted(N,reverse=True)if [M.dot(b,z)for b in bs]==[int(i==j)for i in range(4)])for j in range(4)];us=[T[x][z]for z in zs]
  assert M.rank(us)==4 and M.span(us)==N and us==r['actual_source_image_basis_N']and us[0]==r['original_missing_full_C_l']!=0
  assert all(M.dot(b,z)==int(i==j)for i,b in enumerate(bs)for j,z in enumerate(r['physical_dual_inputs']))
  assert [T[x][z]for z in r['physical_dual_inputs']]==us
  bp=[bs[1],bs[2],bs[3],bs[1]^bs[2]^bs[3]];assert M.rank(bp)==3 and M.lin(bp,15)==0 and all(not M.dot(b,zs[0])for b in bp)
  base=0
  for b,u in zip(bs,us):base^=outer(b,u)
  assert base==packed
  # Arbitrary full c cancels through the same original all-one B_P relation.
  for c in[0]+[1<<i for i in range(8)]:
   cc=[us[0],us[1]^c,us[2]^c,us[3]^c,c];bb=list(bs)+[bp[-1]];value=0
   for b,u in zip(bb,cc):value^=outer(b,u)
   assert value==packed;framechecks+=1
  missing[us[0]]+=1
 assert set(missing)==N-{0}and set(missing.values())=={1344}and framechecks==181440
 odd=[v for v in range(15,-1,-1)if M.dot(v,4)];zeros=set()
 for values in product(odd,repeat=4):
  result=0
  for a,b in zip(values,[7,4,2,1]):result^=sum(b<<(3*i)for i in range(4)if a>>i&1)
  if not result:assert len(set(values))==1;zeros.add(values)
 assert len(zeros)==8 and zeros==set(map(tuple,d['all8_zero_original_P4_first_tuples']))
 planes={tuple(sorted((a,b,a^b),reverse=True))for a in sorted(AX-{0},reverse=True)for b in sorted(AX-{0},reverse=True)if a>b};inside={s for s in planes if set(s)<=N};outside={s for s in planes if len(set(s)&N)==1};assert len(planes)==2667 and len(inside)==35 and len(outside)==840
 assert {s for s in planes if set(s)&N}==inside|outside
 ii={tuple(sorted(set(r['full_original_AH_S_points'])-{0},reverse=True)):r for r in d['all35_original_S_inside_N_firstline_cases']};oo={tuple(sorted(set(r['full_original_AH_S_points'])-{0},reverse=True)):r for r in d['all840_original_S_intersection_line_rank10_cases']};assert set(ii)==inside and set(oo)==outside
 for s,r in ii.items():assert set(r['possible_nonzero_original_missing_C_l'])==set(s)and r['S_W_rank']==0 and r['original_active_A_rank']==1 and r['exact_same_role_leaf']=='semisimple_near5_thirteen_mu1_active_first_rank2_18'
 for s,r in oo.items():assert set(s)&N=={r['original_missing_full_C_l']}and M.span(r['full_original_AH_S_basis'])=={0,*s}and r['same_original_G_term_count']==8 and r['actual_restriction_rank_floor']==10
 lower=json.loads((H.parent/'semisimple_AnnS2_radical_restriction_rank10_F2/data.json').read_text());cells=0;found=set()
 for r in lower['all840_complete_actual_restrictions_and_quotient_covers']:
  s=tuple(sorted(M.span(r['full_S_basis'])-{0},reverse=True));assert s in outside and s not in found;found.add(s);ab=r['physical_AnnS_mod_x_basis'];wb=r['physical_middle_W_basis'];assert M.span([x]+ab)==M.ann(s)and M.span(wb)==W
  assert r['all8_actual_third_slice_matrices20']==[sum(((T[a][b]>>k)&1)<<(4*i+j)for i,a in enumerate(ab)for j,b in enumerate(wb))for k in range(8)];cells+=160
 assert found==outside and cells==134400
 maps={(r['original_missing_I_slot'],tuple(r['original_H_slots'])):r for r in d['all6435_exact_original_I_P_H_G_slot_maps']};count=0
 for missing in range(5):
  for mask in range(1<<13):
   if mask.bit_count()!=5:continue
   hh=tuple(5+i for i in range(13)if mask>>i&1);r=maps[missing,hh];pp=[i for i in range(5)if i!=missing];gg=[i for i in range(5,18)if i not in hh];assert r['original_P_slots']==pp and r['original_G_slots']==gg and len(gg)==8 and r['simultaneous_original_slot_permutation']==[missing]+pp+list(hh)+gg;count+=1
 assert count==len(maps)==6435
 prim=[M.matrix_rows(v)for v in[2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(M.lin([p[i]for p in prim],v)for i in range(3))
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and M.rank(T[v])==4};seen=set();transport=dual=0
 for r in frame['all28_actual_simultaneous_normalizations']:
  xx=r['actual_SEM_point'];im=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];ds=r['full_original_covector_forward_images'];assert xx in centers and xx not in seen and M.lin(im,xx)==x;seen.add(xx)
  assert all(M.lin(inv,M.lin(im,v))==v for v in range(256))
  for a in range(256):
   for j in range(8):assert M.dot(M.lin(ds,a),im[j])==M.dot(a,1<<j);dual+=1
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[im[i]][im[j]],im[k])==M.dot(T[1<<i][1<<j],1<<k);transport+=1
 assert seen==centers and len(centers)==28 and transport==14336 and dual==57344
 assert d['narrow_P4H4_point8_negative_used']==False and d['complete_precise_mu1_P4H5_full_AH_rank2_exclusion']and d['larger_AH_ranks_in_P4H5_not_claimed']and not d['selected_own_B_point_bound_used']and not d['production_admitted']and d['global_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='SEPARATE_COMPLETE_P4H5_FULL_AH_RANK2_ORIGINAL_FACTOR_FINITE_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],authenticated_unique_file_pins=len(pins),all20160_full_ordered_N_frames_independently_enumerated=True,actual_full_source_matrix_frame_checks=framechecks,all15_possible_missing_full_C_lines_covered_each1344_frames=True,all4096_original_odd_P4_first_tuples_checked=True,all875_possible_full_S_planes_split35_inside_and840_line=True,all840_rank10_contexts_and134400_actual_coefficients_checked=True,all6435_original_supports_and_simultaneous_slot_maps_rebuilt=True,all28_actual_tensor_transports_and14336_coefficients_checked=True,full_covector_dual_checks=dual,complete_dependency_graph=graph,reviewer_previously_suggested_H_count_independent_extension=True,independent_idea_authorship_not_claimed=True,separate_parent_mathematical_review_required=True,all_new_frame_domain_and_support_checks_rebuilt_without_subject_helpers=True,narrow_P4H4_point8_negative_not_used=True,complete_precise_P4H5_full_AH_rank2_branch_excluded=True,higher_AH_ranks_not_excluded=True,no_new_selected_own_point_H_pattern_full_BH_rank_or_CG_upper=True,all_original_full_lifts_projected_zeros_and_repeats_retained=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
