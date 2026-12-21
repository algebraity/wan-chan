"""Read-only all3426 ordinary certificate, actual-row and Lean artifact audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='0acb13cb736c8bffb05671e01ad8c442097b0ca4763b7187aeff6c10b4432560';FIRST='d7dfd14e730be13f66354acd6da9a317659068cbfe57a4d81a5cba1b12526ead';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def bits(z):
 while z:
  b=z&-z;yield b.bit_length()-1;z^=b
def poly(form,free):return{0 if j==0 else 1<<free[j-1]for j in bits(form)}
def multiply(a,b):
 out=set()
 for u in a:
  for v in b:
   m=u|v
   if m in out:out.remove(m)
   else:out.add(m)
 return out
def array(s,name):return json.loads(re.search(r'\b'+name+r'\s*:=\s*(!?\[[^\n]+\])',s).group(1).replace('!',''))
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=str((L/'verification.json').relative_to(ROOT));pin(rp,PRIMARY);d=json.loads((ROOT/rp).read_text());fp='lean/sl3_F_2/semisimple_minimal12_point6_one_round_minor_targets18/first_verification.json';pin(fp,FIRST);first=json.loads((ROOT/fp).read_text())
 for receipt in[d,first]:
  for field,value in receipt.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,h in value.items():
     if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 def artifacts(receipt):
  gates={}
  for source,o in receipt['rebuilt_objects_and_logs'].items():
   pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',s)and 'error:'not in log and 'sorryAx'not in log
   parsed={n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)};assert all(set(a)==STD for a in parsed.values())and len(parsed)==2
   if 'exact_public_axiom_gates'in o:assert parsed==o['exact_public_axiom_gates']
   assert not set(gates)&set(parsed);gates.update(parsed)
  return gates
 freshgates=artifacts(d);oldgates=artifacts(first);assert len(freshgates)==6852 and len(oldgates)==2 and len(d['rebuilt_objects_and_logs'])==3426
 assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_static_minor_case_cover_proved']and not d['actual_whole_SEM12_point6_exclusion_proved']
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads((ROOT/qp).read_text());BASE=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18';certificates={}
 for p in sorted(BASE.glob('certificates_shard*.json')):
  assert str(p.relative_to(ROOT))in pins
  for c in json.loads(p.read_text())['cases']:
   if c['leaf']!='MINOR_CONSTANT_ONE'or c['diagonal_all_six']or len(c['rounds'])!=1:continue
   h=c['rounds'][0]['constant_one_hint'];hint=h if isinstance(h,list)else list(bits(int(h,16)))
   if len(hint)>1:assert tuple(c['case'])not in certificates;certificates[tuple(c['case'])]=(c,hint)
 cases=sorted(certificates);assert len(cases)==3426 and [list(c)for c in cases]==d['exact_ordered_literal_cases']and hashlib.sha256(json.dumps(cases,separators=(',',':')).encode()).hexdigest()==d['ordered_literal_cases_sha256']
 main=(L/'Main.lean').read_text();entries=re.findall(r'⟨\((\d+),(\d+),(\d+)\),(oneRoundMinor_\d+_\d+_\d+),(oneRoundMinor_\d+_\d+_\d+)_good,rfl⟩',main);assert len(entries)==3426 and[tuple(map(int,e[:3]))for e in entries]==cases and all(e[3]==e[4]=='oneRoundMinor_'+'_'.join(e[:3])for e in entries)
 hp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(hp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');spec=importlib.util.spec_from_file_location('ordinary3426_sparse_actual',ROOT/hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A);T,_=A.actual();WB=q['W_basis'];NB=q['AnnW_basis'];DS={r['y']:r['basis']for r in q['exact_remainder_spans9']};choices=q['coupled_line_opposite_span_choices27'];pairlist=list(combinations(range(5),2));counts=Counter();digest=hashlib.sha256()
 target=sum(((T[1<<i][WB[h]]>>k)&1)<<(64*h+8*i+k)for h,i,k in product(range(4),range(8),range(8)));canonical=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text();assert target==int(re.search(r'^def canonicalTargetCode\s*:.*?:=\s*(\d+)',canonical,re.M).group(1))
 for key in cases:
  i,a,c=key;label='_'.join(map(str,key));directory=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_one_round_minor_targets18'if key==(6,8,9)else L;p=directory/('OneRoundMinor'+label+'.lean');s=p.read_text();leaf='oneRoundMinor_'+label;assert str(p.relative_to(ROOT))in pins
  profile=array(s,'profiles');left=array(s,'left');right=array(s,'right');free=array(s,'freeAt');assert profile==q['representatives40'][i]['first_W12'];ab=NB+[xor(WB[j]for j in range(4)if choices[a]['line_W4']>>j&1)];cb=NB+[xor(WB[j]for j in range(4)if choices[c]['line_W4']>>j&1)];assert left==[ab if z&4 else DS[choices[c]['y']]for z in profile]and right==[cb if z&4 else DS[choices[a]['y']]for z in profile]
  assert all(A.rank(v)==5 for v in left+right);n=int(re.search(r'free := (\d+)',s).group(1));assert n==len(set(free))==len(free)and all(0<=z<300 for z in free)
  certificate,hint=certificates[key];assert set(free)<=set(certificate['initial_free'])
  block=s.split('labels :=',1)[1].split('\ntheorem',1)[0];labels=[tuple(map(int,v))for v in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',block)];assert len(labels)>1 and[100*t+10*pairlist.index((a,b))+pairlist.index((c,e))for t,a,b,c,e in labels]==hint
  readouts=[(int(mask),int(form),json.loads(refs))for mask,form,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',s)];assert len(readouts)==4*len(labels)==4*int(re.search(r'count := (\d+)',s).group(1))
  used=sorted({j for mask,form,refs in readouts for j in refs});assert all(0<=j<256 for j in used);rows={}
  am=[[sum((v>>ii&1)<<j for j,v in enumerate(bs))for ii in range(8)]for bs in left];bm=[[sum((v>>kk&1)<<j for j,v in enumerate(bs))for kk in range(8)]for bs in right]
  for j in used:
   h,ii,kk=j//64,j//8%8,j%8;row=xor(1<<(25*t+5*u+v)for t in range(12)if profile[t]>>h&1 for u in bits(am[t][ii])for v in bits(bm[t][kk]));rows[j]=row|(((target>>j)&1)<<300)
  polys=[]
  for j,(t,a,b,c,e)in enumerate(labels):
   assert 0<=t<12 and 0<=a<b<5 and 0<=c<e<5
   for k,(aa,cc)in enumerate([(a,c),(a,e),(b,c),(b,e)]):
    mask,form,refs=readouts[4*j+k];coordinate=25*t+5*aa+cc;assert mask==1<<coordinate and form>>(n+1)==0
    assert xor(rows[r]for r in refs)==mask^xor(1<<free[v-1]for v in bits(form)if v)^((form&1)<<300);polys.append(poly(form,free))
  polynomial=set()
  for j in range(0,len(polys),4):polynomial^=multiply(polys[j],polys[j+3])^multiply(polys[j+1],polys[j+2])
  assert polynomial=={0}and 'targetRow := 0'in s and 'targetRhs := 1'in s and 'targetForm := 1'in s
  assert 'theorem '+leaf+'_good : '+leaf+'.good := by decide +kernel'in s and 'restrictionTarget canonicalW'in s and 'rw [← canonical_target_eq]'in s
  ordinary=s.split('theorem '+leaf+'_ordinary_impossible',1)[1];assert not any(v in ordinary for v in('(hNonzero','(hPositive','(hdiag'))
  counts['cases']+=1;counts['actual_rebuilt_cited_rows']+=len(rows);counts['original_slot_minors']+=len(labels);counts['original_cell_XOR_readouts']+=len(readouts);counts['full_factor_basis_vectors_matched']+=120;digest.update(json.dumps([key,hint,free,used],separators=(',',':')).encode())
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ALL3426_ORDINARY_MULTIPLE_MINOR_ORIGINAL300_CERTIFICATE_AND_LEAN_ARTIFACT_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=3426,fresh_exact_STD3_gates=6852,authenticated_reused_first_leaf_exact_STD3_gates=2,new_native_premises=0,all3426_literal_keys_independently_selected_from_frozen_certificate_shards=True,complete_census=dict(counts),all_original_actual_source_row_XORs_and_Boolean_minor_polynomial_identities_pass=True,all_cited_rows_plain_actual256=True,same_original300_vector_full_domains_and_zero_repeated_products_retained=True,no_RREF_completeness_or_replacement_factor_premise=True,actual_raw_metadata_collection_still_separate=True,no_subject_exporter_verifier_compiler_or_solver_run=True,all_frozen_original_and_new_bytes_preserved=True,independent_case_certificate_digest=digest.hexdigest(),whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
