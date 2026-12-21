"""Read-only same-original-588-source and physical-minor foundation review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18'
RECEIPTS={
 'original_slot_verification.json':'766520ccc8b2936dcb47836f188a760b756f84fee7a93612f7f11123cadd58e7',
 'full_factor_source_verification.json':'2cec2e94d4b0139076c0792ad5a7b49afdc62981e9b2bed00a5287237db53f1c',
 'physical_slot_verification.json':'b0c7d3f2ae4232672930accbbb032a0fe591d7470b736a99f6b433e0a06a8611',
 'physical_minor_chains_verification.json':'1dd01e22baf5a14d7e65f07ff62af9003abd3d231c696fdd1d1f6eafa07a0263'}
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 start=time.monotonic();pins={};objects={};expected={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in RECEIPTS.items():
  pin(str((L/n).relative_to(ROOT)),h);d=json.loads((L/n).read_text())
  assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  for field,table in d.items():
   if isinstance(table,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,digest in table.items():
     if isinstance(digest,str)and re.fullmatch('[a-f0-9]{64}',digest):pin(p,digest)
  built=d.get('rebuilt_objects_and_logs')or{d['source']:dict(olean_path=d['rebuilt_olean_path'],olean_sha256=d['rebuilt_olean_sha256'],log_path=d['compile_log_path'],log_sha256=d['compile_log_sha256'])}
  for s,o in built.items():
   if s in objects:assert objects[s]==o
   objects[s]=o
  for name,aa in d['exact_public_axiom_gates'].items():
   assert name not in expected;expected[name]=sorted(aa)
 actual={};census=Counter()
 for s,o in objects.items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
  text=(ROOT/s).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',text)
  assert 'error:'not in log and 'sorryAx'not in log
  parsed={n:sorted(x.strip()for x in aa.split(',')if x.strip())for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",log):parsed[n]=[]
  assert parsed and set(parsed)==set(re.findall(r'#print axioms ([\w.]+)',text))
  for n,aa in parsed.items():
   assert n not in actual and set(aa)<=STD and expected[n]==aa;actual[n]=aa;census[tuple(aa)]+=1
 assert actual==expected and len(actual)==25 and len(objects)==6
 # Independently check exact four-source 7-coordinate analogue as static text.
 # No exporter is imported or run; the existing 300-coordinate core stays fixed.
 olddir=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18'
 for old,new in [('OrdinarySlots.lean','OriginalSlots.lean'),('CoefficientRows.lean','CoefficientRows.lean'),('ActualRestriction.lean','ActualRestriction.lean'),('EncodedRows.lean','EncodedRows.lean')]:
  body=(olddir/old).read_text()
  body=body.replace('semisimple_minimal12_point6_minor_obstruction18','semisimple_minimal12_point_seven_eight_obstruction18').replace('.OrdinarySlots','.OriginalSlots').replace('Sl3Rank.Sl3.Sem12SlotMinors','Sl3Rank.Sl3.Sem12SevenEightSlots').replace('five-by-five','seven-by-seven').replace('five-coordinate','seven-coordinate')
  body=re.sub(r'\b(300|25|5)\b',lambda m:{'300':'588','25':'49','5':'7'}[m[0]],body)
  assert body==(L/new).read_text(),new
 # All source coordinates and all tensor row indices retain their exact slot.
 indices=set()
 for t,i,j in product(range(12),range(7),range(7)):
  p=49*t+7*i+j;assert (p//49,(p%49)//7,p%7)==(t,i,j);indices.add(p)
 assert indices==set(range(588))
 assert {64*h+8*i+k for h,i,k in product(range(4),range(8),range(8))}==set(range(256))
 slot_labels=0
 for t,a,b,c,d in product(range(12),range(7),range(7),range(7),range(7)):
  entries=[49*t+7*a+c,49*t+7*a+d,49*t+7*b+c,49*t+7*b+d]
  assert all(p//49==t for p in entries);slot_labels+=1
 assert slot_labels==28812
 for a,b,c,d in product(range(2),repeat=4):assert (a*c)*(b*d)^(a*d)*(b*c)==0
 slots=(L/'OriginalSlots.lean').read_text();coef=(L/'CoefficientRows.lean').read_text()
 restriction=(L/'ActualRestriction.lean').read_text();encoded=(L/'EncodedRows.lean').read_text()
 physical=(L/'PhysicalSlots.lean').read_text();chain=(L/'PhysicalMinorChains.lean').read_text()
 for x in ['a t i*c t j','source_chain_sound','original_slot_minors a c']:assert x in slots
 for x in ['coefficientValue','Fintype.sum_equiv slotEquiv','originalProducts a c','original_full_factor_coefficient_row']:assert x in coef
 for x in ['(hD : D.eval=tau)','(e : Fin 12 ≃ J)','(hOutside :','Submodule.mem_span_range_iff_exists_fun','SourceHolds (originalProducts a c)']:assert x in restriction
 for x in ['packBits 588','packedCoefficientRow_correct','packed_full_rows_good','64*h.val+8*i.val+k.val']:assert x in encoded
 for x in ['packedCoefficientRow (slotProfile t) U V 0 i k','mappedFactor a U t₀ i*mappedFactor c V t₀ k','physical_slot_minors a c U V','source_chain_sound']:assert x in physical
 for x in ['matchesOriginalPhysicalSlots','physical_slot_chain_sound','(originalProducts a c)','targetRow=0','targetRhs=1','choose a ha','choose c hc','exact s.products_impossible hg a c hsource']:assert x in chain
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_GENERIC_ORIGINAL588_FULL_FACTOR_SOURCE_AND_PHYSICAL_MINOR_CHAINS_LEAN_REVIEW_PASS',audit_source_sha256=sha(__file__),subject_receipt_hashes=RECEIPTS,
  authenticated_unique_file_pins=len(pins),accepted_new_source_object_log_triples=len(objects),exact_public_axiom_gates=len(actual),exact_axiom_set_census={','.join(k):v for k,v in census.items()},new_native_premises=0,
  all_four_static_seven_coordinate_analogues_byte_matched=True,all588_original_slot_indices_checked=True,all256_tensor_row_indices_checked=True,
  same_slot_minor_coordinate_labels_checked=slot_labels,generic_characteristic_two_rankone_product_identity_checked=True,
  original_full_D_factors_and_same_selected_embedding_retained=True,outside_vanishing_and_full_domain_memberships_remain_explicit=True,
  physical_minor_readouts_apply_after_full_domain_lift=True,same_original588_vector_kept_through_every_stage=True,
  arbitrary_zero_repeated_or_dependent_displayed_factors_allowed=True,literal_seven_eight_cases_or_cover_proved=False,
  actual_point7_or8_exclusion_proved=False,whole_SEM12_exclusion=False,no_exporter_subject_verifier_compiler_or_solver_run=True,
  all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_foundation_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
