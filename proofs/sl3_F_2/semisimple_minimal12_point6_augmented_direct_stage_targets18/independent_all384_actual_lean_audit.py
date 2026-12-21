"""Read-only ALL384 ordinary augmented chains and exact actual metadata audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPT='094eb16d8a09ba8d2828fc413bd49e2dff81f4b5878a1c82f6cb1f991e8b9c64'
STD={'Classical.choice','Quot.sound','propext'};OLD=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb')as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def bits(v):
 while v:b=v&-v;yield b.bit_length()-1;v^=b
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:=\s*(.+)$',s,re.M)[1].replace('!',''))
def field(s,n):return int(re.search(r'\b'+n+r' := (\d+)',s)[1])
def affine(v):return{()if not i else(i,)for i in bits(v)}
def polynomial(a,b):
 p=set()
 for x in affine(a):
  for y in affine(b):
   z=tuple(sorted(set(x+y)))
   if z in p:p.remove(z)
   else:p.add(z)
 return p
def gates(source,log):
 assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',source)and'error:'not in log and'sorryAx'not in log
 pairs=[(n,sorted(z.strip()for z in a.split(',')if z.strip()))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]+[(n,[])for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
 assert len(pairs)==len(dict(pairs));d=dict(pairs);assert set(d)==set(re.findall(r'#print axioms ([\w.]+)',source));return d
def main():
 start=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin((L/'verification.json').relative_to(ROOT),RECEIPT);d=json.loads((L/'verification.json').read_text())
 assert d['literal_case_count']==d['completed_literal_certificates_authenticated_and_reused']==384 and d['fresh_sources_compiled']==7 and d['new_native_premises']==0
 for k,table in d.items():
  if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in table.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 accepted=d['accepted_literal_objects_and_logs'];rejected=d['rejected_original6gb_records'];assert len(accepted)==384 and len(rejected)==4
 retries={}
 for p,h in d['separate_unchanged12gb_retry_receipt_hashes'].items():
  r=json.loads((ROOT/p).read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  for source,o in r['rebuilt_objects_and_logs'].items():assert source not in retries;retries[source]=o;pin(source,r['formal_source_hashes'][source])
 assert set(retries)==set(rejected)
 for source,o in rejected.items():
  pin(o['log_path'],o['log_sha256']);bad=(ROOT/o['log_path']).read_text();assert o['returncode']==1 and'sorryAx'in bad and'excessive memory consumption'in bad
  assert accepted[source]==retries[source]and accepted[source]['olean_path']!=o['olean_path']
  assert o['olean_path']not in d['inherited_cached_dependency_olean_hashes']
 objects=dict(accepted);objects.update(d['rebuilt_objects_and_logs']);axioms={};census=Counter()
 for source,o in objects.items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
  if 'source_sha256'in o:pin(source,o['source_sha256'])
  s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();gg=gates(s,log)
  if 'returncode'in o:assert o['returncode']==0
  if 'exact_public_axiom_gates'in o:assert gg==o['exact_public_axiom_gates']
  for n,aa in gg.items():assert n not in axioms;axioms[n]=aa;census[tuple(aa)]+=1
  if source in accepted:
   leaf='Sl3Rank.Sl3.Sem12SlotMinors.augmentedMinor_'+Path(source).stem.removeprefix('AugmentedMinor')
   assert set(gg[leaf+'_good'])==set(gg[leaf+'_ordinary_impossible'])==STD and all(set(z)<=STD for z in gg.values())
 for n,aa in d['exact_public_axiom_gates'].items():assert axioms[n]==aa
 assert len(d['exact_public_axiom_gates'])==9
 assert set(axioms['Sl3Rank.Sl3.Sem12ProfileCounts.all384_augmented_direct_actual_original_raw_impossible'])==OLD
 # Original accepted collection type was reused, including its real proof/log.
 support=d['authenticated_prior_source_object_log_input_and_engine_hashes'];type_source='lean/sl3_F_2/'+H.name+'/CollectionTypes.lean'
 type_objects=[p for p in d['inherited_cached_dependency_olean_hashes']if p.endswith('/'+H.name+'/CollectionTypes.olean')];assert len(type_objects)==1
 type_log=type_objects[0].split('/lib/')[0]+'/CollectionTypes.log';assert type_log in support
 gg=gates((ROOT/type_source).read_text(),(ROOT/type_log).read_text());assert gg=={'Sl3Rank.Sl3.Sem12ProfileCounts.checked_augmented_direct_actual_raw_impossible':sorted(OLD)}
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads((ROOT/qp).read_text())
 gh=H.parent/'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py';pin(gh.relative_to(ROOT),'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e');sp=importlib.util.spec_from_file_location('aug384_own_literal_matrix',gh);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);T=G.actual()
 layout=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis')
 paired=q['coupled_line_opposite_span_choices27'];points=[z['y']for z in paired];cases={};counts=Counter();maxfree=0
 for source,o in accepted.items():
  s=(ROOT/source).read_text();case=tuple(map(int,Path(source).stem.removeprefix('AugmentedMinor').split('_')));ci,ai,cr=case;leaf='augmentedMinor_'+'_'.join(map(str,case));assert case not in cases
  block=s.split('def '+leaf+' :',1)[1].split('\ndef ',1)[0]
  pf=json.loads(re.search(r'profiles := (.*?),left :=',block)[1].replace('!',''));A=json.loads(re.search(r'left := (.*?),right :=',block)[1].replace('!',''));C=json.loads(re.search(r'right := (.*?),target :=',block)[1].replace('!',''))
  assert pf==q['representatives40'][ci]['first_W12']and A==[AB[ai]if p&4 else RB[cr]for p in pf]and C==[AB[cr]if p&4 else RB[ai]for p in pf]and'target := canonicalTargetCode'in block
  point=field(block,'point');slots=json.loads(re.search(r'slots := !?(\[[0-9,]+\])',block)[1]);assert point==points[ai]==points[cr]and len(slots)==len(set(slots))==6 and all(0<=t<12 and not(pf[t]&4)for t in slots)
  wword=next(v for v in range(16)if G.linear(q['W_basis'],v)==point);assert sum(G.parity(p,wword)for p in pf)>=2
  assert G.rank([T[point][a]for a in G.UNITS])==4
  rows=[];rhs=[]
  for h,i,k in product(range(4),range(8),range(8)):
   rows.append(xor(1<<(25*t+5*a+b)for t in range(12)if pf[t]>>h&1 for a,b in product(range(5),repeat=2)if A[t][a]>>i&1 and C[t][b]>>k&1));rhs.append(T[1<<i][q['W_basis'][h]]>>k&1)
  for t in slots:rows.append(xor(1<<(25*t+5*a+b)for a,b in product(range(5),repeat=2)if G.parity(A[t][a],point)and G.parity(C[t][b],point)));rhs.append(1)
  assert len(rows)==len(rhs)==262;counts['original_equations']+=262
  if leaf+'_literalSourceRows'in s:assert rows==literal(s,leaf+'_literalSourceRows')and rhs==literal(s,leaf+'_literalSourceRhs')
  rows=[r|(v<<300)for r,v in zip(rows,rhs)];stages=re.findall(r'^def '+leaf+r'_stage(\d+) : OriginalLabeledStep :=\n(.*?)(?=^def )',s,re.M|re.S);assert [int(j)for j,z in stages]==list(range(len(stages)))and stages
  appended=[]
  for idx,stage in stages:
   n=field(stage,'free');at=re.search(r'freeAt := (.*)',stage)[1].strip();free=[]if at=='Fin.elim0'else json.loads(at.replace('!',''));assert len(free)==len(set(free))==n and all(0<=a<300 for a in free);maxfree=max(maxfree,n)
   labels=[tuple(map(int,z))for z in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',stage)];readouts=[(int(p),int(f),json.loads(refs))for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',stage)]
   assert len(labels)==field(stage,'count')and len(readouts)==4*len(labels);poly=set()
   for j,(t,a,b,c,e)in enumerate(labels):
    assert 0<=t<12 and 0<=a<b<5 and 0<=c<e<5;forms=[]
    for off,(aa,cc)in enumerate([(a,c),(a,e),(b,c),(b,e)]):
     mask,f,refs=readouts[4*j+off];assert mask==1<<(25*t+5*aa+cc)and f>>(n+1)==0 and all(0<=z<len(rows)for z in refs)
     assert xor(rows[z]for z in refs)==mask^xor(1<<free[i-1]for i in bits(f)if i)^((f&1)<<300);forms.append(f);counts['original_readout_XORs']+=1;counts['cited_equations']+=len(refs)
    poly^=polynomial(forms[0],forms[3])^polynomial(forms[1],forms[2]);counts['original_slot_minors']+=1
   tr=field(stage,'targetRow');tb=field(stage,'targetRhs');tf=field(stage,'targetForm');assert tf>>(n+1)==0 and tb==tf&1 and tr==xor(1<<free[i-1]for i in bits(tf)if i)and poly==affine(tf)
   rows.append(tr|(tb<<300));appended.append((tr,tb));counts['necessary_stages']+=1
  assert appended[-1]==(0,1)and field(block,'prefixCount')==len(stages)-1
  if leaf+'_targetRows'in s:assert literal(s,leaf+'_targetRows')==[r for r,b in appended]and literal(s,leaf+'_targetRhs')==[b for r,b in appended]
  assert '(hdiag :'in s and not any(z in s for z in['(hNonzero :','(hPositive :'])
  cases[case]=(source,leaf);counts['ordinary_final_contradictions']+=1
 assert sorted(cases)==[tuple(z)for z in d['exact_ordered_literal_cases']]and len(cases)==384
 # Every checked metadata entry uses this exact old leaf, complete table matches and derived diagonals.
 ordered=sorted(cases)
 for j in range(6):
  p=L/f'CollectionChunk{j:02d}.lean';s=p.read_text();entries=re.findall(r'⟨\((\d+),(\d+),(\d+)\),([\w_]+),([\w_]+),by decide \+kernel,by decide \+kernel,by decide \+kernel,rfl,by decide \+kernel,by decide \+kernel,by decide \+kernel,by decide \+kernel⟩',s)
  assert len(entries)==64 and[tuple(map(int,z[:3]))for z in entries]==ordered[64*j:64*j+64]
  for a,b,c,leaf,good in entries:
   source,expected=cases[int(a),int(b),int(c)];assert leaf==expected and good==expected+'_good'and'import '+source[5:-5].replace('/','.')in s
  assert f'augmented_direct_chunk{j:02d}.length=64 := by decide +kernel'in s
 # Actual adapter and Main have no extra caller-side diagonal or factor-support premise.
 typ=(ROOT/type_source).read_text();ms=(L/'Main.lean').read_text();assert '(hc : CanonicalOriginalRawCase D e s.key.1 s.key.2.1 s.key.2.2)'in typ
 assert 'augmented_minor_target_actual_original_raw_impossible s.leaf s.good hr D hD e'in typ and's.point_eq s.same_point s.middle_count s.slots_zero hc'in typ
 assert 'def checkedAugmentedDirectCases (m : Fin 384)'in ms and': (checkedAugmentedDirectCases m).leaf.good :='in ms
 actual=ms.split('theorem all384_augmented_direct_actual_original_raw_impossible',1)[1].split('end Sl3Rank',1)[0]
 assert '(hr : r≤18)'in actual and'(hD : D.eval=tau)'in actual and'(hc : CanonicalOriginalRawCase'in actual
 assert not any(z in actual for z in['(hdiag :','(hSupport :','(hNonzero :','(hPositive :','(hmatch :'])
 # Reconstruct the full repository import closure separately, without producer closure functions.
 seen=set();pending=[str((L/'Main.lean').relative_to(ROOT))]
 while pending:
  source=pending.pop()
  if source in seen:continue
  seen.add(source)
  for line in re.findall(r'^import ([^\n]+)$',(ROOT/source).read_text(),re.M):
   for mod in line.split():
    p='lean/'+mod.replace('.','/')+'.lean'
    if(ROOT/p).is_file():pending.append(p)
 assert seen==set(d['formal_source_hashes'])and len(seen)==10001
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='SEPARATE_ALL384_AUGMENTED_ORDINARY_AND_ACTUAL_ORIGINAL_RAW_COLLECTION_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_sha256=RECEIPT,authenticated_unique_file_pins=len(pins),accepted_original_literal_source_object_log_triples=384,new_metadata_source_object_log_triples=7,reused_collection_type_object_log_authenticated=True,all10001_repository_source_import_closure_reconstructed=True,exact_printed_gate_count_in_accepted_leaf_and_metadata_objects=len(axioms),axiom_set_census={','.join(k):v for k,v in census.items()},final_actual_axioms=sorted(OLD),new_native_premises=0,all_four_memory_rejected_objects_and_sorryAx_excluded=True,all_four_unchanged_source12gb_successful_retries_authenticated=True,all384_exact_canonical_profiles_full_bases_points_inactive_slots_and_middle_counts_checked=True,all384_actual256_plus6_original_diagonal_rows_rebuilt=True,original_product_source_dimension=300,all_original_readout_XORs_and_Boolean_minor_identities_checked=True,literal_certificate_counts=dict(counts),maximum_stage_original_free_coordinates=maxfree,all_six64case_metadata_lists_match_exact_same_original_leaf_keys=True,no_extra_actual_diagonal_support_nonzero_positive_or_layout_match_premise=True,family5_exact_catalogue_key_adapter_separate=True,whole_SEM12_point6_excluded=False,no_exporter_producer_compiler_or_solver_run=True,no_successful_leaf_rebuilt=True,all_frozen_subject_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_all384_actual_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
