"""Read-only actual upper-eight/count arithmetic/original-factor review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2/semisimple_minimal12_point_upper8_18'
RECEIPTS={
 'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json':'9464b4a7780781993153366065a253760204b62b57d7acd48ced5f725d629720',
 'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/arithmetic_verification.json':'698241f102093a6d145cf9a2671c4cda299e6a9e0c25993637e70b77f3dafdda',
 'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/actual_counts_verification.json':'8585b2441580595d46f3e1415fb823159be069564f9cdbe2c157d646d30a6296',
 'lean/sl3_F_2/semisimple_minimal12_high_point_exception18/verification.json':'60b675792ea65c70e39e8bc8468fdbf57b5c5b6bc3eb6d3c3d1e44faf62f9f28'}
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();pins={};docs=[];objects={};expected={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for p,h in RECEIPTS.items():
  pin(p,h);d=json.loads((ROOT/p).read_text());docs.append(d)
  assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  assert d['solver_calls']==0 and not d['production_changed']
  for field,table in d.items():
   if isinstance(table,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for q,digest in table.items():
     if isinstance(digest,str)and re.fullmatch('[a-f0-9]{64}',digest):pin(q,digest)
  for source,item in d['rebuilt_objects_and_logs'].items():assert source not in objects;objects[source]=item
  if 'exact_public_axiom_gates'in d:
   for n,aa in d['exact_public_axiom_gates'].items():assert n not in expected;expected[n]=sorted(aa)
  else:
   for item in d['rebuilt_objects_and_logs'].values():
    for n,aa in item['exact_public_axiom_gates'].items():assert n not in expected;expected[n]=sorted(aa)
 final,arithmetic,counts,exception=docs
 reuse='results/sl3_F_2/semisimple_minimal12_point_upper8_18/actual_counts_sum_reorder_reuse.json'
 assert pins[reuse]=='1149f8cbc11fb056adaaa0b61694cc1f20eef88cc261ac29d3ce2795e4d013f7'
 rr=json.loads((ROOT/reuse).read_text());pin(rr['source'],rr['source_sha256']);objects[rr['source']]=rr['record']
 for n,aa in rr['record']['exact_public_axiom_gates'].items():expected[n]=sorted(aa)
 old74=STD|{'Sl3Rank.PC.cert_'+str(i)+'._native.native_decide.ax_1_1'for i in range(70)}|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
 assert len(old74)==74 and set(final['qualified_axioms'])==set(counts['qualified_axioms'])==old74
 found={};census=Counter()
 for source,item in objects.items():
  pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
  if 'returncode'in item:assert item['returncode']==0
  text=(ROOT/source).read_text();log=(ROOT/item['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',text)
  assert 'error:'not in log and 'sorryAx'not in log
  parsed={n:sorted(x.strip()for x in aa.split(',')if x.strip())for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",log):parsed[n]=[]
  assert set(parsed)==set(re.findall(r'#print axioms ([\w.]+)',text))and parsed
  for n,aa in parsed.items():
   assert n not in found and aa==expected[n];found[n]=aa
   if n.startswith('Sl3Rank.Sl3.Sem12HighPoint.')and not source.endswith('/Exception.lean'):assert set(aa)==old74
   else:assert set(aa)<=STD
   census[tuple(aa)]+=1
 assert found==expected and len(objects)==144
 core=(L/'CountArithmeticCore.lean').read_text();actual=(L/'ActualCounts.lean').read_text();main=(L/'ArithmeticMain.lean').read_text()
 final_source=(L/'ActualUpperEight.lean').read_text()
 # Parse every literal arithmetic premise, independently of an exporter.
 condition_text=core.split('def HighWeightCounts',1)[1].split('theorem six_small_special_cases',1)[0]
 conditions=[]
 for line in condition_text.splitlines():
  line=line.strip().rstrip('∧').strip()
  if not line.startswith('(')or not line.endswith(')'):continue
  assert line.endswith(')');line=line[1:-1]
  rel=next(x for x in ['≤','≠','=']if x in line);left,right=line.split(rel)
  def parse(s):return ('sum',tuple(map(int,re.findall(r'n (\d+)',s))))if 'n 'in s else('constant',int(s))
  conditions.append((parse(left),rel,parse(right)))
 assert len(conditions)==55
 def values(expr,n):return sum(n[i]for i in expr[1])if expr[0]=='sum'else expr[1]
 def good(c,n):
  left,rel,right=c;a,b=values(left,n),values(right,n)
  return a<=b if rel=='≤'else a!=b if rel=='≠'else a==b
 pointfloors=[4,4,6,4,6,6,4,4,4,4,6,4,4,4,6]
 assert conditions[0]==(('sum',tuple(range(15))),'=',('constant',12))
 assert conditions[1]==(('constant',9),'≤',('sum',(3,4,5,6,11,12,13,14)))
 for word,floor in enumerate(pointfloors,1):
  support=tuple(q-1 for q in range(1,16)if(q&word).bit_count()&1)
  assert conditions[word+1]==(('constant',floor),'≤',('sum',support))
 pencil_args=[tuple(map(int,x))for x in re.findall(r'original_pencil_zero_upper D e Sem12SlotMinors.canonicalW q hq hout\s+(\d+) (\d+) (\d+) \(canonicalPoint',actual)]
 assert len(pencil_args)==35 and len({tuple(sorted((a,b,a^b)))for a,b,k in pencil_args})==35
 for i,(a,b,lower)in enumerate(pencil_args):
  zero=tuple(q-1 for q in range(1,16)if not((q&a).bit_count()&1)and not((q&b).bit_count()&1))
  assert conditions[17+i]==(('sum',zero),'≤',('constant',12-lower))
 for i,word in enumerate((1,2,7)):
  support=tuple(q-1 for q in range(1,16)if(q&word).bit_count()&1)
  assert conditions[52+i]==(('sum',support),'≠',('constant',5))
 unique=(0,0,0,2,2,2,0,0,0,0,0,2,2,2,0)
 outcomes=Counter();valid=[];param_count=0;generated=set()
 for special,odd,a,b,c in product(range(6),range(729),range(4),range(4),range(3)):
  z=[int(special==i+1)for i in range(5)];v=[odd//(3**i)%3 for i in range(6)]
  last=max(0,12-a-b-c-sum(z)-sum(v))
  n=(a,b,z[0],v[0],v[1],v[2],z[1],c,z[2],z[3],last,v[3],v[4],v[5],z[4]);param_count+=1
  if not all(good(cond,n)for cond in conditions[:2]):continue
  assert n not in generated;generated.add(n)
  if not all(good(cond,n)for cond in conditions[2:17]):outcomes['actual_point_floor']+=1
  elif not all(good(cond,n)for cond in conditions[17:52]):outcomes['actual_pencil_cap']+=1
  elif not all(good(cond,n)for cond in conditions[52:]):outcomes['actual_FLAG_five']+=1
  else:assert n==unique;valid.append((special,odd,a,b,c));outcomes['unique_exception']+=1
 assert param_count==209952 and len(generated)==7555
 assert outcomes=={'actual_point_floor':5603,'actual_pencil_cap':1880,'actual_FLAG_five':71,'unique_exception':1}
 assert valid==[(0,728,0,0,0)]
 block_names=[];block_entries=0
 for s,b in product(range(6),range(23)):
  text=(L/f'HighPointBlock{s}_{b:02d}.lean').read_text();name=f'high_point_block_{s}_{b:02d}'
  assert f'theorem {name} :'in text and '∀ j : Fin 32,∀ a b : Fin 4,∀ c : Fin 3,'in text
  assert f'generatedCounts {s} (boundedOddIndex {b} j)'in text and 'decide +kernel'in text
  assert main.count('exact '+name+' j a b c')==1;block_names.append(name)
  block_entries+=32*4*4*3
 assert len(block_names)==138 and block_entries==211968
 assert {(32*b+j)%729 for b in range(23)for j in range(32)}==set(range(729))
 for o in range(729):assert (32*(o//32)+o%32)%729==o
 for token in ['all_high_counts_have_bounded_parameters n h','every_bounded_high_parameter_is_unique s o a b c h i']:
  assert token in main
 # Independent literal trace calibration of actual point inputs and the
 # full-factor exceptional-histogram two-coefficient obstruction.
 primitive='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(primitive,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e');G=load('upper8_separate_actual_trace',ROOT/primitive);T=G.actual()
 wb=[1,4,64,128]
 for w,floor in enumerate(pointfloors,1):assert G.rank(T[G.linear(wb,w)])==floor
 assert G.parity(T[16][128],2)^G.parity(T[32][128],8)==1
 witness={12:(69,48,10),13:(1,32,2),14:(4,16,8)}
 for y,a,c in witness.values():assert T[y][a]==T[y][c]==0 and G.rank(T[y])==4
 factor_checks=0
 for code in(4,5,6,12,13,14):
  for a,c in product(range(256),repeat=2):
   if code in witness:
    y,az,cz=witness[code]
    if G.parity(a,az)or G.parity(c,cz):continue
   assert not((code>>3&1)*((G.parity(a,16)*G.parity(c,2))^(G.parity(a,32)*G.parity(c,8))))
   factor_checks+=1
 assert factor_checks==245760
 for token in ['original_canonical_high_weight_counts hr D hD e q hq hout hown','every_natural_high_count_is_unique','actual_exceptional_histogram_impossible D hD e q hq hout','canonical_live12_selected_embedding D hl','exists_original_profiles D e','semFrameMap_actual D hD f','semFrameMap_live','semFrameMap_own_weight','D.swap12','D.swap23']:
  assert token in final_source
 assert final['actual_selected_own_point_upper_eight_proved']and final['ordinary_completion_length_at_most18_explicit']and final['selected_original_radical_live_exactly12_explicit']
 assert final['no_intrinsic_SEM_rank13_claim']and not final['whole_SEM12_proved']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_ALL28_SEM_ALL3_MODES_LIVE12_OWN_POINT_UPPER8_LEAN_REVIEW_PASS',audit_source_sha256=sha(__file__),subject_receipt_hashes=RECEIPTS,
  authenticated_unique_file_pins=len(pins),accepted_source_object_log_triples=len(objects),exact_public_axiom_gates=len(found),
  exact_axiom_set_census={','.join(k):v for k,v in census.items()},new_native_premises=0,
  all55_original_actual_count_conditions_checked=True,all15_actual_point_floors_and35_pencil_zero_sets_and3_FLAG_conditions_matched=True,
  all209952_bounded_parameter_controls_independently_evaluated=param_count,all7555_total12_high_histograms_retained=len(generated),
  exact_finite_elimination_census=dict(outcomes),unique_exception_parameter=valid[0],all138_kernel_block_interfaces_checked=True,
  total_modular_block_parameter_entries=block_entries,all729_odd_codes_covered=True,arbitrary_natural_count_completeness_source_read=True,
  full_original_outer_covector_exception_cases_checked=factor_checks,all6_radical_witnesses_and_actual_two_coefficient_XOR_checked=True,
  same_original_D_full_factors_and_selected_embedding_retained=True,actual_count_and_exception_and_all28_frame_mode_composition_read=True,
  final_actual_premises_only_length18_actual_tensor_SEM_and_same_mode_live12=True,
  final_same_mode_own_point_upper_bound=8,all28_actual_SEM_centers_and_all3_modes_covered=True,
  no_intrinsic_SEM_rank13_or_full_SEM12_claim=True,no_exporter_subject_verifier_compiler_or_solver_run=True,
  all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_actual_upper8_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
