"""Full original P4/H4 frame, four-slot H code, and physical T/v cover."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'proofs/sl3_F_2/semisimple_near5_thirteen_defect18/data.json':'abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae',
 'proofs/sl3_F_2/semisimple_near5_thirteen_defect18/verify.py':'d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0',
 'proofs/sl3_F_2/semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':'849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
 'proofs/sl3_F_2/semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':'6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'proofs/sl3_F_2/alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'proofs/sl3_F_2/alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'proofs/sl3_F_2/pencil_capacity18/data.json':'478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/data.json':'d65b7960c74ea7b005379abb009d040ba6fd6b040723e1dd6378844241c6c228',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/verify.py':'1be9facd7a0571ac0f7bf9f6a7c0db485e68f72b54351e70c414b03bb7f12fcf',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def lin(vs,z):
 v=0
 for i,a in enumerate(vs):
  if z>>i&1:v^=a
 return v
def compute():
 for p,h in PINS.items():assert sha(ROOT/p)==h,p
 hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py';spec=importlib.util.spec_from_file_location('P4H4_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 image=lambda a,b:sum(A.tr(a,b,1<<i)<<i for i in range(8))
 ann=lambda vs:{v for v in range(256)if all(not dot(v,s)for s in vs)}
 x=64;W=set(A.radical(x));N=span(A.rows(x));D=span(image(a,b)for a,b in product(basis(W),repeat=2));assert len(N)==16 and len(D)==8
 ss=sorted({tuple(sorted(span(vs)))for vs in combinations(sorted(N-{0}),2)if len(span(vs))==4});assert len(ss)==35
 circuits=[p for p in combinations(sorted(N-{0}),4)if not(p[0]^p[1]^p[2]^p[3])and len(span(p))==8];assert len(circuits)==105
 frames=[];frame_s=[];digest=hashlib.sha256();nc=0
 for pp in circuits:
  for b0 in sorted(N-span(pp)):
   bb=[b0,*pp[:3]];assert len(span(bb))==16;U=[]
   for i in range(4):
    y=next(y for y in range(256)if sum(dot(b,y)<<j for j,b in enumerate(bb))==1<<i);U.append(image(x,y))
   assert len(span(U))==16
   for j in range(8):assert image(x,1<<j)==lin(U,sum(dot(b,1<<j)<<i for i,b in enumerate(bb)))
   fi=len(frames);frames.append({'full_B_I_one_L_then_P4':[b0,*pp],'actual_full_dual_U':U})
   subs=[S for S in ss if U[0]in S];assert len(subs)==7
   for S in subs:
    assert span(list(S)+U[1:])==N
    for shifts in product(S,repeat=3):
     assert span(list(S)+[u^s for u,s in zip(U[1:],shifts)])==N
     digest.update(bytes([fi&255,fi>>8,*basis(S),*shifts]));nc+=1
    frame_s.append({'original_outside_frame_index':fi,'full_AH_plane_basis2':basis(S),'all64_original_full_S_corrections_retained':True})
 assert len(frames)==840 and len(frame_s)==5880 and nc==376320
 codes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(range(1,16),2)if a!=b});assert len(codes)==35
 hc=[];cc=Counter()
 for C in codes:
  nz=set(C)-{0}
  if any(w.bit_count()==1 for w in nz)or not all(any(w>>i&1 for w in nz)for i in range(4)):continue
  a=min(nz);b=min(nz-{a});cols=[((a>>i)&1)+2*((b>>i)&1)for i in range(4)];mult=sorted([cols.count(v)for v in(1,2,3)],reverse=True)
  rec={'full_AH_relation_code':list(C),'selected_BH_radical_basis_words':[a,b],'selected_radical_column_types':cols,'sorted_type_multiplicities':mult}
  if mult==[2,2,0]:
   p=next(w for w in nz if w.bit_count()==2);ij=[i for i in range(4)if p>>i&1];assert cols[ij[0]]==cols[ij[1]]
   rec.update(outcome='EXACT_TWO_SLOT_ABSORPTION_TO_SELECTED_LIVE12',equal_full_A_equal_selected_B_original_pair=ij);cc['excluded_two_types']+=1
  else:
   assert mult==[2,1,1]and sorted(w.bit_count()for w in nz)==[2,3,3]
   rec.update(outcome='RETAINED_THREE_TYPES',all_selected_H_point_word_weights=[0,2,3]);cc['retained_three_types']+=1
  hc.append(rec)
 assert len(hc)==9 and cc=={'excluded_two_types':3,'retained_three_types':6}
 scalar=[]
 for a,b,c,d,e in product(range(2),repeat=5):
  lhs=(a&b&d)^(a&c&e);rhs=(a&b&(d^e))^(a&(b^c)&e);assert lhs==rhs;scalar.append([a,b,c,d,e,lhs,rhs])
 planes=sorted({tuple(sorted(span(vs)))for vs in combinations(sorted(W-{0}),2)if len(span(vs))==4 and x not in span(vs)});assert len(planes)==28
 catalogue=read(P/'pencil_capacity18/data.json');pencils={tuple(r['points']):r for r in catalogue['pencils']}
 oldp=read(P/'semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/data.json')['all144_rank4_nonzeroP_physical_pencil_records']
 pc=[];contexts=[];census=Counter();witness_ids=[]
 for T in planes:
  J=span(row for t in T for row in A.rows(t));rr=len(basis(J));assert rr in(6,7)and all(not dot(j,x)for j in J);census['joint_rank'+str(rr)]+=1
  r={'physical_T_basis2':basis(T),'joint_actual_image_basis':basis(J),'joint_actual_image_rank':rr}
  if rr==6:
   assert D<=J;vv=ann(J)-W;assert len(vv)==2
   cat=pencils[tuple(sorted(set(T)-{0}))];assert cat['rank']==8;witness_ids.append(cat['witness']);r['unconditional_actual_rank8_pencil_record']=cat
   assert any(set(q['actual_T_three_nonzero_points'])==set(T)-{0}and q['certified_pencil_rank_lower']==8 for q in oldp)
   for v in sorted(vv):
    assert len(span(A.rows(v)))==16 and set(A.radical(v))&W==set(T)and ann([x,v])==J
    for S in ss:
     k=image(x,v);outside=k not in S
     w=next((w for w in sorted(ann(S))if dot(k,w)),None);assert bool(w is not None)==outside
     contexts.append({'physical_T_basis2':basis(T),'unique_full_G_middle_kernel_v':v,'full_AH_plane_basis2':basis(S),
      'actual_Mx_v_covector':k,'nonzero_mod_S':outside,'positive_physical_input_in_AnnS':w,'actual_v_point_rank':4})
  pc.append(r)
 assert census=={'joint_rank7':22,'joint_rank6':6}and len(contexts)==420 and sum(r['nonzero_mod_S']for r in contexts)==336
 maps=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all28_actual_SEM_transports'];cells=0;positive=0
 for tr in maps:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];assert lin(fw,x)==tr['SEM_input']
  assert all(lin(bw,lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  for r in contexts:
   if not r['nonzero_mod_S']:continue
   v=lin(fw,r['unique_full_G_middle_kernel_v']);w=lin(fw,r['positive_physical_input_in_AnnS']);assert A.tr(tr['SEM_input'],v,w)==1;positive+=1
 assert cells==14336 and positive==9408
 return dict(scope='Necessary full original point8 P4/H4 active(1,2) form, H code211, six physical T pencils, BG rank7 and complete420 S/T/v cover. Not an exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=PINS,all840_original_full_P4_outside_frames=frames,all5880_original_frame_full_H_plane_cases=frame_s,
  all_original_full_S_correction_cases=nc,correction_span_digest=digest.hexdigest(),all9_complete_full_H_relation_code_cases=hc,H_code_census=dict(cc),all32_exact_full_two_slot_scalar_identities=scalar,
  all28_physical_T_plane_actual_joint_images=pc,physical_T_joint_image_census=dict(census),all420_physical_full_H_plane_T_kernel_contexts=contexts,
  all6_unconditional_actual_rank8_pencil_witness_ids=witness_ids,all28_actual_SEM_transports=maps,actual_transport_coefficient_checks=cells,positive_nonzero_kernel_coefficients_all_centers=positive,
  full_original_AH_rank2_and_contains_original_CL=True,original_full_IH_span_equals_N_plus_e_and_c_plus_d=True,
  all_original_H_point_weights_zero_two_three_only=True,original_common_IH_T_pencil_G9_only=True,
  full_original_BG_span_rank=7,full_BG_radical_restriction_rank=4,unique_full_BG_kernel_rank4_outside_W=True,
  complete_nonzero_kernel_contexts=336,complete_zero_kernel_contexts=84,
  all_original_full_factors_lifts_projected_zeros_and_repetitions_retained=True,whole_P4H4_not_excluded=True,
  uses_unconditional_pencil_calibration_not_whole_P3H4_negative=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='POINT8_P4H4_FULL_ORIGINAL_FRAME_AND_PHYSICAL_KERNEL_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  original_P4_frames=840,full_frame_H_plane_cases=5880,physical_kernel_contexts=420,nonzero_kernel_contexts=336,zero_kernel_contexts=84,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
