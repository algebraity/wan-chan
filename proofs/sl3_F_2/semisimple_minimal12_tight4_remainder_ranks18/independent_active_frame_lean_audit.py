"""Read-only original paired-frame and full-vector uniqueness review."""
from pathlib import Path
from itertools import product
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECTS={'original_active_frame_verification.json':'bea308e999392c9451f04c7aebcc5c2a0cc26134bef6aa54187064698f474ed0',
 'active_frame_uniqueness_verification.json':'aed5f9609e25cc9bb44fe2ed9ce5e90747a0002a2fcbbb90f22a7197e46fa11b'}
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def rank(rows):
    p={}
    for v in rows:
        while v:
            b=(v&-v).bit_length()-1
            if b in p:v^=p[b]
            else:p[b]=v;break
    return len(p)
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i,j in product(range(3),repeat=2))
def main():
    start=time.monotonic();pins={};texts={};gates={};receipts=[]
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def source(p):
        if p not in texts:texts[p]=(ROOT/p).read_text()
        return texts[p]
    for f in ['ORIGINAL_ACTIVE_FRAME_LEAN_SEMANTICS.md','ACTIVE_FRAME_UNIQUENESS_LEAN_SEMANTICS.md']:pin((H/f).relative_to(ROOT),sha(H/f))
    for f,h in SUBJECTS.items():
        pin((L/f).relative_to(ROOT),h);d=json.loads((L/f).read_text());receipts.append(d)
        assert d['new_native_premises']==0 and d['fresh_sources_compiled']==1 and d['canonical_center_64_only']
        assert d['arbitrary_original_length'] and not d['intrinsic_live_floor_used'] and not d['whole_tight4_proved']
        assert not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None
        for k,t in d.items():
            if k.endswith('hashes') and isinstance(t,dict):
                for p,h in t.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        exact={}
        for p,r in d['rebuilt_objects_and_logs'].items():
            for f,h in [(p,r['source_sha256']),(r['olean_path'],r['olean_sha256']),(r['log_path'],r['log_sha256'])]:pin(f,h)
            s=source(p);log=(ROOT/r['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
            pairs=[(n,sorted(v.strip() for v in raw.split(',') if v.strip())) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]
            pairs +=[(n,[]) for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
            found=dict(pairs);assert len(found)==len(pairs) and set(found)==set(re.findall(r'#print axioms ([\w.]+)',s))
            assert all(set(v)<=STD for v in found.values());exact.update(found)
        assert exact==d['exact_public_axiom_gates'] and not set(exact)&set(gates);gates.update(exact)
        todo=list(d['rebuilt_objects_and_logs']);closure=set()
        while todo:
            p=todo.pop()
            if p in closure:continue
            closure.add(p)
            for line in re.findall(r'^import ([^\n]+)$',source(p),re.M):
                for m in line.split():
                    q='lean/'+m.replace('.','/')+'.lean'
                    if (ROOT/q).is_file():todo.append(q)
        assert closure==set(d['formal_source_hashes'])
    assert [len(d['formal_source_hashes']) for d in receipts]==[51,52]
    assert [len(d['inherited_dependency_olean_hashes']) for d in receipts]==[50,51] and len(gates)==7
    assert sum(set(v)==STD for v in gates.values())==6
    # Literal tuple-matrix calibration of the actual canonical slice.
    packed=[2,4,8,32,64,128,17,272];B=[tuple(v>>j&1 for j in range(9)) for v in packed];x=B[6]
    def trace(a):return a[0]^a[4]^a[8]
    rows=[]
    for a in B:
        xa,ax=mm(x,a),mm(a,x);comm=tuple(u^v for u,v in zip(xa,ax))
        rows.append(sum(trace(mm(comm,b))<<j for j,b in enumerate(B)))
    Z=[1,3,4,5];N=[0,2,6,7];assert sorted(Z+N)==list(range(8)) and rank(rows)==4
    small=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(Z)) for i in Z]
    assert small==[4,8,1,2] and rank(small)==4 and all(rows[i]==0 for i in N)
    ann=[v for v in range(256) if all(not v>>i&1 for i in N)]
    projections={sum((v>>i&1)<<j for j,i in enumerate(Z)):v for v in ann}
    assert len(ann)==len(projections)==16
    for v,w in product(ann,repeat=2):assert (all((v>>i&1)==(w>>i&1) for i in Z))==(v==w)
    original=(L/'OriginalActiveFrame.lean').read_text();unique=(L/'ActiveFrameUniqueness.lean').read_text()
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)' in original and '(hw : D.wt2 (vec 8 64) = 4)' in original
    assert '∃ e : Fin 4 ≃ tightActive D' in original and 'A * Cᵀ = activeFrameSlice ∧ A.det ≠ 0 ∧ C.det ≠ 0' in original
    assert 'tight_active_original_outer_vanish_radical D hD hw (e t)' in original
    assert '[Field K]' in unique and 'Matrix.nonsing_inv_mul A' in unique
    assert '(hAC : A * (fun i t => C t (activeFrameZIndex i))ᵀ = activeFrameSlice)' in unique
    assert '(hAE : A * (fun i t => E t (activeFrameZIndex i))ᵀ = activeFrameSlice)' in unique
    assert 'canonical_full_annihilator_vector_determined (C t) (E t)' in unique
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='SEPARATE_ORIGINAL_ACTIVE_PAIRED_FRAME_AND_FULL_VECTOR_UNIQUENESS_LEAN_REVIEW_PASS',
        audit_source_sha256=sha(__file__),subject_receipt_hashes=SUBJECTS,authenticated_unique_file_pins=len(pins),
        exact_repository_source_closures=[51,52],inherited_object_counts=[50,51],accepted_new_source_object_log_triples=2,
        exact_public_axiom_gates=7,standard_three_gates=6,two_standard_coordinate_partition_gates=1,new_native_premises=0,
        actual_nonsingular_four_by_four_slice_rows=small,actual_radical_coordinate_indices=N,
        all16_full_annihilator_vectors_recovered_from_same_four_coordinates=True,
        arbitrary_field_square_left_cancellation_source_reviewed=True,same_original_four_slot_equivalence_preserved=True,
        canonical_actual_arbitrary_length_own4_only=True,live12_or_rank18_or_intrinsic_floor_premise=False,
        catalogue59_all_center_transport_residual_or_whole_tight4_not_inferred=True,
        compiler_producer_exporter_solver_or_worker_calls=0,all_frozen_bytes_preserved=True,
        production_global_or_extension_rank_claim=False,seconds=time.monotonic()-start)
    dest=H/'independent_active_frame_lean_audit.json';assert not dest.exists();dest.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
