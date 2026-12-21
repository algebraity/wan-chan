"""Read-only actual full D3 image/remainder Lean semantic and artifact audit."""
from pathlib import Path
from itertools import product
import hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PIN = '2120e699b70730d56c2ba23b1007e427dc9f39ab1b7617f4c04e04be584e6aee'
TOOL = 'e8612bcf4c9d10df55958383ea2a44284c477dabce8fabc5416643a743629388'
HELPER = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
ACTUAL = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12','H1')}
PREFIX = 'Sl3Rank.Sl3.Sem12RemainderDomains.'


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def load(name, p):
    s = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def span(vs):
    out = {0}
    for v in vs:
        out |= {v ^ w for w in tuple(out)}
    return out


def dot(a,b):
    return (a & b).bit_count() % 2


def main():
    start = time.monotonic()
    assert sha(L/'verification.json') == PIN
    assert sha(ROOT/'code/sl3_F_2/verify_sem12_remainder_domains_actual_lean.py') == TOOL
    d = json.loads((L/'verification.json').read_text())
    pins = {}
    for field,count in (('formal_source_hashes',173), ('reproducer_source_hashes',4),
                        ('reviewed_input_hashes',2), ('authenticated_prior_receipt_hashes',4),
                        ('authenticated_prior_source_object_log_and_input_hashes',366),
                        ('inherited_cached_dependency_olean_hashes',70), ('generated_export_hashes',30)):
        assert len(d[field]) == count
        for path,value in d[field].items():
            if path in pins:
                assert pins[path] == value
            else:
                assert sha(ROOT/path) == value, path
                pins[path] = value
    assert d['authenticated_prior_objects'] == 70
    expected = {PREFIX+n: STD for n in (
        'packedOutput_correct','context_space_eq_actual_image','context_common_kernel_on_radical',
        'actual_context_image_eq','actual_sem_image_dimension_three',
        'actual_sem_image_common_kernel_on_radical','actual_sem_image_separates_other_radical_point')}
    expected[PREFIX+'actual_sem_context_exists'] = STD - {'Classical.choice'}
    for n in ('original_third_remainder_contains_context',
              'actual_sem_point6_third_remainder_contains_actual_image',
              'actual_sem_point6_both_remainder_spans_contain_actual_image',
              'actual_sem_point6_both_full_remainder_ranks_between_three_and_five'):
        expected[PREFIX+n] = ACTUAL
    for n in ('fullOutput_eq_vecMul','fullOutput_eval','original_output_mem_remainder'):
        expected['Sl3Rank.Sem12RemainderImage.'+n] = STD
    for label in ('cover','geometry','full','rank','common'):
        expected[PREFIX+'image_'+label] = STD
        for i in range(28):
            expected[PREFIX+f'image_{i}_'+label] = {'propext','Quot.sound'} if label == 'cover' else {'propext'}
    assert len(expected) == 160
    parsed = {}
    assert len(d['rebuilt_objects_and_logs']) == d['fresh_sources_compiled'] == 33
    for source,r in d['rebuilt_objects_and_logs'].items():
        assert source in d['formal_source_hashes']
        assert not re.search(r'\b(sorry|axiom|native_decide)\b', (ROOT/source).read_text())
        for kind in ('olean','log'):
            p,value = r[kind+'_path'],r[kind+'_sha256']
            assert sha(ROOT/p) == value
            if p in pins:
                assert pins[p] == value
            pins[p] = value
        text = (ROOT/r['log_path']).read_text()
        assert 'error:' not in text and 'sorryAx' not in text
        for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S):
            assert name not in parsed
            parsed[name] = {a.strip() for a in raw.split(',')}
    assert parsed == expected
    assert {k:sorted(v) for k,v in parsed.items()} == d['exact_public_axiom_gates']
    assert set(d['qualified_actual_axioms']) == ACTUAL and set(d['qualified_generic_axioms']) == STD
    assert d['new_native_premises'] == 0
    gen = load('independent_D3_pure_exports', ROOT/'code/sl3_F_2/generate_sem12_remainder_domains_lean.py')
    exports = gen.export()
    assert len(exports) == d['generated_exports_byte_checked'] == 30
    for name,text in exports.items():
        assert (L/name).read_bytes() == text.encode()
    hp = H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELPER
    A = load('independent_D3_actual_full_images', hp)
    records = json.loads((H/'data.json').read_text())['all28_actual_SEM_records']
    centers = list(map(int,re.findall(r'^  ⟨(\d+),!\[',
        (ROOT/'lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/PencilContexts.lean').read_text(),re.M)))
    assert centers == [r['SEM_input'] for r in records] and len(set(centers)) == 28
    assert set(centers) == {x for x in range(1,256) if A.mm(A.M[x],A.M[x]) == A.M[x]}
    allalpha = eligible = pairchecks = hchecks = outputchecks = commonchecks = 0
    for r in records:
        x = r['SEM_input']
        W = {z for z in range(256) if not A.image(x,z)}
        assert len(W) == 16 and W == span(r['W_basis'])
        D3 = span(r['fixed_actual_D3_basis'])
        assert len(D3) == 8
        outputs = []
        for u,v in product(W,repeat=2):
            q = A.image(u,v)
            assert q in D3
            outputs.append(q)
            pairchecks += 1
        assert span(outputs) == D3
        hbases = []
        assert len(r['all7_full_image_checks']) == 7
        for h in r['all7_full_image_checks']:
            hb = h['H_basis']
            assert len(hb) == 3 and len(span(hb)) == 8 and span(hb) <= W and x in span(hb)
            actual = [A.image(u,v) for u,v in product(hb,r['W_basis'])]
            # Historical JSON lists W first; Lean outputRows lists H first.
            # Both complete rectangles are checked, with their exact orders.
            assert [A.image(u,v) for v in r['W_basis'] for u in hb] == h['all12_full_output_covectors']
            assert span(actual) == span(h['image_basis']) == D3
            hbases.append(hb)
            outputchecks += 12
            hchecks += 1
        for alpha in range(256):
            allalpha += 1
            if not dot(alpha,x) and any(dot(alpha,z) for z in W):
                eligible += 1
                assert any(all(not dot(alpha,u) for u in hb) for hb in hbases)
        common = set()
        for y in range(256):
            commonchecks += 1
            if y in W and all(not dot(q,y) for q in D3):
                common.add(y)
        assert common == {0,x}
    assert allalpha == d['complete_full_covector_contexts'] == 7168
    assert eligible == d['eligible_full_covector_contexts'] == 3136
    assert pairchecks == d['actual_radical_pair_output_checks'] == 7168
    assert hchecks == d['physical_active_kernel_contexts'] == 196
    assert outputchecks == 2352 and commonchecks == 7168
    generic,encoded,main = [(L/n).read_text() for n in ('GenericImage.lean','EncodedImage.lean','Main.lean')]
    assert 'T.form u v (Pi.single k 1)' in generic and 'fullOutput_eval' in generic
    assert 'hOutside' in generic and 'hActive' in generic and 'SDiff.sdiff J K' in generic
    assert 'actual_sem_point6_original_active_covector' in encoded
    assert 'actual_radical_cover' in encoded and 'exists_vec 8 (D.a t0)' in encoded
    assert 'original_output_mem_remainder' in encoded and 'packedOutput_correct' in encoded
    assert 'let E := D.swap12.swap23.swap12' in main
    assert '(hr : r≤18)' in main and '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)' in main
    assert '(hk : D.wt2 (vec 8 x)=6)' in main
    for field in ('common_annihilator_chosen_from_an_original_nonzero_active_full_column',
                  'arbitrary_original_covector_lifts_included','no_H_or_line_catalogue_normal_form_premise',
                  'canonical_actual_image_common_kernel_on_radical_is_zero_or_center',
                  'both_original_full_remainder_spans_contain_same_canonical_actual_image',
                  'both_original_full_remainder_matrix_ranks_between_three_and_five',
                  'original_full_zero_and_repeated_factors_preserved','all_ordinary_lengths_at_most18_covered'):
        assert d[field] is True
    assert d['canonical_actual_full_radical_pair_image_dimension'] == 3
    for field in ('exact_five_rank_proved','all35_domain_catalogue_formalized','requires_FLAG_five_exclusion',
                  'requires_global_lower18','requires_old_pencil_certificates','intrinsic_SEM_rank13_claim',
                  'actual_whole_SEM12_point6_exclusion_proved','actual_whole_SEM12_completion_exclusion_proved',
                  'production_changed','extension_field_tensor_rank_claim'):
        assert d[field] is False
    assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
    for path,value in pins.items():
        assert sha(ROOT/path) == value,path
    assert sha(L/'verification.json') == PIN
    out = dict(status='INDEPENDENT_ACTUAL_FULL_D3_ORIGINAL_REMAINDER_LEAN_REVIEW_PASS',
        frozen_receipt_sha256=PIN,audit_source_sha256=sha(H/'independent_lean_audit.py'),
        authenticated_unique_source_object_log_tool_input_prior_receipt_pins=len(pins),
        authenticated_fresh_objects_and_logs=66,exact_public_axiom_gates=160,
        actual_final_axioms=5,new_native_premises=0,pure_exports_compared=30,
        complete_actual_SEM_centers=28,complete_full_covectors=7168,eligible_full_covectors=3136,
        literal_radical_pair_full_outputs=7168,unknown_active_annihilator_contexts=196,
        literal_H_basis_by_W_basis_outputs=2352,complete_common_kernel_input_checks=7168,
        canonical_D3_equals_full_actual_W_cross_image_and_common_kernel_zero_or_center=True,
        original_active_full_covector_cover_and_original_remainder_span_bridge_reviewed=True,
        both_original_full_families_contain_same_D3_without_equating_kernels=True,
        exact_original_full_matrix_ranks_three_to_five_only=True,
        exact_five_and_catalogue_and_whole_case_exclusion_remain_separate=True,
        no_duplicate_Lean_build=True,all_frozen_bytes_preserved=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__ == '__main__':
    main()
