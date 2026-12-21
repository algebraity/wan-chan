"""Read-only actual coupled27 full active/remainder block Lean review."""
from pathlib import Path
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent
ROOT=H.parents[2]
L=ROOT/'lean/sl3_F_2'/H.name
PIN='dca1d95c046f5ecc2f196a4df30e57472e89302219b7e4bf4c5e36d998475c32'
TOOL='18c6c118daa4e292bbb122f0667c678fd11de3183274c53f9a1e22565948d0dc'
HELPER='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
STD={'Classical.choice','Quot.sound','propext'}
ACTUAL=STD|{f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1'for n in ('E12','H1')}
PREFIX='Sl3Rank.Sl3.Sem12CompletionCover.'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(vs):
    out={0}
    for v in vs:out|={v^w for w in tuple(out)}
    return out
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,z):
    v=0
    for i,b in enumerate(bs):
        if z>>i&1:v^=b
    return v
def main():
    start=time.monotonic();assert sha(L/'coupled_verification.json')==PIN
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_coupled_completion_cover_actual_lean.py')==TOOL
    d=read(L/'coupled_verification.json');pins={}
    for field,count in (('formal_source_hashes',240),('reproducer_source_hashes',4),('reviewed_input_hashes',7),
        ('authenticated_prior_receipt_hashes',7),('authenticated_prior_source_object_log_and_input_hashes',578),
        ('inherited_cached_dependency_olean_hashes',70),('generated_export_hashes',30)):
        assert len(d[field])==count
        for p,value in d[field].items():
            if p in pins:assert pins[p]==value
            else:assert sha(ROOT/p)==value,p;pins[p]=value
    assert d['authenticated_prior_objects']==137
    expected={PREFIX+n:STD for n in ('bitDot_eq_of_dot_eq','fullProfile_eq_of_equal_on_radical','fullProfile_zero',
        'original_active_columns_in_full_domain','coupled_labels_pairwise_distinct','zero_profile_vanishes_on_actual_radical')}
    for n in ('actual_sem_point6_original_common_active_profile','actual_sem_point6_oriented_original_coupled_cover_at_context',
        'actual_sem_point6_both_original_coupled_full_domain_cover'):expected[PREFIX+n]=ACTUAL
    for label in ('cover','membership','geometry','Wbasis','basisProfiles','zeroProfile','distinct'):
        expected[PREFIX+'pair_'+label]=STD
        for i in range(28):expected[PREFIX+f'pair_{i}_'+label]={'propext','Quot.sound'}if label=='cover'else{'propext'}
    assert len(expected)==212
    parsed={};assert len(d['rebuilt_objects_and_logs'])==d['fresh_sources_compiled']==33
    for source,r in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']and not re.search(r'\b(sorry|axiom|native_decide)\b',(ROOT/source).read_text())
        for kind in ('olean','log'):
            p,value=r[kind+'_path'],r[kind+'_sha256'];assert sha(ROOT/p)==value
            if p in pins:assert pins[p]==value
            pins[p]=value
        log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log
        for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):
            assert name not in parsed;parsed[name]={a.strip()for a in raw.split(',')}
    assert parsed==expected and {k:sorted(v)for k,v in parsed.items()}==d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms'])==ACTUAL and set(d['qualified_generic_axioms'])==STD and d['new_native_premises']==0
    gen=load('independent_coupled_pure_exports',ROOT/'code/sl3_F_2/generate_sem12_coupled_completion_cover_lean.py')
    exports=gen.export();assert len(exports)==d['generated_exports_byte_checked']==30
    for n,text in exports.items():assert(L/n).read_bytes()==text.encode()
    hp=H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp)==HELPER;A=load('independent_coupled_actual_profiles',hp)
    nine=read(H.parent/'semisimple_minimal12_six_nine_remainder_domains18/data.json')['all28_actual_SEM_records']
    image=read(H.parent/'semisimple_minimal12_six_remainder_domains18/data.json')['all28_actual_SEM_records']
    query=read(H/'input.json')
    literal=[(int(a),int(b),list(map(int,c.split(','))))for a,b,c in re.findall(r'⟨(\d+),(\d+),\[([\d,]+)\]⟩',(L/'PairContexts.lean').read_text())]
    assert len(literal)==756 and len(nine)==len(image)==28
    membership=fullcovers=compatible=positive=0
    for i,(nr,ir)in enumerate(zip(nine,image)):
        x=nr['SEM_input'];wb=nr['W_basis'];W=span(wb);N=span(ir['AnnW_basis'])
        assert x==ir['SEM_input']and wb==ir['W_basis']and len(W)==16 and len(N)==16
        assert W=={z for z in range(256)if not A.image(x,z)}
        profile=lambda a:sum(dot(a,w)<<j for j,w in enumerate(wb))
        profiles={a:profile(a)for a in range(256)}
        assert {a for a in range(256)if not profiles[a]}==N
        ys=[r['kernel_point_y']for r in nr['all9_exact_remainder_spans']]
        expectedpairs={(profiles[a],k)for a in range(256)if not dot(a,x)and profiles[a]
                       for k,y in enumerate(ys)if not dot(a,y)}
        assert len(expectedpairs)==27
        actualpairs=set();pointpairs=set()
        for line,k,bs in literal[27*i:27*i+27]:
            assert(line,k)in expectedpairs and(line,k)not in actualpairs
            actualpairs.add((line,k));pointpairs.add((line,ys[k]))
            S=span(bs);assert len(bs)==5 and len(S)==32
            assert bs[:4]==ir['AnnW_basis']and profiles[bs[4]]==line
            assert all(profiles[b]==0 for b in bs[:4])and line
            for a in range(256):
                member=profiles[a]in(0,line)
                assert (a in S)==member
                membership+=1;positive+=int(member)
        assert actualpairs==expectedpairs
        assert pointpairs=={(r['source_active_line_W4'],r['opposite_R_kernel_point_y'])for r in nr['all27_coupled_source_line_opposite_span_choices']}
        for a in range(256):
            fullcovers+=1
            if dot(a,x)or not profiles[a]:continue
            for k,y in enumerate(ys):
                if not dot(a,y):assert(profiles[a],k)in actualpairs;compatible+=1
        if x==query['canonical_SEM_input']:
            assert x==64 and wb==query['W_basis']and ir['AnnW_basis']==query['AnnW_basis']
            assert pointpairs=={(r['line_W4'],r['y'])for r in query['coupled_line_opposite_span_choices27']}
            for line,k,bs in literal[27*i:27*i+27]:assert bs[4]==lin(wb,line)
    assert membership==193536 and positive==24192 and fullcovers==7168 and compatible==12096
    active,profiles_text,main=[(L/n).read_text()for n in ('ActiveProfiles.lean','Profiles.lean','Main.lean')]
    assert '∃ t0 : pointActive D x' in active and 'binary_rank_one_columns_equal_general' in active
    assert 'fullProfile_eq_of_equal_on_radical' in profiles_text and 'exists_vec 8 (D.a t)' in profiles_text
    assert 'original_active_columns_in_full_domain' in main and 'hvan t0 ht0' in main
    assert '∃ a c : Fin 27' in main and 'let E := D.swap12.swap23.swap12' in main
    assert 'pairContexts i c).domain).basis5' in main and 'pairContexts i a).domain).basis5' in main
    assert '(hr : r≤18)' in main and '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in main
    for f in ('all_original_active_covector_lifts_included','no_H_or_line_catalogue_normal_form_premise',
        'both_original_active_K_full_column_blocks_in_literal_five_spaces','both_original_R_full_spans_equal_oppositely_coupled_nine_domains',
        'original_nonzero_active_line_witnesses_preserved','original_outside_and_active_full_annihilation_at_source_point_preserved',
        'all_original_full_zero_and_repeated_factors_preserved','all_ordinary_lengths_at_most18_covered'):assert d[f]is True
    for f in ('selected_profile_count_and_normalization_cover_formalized','affine_minor_obstruction_formalized',
        'full_query_CNF_semantics_formalized','requires_FLAG_five_exclusion','requires_global_lower18','requires_old_pencil_certificates',
        'intrinsic_SEM_rank13_claim','actual_whole_SEM12_point6_exclusion_proved','actual_whole_SEM12_completion_exclusion_proved',
        'production_changed','extension_field_tensor_rank_claim'):assert d[f]is False
    assert d['solver_calls']==0 and d['global_rank_claim']is None
    for p,value in pins.items():assert sha(ROOT/p)==value,p
    assert sha(L/'coupled_verification.json')==PIN
    out=dict(status='INDEPENDENT_ACTUAL_COUPLED27_ORIGINAL_FULL_ACTIVE_REMAINDER_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN,audit_source_sha256=sha(H/'independent_coupled_lean_audit.py'),
        authenticated_unique_source_object_log_tool_input_prior_receipt_pins=len(pins),authenticated_fresh_objects_and_logs=66,
        exact_public_axiom_gates=212,exact_actual_axioms=5,new_native_premises=0,pure_generated_exports_compared=30,
        actual_centers=28,distinct_coupled_line_domain_pairs=756,complete_full_covector_cover=7168,
        eligible_original_covector_domain_combinations=12096,full_vector_active_domain_membership_tests=193536,
        positive_full_vector_memberships_including_all_N_lifts=24192,
        original_nonzero_active_full_column_and_zero_or_equal_actual_profiles_reviewed=True,
        exact_canonical_query_W_N_pair_set_and_active_lifts_match=True,
        separate_A_C_choices_correctly_couple_to_opposite_full_R_domains=True,
        positive_active_witnesses_and_original_I_K_point_annihilation_preserved=True,
        count268_normalization40_affine_minor_and_CNF_semantics_remain_separate=True,
        no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_coupled_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
