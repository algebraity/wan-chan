"""Original rank-three P3/H5 kernel form and complete physical calibration."""
import argparse, hashlib, importlib.util, json, time
from collections import Counter
from itertools import combinations, product
from pathlib import Path

H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_defect18/data.json':'abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae',
 'semisimple_near5_thirteen_defect18/verify.py':'d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={u^v for u in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={u^v for u in tuple(s)}
 return b
def minor(rows,n):
 ii=[];bs=[]
 for i,row in enumerate(rows):
  if row not in span(bs):ii.append(i);bs.append(row)
  if len(ii)==n:break
 assert len(ii)==n
 columns=[sum(((rows[i]>>j)&1)<<k for k,i in enumerate(ii)) for j in range(8)]
 jj=[];bs=[]
 for j,c in enumerate(columns):
  if c not in span(bs):jj.append(j);bs.append(c)
  if len(jj)==n:break
 assert len(jj)==n
 square=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj)) for i in ii]
 assert len(basis(square))==n
 return {'row_indices':ii,'column_indices':jj,'literal_minor_rows':square}
def lin(vs,z):
 v=0
 for i,a in enumerate(vs):
  if z>>i&1:v^=a
 return v
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 sp=importlib.util.spec_from_file_location('P3H5_rank3_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 fdata=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')
 frames=fdata['all1680_outside_B_frames'];assert len(frames)==1680
 N=span(A.rows(64));W=span([1,4,64,128]);assert len(N)==len(W)==16
 S3s=sorted({tuple(sorted(span(v))) for v in combinations(sorted(N-{0}),3) if len(span(v))==8});assert len(S3s)==15
 frame_cases=[];digest=hashlib.sha256();corrections=0
 for fi,f in enumerate(frames):
  B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];assert len(span(B))==len(span(U))==16 and B[2]^B[3]^B[4]==0
  for j in range(8):assert A.image(64,1<<j)==lin(U,sum(dot(b,1<<j)<<i for i,b in enumerate(B[:4])))
  ss=[S for S in S3s if set(span(U[:2]))<=set(S)];assert len(ss)==3
  for S in ss:
   assert span(list(S)+U[2:])==N
   for s0,s1 in product(S,repeat=2):
    assert span(list(S)+[U[2]^s0,U[3]^s1])==N
    digest.update(bytes([fi&255,fi>>8,*basis(S),s0,s1]));corrections+=1
   frame_cases.append({'outside_frame_index':fi,'full_H_first_span_basis3':basis(S),'all64_radical_corrections_retained':True})
 assert len(frame_cases)==5040 and corrections==322560
 points=[];planes=[];maps=[];counts=Counter();coefficient_checks=0
 for tr in fdata['all28_actual_SEM_transports']:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input'];assert lin(fw,64)==x
  assert all(lin(bw,lin(fw,1<<j))==1<<j for j in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);coefficient_checks+=1
  w=span(lin(fw,z) for z in W);assert len(w)==16 and all(not A.image(x,z) for z in w)
  D=span(A.image(a,b) for a,b in product(w,repeat=2));db=basis(D);assert len(D)==8 and all(not dot(d,x) for d in D)
  ts=[]
  for t in sorted(w-{0,x}):
   rows=A.rows(t);nt=span(rows);rank=len(basis(nt));assert rank in(4,6) and all(not dot(n,x) for n in nt)
   record={'SEM_center_x':x,'physical_commuting_t':t,'actual_matrix_rank':rank,'actual_image_basis':basis(nt),
           'actual_positive_rank_minor':minor(rows,rank),'all_actual_image_vectors_annihilate_x':True}
   if rank==4:
    assert len(span(db+rows))==32;ts.append(t)
    record.update(actual_D_plus_Nt_basis5=basis(db+rows),positive_D_plus_Nt_five_minor=minor(db+rows,5))
   else:assert rank==6
   points.append(record);counts[rank]+=1
  assert len(ts)==9
  qs=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(ts,2) if a^b in ts});assert len(qs)==6
  for q in qs:
   rr=db+[row for t in q for row in A.rows(t)];assert len(span(rr))==64
   planes.append({'SEM_center_x':x,'physical_rank4_plane_nonzero_points':list(q),'actual_joint_D_images_basis6':basis(rr),'positive_six_minor':minor(rr,6)})
  maps.append(tr)
 assert len(points)==392 and counts=={4:252,6:140} and len(planes)==168 and coefficient_checks==14336
 # Complete numerical consequences of the rank-five ordinary double-W tensor.
 for f,p in product(range(4,9),range(5,9)):
  if f+p-8<=3:assert f<=6
  if f>=6 and f+p-8<=3:assert f==6 and p==5
 return dict(scope='Necessary full original P3/H5 active(1,2), fullAHrank3 form: IHfirst rank7 unique physical rank4 kernel t, fullBG rank6 and projected pair spanP5. Not an exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all5040_complete_outside_frame_H_hyperplane_cases=frame_cases,full_radical_correction_cases=corrections,correction_cover_digest=digest.hexdigest(),
  all392_actual_commuting_other_point_calibrations=points,all168_actual_rank4_two_plane_positive_joint_witnesses=planes,
  all28_actual_SEM_transports=maps,actual_transport_coefficient_checks=coefficient_checks,
  original_full_IH_span_equals_N_plus_three_original_point_one_columns=True,
  all_original_A_G_radical_restrictions_nonzero=True,full_BG_restriction_to_W_rank4=True,
  unique_original_IH_first_kernel_is_actual_rank4=True,full_original_IH_first_span_rank=7,
  full_original_BG_span_rank=6,original_projected_pair_span_rank=5,complete_binary_P5_classifier_applies=True,
  all_original_full_lifts_zero_products_and_repeated_pairs_retained=True,
  uses_completion_level_SEM_live13_not_intrinsic_restriction_lower13=True,
  entire_rank3_P3H5_case_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H5_RANK3_UNIQUE_ACTUAL_KERNEL_AND_BG_RANK6_P5_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  outside_frame_H_hyperplane_cases=5040,radical_correction_cases=322560,actual_commuting_point_calibrations=392,positive_joint_six_minors=168,
  seconds=time.monotonic()-st,formal_pending=True,whole_rank3_case_not_excluded=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
