"""Read-only all-896 actual original raw common-point interface audit."""
from pathlib import Path
from collections import Counter
import ast,hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPTS={'common_point_raw_data_verification.json':'5992c480fbaad283c83edea0624a2dab531857c10de7156b3152aaa9f7dce19d','common_point_actual_verification.json':'6e67c49ce5d0aa13f2f71569038dcf31d37b932406f1f5521453da7814fc45f3'}
STD={'Classical.choice','Quot.sound','propext'};OLD={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def literal(s,n):return ast.literal_eval(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for w in vs:v^=w
 return v
def rank(vs):
 p={}
 for v in vs:
  while v:
   j=v&-v
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={};gatecount=0
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for name,h in RECEIPTS.items():
  rp=L/name;pin(str(rp.relative_to(ROOT)),h);d=read(rp)
  for k,table in d.items():
   if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,hh in table.items():
     if isinstance(hh,str)and re.fullmatch('[a-f0-9]{64}',hh):pin(p,hh)
  gates={}
  for source,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
   for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
  assert gates==d['exact_public_axiom_gates'];gatecount+=len(gates)
  if name.startswith('common_point_raw'):
   assert len(gates)==1 and all(set(a)==STD for a in gates.values())and set(d['qualified_axioms'])==STD
   assert not d['every_literal_common_point_case_impossible_from_actual_complete_original_witness']
  else:
   assert len(gates)==4 and set(d['qualified_axioms'])==STD|OLD
   for n,a in gates.items():assert set(a)==(STD|OLD if n.endswith('all896_actual_original_raw_common_point_cases_impossible')else STD)
   for f in ('actual_weak_raw_case_forces_complete_witness_for_exact_same_literal_labels','every_actual_original_raw_common_point_case_impossible','no_additional_rank_support_middle_count_positive_witness_or_normalization_premise','full_original_support_containments_supplied_for_outside_and_active_slots'):assert d[f]
  assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 assert gatecount==5
 for base,hs in {'independent_same_label_transport_lean_audit':('12ba83f25fa2bf3c0ea00a09c7c752c99f9a8a306407505357f6cad7c7a869ba','34f927832ebc0e86105c6c68739513a0dcf32bb810d236b171a6cd4f6d5f4beb')}.items():
  for ext,h in zip(('.py','.json'),hs):pin(str((H/(base+ext)).relative_to(ROOT)),h)
 old=P0=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18'
 for base,hs in {'independent_common_point_lean_audit':('afc8d88aed21dd353e0dd9df33f75d968550b314a847635247fffdb39f878cb5','02a1e10f264745a815be2336814f80504aeb8af74a8867d0a551cfb595958877'),'independent_common_profiles_diagonal_lean_audit':('2f733a8846834af0aa5cec9463821c5c19375acdcbb7d4b07e4a80cf65234ece','553dd494f5ed45469304f1ac598fdd8041256161bcd5dbce4edcb82ca9226289')}.items():
  for ext,h in zip(('.py','.json'),hs):pin(str((old/(base+ext)).relative_to(ROOT)),h)
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=read(ROOT/qp)
 dp=str((old/'data.json').relative_to(ROOT));pin(dp,'4a48a319b381d657cd8c77ddf3ab4157c3feb7c5b838c8998731a9b805932f71');catalogue=read(ROOT/dp)
 src=(L/'CommonPointRawData.lean').read_text();actual=(L/'CommonPointActual.lean').read_text();leafsrc=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CommonPointLeaves.lean').read_text()
 keys=literal(src,'commonPointRawKey');expected=sorted(tuple(r['case'])for r in catalogue['all8964_representative_leaf_records']if r['leaf']=='COMMON_POINT_XOR')
 assert keys==expected and len(keys)==len(set(keys))==896
 leaves=[(list(map(int,a.split(','))),int(b),int(c))for a,b,c in re.findall(r'⟨⟨!\[([0-9,]+)\],(\d+)⟩,(\d+)⟩',leafsrc)]
 leafcases=[(tuple(map(int,(a,b,c))),int(p))for a,b,c,p in re.findall(r'⟨\((\d+),(\d+),(\d+)\),(\d+)⟩',leafsrc)]
 assert len(leaves)==175 and len(leafcases)==896 and [k for k,p in leafcases]==keys
 points=literal((L/'CompleteLayout.lean').read_text(),'canonicalPairPoint');WB=q['W_basis'];profiles=[r['first_W12']for r in q['representatives40']]
 middlecensus=Counter();coordinates=set();pairs=set()
 for k,p in leafcases:
  i,a,c=k;assert 0<=i<40 and 0<=a<27 and 0<=c<27 and 0<=p<175
  qs,h,z=leaves[p];assert qs==profiles[i] and 0<=h<4 and 0<z<16
  R=[j for j,v in enumerate(qs)if not v&4];assert len(R)==6 and dot(xor(qs[j]for j in R),1<<h)==1
  n=sum(dot(qs[j],z)for j in R);assert n>=2;middlecensus[n]+=1
  y=xor(w for j,w in enumerate(WB)if z>>j&1);assert y==points[a]==points[c];coordinates.add(y);pairs.add((i,z))
 assert len(pairs)==175
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py';pin(str(hp.relative_to(ROOT)),'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695');table=load('commonpoint_separate_actual_trace',hp).actual()
 assert all(rank(table[y][1<<j]for j in range(8))==4 for y in points)
 # The finite theorem alone supplies labels/profiles/point identities;
 # actual rank and whole-original supports are derived in the final source.
 for token in ('(commonPointCases896 m).key=','(commonPointCaseLeaf m).profiles=canonicalProfile','canonicalPairPoint (commonPointRawKey m).2.1=canonicalPairPoint (commonPointRawKey m).2.2','∈rank4','∑ h : Fin 4','decide +kernel'):assert token in src,token
 for token in ('rw [rank_contract1_vec]','rankRows 8 (List.ofFn (contrRows','canonical_selected_eq_image','selected D 64\\pointActive D 64=representedR','common_point_raw_key_semantics m','canonical_original_remainder_eq_profiles','hc.firstOffR t hn','hc.thirdOffR t hn','rw [← hp.2.2.1] at hz','all_common_point_case_original_impossible m D hD e canonicalW','canonical_pair_point_rank_four','canonical_actual_raw_case_supplies_complete_witness hr D hD e','all896_complete_original_common_point_cases_impossible m D hD e'):assert token in actual,token
 final=actual.split('theorem all896_actual_original_raw_common_point_cases_impossible',1)[1].split('end Sl3Rank',1)[0]
 assert '(hr : r≤18)'in final and '(hD : D.eval=tau)'in final and '(hc : CanonicalOriginalRawCase'in final
 assert not any(v in final for v in ('hyRank','hA :','hC :','hB :','hpos','CanonicalOriginalCompleteRawCase'))
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_ALL896_ORIGINAL_RAW_COMMON_POINT_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_actual_common_point_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),fresh_sources=2,exact_public_axiom_gates=gatecount,literal_original_raw_keys=896,distinct_counted_profile_point_pairs=175,actual_coupled_point_rank_checks=27,distinct_actual_physical_points=len(coordinates),original_middle_point_count_census={str(k):v for k,v in sorted(middlecensus.items())},all_literal_original_profile_six_parities_nonzero=True,same_original_remainder_is_exact_embedding_image=True,both_whole_original_outer_support_containments_include_active_and_outside_slots=True,weak_raw_case_recovers_complete_witness_for_exact_same_labels=True,actual_all896_common_point_cases_excluded_without_extra_rank_support_count_or_normalization_premise=True,finite_data_gate_kept_distinct_from_actual_rank_and_support_derivation=True,actual_final_axioms_exactly_STD3_plus_old_E12_H1=True,new_native_premises=0,finite_29160_to8964_pair_coverage_proved=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_actual_common_point_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
