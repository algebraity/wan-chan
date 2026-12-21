"""Read-only artifact and literal same-original-588 certificate review."""
from pathlib import Path
from itertools import product
from collections import Counter
import ast,hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPTS={'linear_targets_verification.json':'7f82f5b836dfaac2306c55f975f1d41e93f7114b2c77bd04538c8ba8542cc3ba','first_linear_verification.json':'b172790e588beadc056d641c4356464664f947623926bb846695b02f432c7137','first_minor_verification.json':'3c74c233b9de74b3791f68f75bfb8a76f9da4978e9ac4c85ea9c7abf857279a9'}
STD={'propext','Quot.sound','Classical.choice'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def field(text,name):return ast.literal_eval(re.search(r'^\s+'+name+r' := (.+)$',text,re.M)[1].replace('!','').removesuffix(' }'))
def listdef(text,name):return ast.literal_eval(re.search(r'^def '+name+r' : List ℕ := (.+)$',text,re.M)[1])
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def main():
 start=time.monotonic();pins={};objects={};expected={};own=sha(__file__)
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in RECEIPTS.items():
  pin(str((L/n).relative_to(ROOT)),h);d=json.loads((L/n).read_text());assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  for k,table in d.items():
   if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,h in table.items():
     if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
  for p,o in d['rebuilt_objects_and_logs'].items():assert p not in objects;objects[p]=o
  for n,aa in d['exact_public_axiom_gates'].items():assert n not in expected;expected[n]=sorted(aa)
 actual={};census=Counter()
 for source,o in objects.items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);text=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',text)and 'error:'not in log and 'sorryAx'not in log
  parsed={n:sorted(z.strip()for z in aa.split(',')if z.strip())for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",log):parsed[n]=[]
  assert set(parsed)==set(re.findall(r'#print axioms ([\w.]+)',text))
  for n,aa in parsed.items():assert n not in actual and aa==expected[n]and set(aa)<=STD;actual[n]=aa;census[tuple(aa)]+=1
 assert actual==expected and len(actual)==19 and len(objects)==3
 helper=H.parent/'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py';pin(str(helper.relative_to(ROOT)),'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 s=importlib.util.spec_from_file_location('first588_separate_matrix',helper);G=importlib.util.module_from_spec(s);s.loader.exec_module(G);T=G.actual()
 target=sum(G.parity(T[1<<i][w],1<<k)<<(64*h+8*i+k)for h,w in enumerate([1,4,64,128])for i,k in product(range(8),repeat=2))
 analytic=json.loads((H/'data.json').read_text());linear=(L/'FirstLinear.lean').read_text();minor=(L/'FirstMinor.lean').read_text();generic=(L/'LinearTargets.lean').read_text()
 def source(text,ci,oi,minor=False):
  profile=field(text,'profiles');A=field(text,'left');C=field(text,'right');tt=field(text,'target');case=analytic['cases'][ci];orientation=case['orientations'][oi];assert tt==target and profile==case['first']
  if minor:
   leaf=orientation['leaves'][0];assert leaf['modes']==[0,0]and leaf['leaf']['kind']=='MINOR'
   domains=[orientation['modes'][j][0]['domains']for j in range(2)]
  else:assert orientation['kind']=='LINEAR';domains=orientation['base_domains']
  assert len(A)==len(C)==len(profile)==12
  for tables,masks in zip([A,C],domains):
   for bs,mask in zip(tables,masks):assert len(bs)==7 and G.span(bs)=={v for v in range(256)if mask>>v&1}
  rows=[sum(1<<(49*t+7*a+c)for t,a,c in product(range(12),range(7),range(7))if(profile[t]>>h&1)and(A[t][a]>>i&1)and(C[t][c]>>k&1))for h,i,k in product(range(4),range(8),range(8))]
  assert all(v.bit_length()<=588 for v in rows)
  return profile,A,C,rows
 profile,A,C,rows=source(linear,5,0);refs=field(linear,'references');assert refs==[225,227,235]and xor(rows[i]for i in refs)==0 and xor(target>>i&1 for i in refs)==1
 qpos=[0,1,2,3,4,5,7];separator=analytic['cases'][5]['orientations'][0]['separator196']
 assert refs==[64*(z//49)+8*qpos[(z%49)//7]+qpos[z%7]for z in range(196)if separator>>z&1]
 profile,A,C,rows=source(minor,2,1,True);rhs=[target>>i&1 for i in range(256)]
 assert rows==listdef(minor,'literalSourceRows')and rhs==listdef(minor,'literalSourceRhs')and len(rows)==256
 assert sum(sum(bool(a)for a in aa)*sum(bool(c)for c in cc)for aa,cc in zip(A,C))==108
 stage=minor.split('def stage0 : OriginalPhysicalLabeledStep where',1)[1].split('def stages',1)[0];freeat=field(stage,'freeAt');assert freeat==[0,99,106,204]and field(stage,'free')==4 and field(stage,'count')==4
 readouts=[(int(mask),int(form),ast.literal_eval('['+rr+']'))for mask,form,rr in re.findall(r'⟨(\d+),(\d+),\[([^]]*)\]⟩',stage)];assert len(readouts)==16
 labels=[tuple(map(int,v.split(',')))for v in re.findall(r'⟨([\d,]+)⟩',stage.split('labels :=',1)[1])];assert len(labels)==4
 for j,(t,i,k,a,b)in enumerate(labels):
  assert 0<=t<12 and 0<=i<k<8 and 0<=a<b<8
  for l,(ii,kk)in enumerate([(i,a),(i,b),(k,a),(k,b)]):
   mask,form,rr=readouts[4*j+l];expected=sum(1<<(49*t+7*u+v)for u,v in product(range(7),repeat=2)if(A[t][u]>>ii&1)and(C[t][v]>>kk&1))
   assert mask==expected and form<32 and all(z<256 for z in rr)
   assert xor(rows[z]for z in rr)==mask^xor(1<<freeat[a]for a in range(4)if form>>(a+1)&1)
   assert xor(rhs[z]for z in rr)==form&1
 assert field(stage,'targetRow')==0 and field(stage,'targetRhs')==field(stage,'targetForm')==1
 for assignment in range(16):
  values=[(f&1)^G.parity(f>>1,assignment)for mask,f,rr in readouts]
  assert xor((values[4*j]*values[4*j+3])^(values[4*j+1]*values[4*j+2])for j in range(4))==1
 assert field(minor,'prefixCount')==0 and 'stages := fun i => stages.getD i stage0'in minor and 'List ℕ := [0]'in minor and 'List ℕ := [1]'in minor
 for b in range(8):assert f'theorem checkedRowsBlock{b} : rowsBlockMatch {b} := by decide +kernel'in minor
 for token in ['32*b.val+j.val','n.val/32','n.val%32','List.ext_getElem','literalSourceRows.length=256','checkedStage0','matchesOriginalPhysicalSlots']:assert token in minor
 for token in ['combine_rows (originalProducts a c)','choose a ha','choose c hc','Submodule.mem_span_range_iff_exists_fun','original_full_factors_source_holds','packed_full_rows_good']:assert token in generic
 for token in ['(hD : D.eval=tau)','(e : Fin 12 ≃ J)','(hOutside :','(hProfiles :','(hA :','(hC :','original_selected_full_restriction_equations']:assert token in linear
 for token in ['restrictionTarget FirstLinear.canonicalW','FirstLinear.checkedTarget_matches_actual','checkedTarget.ordinary_impossible checkedTarget_good']:assert token in minor
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='SEPARATE_GENERIC_LINEAR_AND_FIRST_SEVEN_EIGHT_LITERAL_ORIGINAL588_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_hashes=RECEIPTS,authenticated_unique_file_pins=len(pins),accepted_source_object_log_triples=len(objects),exact_public_axiom_gates=len(actual),exact_axiom_set_census={','.join(k):v for k,v in census.items()},new_native_premises=0,
  generic_original_linear_soundness_read=True,linear_exact_case=[5,0],linear_original_source_rows=256,linear_references=refs,actual_target_coefficients=256,all_literal_full_domain_masks_and_padding_checked=True,
  minor_exact_case_orientation_leaf_modes=[2,1,0,0,0],minor_original_ragged_products=108,minor_same_original_source_dimension=588,minor_literal_source_rows=256,all8_memory_split_blocks_cover256=True,genuine_physical_minors=4,original588_readouts_checked=16,all_readout_XOR_equations_checked=True,full_boolean_polynomial_truth_assignments=16,
  original_factors_and_selected_e_kept=True,linear_actual_wrapper_profiles_domains_outside_explicit=True,minor_ordinary_scoped_only=True,automatic_actual_point7_8_domain_or_finite_cover_proved=False,whole_SEM12_excluded=False,
  no_exporter_verifier_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_first_leaves_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
