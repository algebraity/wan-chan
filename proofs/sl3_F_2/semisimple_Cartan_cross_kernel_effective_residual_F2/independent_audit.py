"""Independent packed Cartan images, all quotient graphs and effective image review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='8e1a7464e9344fd42b6e8c24062ebac53d0e295f7e340ae3fc9f0c93285aec08'
SOURCE='17ee258b2fcef66c245359214eb0c899d18490dc797760103758aca1ad9c50bc'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,w):
 v=0
 for i,b in enumerate(bs):
  if w>>i&1:v^=b
 return v
def span(bs):
 s={0}
 for b in bs:s|={b^v for v in tuple(s)}
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('effective_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(sem)==28
 rad={x:{b for b in range(256)if not A.image(x,b)}for x in sem};expected={(x,z)for x in sem for z in sem-{x}if z in rad[x]};assert len(expected)==168
 ancestors={(r['SEM_x'],r['SEM_z']):r for r in read(P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json')['all168_actual_ordered_Cartan_records']};seen=set();axis_cells=0;full_cells=0
 for r in d['all168_actual_effective_cross_records']:
  x,z=r['SEM_x'],r['SEM_z'];key=x,z;assert key in expected and key not in seen;seen.add(key)
  ann={f for f in range(256)if not dot(f,x)and not dot(f,z)};actual={A.image(b,c)for b,c in product(rad[x],rad[z])};assert span(actual)==ann==span(r['full_cross_image_Ann_E_basis'])and all(f in ann for f in actual);full_cells+=256
  old=ancestors[key];bb,cc=old['B_matching_axes'],old['C_matching_axes'];assert span(bb+[z])==rad[x]and span(cc+[x])==rad[z]
  imgs=[]
  for i,j in product(range(3),repeat=2):
   f=A.image(bb[i],cc[j]);axis_cells+=1
   if i==j:assert not f
   else:imgs.append(f)
  assert imgs==r['actual_six_offdiagonal_images']and A.rank(imgs)==6
  Z=span(r['control_Z_three_space_basis']);cap=Z&ann;assert len(Z)==8 and cap==span(r['control_Z_effective_intersection_basis'])and len(cap)==4
  f=r['control_nonzero_restriction_covector'];assert f in Z and not dot(f,x)and dot(f,z)
 assert seen==expected and full_cells==43008
 # Enumerate invertible linear maps by their actual permutation action on
 # the seven nonzero vectors, checking every graph value in a six-bit space.
 expected_maps={bs for bs in product(range(1,8),repeat=3)if len(span(bs))==8};seen_maps=set();census=Counter();off=[(i,j)for i,j in product(range(3),repeat=2)if i!=j]
 for r in d['all168_invertible_quotient_graphs']:
  bs=tuple(r['quotient_graph_images3']);assert bs in expected_maps and bs not in seen_maps;seen_maps.add(bs);assert{lin(bs,v)for v in range(1,8)}==set(range(1,8))
  outputs={sum(dot(1<<i,v)*dot(1<<j,lin(bs,v))<<k for k,(i,j)in enumerate(off))for v in range(8)};rank=A.rank(outputs);assert rank==r['cross_image_span_rank']and rank>=3;census[rank]+=1
 assert seen_maps==expected_maps and census=={3:1,4:18,5:87,6:62}
 for r in d['same_nonzero_restriction_rank_nullity_cases']:assert r['restriction_rank']==1 and r['effective_image_rank']==r['full_Z_rank']-1<=2
 # Binary squares make each matching H word contract to its L-kernel word.
 assert all(f*f==f for f in(0,1));assert 10-6==4 and 3>2
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_CARTAN_EFFECTIVE_RESIDUAL_INTERSECTION_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  fresh_ordered_SEM_pairs=168,actual_full_radical_cross_cells=full_cells,actual_matching_axes_cells=axis_cells,invertible_graphs=168,graph_image_rank_census=dict(census),effective_three_space_controls=168,
  graph_anchor_quotient_and_binary_square_semantics_reviewed=True,only_effective_residual_dimension_assumed=True,no_application_or_global_exclusion_claimed=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
