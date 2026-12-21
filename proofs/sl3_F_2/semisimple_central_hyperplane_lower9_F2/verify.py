"""Every SEM-radical three-space containing its center has rank at least9.

This is an ordinary local restriction theorem.  Its common-H corollary uses
the separately pinned analytic SEM live floor and precise mu1 hypotheses.
"""
from pathlib import Path
from itertools import product
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
PINNED = {
    'semisimple_near5_thirteen_zero_mu_small_support18/data.json':
        'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
    'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':
        'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
    'semisimple_minimal12_exclusion18/data.json':
        '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
    'semisimple_minimal12_exclusion18/verify.py':
        '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
    'semisimple_near5_thirteen_common_H_line_beta_zero_profile18/data.json':
        'bcff1402b7b467702505ca364fa7f2c262d1015ce5b60e04e50d7d4af62dfc6b',
    'semisimple_near5_thirteen_common_H_line_beta_zero_profile18/verify.py':
        '98a5ddf222ef1aab2475336209cbae679fd6cbe45d54c86c86b42ea7fb01d23d',
}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def compute():
    for rel, pin in PINNED.items():
        assert sha(P/rel) == pin, rel
    sp = importlib.util.spec_from_file_location(
        'central_hyperplane_actual', P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    records = read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')['all28_actual_SEM_records']
    pm = {tuple(r['points']): r for r in read(P/'pencil_capacity18/data.json')['pencils']}
    out = []
    all_keys = set()
    low_count = high_count = profiles_count = domains_count = 0
    for rec in records:
        x, W, U = rec['SEM_input'], rec['W_basis'], rec['quotient_basis']
        ws = A.span(W)
        expected = {tuple(sorted(A.span([x]+[A.lin(U, u) for u in A.basis(pp)])))
                    for pp in A.planes(range(8))}
        seen = set()
        for beta in range(1, 8):
            qb = A.basis([u for u in range(8) if not A.dot(beta, u)])
            E = [x]+[A.lin(U, u) for u in qb]
            es = A.span(E)
            assert len(es) == 8 and es <= ws
            key = tuple(sorted(es))
            assert key not in seen
            seen.add(key)
            all_keys.add((x, key))
            point = []
            for v in range(1, 8):
                physical = A.lin(E, v)
                rows = A.rows(physical)
                r = A.rank(rows)
                assert r in (4, 6)
                point.append({'local_input': v, 'physical_input': physical,
                              'actual_matrix_rows8': rows, 'matrix_rank': r})
            pencils = []
            for q in range(1, 8):
                pp = tuple(sorted(A.lin(E, v) for v in range(1, 8) if not A.dot(q, v)))
                r = pm[pp]
                assert r['rank'] in (6, 8, 10)
                pencils.append({'normal_on_E': q, 'physical_points': list(pp),
                                'ordinary_rank_lower': r['rank'], 'pencil_witness': r['witness']})
            high = next((r for r in pencils if r['ordinary_rank_lower'] == 10), None)
            rr = {'SEM_input': x, 'radical_basis': W, 'central_E_basis3': E,
                  'even_beta_quotient_mask': beta, 'all7_actual_points': point,
                  'all7_actual_pencils': pencils}
            if high is not None:
                high_count += 1
                rr.update(kind='INHERITED_PENCIL10', ordinary_restriction_lower=10,
                          rank10_witness=high)
            else:
                low_count += 1
                assert sorted(r['ordinary_rank_lower'] for r in pencils) == [6, 6, 8, 8, 8, 8, 8]
                allowed = [r['normal_on_E'] for r in pencils if r['ordinary_rank_lower'] < 8]
                assert len(allowed) == 2 and A.rank(allowed) == 2
                dead = next(v for v in range(1, 8) if all(not A.dot(q, v) for q in allowed))
                actual = A.rows(A.lin(E, dead))
                i, j = next((i, j) for i, j in product(range(8), repeat=2) if actual[i] >> j & 1)
                odd = [r for r in pencils if A.dot(r['normal_on_E'], 1)]
                assert len(odd) == 4 and all(r['ordinary_rank_lower'] == 8 for r in odd)
                caps = [9-r['ordinary_rank_lower'] for r in pencils]
                profiles = []
                for ns in product(*(range(c+1) for c in caps)):
                    if sum(ns) != 9:
                        continue
                    weights = [sum(n*A.dot(q, v) for q, n in enumerate(ns, 1)) for v in range(1, 8)]
                    if any(weights[v-1] < point[v-1]['matrix_rank'] for v in range(1, 8)):
                        continue
                    assert weights[0] == 4
                    tight = [v for v in range(1, 8) if weights[v-1] == point[v-1]['matrix_rank']]
                    first = [q for q, n in enumerate(ns, 1) for _ in range(n)]
                    domains = []
                    for q in first:
                        ds = set(range(256))
                        for v in tight:
                            if A.dot(q, v):
                                ds &= A.span(point[v-1]['actual_matrix_rows8'])
                        bs = A.basis(ds)
                        assert A.span(bs) == ds
                        domains.append(bs)
                    assert len(first) == len(domains) == 9
                    domains_count += 9
                    profiles.append({'first_multiplicities_q1_to7': list(ns),
                                     'whole_term_sorted_first_list': first,
                                     'all7_point_weights': weights, 'all_tight_local_inputs': tight,
                                     'full8_bit_opposite_slot_domain_bases': domains})
                assert len(profiles) == 5
                profiles_count += 5
                rr.update(kind='EIGHT_TERM_NONCONCISENESS', ordinary_restriction_lower=9,
                          allowed_first_covectors_for_8_terms=allowed,
                          nonzero_actual_input_killed_by_allowed_forms=dead,
                          positive_actual_matrix_entry=[i, j],
                          four_odd_covector_kernels_all_floor8=[r['normal_on_E'] for r in odd],
                          every_9_term_expression_has_selected_center_weight=4,
                          complete_five_first_count_and_tight_domain_cases=profiles)
            out.append(rr)
        assert seen == expected and len(seen) == 7
    assert len(out) == len(all_keys) == 196
    assert (low_count, high_count, profiles_count, domains_count) == (84, 112, 420, 3780)
    # All original outside kernel sizes are covered in the H4 application.
    h4 = []
    for t in range(1, 6):
        known_zeros = (5-t)+4
        h4.append({'outside_kernel_weight': t, 'third_point_weight': t+4,
                   'outside_C_zero_restrictions': 5-t, 'tight_K4_C_zero_restrictions': 4,
                   'total_known_C_zero_restrictions': known_zeros,
                   'status': 'NEGATIVE_SEM_LIVE13' if known_zeros > 5 else 'RETAIN'})
    assert [r['outside_kernel_weight'] for r in h4 if r['status'] == 'RETAIN'] == [4, 5]
    pins = {str((P/p).relative_to(ROOT)): h for p, h in PINNED.items()}
    pins[str((P/'pencil_capacity18/data.json').relative_to(ROOT))] = sha(P/'pencil_capacity18/data.json')
    return {'scope': 'All196 central SEM radical hyperplanes have ordinary restriction rank>=9;112 have inherited lower10. Precise common-H beta0 corollary H<=4;H4 forces selected point4 and outside P>=4.',
            'field': 'F2', 'source_sha256': sha(HERE/'verify.py'), 'immutable_dependencies': pins,
            'all196_central_hyperplane_records': out,
            'low9_count': low_count, 'inherited10_count': high_count,
            'all420_necessary_nine_term_first_count_cases': profiles_count,
            'all3780_full_opposite_slot_domains': domains_count,
            'all5_H4_outside_kernel_cases': h4,
            'base_local_rank_theorem_uses_SEM12_FLAG_or_r18': False,
            'common_H_circuit_application_uses_precise_mu1_supports': True,
            'H4_P_bound_uses_analytic_SEM_live13': True,
            'point7_common_H_line_only_remaining_support_split_P_H': [4, 3],
            'point7_remaining_selected_weights_from_prior_profile': [4, 6, 7, 8, 9],
            'rank10_not_claimed_for_low84_spaces': True,
            'five_nine_term_count_cases_are_necessary_not_controls': True,
            'all_full_factor_coordinates_zeros_repeats_retained': True,
            'solver_calls': 0, 'global_minimum_six_assumed': False,
            'formal_pending': True, 'global_rank_claim': None, 'global_certified_interval': [18, 19]}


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
    out = {'status': 'SEM_CENTRAL_HYPERPLANE_LOWER9_PASS',
           'source_sha256': sha(HERE/'verify.py'), 'data_sha256': sha(HERE/'data.json'),
           'all_actual_central_hyperplanes': 196, 'eight_term_nonconcise_cases': 84,
           'inherited_pencil10_cases': 112, 'necessary_nine_term_first_count_cases': 420,
           'full_opposite_slot_domains': 3780, 'common_H_beta_zero_H_upper': 4,
           'H4_selected_point_weight': 4, 'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
