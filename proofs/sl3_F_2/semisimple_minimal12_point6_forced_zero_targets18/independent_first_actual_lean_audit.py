"""Separate original300 row/minor replay and actual first forced-zero leaf review."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name;CL=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18'
RECEIPTS={'first_verification.json':'5bad2b7a89d025b75d54ba68f80514149759ae52806e3e76f4aa72c31ae5e097','first_actual_verification.json':'221a9ff06a3b07792c4379bc6f404ac3ccc9f1c92ad02cc65c3bda41abf98ea1'}
STD={'Classical.choice','Quot.sound','propext'};ACT=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 a=0
 for v in vs:a^=v
 return a
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def affinepoly(v):return {()if i==0 else(i,)for i in bits(v)}
def pmul(a,b):
 out=set()
 for x in affinepoly(a):
  for y in affinepoly(b):
   z=tuple(sorted(set(x+y)))
   if z in out:out.remove(z)
   else:out.add(z)
 return out
def main():
 st=time.monotonic();pins={};ng=0
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in RECEIPTS.items():
  rp=L/n;pin(str(rp.relative_to(ROOT)),h);d=read(rp)
  for k,v in d.items():
   if isinstance(v,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,hh in v.items():
     if isinstance(hh,str)and re.fullmatch('[a-f0-9]{64}',hh):pin(p,hh)
  gates={}
  for source,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
   for gate,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[gate]=sorted(x.strip()for x in a.split(','))
  assert gates==d['exact_public_axiom_gates']and len(gates)==2;ng+=2
  for gate,a in gates.items():assert set(a)==(ACT if gate.endswith('forced_zero_first_actual_raw_impossible')else STD)
  assert not d['literal76_forced_zero_targets_instantiated']if n.startswith('first_actual')else not d['literal76_forced_zero_cases_checked']
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 base=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18/independent_forced_zero_core_actual_lean_audit'
 for ext,h in(('.py','750723943553e927976f7e937460b03584f25b6ba737855d8f6b717b44184b38'),('.json','42dec056260d9b7c35cef5345d25f24a44ef1a2ba5b49f771597aa7cfc194576')):pin(str(Path(str(base)+ext).relative_to(ROOT)),h)
 src=(L/'ForcedZero24_0_5.lean').read_text();actual=(L/'FirstActual.lean').read_text();leaf=src.split('def forcedZero_24_0_5 : OriginalForcedZeroChainTarget :=',1)[1].split('\ntheorem ',1)[0]
 profiles=json.loads(re.search(r'profiles := (.*?),left :=',leaf).group(1).replace('!',''));left=json.loads(re.search(r'left := (.*?),right :=',leaf).group(1).replace('!',''));right=json.loads(re.search(r'right := (.*?),target :=',leaf).group(1).replace('!',''))
 assert 'target := canonicalTargetCode'in leaf and 'count := 73'in leaf and 'transpose := false'in leaf
 finalread=json.loads(leaf.split('readouts :=',1)[1].rsplit('}',1)[0].strip().replace('!',''));assert len(finalread)==12 and all(len(v)==5 for v in finalread)
 layout=(CL/'CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis')
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=read(ROOT/qp);assert profiles==q['representatives40'][24]['first_W12']
 assert left==[AB[0]if p&4 else RB[5]for p in profiles]and right==[AB[5]if p&4 else RB[0]for p in profiles]
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py';pin(str(hp.relative_to(ROOT)),'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695');im=load('first_forced_zero_actual_trace',hp).actual();WB=q['W_basis'];rows=[];target=0
 for h,i,k in product(range(4),range(8),range(8)):
  coeff=xor(1<<(25*t+5*a+b)for t in range(12)if profiles[t]>>h&1 for a,b in product(range(5),repeat=2)if left[t][a]>>i&1 and right[t][b]>>k&1);rhs=im[1<<i][WB[h]]>>k&1;rows.append(coeff|(rhs<<300));target|=rhs<<(64*h+8*i+k)
 code=int(re.search(r'^def canonicalTargetCode\s*:.*?:=\s*(\d+)',(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text(),re.M).group(1));assert target==code
 stages=re.findall(r'^def forcedZero_24_0_5_stage(\d+) : OriginalLabeledStep :=\n(.*?)(?=^def )',src,re.M|re.S);assert [int(i)for i,b in stages]==list(range(73));minorchecks=0;cellchecks=0
 for index,block in stages:
  index=int(index);free=int(re.search(r'free := (\d+)',block).group(1));at=re.search(r'freeAt := (.*)',block).group(1).strip();ats=[]if at=='Fin.elim0'else json.loads(at.replace('!',''));assert len(ats)==free and len(set(ats))==free and all(0<=p<300 for p in ats)
  labels=[tuple(map(int,z))for z in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',block)];readouts=[(int(p),int(f),json.loads(refs))for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',block)];assert len(readouts)==4*len(labels)==4*int(re.search(r'count := (\d+)',block).group(1))
  poly=set()
  for j,(t,a,b,c,d)in enumerate(labels):
   assert 0<=t<12 and 0<=a<b<5 and 0<=c<d<5;coords=[25*t+5*x+y for x,y in((a,c),(a,d),(b,c),(b,d))];forms=[]
   for offset,p in enumerate(coords):
    mask,f,refs=readouts[4*j+offset];assert mask==1<<p and f>>(free+1)==0 and all(0<=r<len(rows)for r in refs)
    scatter=xor(1<<ats[v-1]for v in bits(f)if v);assert xor(rows[r]for r in refs)==(1<<p)^scatter^((f&1)<<300);forms.append(f);cellchecks+=1
   poly^=pmul(forms[0],forms[3])^pmul(forms[1],forms[2]);minorchecks+=1
  tr=int(re.search(r'targetRow := (\d+)',block).group(1));rhs=int(re.search(r'targetRhs := (\d+)',block).group(1));tf=int(re.search(r'targetForm := (\d+)',block).group(1));assert tf>>(free+1)==0 and rhs==tf&1 and tr==xor(1<<ats[v-1]for v in bits(tf)if v)and poly==affinepoly(tf);rows.append(tr|(rhs<<300))
 assert len(rows)==329
 reads=0
 for t,p in enumerate(profiles):
  for j,refs in enumerate(finalread[t]):
   if p&4:assert all(0<=r<len(rows)for r in refs)and xor(rows[r]for r in refs)==1<<(25*t+20+j);reads+=1
 assert reads==30
 for token in('forcedZero_24_0_5.profiles=canonicalProfile 24','forcedZero_24_0_5.left=canonicalLayoutLeft 24 0 5','forcedZero_24_0_5.right=canonicalLayoutRight 24 0 5','forcedZero_24_0_5.target=canonicalTargetCode','by decide +kernel','(hc : CanonicalOriginalRawCase D e 24 0 5)','original_forced_zero_target_actual_raw_impossible forcedZero_24_0_5','forcedZero_24_0_5_good hr D hD e 24 0 5'):assert token in actual,token
 final=actual.split('theorem forced_zero_first_actual_raw_impossible',1)[1].split('end Sl3Rank',1)[0];assert all(t not in final for t in('hPositive','hNonzero','hleft','hright','hp :','htarget'))
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_FIRST_THREE_ROUND_FORCED_ZERO_ACTUAL_ORIGINAL_CASE_REVIEW_PASS',audit_source_sha256=sha(H/'independent_first_actual_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=2,exact_public_axiom_gates=ng,literal_original_case=[24,0,5],actual_initial_original300_coefficient_rows=256,necessary_same_original300_equations=73,ordinary_original_slot_minors_checked=minorchecks,original_cell_source_XOR_readouts=cellchecks,active_original_last_row_unit_readouts=reads,unchanged_original300_vector_retained=True,exact_actual_full_profile_basis_target_matches_independently_rebuilt=True,no_external_positive_support_nonzero_or_layout_match_premise_at_actual_leaf=True,final_actual_gate_exact_STD3_plus_old_E12_H1=True,new_native_premises=0,literal76_family_complete=False,whole_SEM12_point6_exclusion_proved=False,no_subject_exporter_verifier_compiler_solver_or_proof_module_imported=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_first_actual_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
