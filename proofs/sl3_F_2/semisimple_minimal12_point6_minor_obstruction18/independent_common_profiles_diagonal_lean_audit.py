"""Read-only original common-point profile and diagonal-source Lean review."""
from pathlib import Path
from itertools import product
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
STD={'propext','Classical.choice','Quot.sound'}
SUBJECTS={
 'common_point_profiles_verification.json':'5c2f62e7eca57aa1c49cb4a9c7b52df533f8e2ac329506d7258f0be3bd63eb71',
 'diagonal_source_verification.json':'91f85cf7dd4fe7dde97c2b5ca5a9e1beaa406a9f0f697de491693e14927d9821'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def tensor(a,c):return sum(((a>>i&1)*(c>>j&1))<<(5*i+j)for i,j in product(range(5),repeat=2))
def main():
 start=time.monotonic();pins={};reports=[]
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for filename,h in SUBJECTS.items():
  rp=L/filename;assert sha(rp)==h;d=read(rp);pin(str(rp.relative_to(ROOT)),h)
  for field,value in d.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,ph in value.items():
     if isinstance(ph,str)and re.fullmatch('[a-f0-9]{64}',ph):pin(p,ph)
  gates={}
  for source,artifact in d['rebuilt_objects_and_logs'].items():
   pin(artifact['olean_path'],artifact['olean_sha256']);pin(artifact['log_path'],artifact['log_sha256'])
   text=(ROOT/artifact['log_path']).read_text();assert 'error:'not in text and 'sorryAx'not in text
   for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S):assert n not in gates;gates[n]={a.strip()for a in raw.split(',')}
   assert not re.search(r'\b(sorry|axiom|native_decide)\b',(ROOT/source).read_text())
  assert {n:sorted(a)for n,a in gates.items()}==d['exact_public_axiom_gates'] and len(gates)==9
  assert all(a==STD for a in gates.values()) and set(d['qualified_axioms'])==STD
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None
  assert not d['actual_selected_profile_normalization_proved']and not d['actual_static_minor_case_cover_proved']and not d['actual_whole_SEM12_point6_exclusion_proved']
  reports.append(dict(receipt=filename,receipt_sha256=h,exact_STD3_axiom_gates=9,fresh_sources=d['fresh_sources_compiled']))
 # Parse the literal Lean vectors directly, without the primary exporter,
 # certificate verifier, generated-table data or a Lean/compiler invocation.
 leaves=(L/'CommonPointLeaves.lean').read_text()
 pairtext=leaves.split('def commonPointPairs175',1)[1].split('theorem commonPointPairs175_good',1)[0]
 parsed=[]
 for ps,w,z in re.findall(r'⟨⟨!\[([0-9,]+)\],(\d+)⟩,(\d+)⟩',pairtext):parsed.append((tuple(map(int,ps.split(','))),int(w),int(z)))
 assert len(parsed)==len(set(parsed))==175
 casetext=leaves.split('def commonPointCases896',1)[1].split('def commonPointCaseLeaf',1)[0]
 cases=[(tuple(map(int,(a,b,c))),int(i))for a,b,c,i in re.findall(r'⟨\((\d+),(\d+),(\d+)\),(\d+)⟩',casetext)]
 assert len(cases)==896 and len({key for key,i in cases})==896 and all(0<=i<175 for key,i in cases)
 sourceinput=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json'
 assert sha(sourceinput)=='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
 inputdata=read(sourceinput);reps=inputdata['representatives40'];W=inputdata['W_basis'];assert W==[1,4,64,128]
 frozen=read(H/'data.json');allcases=[]
 for shard in sorted(H.glob('certificates_shard*.json')):allcases.extend(read(shard)['cases'])
 common={tuple(c['case']):c for c in allcases if c['leaf']=='COMMON_POINT_XOR'}
 assert len(common)==896 and set(common)=={key for key,i in cases}
 assert set(common)=={tuple(c['case'])for c in frozen['all8964_representative_leaf_records']if c['leaf']=='COMMON_POINT_XOR'}
 seenpairs=set();seenprofiles=set();count_census={}
 for key,i in cases:
  c=common[key];q,w,z=parsed[i];assert q==tuple(reps[key[0]]['first_W12']) and len(q)==12
  point=xor(W[h]for h in range(4)if z>>h&1);assert point==c['common']['point']
  R=[p for p in q if not(p&4)];assert len(R)==6
  parity=xor(R);assert parity and(parity>>w&1)==1 and 0<=w<4
  count=sum(dot(p,z)for p in R);assert count>=2
  assert c['common']['selected_R_point_mask']==sum(dot(p,z)<<j for j,p in enumerate(R))
  assert c['common']['selected_R_W_xor']==parity
  seenpairs.add((key[0],point));seenprofiles.add(q);count_census[str(count)]=count_census.get(str(count),0)+1
 assert len(seenpairs)==175 and len(seenprofiles)==24 and len(set(i for key,i in cases))==175
 prof=(L/'CommonPointProfiles.lean').read_text();diag=(L/'DiagonalRows.lean').read_text();aug=(L/'AugmentedLinearTargets.lean').read_text()
 for needle in('bitF (q t) 2=0','(profileR q).image e','original_common_point_full_middle_sum_zero','Finset.card_image_iff','original_middle_point_support_card','hyRank','hA','hC'):
  assert needle in prof
 for needle in('slotEquiv.symm p','if z.1=slot then','originalProducts a c','Fintype.sum_equiv slotEquiv','packedDiagonalRow_correct','original_common_point_both_supports_six'):
  assert needle in diag
 for needle in('SourceHolds v (rows++extraRows) (rhs++extraRhs)','s.references.all (fun j => decide (j<262))','SourceHolds (originalProducts a c)','Submodule.mem_span_range_iff_exists_fun F2','(hslots : ∀ i,e (s.slots i)∈R)','original_common_point_diagonal_value'):
  assert needle in aug
 # Complete F2 coefficient/evaluation sanity check of the generic 5x5
 # original-product diagonal identity, independent of full basis choices.
 masks={(a,c):tensor(a,c)for a,c in product(range(32),repeat=2)};truth=0
 for (a,c),v in masks.items():
  for (u,w),row in masks.items():assert dot(v,row)==dot(a,u)*dot(c,w);truth+=1
 assert truth==1048576
 for slot,i,j in product(range(12),range(5),range(5)):
  p=25*slot+5*i+j
  assert(p//25,p%25//5,p%5)==(slot,i,j)
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ORIGINAL_COMMON_POINT_PROFILES_AND_DIAGONAL_SOURCE_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_common_profiles_diagonal_lean_audit.py'),subject_reviews=reports,authenticated_unique_file_pins=len(pins),exact_STD3_axiom_gates=18,fresh_sources=4,new_native_premises=0,literal_common_point_cases=896,distinct_profile_point_pairs=175,distinct_original_profile_lists=24,independently_recovered_literal_middle_count_census=count_census,all_original_six_slot_parity_bits_and_middle_counts_checked=True,original_slot_embedding_and_full_middle_lifts_preserved=True,diagonal_original_product_truth_table_cases=truth,ordinary300_coordinate_positions=300,extra_rows_are_derived_from_actual_original_decomposition=True,source_append_preserves_same_original300_vector=True,actual_rank4_support_containments_domain_and_normalization_remain_explicit=True,no_literal_augmented_certificate_claim=True,no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,actual_whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_common_profiles_diagonal_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
