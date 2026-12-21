"""Read-only generic quadratic-image and full original diagonal review."""
from pathlib import Path
from itertools import product
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECTS={'quadratic_image_verification.json':'6cc0a7a53db55e6d0aa76beb219afb57c2d425d7ab6ae50d53664f7321d8d8ea',
 'diagonal_to_quadratic_verification.json':'c5a8da49e8023255f8398d125d0a05cba28fe2faf44260cd97c8906c1d24d472'}
STD=['Classical.choice','Quot.sound','propext']
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def span(b):
    s={0}
    for v in b:s|={v^w for w in tuple(s)}
    return s
def sig(v):return ((v>>0)&1)|(((v>>4)&1)<<1)|(((v>>8)&1)<<2)|((((v>>1)^(v>>3))&1)<<3)|((((v>>2)^(v>>6))&1)<<4)|((((v>>5)^(v>>7))&1)<<5)
def dot(a,b):return (a&b).bit_count()%2
def main():
    start=time.monotonic();own=sha(__file__);pins={};gates={};triples=0
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    for name,h in SUBJECTS.items():
        pin((L/name).relative_to(ROOT),h);d=json.loads((L/name).read_text())
        assert d['new_native_premises']==0 and d['fresh_sources_compiled']==1 and d['same_original_full_columns_and_zero_repeated_products_retained']
        assert not d['whole_tight4_proved'] and not d['production_changed'] and d['solver_calls']==0
        for k,t in d.items():
            if isinstance(t,dict) and k.endswith('hashes'):
                for p,h in t.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        assert len(d['rebuilt_objects_and_logs'])==1
        for p,o in d['rebuilt_objects_and_logs'].items():
            pin(p,o['source_sha256']);pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);triples+=1
            s=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
            found={n:sorted(v.strip() for v in a.split(',') if v.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
            assert found==d['exact_public_axiom_gates'] and set(found)==set(re.findall(r'#print axioms ([\w.]+)',s)) and all(a==STD for a in found.values())
            assert not(set(found)&set(gates));gates.update(found)
        assert len(d['formal_source_hashes'])==(23 if name.startswith('quadratic') else 24)
    q=(L/'QuadraticImage.lean').read_text();z=(L/'DiagonalToQuadratic.lean').read_text()
    for s in ['sigma.domRestrict P','rw [sigma_ker]','alt_dimension','productSpan_dim_ge_five a b hAlt','LinearMap.finrank_range_add_finrank_ker f','LinearMap.range f≤LinearMap.range Q.mulVecLin','Matrix.rank_add_rank_le_card_of_mul_eq_zero hrel','Matrix.rank_transpose']:
        assert s in q,s
    assert '(hAlt : altSpace≤productSpan a b)' in q and '(hrel : quadraticColumns a b*Cᵀ=0)' in q
    for s in ['![![1,0,0],![2,0,0],![4,0,0],![3,1,2],![5,1,4],![6,2,4]]','∀ z : V3,∀ k : Fin m','((a t ⬝ᵥz)*(b t ⬝ᵥz))*C k t=0','quadraticColumns a b*Cᵀ=0','rw [Finset.sum_comm]','hdiag _ k']:
        assert s in z,s
    patterns=[[1,0,0],[2,0,0],[4,0,0],[3,1,2],[5,1,4],[6,2,4]]
    checked=0;products=set()
    for a,b in product(range(8),repeat=2):
        m=sum(((a>>i&1)*(b>>j&1))<<(3*i+j) for i in range(3) for j in range(3));products.add(m)
        for k,points in enumerate(patterns):
            assert (sig(m)>>k&1)==sum(dot(a,w)*dot(b,w) for w in points)%2;checked+=1
        assert sig(m)!=0 or m==0
    assert checked==384 and len(products)==50
    assert {m for m in range(512) if sig(m)==0}==span([10,68,160]) and len(span([10,68,160]))==8
    assert len({sig(m) for m in range(512)})==64
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    assert sha(__file__)==own
    out=dict(status='INDEPENDENT_GENERIC_ORIGINAL_QUADRATIC_IMAGE_AND_DIAGONAL_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_hashes=SUBJECTS,authenticated_unique_file_pins=len(pins),accepted_new_source_object_log_triples=triples,exact_public_STD3_axiom_gates=len(gates),new_native_premises=0,all384_literal_homogeneous_coefficient_recovery_cases_checked=True,all512_sigma_kernel_words_and_rank_six_checked=True,all64_zero_or_rankone_products_checked=True,formal_square_and_cross_coefficients_kept_distinct=True,same_original_products_and_all_full_output_coordinates_retained=True,zero_repeated_products_permitted=True,rank_nullity_Alt_kernel_three_and_original_product_span_five_read=True,full_C_rank_add_two_le_original_slot_count_with_explicit_relation=True,actual_tight4_selection_diagonal_relation_Alt_containment_pending=True,whole_tight4_or_SEM12_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=False,compiler_exporter_producer_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-start)
    (H/'independent_quadratic_diagonal_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
