"""Read-only accepted-artifact and full-family capacity interface audit."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent
ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2'/H.name
SUBJECT='680ec69cece0c239e7669642893483765ac6d6a8bf2851185f2827ca8e8bc249'
STD=['Classical.choice','Quot.sound','propext']
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def main():
    started=time.monotonic();own=sha(__file__);pins={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    pin((L/'domain_live_bounds_verification.json').relative_to(ROOT),SUBJECT)
    d=json.loads((L/'domain_live_bounds_verification.json').read_text())
    for name,table in d.items():
        if isinstance(table,dict) and name.endswith('hashes'):
            for p,h in table.items():
                if isinstance(h,str) and re.fullmatch('[0-9a-f]{64}',h):pin(p,h)
    assert len(d['formal_source_hashes'])==16 and len(d['inherited_dependency_olean_hashes'])==15
    assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0
    assert d['all_original_outside_slots_retained'] and d['full_original_basis_and_lift_coordinates_retained']
    assert d['arbitrary_field_for_two_span_lemmas'] and d['actual_finite_capacity_witnesses_and_lower_live_bounds_pending']
    assert not d['whole_point7_8_proved'] and not d['production_changed'] and d['solver_calls']==0
    assert len(d['rebuilt_objects_and_logs'])==1
    p,o=next(iter(d['rebuilt_objects_and_logs'].items()))
    assert p==str((L/'DomainLiveBounds.lean').relative_to(ROOT))
    pin(p,o['source_sha256']);pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
    s=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
    assert 'error:' not in log and 'sorryAx' not in log
    assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s)
    gates={n:sorted(x.strip() for x in a.split(',') if x.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
    printed=re.findall(r'^#print axioms ([\w.]+)',s,re.M)
    assert len(printed)==4 and set(printed)==set(gates) and gates==d['exact_public_axiom_gates']
    assert all(v==STD for v in gates.values())
    # The exact source statements preserve the injection into the original family.
    for z in ['(f : Fin r → ι → F2) (e : Fin k ↪ Fin r)',
              '(Z : Finset (Fin k)) (W : Submodule F2 (ι → F2))',
              '(hZ : ∀ t∈Z,∀ w∈W,f (e t) ⬝ᵥ w=0)',
              'subspaceLive f W+Z.card≤r',
              'let L:=univ.filter fun t=>¬∀ w∈W,f t ⬝ᵥ w=0',
              'let E:=Z.image e','Disjoint L E',
              'e.injective h','card_union_of_disjoint hd',
              '(hlower : lower≤subspaceLive f W) (hroom : r<lower+Z.card)',
              '(hv : v∈Submodule.span K (Set.range B)) : v ⬝ᵥ w=0',
              '(hv : v∈Submodule.span K (Set.range B)) : v=0']:
        assert z in s,z
    assert s.count('[Field K]')==2
    rejected=ROOT/'.work/agent3/sem12_domain_live_bounds_fresh/rejected_zero_span_draft'
    rejected_files={}
    for name in ['DomainLiveBounds.lean','verify_sem12_domain_live_bounds_lean.py','DomainLiveBounds.log','rejection.json']:
        q=rejected/name;hh=sha(q);pin(q.relative_to(ROOT),hh);rejected_files[name]=hh
    badlog=(rejected/'DomainLiveBounds.log').read_text()
    assert 'sorryAx' in badlog and o['log_path']!=str((rejected/'DomainLiveBounds.log').relative_to(ROOT))
    assert o['olean_path'].startswith('.work/agent3/sem12_domain_live_bounds_zero_span_fixed/')
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    assert sha(__file__)==own
    out=dict(status='INDEPENDENT_GENERIC_ORIGINAL_FAMILY_DEAD_LIVE_CAPACITY_LEAN_REVIEW_PASS',
        audit_source_sha256=own,subject_receipt_sha256=SUBJECT,
        authenticated_unique_file_pins=len(pins),formal_source_closure=16,
        inherited_objects=15,accepted_new_source_object_log_triples=1,
        exact_public_axiom_gates=4,all_four_exact_STD3=True,new_native_premises=0,
        original_injective_selected_slots_and_full_family_retained=True,
        dead_selected_set_disjoint_from_full_original_live_set=True,
        lower_live_bound_required_for_same_full_original_family=True,
        both_full_span_lemmas_arbitrary_field=True,
        preserved_rejected_sorryAx_draft_excluded_from_accepted_artifact=True,
        preserved_rejected_artifact_hashes=rejected_files,
        actual_finite_capacity_witnesses_and_lower_live_bounds_pending=True,
        whole_point7_8_proved=False,production_changed=False,global_rank_claim=None,
        extension_field_tensor_rank_claim=False,
        exporter_producer_compiler_solver_calls=0,all_frozen_subject_bytes_preserved=True,
        seconds=time.monotonic()-started)
    (H/'independent_domain_live_bounds_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()
