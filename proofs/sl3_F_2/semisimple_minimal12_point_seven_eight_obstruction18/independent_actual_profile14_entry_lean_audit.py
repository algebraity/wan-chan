"""Read-only actual all-center original-profile14 entry composition review."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECT='18833268483d14290ee2feb288cd3b3296ac0553e8e3ec85230d2a3fb128a83e'
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def main():
    start=time.monotonic();pins={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    receipt=L/'actual_profile14_entry_verification.json';pin(receipt.relative_to(ROOT),SUBJECT);d=json.loads(receipt.read_text())
    assert d['new_native_premises']==0 and d['fresh_sources_compiled']==0 and d['reused_successful_source_objects']==1
    for k,v in d.items():
        if k.endswith('hashes') and isinstance(v,dict):
            for p,h in v.items():
                if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
    assert len(d['rebuilt_objects_and_logs'])==1
    gates={}
    for p,o in d['rebuilt_objects_and_logs'].items():
        pin(p,o['source_sha256']);pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
        text=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',text) and 'error:' not in log and 'sorryAx' not in log
        gates={n:sorted(v.strip() for v in a.split(',') if v.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
        assert gates==d['exact_public_axiom_gates'] and set(gates)==set(re.findall(r'#print axioms ([\w.]+)',text))
        assert len(gates)==2 and all(len(v)==74 and v==d['qualified_axioms'] for v in gates.values())
        todo=[ROOT/p];seen=set()
        while todo:
            q=todo.pop();key=str(q.relative_to(ROOT))
            if key in seen:continue
            seen.add(key)
            for n in re.findall(r'^import ([\w.]+)$',q.read_text(),re.M):
                dep=ROOT/'lean'/Path(*n.split('.')).with_suffix('.lean')
                if dep.is_file():todo.append(dep)
        assert seen==set(d['formal_source_hashes']) and len(seen)==9917
    bounds=json.loads((L/'count_bounds_verification.json').read_text())
    allowed=bounds['exact_public_axiom_gates']['Sl3Rank.Sl3.Sem12SevenEightActualCounts.original_canonical_seven_eight_counts']
    assert all(v==allowed for v in gates.values())
    assert len(d['inherited_dependency_olean_hashes'])==9916
    count=json.loads((L/'count_cover_verification.json').read_text())
    assert count['kernel_blocks']==483 and count['complete_unbounded_natural_histogram_cover_proved'] and count['new_native_premises']==0
    s=(L/'ActualProfile14Entry.lean').read_text()
    for phrase in ['original_canonical_seven_eight_profile14_normalization','exists_original_profiles D e','original_canonical_seven_eight_counts hr D hD e q hq hout hown','every_natural_seven_eight_count_is_candidate _ hcounts','original_candidate_profile14_normalization D hD e q hq hout','original_any_SEM_point7_8_profile14_normalization','sem_frame_cover','semFrameMap_actual D hD f','rw [semFrameMap_live,hf]','rw [he,semFrameMap_own_weight,hf]','canonical_live12_selected_embedding E hEl','((stabilizerMap (semFrameMap D f) a).reindex ρ).eval=tau','j∉Set.range e → ρ j=j','(hr : r≤18)','(hx : x∈rank4) (hs : x∉flagsL)']:
        assert phrase in s,phrase
    for k in ['all28_actual_sem_centers','same_original_selected_embedding_profiles_and_full_factors_retained','entire_outside_annihilation_retained','no_caller_count_candidate_or_bounded_parameter_or_profile_normalization_premise','canonical_selected_embedding_extracted_from_original_live12','one_simultaneous_full_frame_stabilizer_and_whole_slot_permutation','finite_domain_capacity_and_FLAG_cover_and_whole7_8_pending']:assert d[k] is True
    assert not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='INDEPENDENT_ACTUAL_ALL28_ORIGINAL_PROFILE14_ENTRY_SOURCE_AND_ARTIFACT_PASS',audit_source_sha256=sha(__file__),subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),accepted_reused_source_object_log_triples=1,independently_reconstructed_source_closure=9917,inherited_objects=9916,exact_public_gates=2,each_exact_inherited_axiom_count=74,new_native_premises=0,full483_unbounded_count_and_prior_physical14_frame_composition_read=True,no_external_candidate_count_profile_or_normalization_premise=True,same_original_full_factors_selected_embedding_and_outside_slots_retained=True,one_actual_frame_stabilizer_and_whole_slot_permutation=True,all28_actual_SEM_centers_with_original_live12_own7_8_and_r_le18=True,finite_domain_capacity_FLAG_and_whole7_8_pending=True,whole_SEM12_or_global_claim=False,production_admitted=False,compiler_exporter_producer_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-start)
    dest=H/'independent_actual_profile14_entry_lean_audit.json';assert not dest.exists();dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
