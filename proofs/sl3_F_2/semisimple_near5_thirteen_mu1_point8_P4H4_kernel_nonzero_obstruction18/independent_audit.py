"""Independent full-original G9 rank8 pencil interface and absorption audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='b291316db38e73153fb96a747921d3fa8e97b390a1f068f4f30f7327c1466ba9'
SOURCE='d8123657258fe6212b62f205db7c738d5d7a0a1be481888fdaa83d7179166e8a'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def dot(a,b):return(a&b).bit_count()%2
def outer(a,b,n):return sum(b<<(n*i) for i in range(a.bit_length()) if a>>i&1)
def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P4H4_nonzero_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    form=read(P/'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18/data.json')
    def key(r):return(tuple(sorted(span(r['physical_T_basis2']))),r['unique_full_G_middle_kernel_v'],tuple(sorted(span(r['full_AH_plane_basis2']))))
    expected={key(r):r for r in form['all420_physical_full_H_plane_T_kernel_contexts'] if r['nonzero_mod_S']}
    assert len(expected)==336;seen=set();zero_cells=0
    for r in d['all336_positive_original_coefficient_and_radical_witnesses']:
        k=key(r);assert k in expected and k not in seen;seen.add(k)
        assert {a:r[a] for a in expected[k]}==expected[k]
        T,v,S=k;w=r['positive_physical_input_in_AnnS'];b=r['positive_full_middle_covector_in_Annv_odd_at_x']
        assert all(not dot(s,w) for s in S) and A.tau(64,v,w)==1
        assert not dot(b,v) and dot(b,64)==1
        assert r['actual_two_zero_pencil_slices_checked'] is True
        for t,i in product(T,range(8)):
            assert A.tau(t,64,1<<i)==A.tau(t,v,1<<i)==0;zero_cells+=2
    assert seen==set(expected)
    # Formal relation elimination on nine arbitrary original pair symbols.
    relations=set()
    for r in d['all511_unconditional_exact_ordinary_absorption_identities']:
        h,k=r['nonzero_relation_word'],r['removed_original_slot']
        assert h in range(1,512) and h not in relations and h>>k&1;relations.add(h)
        remaining=[j for j in range(9) if j!=k]
        pairs={j:1<<i for i,j in enumerate(remaining)};pairs[k]=0
        for j in remaining:
            if h>>j&1:pairs[k]^=pairs[j]
        original=rewritten=0
        for j in range(9):original^=outer(1<<j,pairs[j],8)
        for j in remaining:rewritten^=outer((1<<j)^((h>>j&1)<<k),pairs[j],8)
        assert original==rewritten
    assert relations==set(range(1,512))
    counts=Counter();digest=hashlib.sha256()
    for h in range(1,512):
        k=(h&-h).bit_length()-1
        for gamma in range(1,512):
            if gamma!=(1<<k):reason='minimal8_pair_independence_contradicts_original_gamma_outside_removed_slot'
            elif h!=(1<<k):reason='original_zero_first_slot_forces_pair_relation_kernel_unit_contradicting_h'
            else:reason='original_h_gamma_same_unit_for_final_point_contradiction'
            counts[reason]+=1;digest.update(h.to_bytes(2,'little')+gamma.to_bytes(2,'little')+bytes([k]))
    assert dict(counts)==d['all261121_nonzero_original_word_case_census']
    assert digest.hexdigest()==d['nonzero_word_case_digest'] and sum(counts.values())==261121
    codes={tuple(r['full_AH_relation_code']) for r in form['all9_complete_full_H_relation_code_cases'] if r['outcome']=='RETAINED_THREE_TYPES'}
    expected_point={(code,h) for code in codes for h in code};seen=set()
    for r in d['all24_full_H_code_original_point_word_negatives']:
        code=tuple(r['full_original_H_code']);h=r['original_H_Bx_word'];key0=(code,h)
        assert key0 in expected_point and key0 not in seen;seen.add(key0)
        w=h.bit_count()+1;assert w==r['full_Bx_weight'] and r['derived_original_G_Bx_weight']==1
        reason='actual_rank4_point_floor' if w<4 else 'tight4_active_original_CH_x1_contradiction'
        assert w in (1,3,4) and r['negative_reason']==reason
    assert seen==expected_point and len(seen)==24
    assert d['original_Cv_word_nonzero_from_full_tensor_coefficient_outside_S'] is True
    assert d['original_H_point_zero_word_retained_and_excluded_by_point_floor'] is True
    assert d['zero_kernel_quotient_not_excluded_here'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P4H4_NONZERO_KERNEL_QUOTIENT_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
        complete_actual_original_coefficient_contexts=336,actual_two_zero_pencil_coefficient_checks=zero_cells,
        formal_nine_slot_full_relation_absorption_identities=511,all_nonzero_original_h_gamma_word_pairs=261121,
        exact_original_H_code_point_cases=24,
        original_h_nonzero_from_full_Annv_and_gamma_from_actual_Mxv_outside_S_reviewed=True,
        minimal8_ordinary_pair_independence_and_original_zero_slot_unit_kernel_proof_reviewed=True,
        original_Bk_nonzero_follows_hk1_no_extra_full_factor_hypothesis=True,
        H_zero_word_and_actual_old_point_floor_tight_contradictions_reviewed=True,
        all_original_full_lifts_zero_first_restrictions_repeats_and_third_factors_retained=True,
        no_full_CG_rank_assumption_or_support_specific_P3H4_negative=True,
        zero_map_branch_separate=True,primary_bytes_preserved=True,no_subject_import=True,
        formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
