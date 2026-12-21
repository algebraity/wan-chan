"""Acyclic composition of the precise mu-one opposite-point-six exclusions."""
from pathlib import Path
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
PACKAGES = [
    'semisimple_near5_thirteen_defect18',
    'semisimple_near5_thirteen_nonzero_relation_refinements18',
    'semisimple_near5_thirteen_mu1_six_rank3_obstruction18',
    'semisimple_near5_thirteen_mu1_six_rank2_beta_zero18',
    'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18',
    'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18',
    'semisimple_minimal12_exclusion18',
]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def compute():
    ds = {n: read(P/n/'data.json') for n in PACKAGES}
    n = ds['semisimple_near5_thirteen_nonzero_relation_refinements18']
    p2 = ds['semisimple_near5_thirteen_mu1_six_rank3_obstruction18']
    zero = ds['semisimple_near5_thirteen_mu1_six_rank2_beta_zero18']
    ten = ds['semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18']
    one = ds['semisimple_near5_thirteen_mu1_six_beta_one_obstruction18']
    assert n['inside_relation_weight_lower'] == 3
    assert n['uses_global_lower18_only_to_exclude_unit_outside_kernel_in_point6_split']
    assert p2['whole_P2_H4_branch_excluded']
    assert zero['only_retained_open_case_k_p_q'] == [10, 3, 3]
    assert len(ten['all161_local_count_contradictions']) == 161
    assert ten['counts'] == {'PENCIL_RANK_NEGATIVE': 38, 'POINT_RANK_NEGATIVE': 123}
    assert one['complete224_beta_one_hyperplane_cover'] and one['symbolic_five_group_leaves'] == 4
    assert one['uses_analytic_SEM12_closure_after_support_split'] is False
    support = []
    for t in range(1, 6):
        h = 6-t
        if t == 1:
            reason = 'UNIT_OUTSIDE_KERNEL_GIVES_ZERO_FULL_SELECTED_FACTOR_CONTRA_ESTABLISHED_GLOBAL_LOWER18'
        elif t == 2:
            reason = 'P2_H4_COMPLETE_RANK3_OBSTRUCTION'
        elif t == 3:
            reason = 'P3_H3_BETA_ZERO_AND_ONE_COMPLETE_OBSTRUCTIONS'
        else:
            assert h < 3
            reason = 'NONZERO_RELATION_SUPPORT_LOWER3_FROM_FULL_ABSORPTION_AND_ANALYTIC_SEM12'
        support.append({'outside_kernel_weight': t, 'inside_relation_weight': h, 'contradiction': reason})
    beta_cases = [{'outside_kernel_weight': 3, 'inside_relation_weight': 3, 'beta_at_x': b,
                   'leaf': 'beta_zero_reduction_then_local_ten_count' if b == 0 else 'complete_beta_one_full_completion'}
                  for b in range(2)]
    pins = {}
    for name in PACKAGES:
        for file in ('data.json', 'verify.py'):
            p = P/name/file
            pins[str(p.relative_to(ROOT))] = sha(p)
    algebra = P/'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/algebra.py'
    pins[str(algebra.relative_to(ROOT))] = sha(algebra)
    assert pins['proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_rank3_obstruction18/data.json'] == '28f1c5c511172ccdd5519755a2eea345a5e6dca38fc25633ca195667c34dcddf'
    assert pins['proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_rank2_beta_zero18/data.json'] == '9f4e0af270f9780c44975e582dc001bb5ee39cee3c614167087fba4857bcfef6'
    assert pins['proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json'] == '24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96'
    assert pins['proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/data.json'] == '57b7611184fdda10638d594006c8c631612e94f70eb3486bb180cb91285d09bb'
    return {
        'scope': 'Actualordinaryr<=18 preciseSEM13 near-five mu1 nonzero-relation branch cannot have oppositepoint6; combined with priorpoint>=6 it requiresoppositepoint>=7. OtherSEM13branchesremainopen.',
        'source_sha256': sha(HERE/'verify.py'), 'immutable_data_and_source_pins': pins,
        'all5_outside_inside_point6_support_cases': support,
        'all2_P3_H3_beta_cases': beta_cases,
        'uses_established_global_lower18_only_to_exclude_unit_outside_kernel': True,
        'uses_analytic_SEM12_closure_in_earlier_support_and_beta_zero_reductions': True,
        'inherits_analytic_FLAG_master_through_SEM12_only': True,
        'new_beta_one_and_final_beta_zero_ten_leaves_use_no_SEM_or_FLAG_master': True,
        'SEM12_master_does_not_depend_on_any_SEM13_leaf': True,
        'all_original_full_factor_lifts_and_zero_restrictions_retained': True,
        'balanced_h_zero_oppositepoint5_not_excluded': True,
        'arbitrary_two_point_fives_not_forced_balanced': True,
        'mu_zero_transfers_not_generally_excluded': True,
        'whole_SEM13_branch_excluded': False, 'global_minimum_six_assumed': False,
        'solver_calls': 0, 'formal_pending': True, 'global_certified_interval': [18, 19],
    }


def main():
    st = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    d = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(d, indent=2)+'\n')
    else:
        assert d == read(HERE/'data.json')
    out = {'status': 'PRECISE_SEM13_MU1_NONZERO_RELATION_OPPOSITE_POINT6_EXCLUDED_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           'support_cases': 5, 'P3_H3_beta_cases': 2,
           'immutable_data_and_source_pins': len(d['immutable_data_and_source_pins']),
           'whole_SEM13_excluded': False, 'formal_pending': True,
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
