"""Read-only actual nine full original remainder-domain Lean review."""
from pathlib import Path
from itertools import combinations
import hashlib,importlib.util,json,re,time

H=Path(__file__).resolve().parent
ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2'/H.name
PIN='191db5f544c0dd10f4330b55f55ca093fc83c0ccb9811f8a1964eed4bec72009'
TOOL='50403824b2dfe1e62ee9459c2226b8d57fd1e964a9717fb62797cfa7bb875041'
HELPER='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
STD={'Classical.choice','Quot.sound','propext'}
ACTUAL=STD|{f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1'for n in ('E12','H1')}
PREFIX='Sl3Rank.Sl3.Sem12NineRemainderDomains.'


def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def dot(a,b):return(a&b).bit_count()%2


def main():
    start=time.monotonic()
    assert sha(L/'verification.json')==PIN
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_nine_remainder_domains_actual_lean.py')==TOOL
    d=json.loads((L/'verification.json').read_text());pins={}
    for field,count in (('formal_source_hashes',207),('reproducer_source_hashes',4),
                        ('reviewed_input_hashes',2),('authenticated_prior_receipt_hashes',6),
                        ('authenticated_prior_source_object_log_and_input_hashes',478),
                        ('inherited_cached_dependency_olean_hashes',70),('generated_export_hashes',30)):
        assert len(d[field])==count
        for path,value in d[field].items():
            if path in pins:assert pins[path]==value
            else:assert sha(ROOT/path)==value,path;pins[path]=value
    assert d['authenticated_prior_objects']==105
    expected={PREFIX+n:STD for n in ('actual_point_row_space_encoded',
        'nine_actual_full_spaces_pairwise_distinct','nine_actual_full_space_semantics')}
    for n in ('original_third_remainder_exact_nine_cover_at_context',
              'actual_sem_point6_third_remainder_nine_cover_at_context',
              'actual_sem_point6_both_original_full_nine_domain_cover'):expected[PREFIX+n]=ACTUAL
    for label in ('cover','geometry','points','distinct'):
        expected[PREFIX+'nine_'+label]=STD
        for i in range(28):expected[PREFIX+f'nine_{i}_'+label]={'propext','Quot.sound'}if label=='cover'else{'propext'}
    assert len(expected)==122
    parsed={}
    assert len(d['rebuilt_objects_and_logs'])==d['fresh_sources_compiled']==32
    for source,r in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']
        assert not re.search(r'\b(sorry|axiom|native_decide)\b',(ROOT/source).read_text())
        for kind in ('olean','log'):
            p,value=r[kind+'_path'],r[kind+'_sha256'];assert sha(ROOT/p)==value
            if p in pins:assert pins[p]==value
            pins[p]=value
        log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log
        for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):
            assert name not in parsed;parsed[name]={a.strip()for a in raw.split(',')}
    assert parsed==expected and {k:sorted(v)for k,v in parsed.items()}==d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms'])==ACTUAL and set(d['qualified_generic_axioms'])==STD
    assert d['new_native_premises']==0
    gen=load('independent_nine_pure_exports',ROOT/'code/sl3_F_2/generate_sem12_nine_remainder_domains_lean.py')
    exports=gen.export();assert len(exports)==d['generated_exports_byte_checked']==30
    for name,text in exports.items():assert(L/name).read_bytes()==text.encode()
    hp=H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp)==HELPER;A=load('independent_nine_actual_geometry',hp)
    records=json.loads((H/'data.json').read_text())['all28_actual_SEM_records']
    centers=list(map(int,re.findall(r'^  ⟨(\d+),!\[',
        (ROOT/'lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/PencilContexts.lean').read_text(),re.M)))
    assert centers==[r['SEM_input']for r in records]and len(set(centers))==28
    domains=checked=distinct=0
    for r in records:
        x=r['SEM_input'];W={w for w in range(256)if not A.image(x,w)}
        assert W==span(r['W_basis'])and A.mm(A.M[x],A.M[x])==A.M[x]
        D3=span(r['fixed_D3_basis']);assert len(D3)==8
        ys=set();spaces=[]
        for q in r['all9_exact_remainder_spans']:
            y=q['kernel_point_y'];assert y in W-{0,x}and y not in ys;ys.add(y)
            rows=A.rows(y);assert A.rank(rows)==4
            S=span(q['exact_full_R_span_basis'])
            assert len(S)==32 and S==span([*D3,*rows])
            Wy={w for w in range(256)if not A.image(y,w)}
            assert Wy==span(q['W_y_basis'])
            Ny={n for n in range(256)if not any(dot(n,w)for w in Wy)}
            assert Ny==span(q['Ann_W_y_basis'])==span(rows)
            spaces.append(S);domains+=1
        assert len(ys)==9
        all_y=set()
        for y in range(256):
            checked+=1
            if y in W-{0,x}and A.rank(A.rows(y))==4:all_y.add(y)
        assert ys==all_y
        for S,T in combinations(spaces,2):
            assert S!=T and len(span([*S,*T]))>32;distinct+=1
    assert domains==d['actual_full_domains']==252
    assert checked==d['complete_physical_kernel_point_input_checks']==7168 and distinct==1008
    bridge=(L/'Bridge.lean').read_text();main=(L/'Main.lean').read_text()
    for needle in ('actual_sem_point6_third_remainder_exact_five_with_physical_witness',
                   'original_point_row_span_le','Submodule.eq_of_le_of_finrank_eq',
                   'actual_sem_point6_third_remainder_contains_actual_image','exists_vec 8 y'):
        assert needle in bridge
    assert '∃ a c : Fin 9' in main and 'let E := D.swap12.swap23.swap12' in main
    assert 'D.c t ⬝ᵥ vec 8 (nineContexts i a).y=0' in main
    assert 'D.a t ⬝ᵥ vec 8 (nineContexts i c).y=0' in main
    assert '(hr : r≤18)' in main and '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in main
    assert '(hk : D.wt2 (vec 8 x)=6)' in main
    for f in ('arbitrary_original_covector_lifts_included','no_H_or_line_catalogue_normal_form_premise',
              'both_original_full_remainder_spans_equal_separate_literal_five_dimensional_domains',
              'original_opposite_outside_and_active_annihilation_coupling_retained',
              'literal_domain_equals_canonical_D3_plus_actual_full_point_row_image',
              'all_original_full_zero_and_repeated_factors_preserved','all_ordinary_lengths_at_most18_covered'):assert d[f]is True
    for f in ('all27_quotient_active_line_domain_choices_formalized','requires_FLAG_five_exclusion',
              'requires_global_lower18','requires_old_pencil_certificates','intrinsic_SEM_rank13_claim',
              'actual_whole_SEM12_point6_exclusion_proved','actual_whole_SEM12_completion_exclusion_proved',
              'production_changed','extension_field_tensor_rank_claim'):assert d[f]is False
    assert d['solver_calls']==0 and d['global_rank_claim']is None
    for p,value in pins.items():assert sha(ROOT/p)==value,p
    assert sha(L/'verification.json')==PIN
    out=dict(status='INDEPENDENT_ACTUAL_NINE_EXACT_FULL_REMAINDER_DOMAINS_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN,audit_source_sha256=sha(H/'independent_lean_audit.py'),
        authenticated_unique_source_object_log_input_tool_prior_receipt_pins=len(pins),
        authenticated_fresh_objects_and_logs=64,exact_public_axiom_gates=122,exact_actual_axioms=5,
        new_native_premises=0,pure_generated_exports_compared=30,
        complete_actual_SEM_centers=28,exact_full_remainder_domains=252,
        complete_encoded_physical_point_cover=7168,distinct_full_domain_pairs_checked=1008,
        original_unknown_witness_encoded_and_selected_without_catalogue_hypothesis=True,
        actual_D3_plus_full_point_rows_equals_literal_full_domain=True,
        equal_five_dimensions_upgrade_containment_to_full_original_span_equality=True,
        separate_A_C_domains_and_opposite_original_nonremainder_annihilation_retained=True,
        all_original_full_lifts_zeros_repeats_and_shorter_lengths_preserved=True,
        no_old_pencil_FLAG5_global18_or_new_native_premises=True,
        coupled27_catalogue_and_complete_case_exclusion_still_separate=True,
        no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()
