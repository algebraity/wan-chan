"""Read-only original-count268/profile40/all28 physical normalization review.

No Lean build, primary exporter, solver, LP or production tool is run.
Finite payloads and physical matrices are separately reparsed and reconstructed.
"""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
STD={'Classical.choice','Quot.sound','propext'};PC={f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)};E12={'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
SUBJECTS={
'verification.json':'618dea638b59b1d71834000c0d00abb7455536f3d68d83832bf59d9e168bd1d3',
'histogram_verification.json':'9c8ebb154cbd618786af59c44c6e9bd5510c3e73f3ea0429f670a0c7eb6ab450',
'pencils_verification.json':'e4bb2c953a19de9ddccc78e01cb6adf60da6d6ab171ddaa38c324c52e7c05fd2',
'canonical_pencils_verification.json':'772abe0d1e08a4f1b002a35ce60d87f4eba34a9ca3503ac635abb431987d2831',
'canonical_points_verification.json':'e756d7f79b1e1a3160794494df7fdc6d8e8dc7e5fcd16992b77d0f226d6bfec8',
'actual_count_verification.json':'7dee9b2307e09dc5baa2727cefcdb13e8c33c53163fb0705c15b391af3f5b3cc',
'permutation_verification.json':'99eb49304dbbc3dcb798b0deea0e901b936ac8c44981fee8fdfb84f2ebaf78c1',
'normalization_verification.json':'23fe269955df18f6024184e75c6a4f90de82f83c0b15913b44df3d9d68fbb042',
'physical_normalization_verification.json':'1a74d65ec1d8b3b261c6bbf8484b3c5fc867724049bd6098cc8559081f4e5139',
'selection_verification.json':'d614857313616b64a4bc6f9c1ee71827623c38c28b82c0ae51fec5d08e404745',
'frame_normalization_verification.json':'0b11a63341b3039f24c687b193662bc37f60848920c17470c760736d1de21894'}
CAPS=[2,2,1,2,2,2,1,2,1,1,2,2,2,2,1];ODD=[3,4,5,6,11,12,13,14];EVEN=[0,1,2,7,8,9,10]
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def literal(text,name):
 s=re.search(r'^def '+name+r'\b[^\n]*?:= (.+)$',text,re.M).group(1)
 return json.loads(s.replace('!',''))
def main():
 st=time.monotonic();pins={};reports=[];all_gates={};rebuilt={};source_exports={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,(p,h,pins[p])
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for filename,h in SUBJECTS.items():
  rp=L/filename;pin(str(rp.relative_to(ROOT)),h);d=read(rp)
  for field,value in d.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,ph in value.items():
     if isinstance(ph,str)and re.fullmatch('[a-f0-9]{64}',ph):pin(p,ph)
  gates={}
  for src,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);rebuilt[src]=r['olean_path'];body=(ROOT/src).read_text();log=(ROOT/r['log_path']).read_text()
   assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',body),src
   for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):assert name not in gates;gates[name]=sorted(x.strip()for x in raw.split(','))
   for name in re.findall(r"'([^']+)' does not depend on any axioms",log):assert name not in gates;gates[name]=[]
   if'exact_public_axiom_gates'in r:
    for name,a in r['exact_public_axiom_gates'].items():assert gates[name]==a
  if'exact_public_axiom_gates'in d:assert gates==d['exact_public_axiom_gates']
  if'exact_public_axiom_gate_count'in d:assert len(gates)==d['exact_public_axiom_gate_count']
  expected=STD|PC|E12 if filename in('actual_count_verification.json','physical_normalization_verification.json','frame_normalization_verification.json')else STD|PC if filename in('canonical_pencils_verification.json','canonical_points_verification.json')else STD
  union=set().union(*(set(a)for a in gates.values()));assert union==set(d['qualified_axioms'])==expected,(filename,union^expected)
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None and d['extension_field_tensor_rank_claim']is False and not d['actual_whole_SEM12_point6_exclusion_proved']
  for name,a in gates.items():
   if name in all_gates:assert all_gates[name]==a
   all_gates[name]=a
  for p,ph in d.get('byte_checked_generated_export_hashes',{}).items():source_exports[p]=ph
  reports.append(dict(receipt=filename,receipt_sha256=h,exact_public_axiom_gates=len(gates),fresh_sources=d['fresh_sources_compiled'],qualified_axioms=len(union)))
 # The earlier caps/composition audit is preserved and authenticated.
 pin(str((H/'independent_audit.py').relative_to(ROOT)),'d35808b3c556f659600ce7f14bd09ff1864c225b45e9ebedf839769e099c786a');pin(str((H/'independent_audit.json').relative_to(ROOT)),'eb98bf6ef42e48454a196ca8e64957b898492985dfdb994ad2b2cc9370a760f7')
 diagp='proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json';qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(diagp,'959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7');pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');diag=read(ROOT/diagp);query=read(ROOT/qp)
 finite=(L/'FiniteData.lean').read_text();literalrows=literal(finite,'literalCountRows268');assert literalrows==diag['all268_conditional_codes']and len(set(map(tuple,literalrows)))==268
 # Parse the ternary trie independently and reconstruct its complete language.
 text=finite.split('def countTrie268 : CountTrie := ',1)[1].split('\n\n',1)[0];tokens=re.findall(r'\.node|\.reject|\.accept|[()]',text);index=0
 def trie():
  nonlocal index
  token=tokens[index];index+=1
  if token=='(':
   v=trie();assert tokens[index]==')';index+=1;return v
  if token=='.node':return(trie(),trie(),trie())
  assert token in('.accept','.reject');return token
 tree=trie();assert index==len(tokens)
 def rows(t,prefix=()):
  if t=='.accept':return[prefix]
  if t=='.reject':return[]
  return[v for i,ch in enumerate(t)for v in rows(ch,prefix+(i,))]
 assert rows(tree)==list(map(tuple,literalrows))
 odds=sorted(z for z in product(*(range(CAPS[i]+1)for i in ODD))if sum(z)==6);evens=sorted(z for z in product(*(range(CAPS[i]+1)for i in EVEN))if sum(z)==6);assert(len(odds),len(evens))==(483,131)
 chunkrows=[]
 for i in range(31):chunkrows+=literal((L/f'CountChunk{i:02d}.lean').read_text(),f'oddChunk{i:02d}')
 assert list(map(tuple,chunkrows))==odds
 weights=[[j for j in range(15)if dot(j+1,v)]for v in range(1,16)];pencils=diag['all35_actual_pencil_records'];valid=[];checked=0
 for a,b in product(odds,evens):
  checked+=1;n=[0]*15
  for i,z in zip(ODD,a):n[i]=z
  for i,z in zip(EVEN,b):n[i]=z
  ww=[sum(n[j]for j in ids)for ids in weights]
  if any(x<lo for x,lo in zip(ww,diag['point_floors15']))or any(sum(n[q-1]for q in p['zero_covectors'])>12-p['lower']for p in pencils)or any(ww[v-1]==5 for v in(1,2,7)):continue
  valid.append(n)
 assert checked==63273 and sorted(valid)==literalrows
 norm=(L/'ProfileNormalization.lean').read_text();acts=literal(norm,'profileActionFn');invs=literal(norm,'profileActionInv');sources=literal(norm,'normalizationSourceCounts');ac=literal(norm,'normalizationAction');repids=literal(norm,'normalizationRepresentative');repc=literal(norm,'representativeCounts');reps=literal(norm,'representativeProfiles');assert sources==literalrows and(len(acts),len(invs),len(repc),len(reps),len(ac),len(repids))==(12,12,40,40,268,268)
 for i,s in enumerate(query['actual_stabilizers12']):
  action=s['W_covector_action'];assert sorted(action)==list(range(16))and action[0]==0 and acts[i]==[action[q]-1 for q in range(1,16)]and all(invs[i][acts[i][q]]==q and acts[i][invs[i][q]]==q for q in range(15))
 for i,r in enumerate(query['representatives40']):
  assert r['index']==i and reps[i]==[q-1 for q in r['first_W12']]and repc[i]==r['counts15']==[reps[i].count(j)for j in range(15)]and sum(dot(q+1,4)for q in reps[i])==6
 for i,r in enumerate(query['all268_profile_transports']):
  assert sources[i]==r['source_counts15']and ac[i]==r['actual_stabilizer_index']and repids[i]==r['representative_index']and[sources[i][invs[ac[i]][j]]for j in range(15)]==repc[repids[i]]==r['representative_counts15']
 # Actual tensor, stabilizer actions on arbitrary full covectors, and all28
 # physical frames are independently reconstructed from primitive matrices.
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py';pin(str(hp.relative_to(ROOT)),'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695');table=load('actual_count_independent_trace',hp).actual();WB=(1,4,64,128);physical=(L/'PhysicalProfileNormalization.lean').read_text();images=literal(physical,'stabilizerImages');inverse=literal(physical,'stabilizerInverseImages');localcodes=literal(physical,'stabilizerLocalCodes');frame=(L/'SemFrameNormalization.lean').read_text();points=literal(frame,'semFramePoint');fim=literal(frame,'semFrameImages');fiv=literal(frame,'semFrameInverseImages');assert len(points)==len(set(points))==len(fim)==len(fiv)==28
 autcells=0;covcells=0
 for i,bs in enumerate(images):
  assert bs==query['actual_stabilizers12'][i]['images']and inverse[i]==query['actual_stabilizers12'][i]['inverse_images']and lin(bs,64)==64
  for h,w in enumerate(WB):assert lin(bs,w)==lin(WB,localcodes[i][h])
  for b in range(256):
   moved=sum(dot(row,b)<<j for j,row in enumerate(bs));q=sum(dot(b,w)<<j for j,w in enumerate(WB))
   for h,w in enumerate(WB):assert dot(moved,w)==dot(query['actual_stabilizers12'][i]['W_covector_action'][q],1<<h);covcells+=1
 allmaps=list(zip(images,inverse))+list(zip(fim,fiv))
 for bs,iv in allmaps:
  assert len(bs)==len(iv)==8 and all(lin(iv,bs[j])==lin(bs,iv[j])==1<<j for j in range(8))
  for i,j,k in product(range(8),repeat=3):assert dot(table[bs[i]][bs[j]],bs[k])==dot(table[1<<i][1<<j],1<<k);autcells+=1
 # Use the actual catalogue-free matrix idempotence test for SEM points.
 ap=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pin(str(ap.relative_to(ROOT)),'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47');A=load('actual_count_independent_matrices',ap);centers={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert set(points)==centers
 W={lin(WB,z)for z in range(16)};framecov=0
 for i,(x,bs)in enumerate(zip(points,fim)):
  assert x==query['all28_actual_SEM_normalizations'][i]['point']and bs==query['all28_actual_SEM_normalizations'][i]['images']and lin(bs,64)==x
  radical={v for v in range(256)if not table[x][v]};assert{lin(bs,w)for w in W}==radical and len(radical)==16
  for b in range(256):
   moved=sum(dot(row,b)<<j for j,row in enumerate(bs))
   for w in WB:assert dot(moved,w)==dot(b,lin(bs,w));framecov+=1
 assert len(W)==16 and W=={v for v in range(256)if not table[64][v]}
 # Actual point floors and all local pencil input coordinates match the
 # explicit52 predicates and the old certified intrinsic lower bounds.
 src=(L/'CanonicalPoints.lean').read_text();psrc=(L/'CanonicalPencils.lean').read_text()
 for i,lo in enumerate(diag['point_floors15']):
  z=i+1;physicalz=lin(WB,z);assert rank(table[physicalz][1<<j]for j in range(8))==lo
  body=src.split(f'theorem point_lower_{i:02d}',1)[1].split('\ntheorem',1)[0];assert f'{lo}≤(tau.contract1 (canonicalPoint {z})).rank'in body
  body=src.split(f'theorem canonical_weight_{i:02d}',1)[1].split('\ntheorem',1)[0];assert re.search(r'typeSet '+str(z)+r'=\{([^}]+)\}',body).group(1)==','.join(map(str,weights[i]))
 for i,r in enumerate(pencils):
  v,w=r['local_points'][:2];body=psrc.split(f'theorem pencil_lower_{i:02d}',1)[1].split('\ntheorem',1)[0];assert f"{r['lower']}≤tau.rrank ⊤ (plane (canonicalPoint {v}) (canonicalPoint {w})) ⊤"in body and re.search(r'rlow_le (\d+) (\d+) (\d+)',body).groups()==(str(lin(WB,v)),str(lin(WB,w)),str(r['witness']))
  zeros=[q for q in range(1,16)if not dot(q,v)and not dot(q,w)];assert zeros==r['zero_covectors']
 # Source-level scope/interface checks supplement the authenticated kernel
 # artifacts; all original slots are moved together and outside slots fixed.
 perm=(L/'ProfilePermutation.lean').read_text();selection=(L/'CanonicalSelection.lean').read_text()
 for token in('Equiv.ofFiberEquiv E','σ.viaFintypeEmbedding e','D.eval_reindex ρ','viaFintypeEmbedding_apply_notMem_range'):assert token in perm
 for token in('canonical_radical_cover','selected D 64=univ.image e','canonical_live12_selected_embedding','representative_own_six'):assert token in selection
 for token in('original_any_SEM_point6_profile40_normalization','semFrameMap_live','semFrameMap_own_weight','original_canonical_profile40_normalization hr E hE e helive heout hEk','canonical_profiles_live12 _ e','canonical_representative_own_six _ e'):assert token in frame
 assert read(L/'frame_normalization_verification.json')['no_external_count_or_normalization_premise_used']and not read(L/'frame_normalization_verification.json')['actual_whole_SEM12_point6_exclusion_proved']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_ORIGINAL_COUNT268_PROFILE40_ALL28_FRAME_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_actual_normalization_lean_audit.py'),subject_reviews=reports,authenticated_unique_file_pins=len(pins),authenticated_fresh_objects=len(rebuilt),exact_fresh_public_axiom_gates=sum(r['exact_public_axiom_gates']for r in reports),authenticated_generated_source_byte_exports=len(source_exports),complete_bounded_count_pairs_checked=checked,literal_conditional_count_rows=268,complete_ternary_trie_language_reconstructed=True,all31_chunks_reconstruct_all483_odd_inputs=True,actual_point_floors=15,actual_pencil_constraints=35,actual_no_FLAG_five_points=3,actual_total_point_pencil_count_predicates=52,full_physical_stabilizers=12,ordered_profile_representatives=40,all268_count_normalizations_independently_checked=True,arbitrary_full_covector_stabilizer_restriction_cells=covcells,full_invertible_SEM_frames=28,actual_tensor_automorphism_coefficients=autcells,full_covector_frame_pairing_cells=framecov,all28_actual_radical_maps_and_own_point_images_checked=True,same_original_slot_embedding_and_one_whole_slot_permutation_reviewed=True,all_original_full_lifts_repetitions_and_outside_annihilation_retained=True,final_qualified_axioms_exactly_standard3_plus70_old_pencils_plus_old_E12=True,new_native_premises=0,actual_count268_and_profile40_all28_normalization_proved=True,actual_coupled_static_layout_and_nonlinear_leaves_proved=False,actual_whole_SEM12_point6_exclusion_proved=False,no_Lean_compiler_exporter_solver_or_LP_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_actual_normalization_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
