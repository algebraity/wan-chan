"""Read-only augmented original-source core, actual diagonal bridge and first leaf."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name;CL=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18';ML=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18'
RECEIPTS={str((ML/'augmented_minor_chains_verification.json').relative_to(ROOT)):'b8558e045d9f77b611010e472445aff1f11f5d23932fb911b309aababdd792e3',str((CL/'augmented_actual_verification.json').relative_to(ROOT)):'963d5f9bd2d565402561345e2cfd48469fdc8b85b94bd31643482370945ab586',str((L/'first_verification.json').relative_to(ROOT)):'cdc8ea6057e81f566be209f0c79d7bf9b154915952e221729f9cfd99caa66aa9',str((L/'first_actual_verification.json').relative_to(ROOT)):'413ac4515a3476b8ce81ef7e80f5931b993670ff740c74bfbe96ef9bd1402518'}
STD={'Classical.choice','Quot.sound','propext'};ACT=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:=\s*(.+)$',s,re.M).group(1).replace('!',''))
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 a=0
 for v in vs:a^=v
 return a
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def affine(v):return{()if i==0 else(i,)for i in bits(v)}
def pmul(a,b):
 out=set()
 for x in affine(a):
  for y in affine(b):
   z=tuple(sorted(set(x+y)))
   if z in out:out.remove(z)
   else:out.add(z)
 return out
def main():
 st=time.monotonic();pins={};gatescount=0;objects=0
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for rel,h in RECEIPTS.items():
  pin(rel,h);d=json.loads((ROOT/rel).read_text());gates={}
  for k,table in d.items():
   if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,hh in table.items():
     if isinstance(hh,str)and re.fullmatch('[a-f0-9]{64}',hh):pin(p,hh)
  for source,o in d['rebuilt_objects_and_logs'].items():
   pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();objects+=1
   assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)and 'error:'not in log and 'sorryAx'not in log
   for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
  assert gates==d['exact_public_axiom_gates'];gatescount+=len(gates)
  for n,a in gates.items():assert set(a)==(ACT if n.endswith(('augmented_minor_target_actual_original_raw_impossible','augmented_first_actual_original_raw_impossible'))else STD)
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 assert gatescount==15 and objects==5
 original=(ML/'AugmentedLinearTargets.lean').read_text();compatible=(ML/'AugmentedLinearTargetsCompatible.lean').read_text();assert sha(ML/'AugmentedLinearTargets.lean')=='461ee92218b72a185e9e18aeb4c1153e1cff252c00d8c1347a1d2418bbc77f9a'
 old='instance (s : AugmentedLinearTargetLeaf) : Decidable s.good := by';new='instance augmentedLinearCompatibleDecidableGood (s : AugmentedLinearTargetLeaf) : Decidable s.good := by';imp='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains\n'
 assert compatible.count(new)==compatible.count(imp)==1 and compatible.replace(new,old).replace(imp,'')==original
 core=(ML/'AugmentedMinorChains.lean').read_text();actual=(CL/'AugmentedActual.lean').read_text()
 for t in('packedSourceRows s.profiles s.left s.right++packedDiagonalRows s.left s.right s.point s.slots','packedSourceRhs s.target++packedDiagonalRhs','original_slot_chain_sound a c','original_slot_step_consequence a c','originalProducts a c','original_diagonal_source_holds s.left s.right a c af cf ha hc s.point s.slots hdiag','original_source_holds_append'):assert t in core,t
 for t in('hc.firstOffR t hn','hc.thirdOffR t hn','original_middle_point_support_card','canonical_pair_point_rank_four a','original_common_point_diagonal_value D hD','canonical_actual_raw_case_supplies_complete_witness hr D hD e i a c hc','canonical_complete_common_point_original_diagonals D hD e i a c hcomplete','s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t))'):assert t in actual,t
 final=actual.split('theorem augmented_minor_target_actual_original_raw_impossible',1)[1].split('end Sl3Rank',1)[0]
 for bad in('(hdiag :','(hA :','(hC :','(hNonzero :','(hPositive :'):assert bad not in final
 coords=literal(actual,'canonicalPairPointCoordinates');points=literal((CL/'CompleteLayout.lean').read_text(),'canonicalPairPoint');assert len(points)==len(coords)==27
 for y,z in zip(points,coords):assert y==xor(v for i,v in enumerate([1,4,64,128])if z>>i&1)
 qp=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(str(qp.relative_to(ROOT)),'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads(qp.read_text());assert all(sum(not(p&4)for p in r['first_W12'])==6 for r in q['representatives40'])
 layout=(CL/'CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis')
 src=(L/'AugmentedMinor5_0_0.lean').read_text();leaf=src.split('def augmentedMinor_5_0_0 : OriginalAugmentedMinorChainTarget :=',1)[1].split('\ntheorem ',1)[0]
 profiles=json.loads(re.search(r'profiles := (.*?),left :=',leaf).group(1).replace('!',''));left=json.loads(re.search(r'left := (.*?),right :=',leaf).group(1).replace('!',''));right=json.loads(re.search(r'right := (.*?),target :=',leaf).group(1).replace('!',''))
 point=int(re.search(r'point := (\d+)',leaf).group(1));slots=json.loads(re.search(r'slots := (.*?),prefixCount',leaf).group(1).replace('!',''))
 assert profiles==q['representatives40'][5]['first_W12']and left==right==[AB[0]if p&4 else RB[0]for p in profiles]
 assert point==points[0]==4 and slots==[t for t,p in enumerate(profiles)if not p&4]and len(slots)==6
 middlecount=sum(dot(profiles[t],coords[0])for t in slots);assert middlecount>=2
 mp=ROOT/'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(str(mp.relative_to(ROOT)),'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('augmented_independent_sparse_actual',mp);T,_=M.actual();assert all(M.rank(T[y][1<<i]for i in range(8))==4 for y in points)
 rows=[];target=0
 for h,i,k in product(range(4),range(8),range(8)):
  coeff=xor(1<<(25*t+5*a+b)for t in range(12)if profiles[t]>>h&1 for a,b in product(range(5),repeat=2)if left[t][a]>>i&1 and right[t][b]>>k&1);rhs=T[1<<i][q['W_basis'][h]]>>k&1;rows.append(coeff|(rhs<<300));target|=rhs<<(64*h+8*i+k)
 code=int(re.search(r'^def canonicalTargetCode\s*:.*?:=\s*(\d+)',(ML/'CanonicalTarget.lean').read_text(),re.M).group(1));assert target==code
 for t in slots:rows.append(xor(1<<(25*t+5*a+b)for a,b in product(range(5),repeat=2)if dot(left[t][a],point)and dot(right[t][b],point))|(1<<300))
 assert len(rows)==262
 block=src.split('def augmentedMinor_5_0_0_stage0 : OriginalLabeledStep :=',1)[1].split('\ndef ',1)[0];free=int(re.search(r'free := (\d+)',block).group(1));ats=json.loads(re.search(r'freeAt := (.*)',block).group(1).replace('!',''));assert len(ats)==free==8 and len(set(ats))==8
 labels=[tuple(map(int,z))for z in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',block)];reads=[(int(p),int(f),json.loads(refs))for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',block)];assert len(labels)==6 and len(reads)==24;poly=set()
 for j,(t,a,b,c,d)in enumerate(labels):
  assert 0<=t<12 and 0<=a<b<5 and 0<=c<d<5;forms=[]
  for k,(aa,cc)in enumerate(((a,c),(a,d),(b,c),(b,d))):
   p=25*t+5*aa+cc;mask,f,refs=reads[4*j+k];assert mask==1<<p and f>>(free+1)==0 and all(0<=r<262 for r in refs)
   assert xor(rows[r]for r in refs)==(1<<p)^xor(1<<ats[v-1]for v in bits(f)if v)^((f&1)<<300);forms.append(f)
  poly^=pmul(forms[0],forms[3])^pmul(forms[1],forms[2])
 assert poly=={()}and 'targetRow := 0'in block and 'targetRhs := 1'in block and 'targetForm := 1'in block and 'prefixCount := 0'in leaf
 first=(L/'FirstActual.lean').read_text();fbody=first.split('theorem augmented_first_actual_original_raw_impossible',1)[1].split('end Sl3Rank',1)[0]
 assert '(hc : CanonicalOriginalRawCase D e 5 0 0)'in fbody and 'augmented_minor_target_actual_original_raw_impossible augmentedMinor_5_0_0'in fbody
 for bad in('hdiag','hsame','hslots','hB :','hPositive','hNonzero','hleft','hright'):assert bad not in fbody
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_AUGMENTED_ORIGINAL300_CORE_ACTUAL_DIAGONALS_AND_FIRST_ACTUAL_LEAF_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_first_augmented_actual_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=objects,exact_public_axiom_gates=gatescount,generic_gates_exact_STD3=True,two_final_actual_gates_exact_STD3_plus_old_E12_H1=True,new_native_premises=0,compatible_core_only_explicit_instance_name_and_import_changed=True,all27_actual_common_point_coordinates_and_ranks_checked=True,all40_original_profile_remainders_card6_checked=True,actual_initial_original_tensor_rows=256,extra_original_diagonal_rows=6,literal_original_case=[5,0,0],ordinary_slot_minors_independently_replayed=6,original_cell_source_XOR_readouts=24,profile_middle_count_at_actual_point=middlecount,same_original300_product_vector_and_full_lifts_retained=True,no_external_support_rank_positive_nonzero_diagonal_or_literal_match_premise_at_first_actual_leaf=True,literal384_family_complete=False,whole_SEM12_point6_exclusion_proved=False,no_subject_verifier_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_first_augmented_actual_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
