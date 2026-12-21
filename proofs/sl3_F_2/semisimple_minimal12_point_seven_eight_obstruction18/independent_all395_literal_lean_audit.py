"""Read-only ALL395 source/certificate/artifact and metadata-recovery audit.

No exporter, producer, Lean compiler, or solver is imported or executed.  The
previously reviewed first leaf text is used only as a fixed wrapper template;
all literal domains, original coefficient rows, XORs and Boolean polynomial
identities are reconstructed here from the displayed full factors.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import ast, hashlib, importlib.util, json, re, time

H=Path(__file__).resolve().parent; ROOT=H.parents[2]; L=ROOT/'lean/sl3_F_2'/H.name
STD={'propext','Quot.sound','Classical.choice'}
SUBJECTS={
 'literal_family_verification.json':'9e1f8bad00b3bb3b9fcb523284d64013283994718796909bb5dfc7d3a97bd298',
 'literal_collection_verification.json':'f6def533e2fac6b7458925b7366aec8e0f3eee8a50726625e82400787425d299',
 'literal_collection_pilot_verification.json':'0dd50bd17cb0fca51f73bb4a97033993a34605067f4ee460e5c36b5087701e09',
 'first_linear_verification.json':'b172790e588beadc056d641c4356464664f947623926bb846695b02f432c7137',
 'first_minor_verification.json':'3c74c233b9de74b3791f68f75bfb8a76f9da4978e9ac4c85ea9c7abf857279a9'}
NAME=H.name; PRE='Sl3Rank.Sl3.Sem12SevenEightSlots.'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def field(s,n):return ast.literal_eval(re.search(r'^\s+'+n+r' := (.+)$',s,re.M)[1].replace('!','').removesuffix(' }'))
def lst(xs):return '['+','.join(map(str,xs))+']'
def arr(xs):return '!'+lst(xs)
def setfield(s,n,v):return re.sub(r'(^\s+'+n+r' := )[^\n]+',lambda m:m[1]+v,s,flags=re.M)
def listdef(s,n):return ast.literal_eval(re.search(r'^def '+n+r' : List ℕ := (.+)$',s,re.M)[1])
def replace_list(s,n,v):return re.sub(r'(^def '+n+r' : List ℕ := )[^\n]+',lambda m:m[1]+lst(v),s,flags=re.M)
def polynomial(a,b):
 """Sparse Boolean monomials represented by variable SETS, rather than encoding indices."""
 out=set()
 for i in bits(a):
  for j in bits(b):
   term=frozenset(z for z in (i,j)if z)
   if term in out:out.remove(term)
   else:out.add(term)
 return out
def affine_poly(a):return {frozenset()if i==0 else frozenset([i])for i in bits(a)}
def fullbasis(mask):
 values={v for v in range(256)if mask>>v&1};span={0};basis=[]
 assert 0 in values and all(not(v&64)for v in values)
 for v in sorted(values):
  if v not in span:basis.append(v);span|={u^v for u in tuple(span)}
 assert span==values and len(basis)<=7
 return basis+[0]*(7-len(basis))
def rows_from(profiles,A,C):
 rows=[0]*256
 for t in range(12):
  am=[sum((a>>i&1)<<j for j,a in enumerate(A[t]))for i in range(8)]
  cm=[sum((c>>k&1)<<j for j,c in enumerate(C[t]))for k in range(8)]
  for i,k in product(range(8),repeat=2):
   point=xor(cm[k]<<(7*j)for j in bits(am[i]))<<(49*t)
   for h in bits(profiles[t]):rows[64*h+8*i+k]^=point
 return rows
def minor_readout(A,C,t,i,k):
 return sum(1<<(49*t+7*u+v)for u,v in product(range(7),repeat=2)if(A[t][u]>>i&1)and(C[t][v]>>k&1))
def parse_gates(source,log):
 assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',re.sub(r'#print axioms[^\n]*','',source))
 assert 'error:'not in log and 'sorryAx'not in log
 pairs=[(n,sorted(z.strip()for z in aa.split(',')if z.strip()))for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]
 pairs +=[(n,[])for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
 assert len(dict(pairs))==len(pairs)
 result=dict(pairs);assert set(result)==set(re.findall(r'#print axioms ([\w.]+)',source))
 assert all(set(v)<=STD for v in result.values())
 return result
def stage_text(j,s):
 read=arr(arr('⟨'+str(m)+','+str(f)+','+lst(r)+'⟩'for m,f,r in zip(ms,fs,rs))for ms,fs,rs in zip(s['masks'],s['forms'],s['refs']))
 return f'''def stage{j} : OriginalPhysicalLabeledStep where
  step := {{
    free := {len(s['free_at'])}
    freeAt := {arr(s['free_at'])if s['free_at']else'Fin.elim0'}
    count := {len(s['labels'])}
    readouts := {read}
    targetRow := {s['target_row']}
    targetRhs := {s['target_rhs']}
    targetForm := {s['target_form']} }}
  labels := {arr('⟨'+','.join(map(str,z))+'⟩'for z in s['labels'])}

'''
def minor_wrapper(template,ns,profiles,A,C,target,rows,rhs,stages):
 n=len(stages);base=template
 base=re.sub(r'def stage0 : OriginalPhysicalLabeledStep where[\s\S]*?(?=def stages)',lambda m:''.join(stage_text(j,s)for j,s in enumerate(stages)),base,count=1)
 base=re.sub(r'^def stages : List OriginalPhysicalLabeledStep := .+$',lambda m:'def stages : List OriginalPhysicalLabeledStep := '+lst('stage'+str(j)for j in range(n)),base,flags=re.M)
 for k,v in [('profiles',arr(profiles)),('left',arr(arr(z)for z in A)),('right',arr(arr(z)for z in C)),('target',str(target)),('prefixCount',str(n-1)),('stages',f'fun i => stages.getD i stage{n-1}')]:base=setfield(base,k,v)
 for k,v in [('literalSourceRows',rows),('literalSourceRhs',rhs),('targetRows',[s['target_row']for s in stages]),('targetRhs',[s['target_rhs']for s in stages])]:base=replace_list(base,k,v)
 old=re.search(r'theorem checkedStage0[\s\S]*?decide \+kernel\n',base)[0]
 base=base.replace(old,''.join(old.replace('checkedStage0','checkedStage'+str(j)).replace('stage0.step','stage'+str(j)+'.step').replace('stage0.labels','stage'+str(j)+'.labels').replace('(directRows 0)','(directRows '+str(j)+')').replace('(directRhs 0)','(directRhs '+str(j)+')')for j in range(n)))
 base=base.replace('    · exact checkedStage0\n',''.join('    · exact checkedStage'+str(j)+'\n'for j in range(n)))
 base=base.replace('#print axioms '+PRE+'FirstMinor.checkedStage0\n',''.join('#print axioms '+PRE+'FirstMinor.checkedStage'+str(j)+'\n'for j in range(n)))
 return base.replace('Sem12SevenEightSlots.FirstMinor','Sem12SevenEightSlots.'+ns)
def metadata_key(kind,ci,oi,li):return '{linear:='+('true'if kind=='linear'else'false')+',profile:='+str(ci)+',orientation:='+str(oi)+',leaf:='+('none'if li<0 else'some '+str(li))+'}'
def certificate_text(idx,item):
 kind,(ci,oi,li),ns,profiles,A,C=item;name='certificate'+str(idx).zfill(3);ns=PRE+ns
 text=f'''def {name} : Certificate where
  metadata := {{key:={metadata_key(kind,ci,oi,li)},profiles:={arr(profiles)},left:={arr(arr(z)for z in A)},right:={arr(arr(z)for z in C)}}}
  impossible := by
    intro af cf hT hA hC
'''
 if kind=='linear':text+=f'''    apply {ns}.checkedTarget_ordinary_impossible af cf ?_ hA hC
    intro h i k
    rw [{ns}.checkedTarget_matches_actual]
    exact hT h i k
'''
 else:text+=f'    exact {ns}.checkedTarget_ordinary_impossible af cf hT hA hC\n'
 return text+'\n'
def main():
 tick=time.monotonic();own=sha(__file__);pins={};receipts={};gate_census=Counter();all_gates={};all_objects={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in SUBJECTS.items():
  pin(str((L/n).relative_to(ROOT)),h);d=json.loads((L/n).read_text());receipts[n]=d
  assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  for k,table in d.items():
   if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,h in table.items():
     if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
  for source,o in d['rebuilt_objects_and_logs'].items():
   pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
   if 'source_sha256'in o:pin(source,o['source_sha256'])
   if source in all_objects:assert all_objects[source]==o
   else:all_objects[source]=o
 family=receipts['literal_family_verification.json'];collection=receipts['literal_collection_verification.json'];pilot=receipts['literal_collection_pilot_verification.json']
 assert family['fresh_sources_compiled']==393 and family['reused_frozen_first_literals']==2
 assert family['linear_literal_count']==325 and family['physical_minor_literal_count']==70
 assert collection['fresh_sources_compiled']==collection['compiler_calls_in_this_recovery']==0
 assert collection['reused_successful_source_objects']==14 and collection['main_original_compile_timing_unknown']
 assert len(all_objects)==409
 for source,o in all_objects.items():
  source_text=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();parsed=parse_gates(source_text,log)
  if 'exact_public_axiom_gates'in o:assert parsed==o['exact_public_axiom_gates']
  for n,aa in parsed.items():assert n not in all_gates;all_gates[n]=aa;gate_census[tuple(aa)]+=1
 for d in [collection,pilot,receipts['first_linear_verification.json'],receipts['first_minor_verification.json']]:
  for n,aa in d['exact_public_axiom_gates'].items():assert all_gates[n]==aa
 assert sum(len(o['exact_public_axiom_gates'])for o in family['rebuilt_objects_and_logs'].values())==2321
 assert len(collection['exact_public_axiom_gates'])==412
 recovery_path='.work/agent3/sem12_literal_collection_parser_recovery_evidence/successful_objects_recovery_input.json'
 pin(recovery_path,'05fc07a44745013bd8be54e2270452aa7db5ceabc2df85b562f0ae5db3c06c2d');recovery=json.loads((ROOT/recovery_path).read_text())
 assert recovery['original_driver_exit_code']==1 and recovery['unknown_main_compile_timing_explicit']and recovery['rebuilt_objects_and_logs']==collection['rebuilt_objects_and_logs']
 for tag in ['original_verifier','original_progress','preserved_verifier','preserved_progress']:pin(recovery[tag+'_path'],recovery[tag+'_sha256'])
 assert recovery['original_verifier_sha256']==recovery['preserved_verifier_sha256']and recovery['original_progress_sha256']==recovery['preserved_progress_sha256']
 main_ns=PRE+'LiteralFamily.Collection.';assert all_gates[main_ns+'all395_keys_nodup']==[]
 for n in ['all395_count','all395_exact_keys','all395_ordinary_impossible']:assert set(all_gates[main_ns+n])==STD
 # Independently traverse only repository Lean imports, including complete ordinary and collection closures.
 def closure(seeds):
  seen=set();pending=list(seeds)
  while pending:
   p=pending.pop()
   if p in seen:continue
   seen.add(p);text=(ROOT/p).read_text()
   for line in re.findall(r'^import ([^\n]+)$',text,re.M):
    for module in line.split():
     q='lean/'+module.replace('.','/')+'.lean'
     if(ROOT/q).is_file():pending.append(q)
  return seen
 assert closure(family['byte_checked_generated_export_hashes'])==set(family['formal_source_hashes'])
 assert closure(collection['byte_checked_generated_export_hashes'])==set(collection['formal_source_hashes'])
 # Own literal matrix primitive, previously reviewed; no subject exporter or negative helper.
 helper=H.parent/'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(str(helper.relative_to(ROOT)),'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 spec=importlib.util.spec_from_file_location('all395_own_literal_matrices',helper);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);T=G.actual()
 target=sum(G.parity(T[1<<i][w],1<<k)<<(64*h+8*i+k)for h,w in enumerate([1,4,64,128])for i,k in product(range(8),repeat=2));rhs=[target>>j&1 for j in range(256)]
 analytic=json.loads((H/'data.json').read_text());prep=json.loads((L/'literal_family_preparation.json').read_text())['records']
 cases=[]
 for ci,c in enumerate(analytic['cases']):
  for oi,o in enumerate(c['orientations']):
   if o['kind']=='LINEAR':cases.append(('linear',(ci,oi,-1)))
   for li,z in enumerate(o.get('leaves',[])):cases.append((z['leaf']['kind'].lower(),(ci,oi,li)))
 cases.sort();assert len(cases)==len(set(cases))==395
 assert family['exact_ordered_literal_cases']==[[k,list(c)]for k,c in cases]
 first_linear=(L/'FirstLinear.lean').read_text();first_minor=(L/'FirstMinor.lean').read_text()
 counts=Counter();records=[];minor_max_free=0
 for kind,(ci,oi,li)in cases:
  ns='FirstLinear'if(kind,ci,oi,li)==('linear',5,0,-1)else'FirstMinor'if(kind,ci,oi,li)==('minor',2,1,0)else('LinearCase'if kind=='linear'else'PhysicalMinorCase')+'_'.join('B'if z<0 else str(z)for z in(ci,oi,li))
  filename=ns+'.lean';source=(L/filename).read_text();meta=prep[filename]
  assert meta['kind']==kind and meta['case']==[ci,oi,li]and meta['namespace']==ns and meta['source_sha256']==sha(L/filename)
  assert meta['reused_frozen_first']==(ns in['FirstLinear','FirstMinor'])
  c=analytic['cases'][ci];o=c['orientations'][oi];profiles=c['first']
  if li<0:domains=o['base_domains'];cert=o
  else:
   z=o['leaves'][li];domains=[o['modes'][j][z['modes'][j]]['domains']for j in range(2)];cert=z['leaf']
  A,C=[[fullbasis(mask)for mask in ds]for ds in domains]
  assert field(source,'profiles')==profiles and field(source,'left')==A and field(source,'right')==C and field(source,'target')==target
  rows=rows_from(profiles,A,C);counts['literal_original_rows']+=len(rows)
  assert all(z.bit_length()<=588 for z in rows)
  if kind=='linear':
   refs=field(source,'references');qpos=[0,1,2,3,4,5,7]
   assert refs==[64*(z//49)+8*qpos[(z%49)//7]+qpos[z%7]for z in bits(cert['separator196'])]
   assert xor(rows[j]for j in refs)==0 and xor(rhs[j]for j in refs)==1
   expected=first_linear
   for n,v in [('profiles',arr(profiles)),('left',arr(arr(z)for z in A)),('right',arr(arr(z)for z in C)),('target',str(target)),('references',str(refs))]:expected=setfield(expected,n,v)
   expected=expected.replace('Sem12SevenEightSlots.FirstLinear','Sem12SevenEightSlots.'+ns)
   if ns!='FirstLinear':
    expected='import sl3_F_2.'+NAME+'.FirstLinear\n'+expected
    expected=expected.replace('literalTarget256 checkedTarget.target h i k=restrictionTarget canonicalW h i k := by\n  decide +kernel','literalTarget256 checkedTarget.target h i k=restrictionTarget canonicalW h i k := by\n  exact FirstLinear.checkedTarget_matches_actual')
   assert source==expected,filename;counts['linear_positive_XORs']+=1;counts['linear_cited_rows']+=len(refs)
  else:
   assert rows==listdef(source,'literalSourceRows')and rhs==listdef(source,'literalSourceRhs')
   blocks=list(re.finditer(r'def stage(\d+) : OriginalPhysicalLabeledStep where\n([\s\S]*?)(?=def stage|def stages)',source));assert [int(b[1])for b in blocks]==list(range(len(blocks)))
   stages=[];row_prefix=list(rows);rhs_prefix=list(rhs)
   for j,b in enumerate(blocks):
    s=b[0];n=field(s,'free');free=[]if n==0 else field(s,'freeAt');cnt=field(s,'count')
    assert len(free)==n and len(set(free))==n and all(0<=v<588 for v in free);minor_max_free=max(minor_max_free,n)
    labels=[tuple(map(int,z.split(',')))for z in re.findall(r'⟨([\d,]+)⟩',s.split('labels :=',1)[1])]
    readouts=[(int(mask),int(form),ast.literal_eval('['+rr+']'))for mask,form,rr in re.findall(r'⟨(\d+),(\d+),\[([^]]*)\]⟩',s)]
    assert len(labels)==cnt and len(readouts)==4*cnt
    masks=[];forms=[];refs=[];polynomial_sum=set()
    for m,(t,i,k,a,bcol)in enumerate(labels):
     assert 0<=t<12 and 0<=i<k<8 and 0<=a<bcol<8
     mm=[];ff=[];rr=[]
     for off,(ii,kk)in enumerate([(i,a),(i,bcol),(k,a),(k,bcol)]):
      mask,f,rs=readouts[4*m+off]
      assert f.bit_length()<=n+1 and mask==minor_readout(A,C,t,ii,kk)
      assert all(0<=r<len(row_prefix)for r in rs)
      assert xor(row_prefix[r]for r in rs)==mask^xor(1<<free[v-1]for v in bits(f)if v)
      assert xor(rhs_prefix[r]for r in rs)==(f&1)
      mm.append(mask);ff.append(f);rr.append(rs);counts['readout_referenced_equations']+=len(rs)
     polynomial_sum^=polynomial(ff[0],ff[3]);polynomial_sum^=polynomial(ff[1],ff[2]);masks.append(mm);forms.append(ff);refs.append(rr)
    tr=field(s,'targetRow');tb=field(s,'targetRhs');tf=field(s,'targetForm')
    assert tf.bit_length()<=n+1 and tr==xor(1<<free[v-1]for v in bits(tf)if v)and tb==(tf&1)
    assert polynomial_sum==affine_poly(tf)
    stages.append(dict(free_at=free,labels=labels,masks=masks,forms=forms,refs=refs,target_row=tr,target_rhs=tb,target_form=tf))
    row_prefix.append(tr);rhs_prefix.append(tb);counts['minor_stages']+=1;counts['physical_minors']+=cnt;counts['original588_readouts']+=4*cnt
   assert stages and stages[-1]['target_row']==0 and stages[-1]['target_rhs']==1
   assert field(source,'prefixCount')==len(stages)-1
   assert meta.get('stages',len(stages))==len(stages)and meta.get('minors',sum(len(z['labels'])for z in stages))==sum(len(z['labels'])for z in stages)
   assert minor_wrapper(first_minor,ns,profiles,A,C,target,rows,rhs,stages)==source,filename
   counts['minor_final_zero_equals_one']+=1
  records.append((kind,(ci,oi,li),ns,profiles,A,C));counts[kind]+=1
 assert counts['linear']==325 and counts['minor']==70
 # Independently render the entire exact metadata collection from the checked records.
 chunk_sizes=[]
 for j in range(13):
  begin=32*j;chunk=records[begin:begin+32];tag=str(j).zfill(2);chunk_sizes.append(len(chunk))
  imports=['import sl3_F_2.'+NAME+'.LiteralFamilyTypes']+['import sl3_F_2.'+NAME+'.'+z[2]for z in chunk]
  expected='\n'.join(dict.fromkeys(imports))+f'''\n\nnamespace {PRE}LiteralFamily.Collection
open Matrix Finset Bits
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

'''+''.join(certificate_text(begin+i,z)for i,z in enumerate(chunk))
  expected+='def chunk'+tag+' : List Certificate := '+lst('certificate'+str(begin+i).zfill(3)for i in range(len(chunk)))+'\n'
  expected+='theorem chunk'+tag+'_length : chunk'+tag+'.length='+str(len(chunk))+' := by decide +kernel\n'
  expected+='end '+PRE+'LiteralFamily.Collection\n'
  expected+='#print axioms '+main_ns+'chunk'+tag+'_length\n'
  expected+=''.join('#print axioms '+main_ns+'certificate'+str(begin+i).zfill(3)+'\n'for i in range(len(chunk)))
  assert(L/('LiteralCollectionChunk'+tag+'.lean')).read_text()==expected,tag
 main=(L/'LiteralCollectionMain.lean').read_text()
 keys=re.search(r'^def allLiteralKeys : List CaseKey := (.+)$',main,re.M)[1]
 assert keys==lst(metadata_key(kind,*case)for kind,case,*rest in records)
 assert 'def allCertificates : List Certificate := '+'++'.join('chunk'+str(j).zfill(2)for j in range(13))in main
 assert 'allCertificates.map (fun c=>c.metadata.key)=allLiteralKeys := by decide +kernel'in main
 assert 'allLiteralKeys.Nodup := by decide +kernel'in main
 assert '(c : Certificate) (hc : c∈allCertificates) : OrdinaryImpossible c.metadata := c.impossible'in main
 assert chunk_sizes==[32]*12+[11]
 expected=''.join('import sl3_F_2.'+NAME+'.LiteralCollectionChunk'+str(j).zfill(2)+'\n'for j in range(13))
 expected+=f'''\nnamespace {PRE}LiteralFamily.Collection
open Matrix Finset Bits
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

def allCertificates : List Certificate := {"++".join('chunk'+str(j).zfill(2)for j in range(13))}
def allLiteralKeys : List CaseKey := {keys}
theorem all395_count : allCertificates.length=395 := by decide +kernel
theorem all395_exact_keys : allCertificates.map (fun c=>c.metadata.key)=allLiteralKeys := by decide +kernel
theorem all395_keys_nodup : allLiteralKeys.Nodup := by decide +kernel
theorem all395_ordinary_impossible (c : Certificate) (hc : c∈allCertificates) : OrdinaryImpossible c.metadata := c.impossible
end {PRE}LiteralFamily.Collection
'''
 expected+=''.join('#print axioms '+main_ns+n+'\n'for n in ['all395_count','all395_exact_keys','all395_keys_nodup','all395_ordinary_impossible'])
 assert main==expected
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 result=dict(status='SEPARATE_ALL395_ORDINARY_ORIGINAL588_AND_COMPLETE_METADATA_RECOVERY_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_hashes=SUBJECTS,authenticated_unique_file_pins=len(pins),accepted_original_leaf_source_object_log_triples=395,accepted_metadata_source_object_log_triples=14,exact_printed_axiom_gates=len(all_gates),exact_axiom_set_census={','.join(k):v for k,v in gate_census.items()},new_native_premises=0,all435_collection_repository_source_closure_reconstructed=True,all420_ordinary_repository_source_closure_reconstructed=True,all395_full_source_bodies_match_reviewed_wrapper_templates=True,all395_exact_original_profile_and_full_domain_masks_rebuilt=True,all395_exact_sorted_keys_and_nodup_checked=True,actual256_target_rebuilt_by_independent_matrix_primitive=True,original_coefficient_source_dimension=588,literal_certificate_counts=dict(counts),maximum_minor_free_original_coordinates=minor_max_free,all_minor_readout_equations_checked_on_same_original588_products=True,all_minor_Boolean_polynomial_identities_checked_symbolically=True,no_RREF_completeness_or_replacement_factors_assumed=True,all13_chunk_sources_independently_reconstructed_byte_for_byte=True,metadata_chunk_sizes=chunk_sizes,all412_metadata_transitive_printed_axiom_gates_authenticated=True,axiom_free_Nodup_gate_explicitly_authenticated=True,original_parser_only_rejection_and_preserved_successful_objects_authenticated=True,metadata_recovery_compiler_calls=0,original_Main_compile_timing_unknown=True,recovery_elapsed_is_authentication_only=True,all395_ordinary_objects_reused_in_metadata=True,full_original_D_embedding_profiles_outside_factors_preserved=True,actual_full_domain_extraction_alignment_capacity_and_case_coverage_pending=True,whole_SEM12_point7_8_excluded=False,no_exporter_producer_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-tick)
 destination=H/'independent_all395_literal_lean_audit.json';destination.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
