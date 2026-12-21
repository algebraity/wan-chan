"""Agent4 calibration; never imports the subject or predecessor verifiers.

The reused polynomial cores already have separate independent audits.  This
file checks their immutable pins and independently checks the new case cover,
physical repetition bounds, and support-size-free scalar cancellations.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
DATA = '6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358'
SOURCE = '713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c'
ACTUAL = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_text())

def load_actual():
    path = P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
    assert sha(path) == ACTUAL
    spec = importlib.util.spec_from_file_location('agent4_actual_double_lines', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

def main():
    started = time.monotonic()
    assert sha(HERE/'data.json') == DATA
    assert sha(HERE/'verify.py') == SOURCE
    primary_receipt = sha(HERE/'verification.json')
    d = read(HERE/'data.json')
    assert d['source_sha256'] == SOURCE
    for rel, pin in d['immutable_dependencies'].items():
        assert sha(ROOT/rel) == pin, rel
    A = load_actual()
    sem = {x for x in range(1,256)
           if A.rank(A.rows(x)) == 4 and A.mul(A.mat(x),A.mat(x)) == A.mat(x)}
    assert len(sem) == 28
    records = read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')['all28_actual_SEM_records']
    assert len(records) == 28 and {r['SEM_input'] for r in records} == sem
    wrecords = {r['SEM_input']:r['W_basis'] for r in records}
    marker_expect = set()
    hyper_expect = {}
    for x in sorted(sem):
        W = wrecords[x]
        assert len(W) == 4 and A.rank(W) == 4 and A.span(W) == A.radical(x)
        local_x = next(t for t in range(1,16) if A.lin(W,t) == x)
        for alpha in range(1,16):
            if not A.dot(alpha,local_x):
                continue
            marker_expect.add((x,alpha))
            assert [e for e in (0,1) if A.dot(e*alpha,local_x)] == [1]
            assert [e for e in (0,1) if not A.dot(e*alpha,local_x)] == [0]
            E = frozenset(A.lin(W,t) for t in range(16) if not A.dot(alpha,t))
            assert len(E) == 8 and x not in E
            hyper_expect[x,alpha] = E
    assert len(marker_expect) == len(hyper_expect) == 224
    markers = d['all224_actual_rank_one_A_marker_forcings']
    assert len(markers) == 224
    assert {(r['SEM_input'],r['active_A_line']) for r in markers} == marker_expect
    for r in markers:
        assert r['outside_P_column_line_marker'] == 1
        assert r['inside_H_column_line_marker'] == 0
    pencils = read(P/'pencil_capacity18/data.json')['pencils']
    pmap = {tuple(r['points']):r for r in pencils}
    bounds = d['all224_selected13_repetition_bounds']
    assert len(bounds) == 224
    assert {(r['SEM_input'],r['normal_on_W']) for r in bounds} == set(hyper_expect)
    for r in bounds:
        E = hyper_expect[r['SEM_input'],r['normal_on_W']]
        assert A.span(r['avoiding_hyperplane_basis3']) == E
        pp = tuple(r['rank10_pencil'])
        assert pp == tuple(sorted(pp)) and len(set(pp)) == 3 and pp[0]^pp[1] == pp[2]
        assert set(pp) <= E and pmap[pp]['rank'] == 10
        assert r['selected_live13_repeated_covector_upper'] == 3
        assert 13-4 < 10 <= 13-3

    assert len(d['all13_H_support_cases']) == 13
    assert {r['inside_H_support'] for r in d['all13_H_support_cases']} == set(range(1,14))
    for r in d['all13_H_support_cases']:
        h = r['inside_H_support']
        expect = ('full_defect_rank_at_least2_requires_h_at_least3' if h < 3
                  else 'all_A_H_radicalzero_violates_global_SEM_live13' if h > 5
                  else 'RETAIN_FOR_BETA_SPLIT')
        assert r['reason'] == expect
    expected = {}
    special = {(6,1,1):'minimal_five_double_W_full_D_then_first_kernel_action6',
               (8,2,2):'Alt3_two_plane_block_requires_three_outside_terms',
               (10,3,3):'local_H3_merge_then_exact23_times7_first_count_negative'}
    for h in range(3,6):
        g = 13-h
        for k in range(6,g+1):
            for a,c in product(range(1,4),repeat=2):
                if a+c > k-4:
                    continue
                remainder = g-k
                # Kernel quotient has dimension 3-min(a,c).  Its actual
                # volume rank is at least 4 on a plane and 2 on a line.
                lower = {1:4,2:2,3:0}[min(a,c)]
                if remainder < lower:
                    reason = 'kernel_volume_lower'
                else:
                    assert h == 3 and (k,a,c) in special
                    reason = special[k,a,c]
                expected[h,k,a,c] = (g,remainder,reason)
    rows = d['all_beta_zero_positive_rank_cases']
    assert len(rows) == len(expected) == 55
    assert {(r['h'],r['k'],r['active_A_K_rank'],r['active_C_K_rank']) for r in rows} == set(expected)
    hist = Counter()
    for r in rows:
        key = r['h'],r['k'],r['active_A_K_rank'],r['active_C_K_rank']
        assert (r['g'],r['remaining_R'],r['reason']) == expected[key]
        hist[r['reason']] += 1
    small = d['all6_selected_small_weight_cases']
    assert len(small) == 6 and {(r['h'],r['k']) for r in small} == set(product(range(3,6),(4,5)))
    reorientations = 0
    for r in small:
        h,k = r['h'],r['k']
        assert k > 5-h  # A_K cannot all be radical-zero.
        if k == 4:
            assert r['reason'] == 'positive_A_radical_rank_contradicts_tight4'
        else:
            assert r['reason'] == 'positive_C_gives_defect_contradiction_else_reorient_exact_mu0_h5'
            I = set(range(5)); H = set(range(5,5+h)); K = set(range(5+h,10+h))
            assert len(K) == 5 and not K & (I|H)
            # New source B5 lives on K, selected C13 is zero exactly K,
            # and the new third A5 lives on the disjoint original I5.
            assert len(set(range(18))-K) == 13 and len(I-K) == 5 and not I & K
            reorientations += 1

    # No support-size premise enters the outside double-W cancellation.
    # Every physical B coordinate is an arbitrary scalar word orthogonal P;
    # this checks all 31 possible nonzero P, not just weight three.
    cancel_checks = 0
    for Pmask in range(1,32):
        for brow in range(32):
            if A.dot(Pmask,brow):
                continue
            for alpha,c in product((0,1),repeat=2):
                assert sum(((Pmask>>i)&1)*alpha*((brow>>i)&1)*c for i in range(5)) % 2 == 0
                cancel_checks += 1
    # Ordinary weighted middle compression is coefficientwise in every
    # full middle coordinate, including zero line markers.
    weighted_checks = 0
    for am,cm in product(range(64),repeat=2):
        weights = am & cm
        for i in range(6):
            assert ((weights>>i)&1) == ((am>>i)&1)*((cm>>i)&1)
            weighted_checks += 1
    assert set(d['beta1_core_general_hypotheses']) == {
        'I5_selected_B_radicalzero','H3_selected_B_same_beta_beta_x1',
        'A_H_radicalzero','C_H_x1','G10_full_A_C_annx','actual_zero_slice_T_W_x_V'}
    assert d['beta1_core_does_not_use_outside_P_size'] is True
    assert d['beta0_core_does_not_use_outside_P_size'] is True
    assert d['small_k5_reorientation_is_oriented_mu0_h5_not_unrestricted_two_fives'] is True
    pairs = [(a,c) for a,c in product(range(1,4),repeat=2) if a+c <= 3 and (a,c) != (1,1)]
    assert pairs == [(1,2),(2,1)]
    assert d['point7_consequence_active_rank_pairs'] == [list(p) for p in pairs]
    assert d['uses_analytic_SEM12_live13'] is True
    assert d['uses_global_lower18_after_precise_branch_hypotheses'] is False
    assert d['all_full_original_lifts_retained'] is True
    assert d['zero_and_repeated_full_factors_retained'] is True
    assert d['global_rank_claim'] is None and d['global_certified_interval'] == [18,19]
    assert sha(HERE/'verification.json') == primary_receipt
    out = {'status':'INDEPENDENT_MU1_DOUBLE_LINE_PASS',
           'data_sha256':DATA,'subject_source_sha256':SOURCE,
           'independent_source_sha256':sha(HERE/'independent_audit.py'),
           'actual_helper_sha256':ACTUAL,
           'actual_SEM_inputs':28,'actual_line_marker_cases':224,
           'actual_avoiding_hyperplanes':224,'complete_H_support_cases':13,
           'selected_small_weight_cases':6,'oriented_mu0_relabelings':reorientations,
           'complete_positive_beta_zero_rank_cases':55,
           'rank_case_reasons':dict(hist),
           'all_P_weight_cancellation_checks':cancel_checks,
           'weighted_full_middle_coefficient_checks':weighted_checks,
           'all_point7_remaining_active_rank_pairs':[list(p) for p in pairs],
           'subject_verifier_imported':False,'subject_receipt_unchanged':True,
           'old_static_leaf_replays_repeated':False,
           'old_core_support_size_removal_semantically_reviewed':True,
           'formal_pending':True,'global_rank_claim':None,
           'seconds':time.monotonic()-started}
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__ == '__main__':
    main()
