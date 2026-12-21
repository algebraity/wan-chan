"""Independent literal original300-variable multi-round minor review."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPT='5daade0fae8a0c45204904fa0cb8166d18b0105259f1e75b0013367f5b67284d';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def array_after(s,key):
 tail=s.split(key,1)[1];start=tail.index('[');depth=0
 for end in range(start,len(tail)):
  if tail[end]=='[':depth+=1
  if tail[end]==']':
   depth-=1
   if not depth:return json.loads(tail[start:end+1].replace('!','').replace('⟨','[').replace('⟩',']'))
 raise AssertionError('Missing literal list')
def affine_poly(form):return{0 if i==0 else 1<<(i-1)for i in range(form.bit_length())if form>>i&1}
def mul(p,q):
 out=set()
 for a,b in product(p,q):
  m=a|b
  if m in out:out.remove(m)
  else:out.add(m)
 return out
def plus(*ps):
 out=set()
 for p in ps:out^=p
 return out
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=L/'first_verification.json';pin(str(rp.relative_to(ROOT)),RECEIPT);d=read(rp)
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,r in d['rebuilt_objects_and_logs'].items():
  pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);log=(ROOT/r['log_path']).read_text();body=(ROOT/source).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',body)
  for gate,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[gate]=sorted(v.strip()for v in a.split(','))
 assert gates==d['exact_public_axiom_gates']and len(gates)==4 and set().union(*(set(a)for a in gates.values()))==set(d['qualified_axioms'])==STD
 assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']and not d['actual_whole_SEM12_point6_exclusion_proved']
 source=(L/'MultiRoundMinor2_8_13.lean').read_text();obj=source.split('def multiRoundMinor_2_8_13 : OriginalMinorChainTarget :=',1)[1];profiles=array_after(obj,'profiles :=');left=array_after(obj,'left :=');right=array_after(obj,'right :=');assert len(profiles)==len(left)==len(right)==12 and 'prefixCount := 28'in obj
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py';pin(str(hp.relative_to(ROOT)),'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695');table=load('multiround_independent_actual',hp).actual();WB=(1,4,64,128)
 # Reconstruct every original300-coordinate row from the full basis vectors.
 rows=[];rhs=[]
 for h,j,k in product(range(4),range(8),range(8)):
  row=xor(1<<(25*t+5*a+c)for t in range(12)for a,c in product(range(5),repeat=2)if(profiles[t]>>h&1)and(left[t][a]>>j&1)and(right[t][c]>>k&1));rows.append(row);rhs.append(dot(table[1<<j][WB[h]],1<<k))
 stages=[];readouts=0;original_slot_minors=0;truth_checks=0;maxref=0
 for si in range(29):
  body=source.split(f'def multiRoundMinor_2_8_13_stage{si} : OriginalLabeledStep :=',1)[1].split('\ndef ',1)[0];free=int(re.search(r'free := (\d+)',body).group(1));at=array_after(body,'freeAt :=');count=int(re.search(r'count := (\d+)',body).group(1));ro=array_after(body,'readouts :=');labels=array_after(body,'labels :=');target=int(re.search(r'targetRow := (\d+)',body).group(1));tr=int(re.search(r'targetRhs := (\d+)',body).group(1));tf=int(re.search(r'targetForm := (\d+)',body).group(1));assert len(at)==free==len(set(at))and all(0<=a<300 for a in at)and len(ro)==len(labels)==count and all(len(z)==4 for z in ro)
  combined=set()
  for r,label in zip(ro,labels):
   t,i,j,k,l=label;assert 0<=t<12 and 0<=i<j<5 and 0<=k<l<5;positions=(25*t+5*i+k,25*t+5*i+l,25*t+5*j+k,25*t+5*j+l)
   for(a,form,recover),pos in zip(r,positions):
    assert a==1<<pos and form<(1<<(free+1))and all(0<=z<256+si for z in recover)
    expanded=xor(1<<at[z]for z in range(free)if form>>(z+1)&1);assert a^expanded==xor(rows[z]for z in recover)and(form&1)==xor(rhs[z]for z in recover);readouts+=1
    if recover:maxref=max(maxref,max(recover))
   p=[affine_poly(z[1])for z in r];combined=plus(combined,mul(p[0],p[3]),mul(p[1],p[2]));original_slot_minors+=1
  assert combined==affine_poly(tf)and target==xor(1<<at[z]for z in range(free)if tf>>(z+1)&1)and tr==(tf&1)
  for z in range(1<<free):
   val=lambda f:dot(f>>1,z)^(f&1);assert xor(val(r[0][1])*val(r[3][1])^val(r[1][1])*val(r[2][1])for r in ro)==val(tf);truth_checks+=1
  if si<28:rows.append(target);rhs.append(tr)
  else:assert target==0 and tr==tf==1
  stages.append(dict(stage=si,free_original_coordinates=at,ordinary_original_minors=count,target_row=target,target_rhs=tr))
 assert len(rows)==284 and readouts==4*original_slot_minors and truth_checks==10080 and maxref<=283
 generic=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/MinorChains.lean').read_text()
 for token in('SourceMinorStep 300','sourcePrefix (packedSourceRows s.profiles s.left s.right) s.steps i.val','original_slot_chain_sound a c','original_slot_step_consequence a c','hg.2.1,hg.2.2','SourceHolds (originalProducts a c)','choose a ha','choose c hc','original_full_factors_source_holds','packed_full_rows_good'):assert token in generic
 assert d['literal_representative_case']==[2,8,13]and d['necessary_original300_variable_equations_appended']==28 and d['all_29_original_slot_minor_source_stages_kernel_checked']and not d['all_6974_minor_constant_cases_proved']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_FIRST_GENUINE_MULTIROUND_ORIGINAL300_MINOR_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_first_lean_audit.py'),subject_receipt_sha256=RECEIPT,authenticated_unique_file_pins=len(pins),fresh_sources=2,exact_public_STD3_axiom_gates=4,new_native_premises=0,literal_case=[2,8,13],actual_source_rows_rebuilt=256,original_source_coordinates=300,necessary_equations_appended_to_same_original_vector=28,final_contradiction_stages=1,ordinary_original_slot_minor_stages=29,total_ordinary_original_minors=original_slot_minors,source_XOR_original_readouts_checked=readouts,complete_local_original_free_coordinate_assignments_checked=truth_checks,maximum_prior_source_index_cited=maxref,all_symbolic_boolean_minor_identities_checked=True,zero_and_repeated_full_factors_retained=True,no_RREF_completeness_or_affine_replacement_premise=True,no_duplicate_Lean_build_or_exporter_solver_run=True,all_frozen_bytes_preserved=True,complete_multi_round_family_proved=False,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_first_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
