"""Whole precise H7: two same-original-factor leaf composition.

The complete README precedes this code. Pending peer receipt pins prevent
preflight/freeze until both final parent leaf gates restore historical bytes.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
from functools import cache
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
ROOT = HERE.parents[2]
SMALL = 'semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18'
COMMON = 'semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
H6 = 'semisimple_near5_thirteen_mu1_H6_complete_obstruction18'
B2 = 'semisimple_near5_thirteen_mu1_H7_middle_rank2_obstruction18'
B3 = 'semisimple_near5_thirteen_mu1_H7_Hrank4_middle_rank3_obstruction18'
FILES = ['data.json', 'verify.py', 'README.md', 'independent_audit.py', 'independent_audit.json']
PACKAGES = {
    SMALL: ['5381c38d63ef93501ae3599722ebdaea1f5cfa9ee289d717bec07657244760dd',
            '2e5342baaf372d32dd5ff66ba546a693120d38c4f0a0590528cb9a5213b7d847',
            'b432fe24aa305a445f4338aedb084f2a87f62a89b232fddbee5a11f27193f20b',
            '1c15aaaa451b63a244943ddc3f3edd21139408017cf3851a7f83dd37cf0738f0',
            '7fe2d69087e7c78fdd2c4dd66ba17b4b26af2597832d8809e823db7bd0d6f7b0'],
    COMMON: ['6cd81fcb42110a6668a2c297a23425c1e407299e6d1a864b9daaadf2b1a034a6',
             '1b337cbcb608ac522e89ee981c9b81d6f8f7052ce94d1f1fe8c30775e1f564d4',
             'b7c9142e10a8d024eeba41744456912d4e4d1452a894d017b8f675f370a3a802',
             'b469105e21444b08efd5a35e14306e39e40890474817b83a0a03ef6c4eb3ee1b',
             '6e0a682d054c12030a6f1fe7f9b8a63d82b14a6443b15ecdbb9b6fae0469f8dd'],
    H6: ['be751c485612dcc76ea167c1e71448045dd210586e3b42d08d73738b9eb16ef9',
         'e332545a7a62f8523c4973c8582faebaf20c27c16d8eea80a5f622e2dacdb44a',
         'a64ba1a3bc9ad47b76389bd8ee87baab41efab3c4b8c809aba45d74bba80e624',
         'eaeb84c49a647ea249b44bee9ed0be2751aa842ca92c110ec20765304bf09652',
         '3b33bf1ee2dd70c3c93937ad00b7ababc21fd910dbd4b93797d2194368f28811'],
    B2: ['6cf02edbf3bbabaacb8901f1598d5be64d2997b9b5750b4cea5dec5b581558ce',
         'ff62dd3093335cc2ca076dafa032ff1d6d798c4f3ad6d768b6a67f31ffafdf51',
         'db1edec6e6db8928d9fa28116cd14d2ec2960ea129ba510b96577451a0135efc',
         'd20edaee96e7e7bc957a1000b58d9c92ae90700e4a02ef1196251ba5cfba715d',
         '5c9464f43ec79ee219fb2c619134a9fddd8603e9197da40bf5fa4846fe791855'],
    B3: ['61c55d6b7539eccdc15ab48911aae8213294d31a7ff0de71730962deac6b8a93',
         '8e7006b688d589ff5ca425873b35e92eabe774894dcc2a1111a0b059746abcbe',
         '7ab2d126991d49576c7775145324129830000ab5ef505f33f0dfe65c91bd56a4',
         'c03ce3823a2ddae1bf53fb56af2a571331bd8602348bb1f9ea713693cea4dbce',
         'e8adaf07c085ddeedce78d4284304f87ecb07d3bf4da566fd5a1f7e2ee1174ce'],
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(n, p):
    s = importlib.util.spec_from_file_location(n, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, w):
    v = 0
    for i, b in enumerate(bs):
        if w >> i & 1:
            v ^= b
    return v


def span(bs):
    s = {0}
    for b in bs:
        s |= {v ^ b for v in tuple(s)}
    return s


def rank(vs):
    p = {}
    for v in vs:
        while v:
            i = v.bit_length()-1
            if i in p:
                v ^= p[i]
            else:
                p[i] = v
                break
    return len(p)


def physical(space, start=()):
    bs = list(start)
    old = span(bs)
    for v in sorted(space):
        if v not in old:
            bs.append(v)
            old = span(bs)
    assert old == set(space)
    return bs


def subspaces(axes, k):
    for ps in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, len(axes)) if j not in ps]
        for w in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for bit, (i, j) in enumerate(free):
                if w >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, r) for r in rows]


def stream(h, value):
    h.update(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()+b'\n')


def compute():
    assert all('PENDING' not in h for hs in PACKAGES.values() for h in hs), \
        'Both H7 leaf final root receipts must be restored before this computation.'
    pins = {str((P/n/f).relative_to(ROOT)): h for n, hs in PACKAGES.items()
            for f, h in zip(FILES, hs)}
    pins[ACTUAL] = ACTUAL_SHA
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    inputs = {}
    for n, hs in PACKAGES.items():
        inputs[n] = read(P/n/'data.json')
        r = read(P/n/'independent_audit.json')
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == hs[1]
        assert r.get('subject_data_sha256', r.get('data_sha256')) == hs[0]
        assert r.get('audit_source_sha256', r.get('independent_source_sha256')) == hs[3]
    small, common, h6, b2, b3 = (inputs[n] for n in [SMALL, COMMON, H6, B2, B3])
    assert small['precise_mu1_G_at_most7_full_AH_rank_lower'] == 4
    assert common['original_selected_active_radical_rank_lower'] == 2
    assert common['precise_mu1_other_C_point_lower_bound'] == 9
    assert common['selected_own_B_point_unrestricted']
    assert h6['complete_precise_mu1_H6_original_factor_exclusion']
    assert h6['precise_mu1_inside_H_lower_bound'] == 7 and h6['precise_mu1_original_G_upper_bound'] == 6
    assert b2['complete_precise_mu1_H7_middle_rank2_excluded']
    assert b2['whole_H6_frontier_used_only_at_exact_new_precise_mu1_orientation']
    assert b2['MAX9_used_only_as_maximum_and_conditional_selection']
    assert b2['no_27_pattern_or_fullN_experimental_catalogue_premise']
    assert not b2['whole_H7_or_general_mu1_excluded']
    assert b3['complete_precise_mu1_H7_AH4_BHW3_excluded']
    assert b3['negative_mathematical_predecessors'] == []
    assert b3['independent_G6_hypothesis_derived_after_complete_dependent_prefix']
    assert b3['all_full_first_shifts_middle_N_lifts_and_full_third_readouts_retained']
    assert not b3['whole_H7_composition_or_global_rank_claim']
    # This new leaf uses a distinct positive-only dependency field. Promote
    # every exact source pin to the master's standard graph seed so no
    # transitive arithmetic/trace source escapes schema authentication.
    positive_b3 = b3['immutable_unconditional_geometry_sources']
    assert len(positive_b3) == 4
    for path, h in positive_b3.items():
        assert sha(ROOT/path) == h, path
        assert path not in pins or pins[path] == h
        pins[path] = h
    tradeoffs = []
    for s, b in product(range(8), range(5)):
        reason = ('PRIOR_FULL_FIRST_H_LOWER4' if s < 4 else
                  'PRIOR_SELECTED_H_RESTRICTION_LOWER2' if b < 2 else
                  'SAME_SEVEN_ORIGINAL_COLUMNS_ZERO_SLICE' if s+b > 7 else
                  B2 if b == 2 else B3)
        tradeoffs.append(dict(full_original_AH_rank=s, original_BH_W_rank=b,
                              exact_original_factor_route=reason))
    routes = [r for r in tradeoffs if r['exact_original_factor_route'] in [B2, B3]]
    assert [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in routes] == [(4, 2), (4, 3), (5, 2)]
    assert Counter(r['exact_original_factor_route'] for r in routes) == {B2: 2, B3: 1}
    assert [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in b2['all40_original_seven_slot_rank_tradeoffs']
            if r['allowed_after_same_seven_slot_zero_relation']] == [(4, 2), (4, 3), (5, 2)]

    A = load('whole_H7_actual_full_trace', ROOT/ACTUAL)
    W = span(WB)
    assert A.radical(X) == W
    table = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
              for j in range(8)] for i in range(8)]
    @cache
    def T(a, b):
        return lin([lin(row, b) for row in table], a)
    assert all(T(X, w) == 0 for w in W)

    # Full original AH4 physical domain at the exact b3 leaf interface.
    leaf = {tuple(sorted(span(r['full_original_AH_S_basis']))): r
            for r in b3['all11811_actual_original_S4_domains']}
    full_s4, j_census, matched = [], Counter(), 0
    for S in subspaces([1, 2, 4, 8, 16, 32, 128], 4):
        key = tuple(sorted(span(S)))
        assert key in leaf
        rec = leaf.pop(key)
        annS = {v for v in range(256) if all(not dot(a, v) for a in S)}
        ab = physical(annS, [X])[1:]
        assert ab == rec['physical_AnnS_mod_x_basis'] and len(ab) == 3
        cols = [sum(dot(T(a, w), 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        assert cols == rec['all8_actual_full_third_slice_matrices']
        j = rank(cols)
        assert j == rec['actual_J_dimension']
        j_census[j] += 1
        full_s4.append(dict(full_original_S_basis=S,
                            exact_B3_original_domain_index=rec['actual_S4_index'],
                            physical_AnnS_mod_x_basis=ab,
                            all8_same_actual_full_third_slice_matrices=cols,
                            actual_J_dimension=j))
        matched += 96
    assert not leaf and len(full_s4) == 11811 and matched == 1133856
    assert j_census == {7: 9990, 6: 1479, 5: 312, 4: 29, 3: 1}

    # Literal Cartan and reciprocal-role interfaces at the exact b2 leaf.
    b2_planes = {tuple(sorted(span(r['physical_E_basis']))): r
                 for r in b2['all35_physical_middle_kernel_planes_and_pencil_bounds']}
    for E in subspaces(WB, 2):
        key = tuple(sorted(span(E)))
        assert key in b2_planes and sorted(key[1:]) == b2_planes[key]['physical_E_points']
    assert len(b2_planes) == 35
    cartan_cells = 0
    for cart in b2['all3_actual_Cartan_planes_point_images_actions_and_positive_coefficients']:
        E = span(cart['physical_E_basis'])
        for rec in cart['all3_actual_point_images_and_positive_four_minors']:
            v = rec['actual_semisimple_point']
            rows = [T(v, 1 << j) for j in range(8)]
            assert rows == rec['actual_full_matrix_rows'] and rank(rows) == 4
            assert E <= A.radical(v) and span(rows) == span(rec['actual_full_image_basis'])
            assert all(not dot(n, e) for n in rec['actual_full_image_basis'] for e in E)
            cartan_cells += 64
        for rec in cart['both_actual_rank_two_W_actions']:
            v = rec['actual_noncentral_Cartan_point']
            rows = [sum(dot(T(1 << i, w), v) << j for j, w in enumerate(WB)) for i in range(8)]
            assert rows == rec['actual_V_by_W_matrix_rows'] and rank(rows) == 2
            cartan_cells += 32
        actual_zero = [dot(T(e, 1 << j), f) for e, j, f in product(cart['physical_E_basis'], range(8), cart['physical_E_basis'])]
        assert actual_zero == cart['all32_actual_abelian_E_by_V_by_E_zero_coefficients'] and not any(actual_zero)
        cartan_cells += 32
    assert cartan_cells == 864
    near = b2['all546_exact_original_C5_mu1_support_role_maps']
    actual_near = {(tuple(r['original_K']), r['original_H_A_v_word']): r for r in near}
    expected_near = {}
    I, H, G = set(range(5)), set(range(5, 12)), set(range(12, 18))
    for kk0 in combinations(range(5, 12), 5):
        K = set(kk0)
        R = H-K
        km = sum(1 << (i-5) for i in K)
        rm = 127 ^ km
        for hw in range(128):
            if hw & rm != rm or (hw & km).bit_count() < 2:
                continue
            key = tuple(kk0), hw
            assert key in actual_near
            r = actual_near[key]
            assert r['original_I_A_v_word'] == 31 and r['new_family_permutation'] == [2, 1, 0]
            assert r['original_new_I'] == sorted(K) and r['original_new_J'] == sorted(I | R | G)
            assert r['original_new_H'] == sorted(I | R) and r['original_new_G'] == sorted(G)
            assert r['exact_new_inside_H_count'] == 7 and r['exact_new_mu'] == 1
            assert r['original_R'] == sorted(R) and r['full_original_B_relation_coefficient_word'] == rm
            kw = sum(((hw >> (i-5)) & 1) << j for j, i in enumerate(kk0))
            assert kw == r['exact_new_nonzero_kernel_word'] and kw.bit_count() >= 2
            expected_near[key] = True
    assert len(expected_near) == len(actual_near) == 546

    # All original P/H/G labels and all three ranks, with no family swaps.
    b2_support = {(r['original_P_word'], tuple(r['original_H'])): r['canonical_to_original_slot_map']
                  for r in b2['all53196_original_P_H7_support_maps']}
    b3_support = {(r['original_P_word'], tuple(r['original_H'])): r['canonical_to_original_whole_slot_order']
                  for r in b3['all53196_original_P_H7_G6_support_maps']}
    assert len(b2_support) == len(b3_support) == 53196
    supports, joins, digest = [], 0, hashlib.sha256()
    for pp in range(1, 32):
        for hh0 in combinations(range(5, 18), 7):
            hh = set(hh0)
            gg = set(range(5, 18))-hh
            order = list(range(5))+sorted(hh)+sorted(gg)
            key = pp, tuple(hh0)
            assert b2_support[key] == b3_support[key] == order
            supports.append(dict(original_P_word=pp, original_H=sorted(hh), original_G=sorted(gg),
                                 canonical_to_original_whole_slot_map=order))
            for r in routes:
                assert set(order[:5]) == set(range(5)) and set(order[5:12]) == hh and set(order[12:]) == gg
                stream(digest, [pp, sorted(hh), sorted(gg), r['full_original_AH_rank'],
                                r['original_BH_W_rank'], r['exact_original_factor_route'], [0, 1, 2]])
                joins += 1
    assert len(supports) == 53196 and joins == 159588
    circuits = []
    b2_circuits = {r['original_nonzero_P_word']: r for r in b2['all31_full_original_outside_P_circuit_and_E_cancellation_controls']}
    b3_circuits = {r['original_P_word']: r for r in b3['all31_original_P_full_selected_column_calibrations']}
    for pp in range(1, 32):
        last = pp.bit_length()-1
        bs = [0]*5
        for i, n in zip([i for i in range(5) if i != last], NB):
            bs[i] = n
        bs[last] = lin(bs, pp ^ (1 << last))
        assert rank(bs) == 4 and [w for w in range(32) if not lin(bs, w)] == [0, pp]
        assert b2_circuits[pp]['original_full_B_I'] == b3_circuits[pp]['full_original_selected_outside_columns'] == bs
        circuits.append(dict(original_P_word=pp, full_original_B_I=bs, unique_kernel_words=[0, pp]))

    frontier, fc = [], Counter()
    for p, h in product(range(1, 6), range(14)):
        leaf = ('PRIOR_OTHER_C_LOWER9' if p+h < 9 else
                'PRIOR_PRECISE_H_AT_LEAST7' if h < 7 else
                'NEW_COMPLETE_H7_EXCLUSION' if h == 7 else
                'RETAINED_H_AT_LEAST8')
        frontier.append(dict(original_P_weight=p, original_inside_H_count=h,
                             original_G_count=13-h, exact_other_C_point=p+h,
                             exact_original_frontier_route=leaf))
        fc[leaf] += 1
    assert fc == {'PRIOR_OTHER_C_LOWER9': 30, 'PRIOR_PRECISE_H_AT_LEAST7': 6,
                  'NEW_COMPLETE_H7_EXCLUSION': 4, 'RETAINED_H_AT_LEAST8': 30}
    assert any(r['original_P_weight'] == 1 and r['original_inside_H_count'] == 8
               and r['exact_other_C_point'] == 9 and r['exact_original_frontier_route'] == 'RETAINED_H_AT_LEAST8'
               for r in frontier)

    transports = small['all28_actual_input_and_full_covector_transports']
    trace_cells = dual_cells = 0
    for r in transports:
        xx, images, inverse, dual = (r[k] for k in ['original_actual_SEM_center', 'physical_input_images',
                                                   'inverse_input_images', 'full_covector_images'])
        assert rank(images) == rank(inverse) == 8 and lin(images, xx) == X
        assert all(lin(inverse, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in A.radical(xx)} == W
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), images[i]) == dot(c, 1 << i)
                dual_cells += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(images[i], images[j], images[k]) == A.tr(1 << i, 1 << j, 1 << k)
            trace_cells += 1
    assert len(transports) == 28 and trace_cells == 14336 and dual_cells == 57344
    mode_cells = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == A.tr(*abc)
            mode_cells += 1
    assert mode_cells == 3072
    graph = load('whole_H7_full_dependency_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Complete precise ordinary binary mu1 H7/G6 original-factor exclusion, every P, with H>=8/G<=5 frontier.',
               source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, mathematical_predecessor_packages=list(PACKAGES),
               B3_positive_only_custom_schema_sources_explicitly_in_standard_graph_seed=positive_b3,
               all40_same_original_seven_slot_rank_routes=tradeoffs,
               all3_complete_same_original_H7_rank_pair_routes=routes,
               exact_leaf_rank_route_census={B2: 2, B3: 1},
               all11811_same_original_AH4_physical_domains_and_B3_literal_matches=full_s4,
               complete_actual_S4_image_census={str(k): v for k, v in sorted(j_census.items())},
               matched_actual_B3_interface_coefficients=matched,
               all35_same_original_B2_middle_kernel_plane_matches=True,
               matched_actual_B2_Cartan_point_action_and_zero_block_coefficients=cartan_cells,
               all546_exact_B2_reciprocal_C_B_A_original_support_maps_checked=True,
               all31_same_original_outside_kernel_calibrations=circuits,
               all53196_original_P_H7_G6_support_maps=supports,
               all159588_exact_same_original_rank_pair_leaf_role_matches=joins,
               exact_original_leaf_role_stream_sha256=digest.hexdigest(),
               all70_exact_lower_H_and_new_H_at_least8_frontier_cases=frontier,
               exact_lower_H_and_frontier_case_census=dict(fc),
               all28_actual_input_inverse_and_full_covector_transports=transports,
               actual_trace_transport_coefficients=trace_cells, full_covector_dual_pairings=dual_cells,
               all6_whole_original_factor_permutations=[list(p) for p in permutations(range(3))],
               actual_mode_symmetry_coefficients=mode_cells,
               all_original_P_full_lifts_zero_and_repeated_restrictions_preserved=True,
               no_independence_hypothesis_imposed_before_B3_complete_prefix=True,
               no_whole_H7_fact_used_inside_either_leaf=True,
               complete_precise_mu1_H7_original_factor_exclusion=True,
               precise_mu1_inside_H_lower_bound=8, precise_mu1_original_G_upper_bound=5,
               other_C_lower_bound_remains9=True, new_other_C_point_lower10_claim=False,
               selected_own_B_point_lower_bound=None,
               whole_mu1_or_zero_mu_or_general_SEM13_excluded=False,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               global_rank_claim=None, extension_field_rank_claim=None,
               global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    ap.add_argument('--preflight', action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_WHOLE_H7_SAME_ORIGINAL_FACTOR_COMPOSITION_PASS',
                  source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  same_H7_rank_controls=40, exact_original_leaf_rank_pairs=3,
                  actual_AH4_domains=11811, actual_B3_interface_coefficients=1133856,
                  actual_B2_Cartan_interface_coefficients=864, exact_B2_C5_role_maps=546,
                  original_P_H7_support_maps=53196, exact_rank_pair_leaf_role_matches=159588,
                  lower_H_frontier_cases=70, actual_semisimple_centers=28,
                  complete_precise_mu1_H7_excluded=True,
                  precise_mu1_H_lower_bound=8, precise_mu1_G_upper_bound=5,
                  selected_own_point_unrestricted=True, new_other_C_lower10_claim=False,
                  formal_pending=True, production_admitted=False, whole_mu1_or_global_excluded=False,
                  global_rank_claim=None, seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
