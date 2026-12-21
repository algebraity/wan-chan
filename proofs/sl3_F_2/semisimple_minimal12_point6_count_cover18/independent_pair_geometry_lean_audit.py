"""Read-only full coupled-domain action under actual stabilizers."""
from pathlib import Path
from itertools import product
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPT='a5198ce4426d93bb3e71beeea5d19c1b61c8f93517d5d59f9e1da6019b0710df';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def span(vs):return{lin(vs,z)for z in range(1<<len(vs))}
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=L/'pair_geometry_verification.json';pin(str(rp.relative_to(ROOT)),RECEIPT);d=read(rp)
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,r in d['rebuilt_objects_and_logs'].items():
  pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);log=(ROOT/r['log_path']).read_text();body=(ROOT/source).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',body)
  for gate,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[gate]=sorted(v.strip()for v in a.split(','))
 assert gates==d['exact_public_axiom_gates']and len(gates)==7 and set().union(*(set(a)for a in gates.values()))==set(d['qualified_axioms'])==STD and d['new_native_premises']==0
 assert d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']and not d['actual_whole_SEM12_point6_exclusion_proved']
 pin(str((H/'independent_actual_normalization_lean_audit.py').relative_to(ROOT)),'b8c9d97f79644f01631d768535e133647641b7622592447918962e0713857736');pin(str((H/'independent_actual_normalization_lean_audit.json').relative_to(ROOT)),'55c9ad1c24fea8ac6c64c83d16a3d767cc2d2eef1106c442231250359dbcd119')
 s=(L/'PairGeometry.lean').read_text();physical=(L/'PhysicalProfileNormalization.lean').read_text();layout=(L/'CanonicalLayout.lean').read_text();complete=(L/'CompleteLayout.lean').read_text();norm=(L/'ProfileNormalization.lean').read_text();action=literal(s,'pairAction');activecoords=literal(s,'activeBasisImageCoordinates');remcoords=literal(s,'remainderBasisImageCoordinates');images=literal(physical,'stabilizerImages');inverse=literal(physical,'stabilizerInverseImages');active=literal(layout,'canonicalActiveBasis');rem=literal(layout,'canonicalRemainderBasis');points=literal(complete,'canonicalPairPoint');profile=literal(norm,'profileActionFn');WB=(1,4,64,128)
 q=read(ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json');pairs=q['coupled_line_opposite_span_choices27'];lookup={(r['line_W4'],r['y']):i for i,r in enumerate(pairs)};assert len(lookup)==27
 basischecks=0;fullvectors=0;nonzero=0;ownbits=0
 for i,bs in enumerate(images):
  move=lambda v:sum(dot(row,v)<<j for j,row in enumerate(bs));assert sorted(action[i])==list(range(27))
  for p,r in enumerate(pairs):
   newpoint=lin(inverse[i],r['y']);newline=q['actual_stabilizers12'][i]['W_covector_action'][r['line_W4']];target=lookup[newline,newpoint];assert target==action[i][p]and points[target]==newpoint
   for domain,coordinates in((active,activecoords),(rem,remcoords)):
    targetspan=span(domain[target]);assert len(targetspan)==32
    for j,v in enumerate(domain[p]):assert 0<=coordinates[i][p][j]<32 and move(v)==lin(domain[target],coordinates[i][p][j]);basischecks+=1
    for v in span(domain[p]):assert move(v)in targetspan;fullvectors+=1
  for v in range(1,256):assert move(v)!=0 and sum(dot(row,move(v))<<j for j,row in enumerate(inverse[i]))==v;nonzero+=1
  for z in range(15):assert dot(profile[i][z]+1,4)==dot(z+1,4);ownbits+=1
 assert(basischecks,fullvectors,nonzero,ownbits)==(3240,20736,3060,180)
 for token in('M.mulVecLin v','rw [← hc,map_sum]','map_smul','mulVec_mem_span_of_basis_images','pair_active_basis_images','pair_remainder_basis_images','stabilizerInverseMatrix s*ᵥ w','(stabilizers_inverse s).2'):assert token in s
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_FULL_ORIGINAL_COUPLED_PAIR_GEOMETRY_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_pair_geometry_lean_audit.py'),subject_receipt_sha256=RECEIPT,authenticated_unique_file_pins=len(pins),fresh_sources=1,exact_public_STD3_axiom_gates=7,new_native_premises=0,complete_pair_label_actions=12*27,explicit_full_five_coordinate_basis_images=basischecks,all_full_five_space_vectors_checked=fullvectors,arbitrary_full_factor_nonzero_controls=nonzero,selected_own_bit_controls=ownbits,physical_kernel_points_follow_inverse_full_input_map=True,full_source_lines_follow_actual_covector_profile_action=True,all_original_lifts_and_repetitions_retained=True,no_quotient_or_affine_substitute_domain_used=True,pair_transport_or_29160_to8964_cover_proved=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_or_exporter_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_pair_geometry_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
