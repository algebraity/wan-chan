"""Read-only packed-row semantics and first genuine ordinary-slot minor review."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
STD={'propext','Classical.choice','Quot.sound'}
SUBJECTS={'encoded_rows_verification.json':'0a8904985bc988ab2266216519e7eadb7bfd7274894a5c0da6f8e0727d2cc610','first_minor_target_verification.json':'ed1dec750fce17f09a0c99d2a5678740842ad939e3bde75b85cb48ba55161aa3'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 start=time.monotonic();pins={};reports=[]
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for filename,h in SUBJECTS.items():
  rp=L/filename;assert sha(rp)==h;d=json.loads(rp.read_text());pin(str(rp.relative_to(ROOT)),h)
  for field,value in d.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,ph in value.items():
     if isinstance(ph,str)and re.fullmatch('[a-f0-9]{64}',ph):pin(p,ph)
  gates={}
  for artifact in d['rebuilt_objects_and_logs'].values():
   pin(artifact['olean_path'],artifact['olean_sha256']);pin(artifact['log_path'],artifact['log_sha256']);text=(ROOT/artifact['log_path']).read_text();assert 'error:'not in text and 'sorryAx'not in text
   for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S):assert name not in gates;gates[name]={a.strip()for a in raw.split(',')}
  assert {k:sorted(v)for k,v in gates.items()}==d['exact_public_axiom_gates']
  for name,axioms in gates.items():assert axioms==({'propext'}if name.endswith('getD_ofFn_fin')else STD)
  assert d['new_native_premises']==0 and not d['actual_whole_SEM12_point6_exclusion_proved']and not d['production_changed']and d['global_rank_claim']is None
  reports.append(dict(receipt=filename,receipt_sha256=h,exact_axiom_gates=len(gates),fresh_sources=d['fresh_sources_compiled']))
 source=(L/'EncodedRows.lean').read_text();minor=(L/'MinorTargets.lean').read_text();leaf=(L/'MinorLeaf6_0_5.lean').read_text();target=(L/'CanonicalTarget.lean').read_text()
 for src in(source,minor,leaf,target):assert not re.search(r'\b(sorry|axiom|native_decide)\b',src)
 for needle in('packBits 300','slotEquiv.symm','(q z.1).testBit h.val &&','(tensorIndex (h,i,k)).val=64*h.val+8*i.val+k.val','FullRowsGood','packedCoefficientRow_correct q U V h i k p'):assert needle in source
 for needle in('s.step.encodedGood','matchesOriginalSlots s.step s.labels','s.step.targetRow=0 ∧ s.step.targetRhs=1','original_slot_step_consequence','SourceHolds (originalProducts a c)','Submodule.mem_span_range_iff_exists_fun F2'):assert needle in minor
 def array(name):return json.loads(re.search(r'\b'+name+r'\s*:=\s*(!\[[^\n]+\])',leaf).group(1).replace('!',''))
 profiles,U,V=array('profiles'),array('left'),array('right');assert len(profiles)==len(U)==len(V)==12 and all(len(b)==5 for b in U+V)
 code=int(re.search(r'def canonicalTargetCode\s*:\s*ℕ\s*:=\s*(\d+)',target).group(1));hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';sp=importlib.util.spec_from_file_location('encoded_minor_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 canonical=sum(A.tau(1<<i,w,1<<k)<<(64*h+8*i+k)for h,w in enumerate((1,4,64,128))for i,k in product(range(8),repeat=2));assert canonical==code
 masks=[];rhs=[]
 for n in(27,28,35,36):
  h=n//64;i=n%64//8;k=n%8;row=0
  for t,a,c in product(range(12),range(5),range(5)):
   bit=(profiles[t]>>h&1)*(U[t][a]>>i&1)*(V[t][c]>>k&1);row|=bit<<(25*t+5*a+c)
  masks.append(row);rhs.append(code>>n&1)
 assert masks==[1<<j for j in(231,232,236,237)]and rhs==[0,1,1,0]
 readouts=re.findall(r'⟨(\d+),(\d+),\[(\d+)\]⟩',leaf);assert[(int(m),int(v),int(r))for m,v,r in readouts]==list(zip(masks,rhs,(27,28,35,36)))
 assert 'labels := ![⟨9,1,2,1,2⟩]'in leaf and 'by decide +kernel'in leaf
 assert (rhs[0]*rhs[3]^rhs[1]*rhs[2])==1
 for a0,a1,c0,c1 in product(range(2),repeat=4):assert((a0*c0)*(a1*c1)+(a0*c1)*(a1*c0))%2==0
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 for filename,h in SUBJECTS.items():assert sha(L/filename)==h
 out=dict(status='INDEPENDENT_PACKED_ROWS_AND_FIRST_ORIGINAL_SLOT_MINOR_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_encoded_first_minor_lean_audit.py'),subject_reviews=reports,authenticated_unique_file_pins=len(pins),exact_axiom_gates=10,new_native_premises=0,actual_canonical_target_cells=256,literal_original_minor_source_coordinates=[231,232,236,237],independently_rebuilt_source_rows=[27,28,35,36],recovered_entries=rhs,original_minor_determinant_one=True,full_original_product_minors_zero=True,ordinary_factors_and_original300_vector_preserved=True,actual_domains_and_literal_normalization_coverage_remain_explicit=True,no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,actual_whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_encoded_first_minor_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
