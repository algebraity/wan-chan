"""Read-only exact original mixed-row/pencil Lean artifact and scope review."""
from pathlib import Path
from itertools import product
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECTS={'direct_mixed_rows_verification.json':'71d20962c3c30ec0b057db603ea8d75d99110ad5c9d1a919b94a03ae5150091a',
 'original_pencil_rank_verification.json':'63b8d18b0c8d47c78d72c61e93fd5d62e2b4aaa90c81f50ca4526dbace71368b',
 'actual_residual_pencil_verification.json':'803539fab428a53e9063c1f62c21570c769a567d1ec1a07918715e84436d5eae'}
DOCS={'DIRECT_MIXED_BLOCK_RANK_THREE_LEAN_SEMANTICS.md':'fc05c8f49c1bade6865ddd7dc6ef1cd72c079be08353311d018d0a477d6dd3c3',
 'ORIGINAL_PENCIL_STACKED_RANK_LEAN_SEMANTICS.md':'01b38ce78e1900d36db6626435491fdc7ebe9e50daee45a3542c2c522d8e54a9',
 'ACTUAL_ORIGINAL_RESIDUAL_PENCIL_LEAN_SEMANTICS.md':'98785f4807be1a7d1cfa1a0bf8b493616ba485099b86c1d5f703595feec1340f'}
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def rank(rows):
    p={}
    for v in rows:
        while v:
            k=(v&-v).bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    return len(p)
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i,j in product(range(3),repeat=2))
def trace(a):return a[0]^a[4]^a[8]
def mat(w):
    b=[w>>i&1 for i in range(8)]
    return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def tau(a,b,c):
    bc,cb=mm(mat(b),mat(c)),mm(mat(c),mat(b))
    return trace(mm(mat(a),tuple(u^v for u,v in zip(bc,cb))))
def main():
    start=time.monotonic();dest=H/'independent_mixed_rows_residual_pencil_lean_audit.json';assert not dest.exists()
    pins={};texts={};allgates={};receipts=[];accepted=set();compile_seconds=0
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def source(p):
        if p not in texts:texts[p]=(ROOT/p).read_text()
        return texts[p]
    for f,h in DOCS.items():pin((H/f).relative_to(ROOT),h)
    for f,h in SUBJECTS.items():
        pin((L/f).relative_to(ROOT),h);d=json.loads((L/f).read_text());receipts.append(d)
        assert d['status'].endswith('LEAN_PASS') and d['new_native_premises']==d['reused_successful_source_objects']==0
        assert not d['independent_full_remainder_rank_six_or_rank_splitting_premise'] and not d['original_length_bound_required'] and not d['intrinsic_live_floor_used']
        assert not d['whole_tight4_proved'] and not d['whole_sem12_proved'] and not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None and not d['extension_field_catalogue_claim']
        for key,table in d.items():
            if key.endswith('hashes') and isinstance(table,dict):
                for p,h in table.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        gates={}
        for p,r in d['rebuilt_objects_and_logs'].items():
            assert p not in accepted;accepted.add(p);compile_seconds+=r['elapsed_seconds']
            for path,digest in [(p,r['source_sha256']),(r['olean_path'],r['olean_sha256']),(r['log_path'],r['log_sha256'])]:pin(path,digest)
            s=source(p);log=(ROOT/r['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
            printed=[(n,sorted(x.strip() for x in raw.split(',') if x.strip())) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]
            printed += [(n,[]) for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
            actual=dict(printed);assert len(actual)==len(printed) and set(actual)==set(re.findall(r'#print axioms ([\w.]+)',s)) and all(set(x)==STD for x in actual.values());gates.update(actual)
        assert gates==d['exact_public_axiom_gates'] and not set(gates)&set(allgates);allgates.update(gates)
        todo=list(d['rebuilt_objects_and_logs']);closure=set()
        while todo:
            p=todo.pop()
            if p in closure:continue
            closure.add(p)
            for line in re.findall(r'^import ([^\n]+)$',source(p),re.M):
                for name in line.split():
                    dep='lean/'+name.replace('.','/')+'.lean'
                    if (ROOT/dep).is_file():todo.append(dep)
        assert closure==set(d['formal_source_hashes'])
        for p in closure-set(d['rebuilt_objects_and_logs']):
            suffix=str(Path(p).relative_to('lean').with_suffix('.olean'))
            assert any(q.endswith('/'+suffix) for q in d['inherited_dependency_olean_hashes'])
    assert [len(d['formal_source_hashes']) for d in receipts]==[53,28,56]
    assert [len(d['inherited_dependency_olean_hashes']) for d in receipts]==[51,27,55]
    assert [d['fresh_sources_compiled'] for d in receipts]==[2,1,1] and len(accepted)==4 and len(allgates)==12
    Q=[1,4,128];Z=[2,8,16,32];third=[128,4,1]
    assert all(tau(a,b,c)==0 for a,b,c in product(Q,Q,Z))
    alt=[sum(tau(c,a,b)<<(3*i+j) for i,a in enumerate(Q) for j,b in enumerate(Q)) for c in third]
    assert alt==[10,68,160]
    mixed=(L/'MixedBlockRankThree.lean').read_text();actual=(L/'CanonicalMixedBlockRows.lean').read_text();pencil=(L/'OriginalPencilRank.lean').read_text();residual=(L/'ActualResidualPencil.lean').read_text()
    assert 'projectedThirdRows F Z * suppliedPairRows F.a F.b=0' in mixed and 'Matrix.rank_add_rank_le_card_of_mul_eq_zero hz' in mixed and 'productSpan_dim_ge_five a b hAlt' in mixed
    assert 'let E := D.swap12.swap23.swap12' in actual and 'exact ⟨e,ha,hc⟩' in actual
    assert '[Field 𝕜]' in pencil and 'horizontal N=a*H' in pencil and 'vertical N=V*cᵀ' in pencil and '(hpair : 5≤P.rank) (hrows : 3≤Z.rank)' in pencil
    assert 'Finset.sum_sdiff (tight_active_subset_selected D)' in residual and 'actual_residual_pencil_exact_same_original_eight D hD eK eR' in residual and 'h.1.trans ha,h.2.trans hc' in residual
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='SEPARATE_DIRECT_MIXED_ROWS_AND_SAME_ORIGINAL_RESIDUAL_PENCIL_LEAN_REVIEW_PASS',audit_source_sha256=sha(__file__),subject_receipt_hashes=SUBJECTS,semantic_document_hashes=DOCS,
        authenticated_unique_file_pins=len(pins),exact_repository_source_closures=[53,28,56],inherited_object_counts=[51,27,55],accepted_new_source_object_log_triples=4,
        public_gates=12,exact_standard_three_gates=12,new_native_premises=0,actual_zero_mixed_coefficients_checked=36,actual_reversed_volume_coefficients_checked=27,literal_AltThree_slice_rows=alt,
        original_K4_R8_equivalences_and_both_outer_same_eR_retained=True,generic_pencil_factorization_valid_over_arbitrary_fields=True,
        exact_pair_rank_five_requires_explicit_row_lower_three=True,actual_canonical_arbitrary_length_own4_live12_scope=True,
        full_frame_or_pencil_lower_catalogue_whole_tight4_SEM12_or_global_not_inferred=True,source_compiler_seconds_recorded=compile_seconds,
        compiler_producer_exporter_solver_or_worker_calls=0,all_frozen_bytes_preserved=True,production_global_extension_claim=False,seconds=time.monotonic()-start)
    dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
