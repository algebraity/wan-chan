"""Read-only original-eight projection, actual canonical and outer-swap audit."""
from pathlib import Path
from itertools import product
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECTS={
 'projected_volume_verification.json':'131e2ec5105a385e108fca69741d91ad85303124f295df0edf44408258ea6516',
 'original_eight_verification.json':'6a1e7fe4223f8a62eaece9b726f7fc3bc12e706632d7b26214ec58bdee0f87c2',
 'canonical_actual_eight_verification.json':'66e6987e5e6849ba71398986066619834286ee71bc13233eaec8fe1a5c5c6fb9',
 'canonical_both_outer_verification.json':'9240348960dadba3f2195bc001aaae53725cbf2576c9040c7f993ac8d53aab3b'}
STD=['Classical.choice','Quot.sound','propext']
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def mat(v):
    b=[v>>i&1 for i in range(8)]
    return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i in range(3) for j in range(3))
def tr(a):return a[0]^a[4]^a[8]
def tau(a,b,c):
    ab,ba=mm(mat(a),mat(b)),mm(mat(b),mat(a))
    return tr(mm(tuple(u^v for u,v in zip(ab,ba)),mat(c)))
def main():
    start=time.monotonic();pins={};gates={};triples=0;closures={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def closure(path):
        todo=[path];seen=set()
        while todo:
            p=todo.pop();key=str(p.relative_to(ROOT))
            if key in seen:continue
            seen.add(key)
            for n in re.findall(r'^import ([\w.]+)$',p.read_text(),re.M):
                q=ROOT/'lean'/Path(*n.split('.')).with_suffix('.lean')
                if q.is_file():todo.append(q)
        return seen
    for name,h in SUBJECTS.items():
        pin((L/name).relative_to(ROOT),h);d=json.loads((L/name).read_text())
        assert d['new_native_premises']==0 and d['fresh_sources_compiled']==1 and d['same_original_full_columns_and_zero_repeated_products_retained']
        assert not d['whole_tight4_proved'] and not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
        for k,table in d.items():
            if k.endswith('hashes') and isinstance(table,dict):
                for p,h in table.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        assert len(d['rebuilt_objects_and_logs'])==1 and len(d['compiler_and_mathlib_manifest_hashes'])==2
        for p,o in d['rebuilt_objects_and_logs'].items():
            pin(p,o['source_sha256']);pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);triples+=1
            s=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
            found={n:sorted(v.strip() for v in a.split(',') if v.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
            for n in re.findall(r"'([^']+)' does not depend on any axioms",log):assert n not in found;found[n]=[]
            assert found==d['exact_public_axiom_gates'] and set(found)==set(re.findall(r'#print axioms ([\w.]+)',s)) and all(a==STD for a in found.values())
            assert not(set(gates)&set(found));gates.update(found)
            actual=closure(ROOT/p);assert actual==set(d['formal_source_hashes']);closures[name]=len(actual)
            assert len(d['inherited_dependency_olean_hashes'])==len(actual)-1
    q=(L/'ProjectedVolume.lean').read_text();e=(L/'OriginalEight.lean').read_text();c=(L/'CanonicalActualEight.lean').read_text();b=(L/'CanonicalBothOuter.lean').read_text()
    for s in ['hVolume : ((D.map','L).swap23.swap12).eval=AltThree.tensor','hDiag : ∀ z : V3,∀ w : Fin m → F2','tensor_alt_contained','eight_full_columns_rank_le_six_of_original_diagonal','hDiag z (Pi.single k 1)']:assert s in q,s
    for s in ['fun t=>D.c (e t)','hOutside : ∀ t,t∉R → Q*ᵥD.a t=0 ∨ Q*ᵥD.b t=0','Fintype.sum_equiv e','Finset.sum_coe_sort R','Finset.sum_subset','Tensor3.map_map','hDiag _ _']:assert s in e,s
    for s in ['![1,4,128]','![128,4,1]','rw [mem_radical]','decide +kernel','Sem12Actual.selected D 64\\tightActive D','Finset.card_sdiff_of_subset','E.tight_slice','quotientRows*ᵥD.a t=0 ∨ quotientRows*ᵥD.b t=0','exact hn _ (quotient_rows_in_radical i)','original_eight_full_third_rank_le_six','exact tau_alt u w']:assert s in c,s
    assert '(r≤18)' not in c and 'rrank' not in c
    for s in ['obtain ⟨e,hc⟩','let E:=D.swap12.swap23.swap12','E.c (e t)','E (tightRemainder E) e quotientRows reversedThirdRows','exact ⟨e,ha,hc⟩']:assert s in b,s
    # Actual full-output diagonal, radical membership and correctly ordered
    # legacy volume are checked without running any Lean decision procedure.
    U=[1<<i for i in range(8)];Q=[1,4,128];V=[128,4,1]
    radical_checks=0
    for w in Q:
        for u in U:assert tau(64,w,u)==0;radical_checks+=1
    legacy=[10,68,160];volume=0
    for i,j,k in product(range(3),repeat=3):
        assert tau(Q[j],Q[k],V[i])==(legacy[i]>>(3*j+k)&1);volume+=1
    # The usual first-order volume has reversed slice codes. Its reversal
    # here is necessary and is not replaced by an incorrect AltThree symmetry.
    usual=[sum(tau(a,b,c)<<(3*j+k) for j,b in enumerate(Q) for k,c in enumerate(Q)) for a in Q]
    assert usual==[160,68,10] and usual!=legacy
    diagonal=0
    for v in range(256):
        for w in U:assert tau(v,v,w)==0;diagonal+=1
    outer=0
    for a,b,c0 in product(U,repeat=3):assert tau(a,b,c0)==tau(c0,b,a);outer+=1
    assert volume==27 and radical_checks==24 and diagonal==2048 and outer==512 and len(gates)==11 and triples==4
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='INDEPENDENT_PROJECTED_ORIGINAL_EIGHT_ACTUAL_CANONICAL_AND_SAME_REMAINDER_BOTH_OUTER_LEAN_PASS',audit_source_sha256=sha(__file__),subject_receipt_hashes=SUBJECTS,authenticated_unique_file_pins=len(pins),accepted_source_object_log_triples=triples,exact_STD3_public_gates=len(gates),independently_reconstructed_source_closures=closures,new_native_premises=0,actual_ordered_volume_coefficients_checked=volume,actual_radical_basis_membership_coefficients_checked=radical_checks,full_output_diagonal_basis_coefficients_checked=diagonal,actual_outer_swap_coefficients_checked=outer,legacy_AltThree_slice_order=[10,68,160],actual_quotient_basis=[1,4,128],actual_reversed_third_basis=[128,4,1],one_unchanged_original_eight_slot_equivalence_both_full_outer_ranks_le_six=True,actual_canonical_center64_only=True,arbitrary_original_length_and_zero_repeated_factors_retained=True,intrinsic12_or18_or_FLAG_or_extra_local_diagonal_volume_premises_used=False,all_center_transport_and_residual_tight4_exclusion_pending=True,whole_tight4_or_SEM12_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=False,compiler_exporter_producer_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-start)
    destination=H/'independent_original_eight_lean_audit.json';assert not destination.exists();destination.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
