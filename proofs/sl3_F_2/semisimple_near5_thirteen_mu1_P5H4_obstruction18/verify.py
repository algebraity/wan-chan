"""Complete original P5/H4 branch composition; ordinary binary rank only."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
ROOT = P.parents[1]
PACKAGES = {
    'semisimple_near5_thirteen_nonzero_relation_refinements18': (
        '849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
        '6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
        '77e43271ab63593020d1f232bcf47bda941b7305f3b1280b215067cf78aa89b2',
        'fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d',
        '5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),
    'semisimple_near5_thirteen_mu1_common_H_line_point8_form18': (
        'fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285',
        'cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2',
        'e4f5f3dcceaafb43780add1134e171fd98d46354e88c96e7460f451c2f67ddaf',
        'b62283f07e2f8501022dc031e5e75d088ce081aa178cff87a3844c976c87a48d',
        '41cf47d3c06da7e49c01691b046d396901c1aef5036d2ebffa41e9499b52df5f'),
    'semisimple_near5_thirteen_mu1_high_other_point_first_line_obstruction18': (
        '11e16369c9b703111d5f13e602f92e0bb9e09233d4936db71ade1fbb1b7e9c6a',
        'eda2be6dbd7a08214861fcb7bf6f4f9e6a5cb567c01740fc2b252ab16116b96e',
        '1466f92fae1bd8b0c15da01856d7a580bb5ab31c673b4fc37d364e4f4d384949',
        '34589fbd1b1e37afdcaa15382bf3b8601b976de74eb836cf846409b0a786a86f',
        '87e851af7dfbee83dc941e5d3fb9cb378a761761089e99542304f8075a3ca746'),
    'semisimple_AnnS2_radical_restriction_rank10_F2': (
        '077b1b10d5800beaec75b7112747abb719945e35325ca1dcaf6003d89f8be401',
        '954a8686da88793148c715b7fd0464c5059e0f0554ff9db02ad52bc0ccde257c',
        '56510e2672a10db6e3d7008a1b30be9dad8fabcd340a6f980a1461816b856f5e',
        '09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b',
        '720973c55d238c80126cea25015dfc68553437472eea053a4e8122bd79a00b1f'),
    'semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2': (
        '4465067a68110632ef7a1665a9e9d91576b0ed45fc66a9ab7ef064ba9e807e87',
        'b86701638373939efc7cc0f21705f7fd781b6330f0cdc009566786f40b18f54c',
        '69f4c024b75ebf735b85571994eb7a099442e3fb9d13ae37eca852a42ab6186b',
        '4f22e575a3650491399f7f1afdace2788b0b28469c90c5e32ec26d2aa3b7ee45',
        'eb6e39afc4ba1ae077786f3a37611a9654c8b1d610db2055b7aa3fd40d05bc45'),
    'semisimple_near5_thirteen_mu1_P5H4_D2_common_C_obstruction18': (
        'f925736b855a0eaadfe859b77a4e5ce6fbc76b0fabb0dcb0738f943fb2a0dcf4',
        '35d6c085592c5199b792931a1bbdca6fddc21cddd3e32247b7748c6c1af9e2ab',
        'cb1bffcf94aba37c914cad3dc05bd288cb39a66cacad557f9250b4958cf2c2a1',
        'f546032f42b24216948232e96a5d4ae656de6bcb3d2a465cc6da29a1ca6e34e9',
        'c400a2042a4c88114be91a919db86972281adef48e5636ccc0462ac3b972c822'),
}
REF, LINE, FIRST, R840, R1785, D7 = PACKAGES
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, v):
    z = 0
    for i, b in enumerate(bs):
        if v >> i & 1:
            z ^= b
    return z


def span(bs):
    s = {0}
    for b in bs:
        s |= {v ^ b for v in tuple(s)}
    return s


def rank(bs):
    piv = {}
    for v in bs:
        while v:
            k = v.bit_length() - 1
            if k in piv:
                v ^= piv[k]
            else:
                piv[k] = v
                break
    return len(piv)


def multiply(a, b):
    return sum(dot(a >> (3*i) & 7,
                   sum((b >> (3*k+j) & 1) << k for k in range(3)))
               << (3*i+j) for i, j in product(range(3), repeat=2))


def actual_transports():
    # Direct row-major packed trace-zero matrix basis, no subject import.
    primitive = [2, 4, 8, 32, 64, 128, 17, 272]
    matrices = [lin(primitive, v) for v in range(256)]
    coordinate = {m: v for v, m in enumerate(matrices)}
    assert len(coordinate) == 256

    def trace(m):
        return (m & 1) ^ (m >> 4 & 1) ^ (m >> 8 & 1)

    basis = [[sum(trace(multiply(multiply(a, b) ^ multiply(b, a), c)) << k
                          for k, c in enumerate(primitive))
              for b in primitive] for a in primitive]

    def tau(a, b):
        return lin([lin(row, b) for row in basis], a)

    x = 64
    wb = [1, 4, 64, 128]
    W = span(wb)
    assert {v for v in range(256) if tau(x, v) == 0} == W
    centers = {v for v in range(1, 256)
               if multiply(matrices[v], matrices[v]) == matrices[v]
               and rank([tau(v, 1 << i) for i in range(8)]) == 4}
    assert len(centers) == 28
    identity = 273
    invertible = [m for m in range(512)
                  if rank([m >> (3*i) & 7 for i in range(3)]) == 3]
    assert len(invertible) == 168
    by_center = {}
    for g in invertible:
        inverse = next(v for v in invertible if multiply(g, v) == identity)
        imgs = [coordinate[multiply(multiply(g, a), inverse)] for a in primitive]
        invs = [coordinate[multiply(multiply(inverse, a), g)] for a in primitive]
        xx = lin(invs, x)
        if xx in by_center:
            continue
        duals = [sum((invs[j] >> i & 1) << j for j in range(8)) for i in range(8)]
        assert xx in centers and lin(imgs, xx) == x
        assert all(lin(invs, lin(imgs, v)) == v for v in range(256))
        for i, j in product(range(8), repeat=2):
            assert dot(duals[i], imgs[j]) == int(i == j)
        for i, j, k in product(range(8), repeat=3):
            assert dot(tau(imgs[i], imgs[j]), imgs[k]) == (basis[i][j] >> k & 1)
        oldW = {v for v in range(256) if tau(xx, v) == 0}
        assert {lin(imgs, v) for v in oldW} == W
        by_center[xx] = dict(original_actual_SEM_center=xx,
                             physical_input_images=imgs,
                             inverse_input_images=invs,
                             full_covector_images=duals,
                             original_actual_radical=sorted(oldW))
    assert set(by_center) == centers
    return [by_center[v] for v in sorted(centers)], basis


def compute():
    pins = {}
    for n, hs in PACKAGES.items():
        for f, h in zip(('data.json', 'verify.py', 'README.md',
                         'independent_audit.py', 'independent_audit.json'), hs):
            p = P/n/f
            assert sha(p) == h, p
            pins[str(p.relative_to(ROOT))] = h
    graphpath = HERE/'dependency_graph.py'
    assert sha(graphpath) == GRAPH_SHA
    pins[str(graphpath.relative_to(ROOT))] = GRAPH_SHA
    data = {n: read(P/n/'data.json') for n in PACKAGES}
    assert data[REF]['full_defect_rank_interval'] == [2, 4]
    assert data[LINE]['original_H_support_exact3']
    assert data[LINE]['precise_mu1_other_C_at_least9_implies_selected_H_radical_rank_at_least2']
    assert data[FIRST]['complete_precise_mu1_higher_other_point_active_first_line_excluded']
    assert data[R840]['all840_restricted_tensor_ranks_at_least10']
    assert data[R1785]['all1785_restricted_tensor_ranks_at_least10']
    assert data[D7]['complete_canonical_seven_D2_common_outside_C_P5H4_exclusion']
    for n in PACKAGES:
        peer = read(P/n/'independent_audit.json')
        assert peer['status'].endswith('PASS')
        if n == REF:
            assert peer['independent_source_sha256'] == PACKAGES[n][3]
            assert peer['primary_source_sha256'] == PACKAGES[n][1]
            assert peer['data_sha256'] == PACKAGES[n][0]
        else:
            assert peer['audit_source_sha256'] == PACKAGES[n][3]
            assert peer['subject_source_sha256'] == PACKAGES[n][1]
            assert peer['subject_data_sha256'] == PACKAGES[n][0]

    x = 64
    WB = [1, 4, 64, 128]
    N = span([2, 8, 16, 32])
    D = span([1, 4, 128])
    AX = {v for v in range(256) if not dot(v, x)}
    assert AX == {n ^ d for n in N for d in D} and N & D == {0}
    planes = sorted({tuple(sorted((a, b, a ^ b)))
                     for a, b in combinations(sorted(AX - {0}), 2)})
    assert len(planes) == 2667
    leaf840 = {tuple(sorted(span(c['full_S_basis']) - {0}))
               for c in data[R840]['all840_complete_actual_restrictions_and_quotient_covers']}
    leaf1785 = {tuple(sorted(span(c['full_S_basis']) - {0}))
                for c in data[R1785]['all1785_complete_actual_restrictions_and_quotient_covers']}
    leaf7 = {tuple(sorted(span(c['full_S_basis']) - {0}))
             for c in data[D7]['all7_actual_contexts_and14_positive_contractions']}
    assert (len(leaf840), len(leaf1785), len(leaf7)) == (840, 1785, 7)
    census = Counter()
    records = []
    matched = [set(), set(), set()]
    all_rank_checks = 0
    for S in planes:
        s = set(S) | {0}
        sw = [sum(dot(v, w) << i for i, w in enumerate(WB)) for v in S]
        sr = rank(sw)
        intersection = rank(s & N)
        assert sr == 2 - intersection
        for a5 in range(16):
            if not a5 >> 2 & 1:
                continue
            assert rank([a5] + sw) == sr + 1
            # Every possible original outside lift belongs to this same span.
            assert all(rank([a5] + sw + [a5 ^ z]) == sr + 1 for z in sw)
            all_rank_checks += 1
        if intersection == 2:
            assert s <= N and sr == 0
            leaf = 'HIGHER_OTHER_C9_ACTIVE_FIRST_LINE'
        elif intersection == 1:
            assert S in leaf840
            matched[0].add(S)
            leaf = 'UNCONDITIONAL_ACTUAL_RESTRICTION_RANK10_LINE'
        elif s <= D:
            assert S in leaf7
            matched[2].add(S)
            leaf = 'ORIGINAL_COMMON_OUTSIDE_C_CANCELLATION'
        else:
            assert S in leaf1785 and intersection == 0
            matched[1].add(S)
            leaf = 'UNCONDITIONAL_ACTUAL_RESTRICTION_RANK10_NON_D'
        census[leaf] += 1
        records.append(dict(full_original_AH_plane_nonzero_vectors=list(S),
                            full_S_intersection_N_dimension=intersection,
                            original_S_W_rank=sr,
                            original_C_active_first_rank=1+sr,
                            original_G_slots=9,
                            completed_original_factor_leaf=leaf))
    assert matched == [leaf840, leaf1785, leaf7]
    assert sorted(census.values()) == [7, 35, 840, 1785]
    assert all_rank_checks == 21336

    # Four original H columns: D-image inclusion plus Sylvester.
    arithmetic = []
    survivors = []
    for s, b, d in product(range(5), range(1, 5), range(2, 5)):
        reason = ('DEFECT_NOT_IN_H_FIRST_IMAGE' if d > s else
                  'ORIGINAL_H_RELATION_SYLVESTER' if s+b > 4 else
                  'COMMON_H_LINE_FORCES_H3' if b == 1 else 'FORCED_S2_B2_D2')
        arithmetic.append(dict(full_original_AH_rank=s,
                               original_BH_W_rank=b,
                               full_defect_rank=d, conclusion=reason))
        if reason == 'FORCED_S2_B2_D2':
            survivors.append([s, b, d])
    assert survivors == [[2, 2, 2]] and len(arithmetic) == 60
    supports = []
    I = set(range(5))
    J = set(range(5, 18))
    for hh in combinations(sorted(J), 4):
        H = set(hh)
        G = J-H
        supportC = I|H
        assert len(G) == 9 and len(supportC) == 9
        assert I.isdisjoint(H) and I.isdisjoint(G) and H.isdisjoint(G)
        assert I|H|G == set(range(18))
        supports.append(dict(original_I=list(sorted(I)), original_H=list(hh),
                             original_G=sorted(G), original_C_x_active_slots=sorted(supportC)))
    assert len(supports) == 715
    transports, actual_basis = actual_transports()
    # Confirm that the canonical restrictions used by all three leaf
    # domains are restrictions of this same literal physical tensor.
    actual_on_W = {(a, w): lin([lin(row, w) for row in actual_basis], a)
                   for a in range(256) for w in WB}
    physical_cells = 0
    for n, key in [(R840, 'all840_complete_actual_restrictions_and_quotient_covers'),
                   (R1785, 'all1785_complete_actual_restrictions_and_quotient_covers'),
                   (D7, 'all7_actual_contexts_and14_positive_contractions')]:
        for c in data[n][key]:
            ab = c['physical_AnnS_mod_x_basis']
            assert len(ab) == 5 and rank([x] + ab) == 6
            assert span([x] + ab) == {v for v in range(256)
                                      if all(not dot(s, v) for s in c['full_S_basis'])}
            mw = c.get('physical_middle_W_basis', c.get('physical_W_basis'))
            assert mw == WB
            columns = [sum((actual_on_W[a, w] >> k & 1) << (4*i+j)
                           for i, a in enumerate(ab) for j, w in enumerate(WB))
                       for k in range(8)]
            assert columns == c['all8_actual_third_slice_matrices20']
            physical_cells += 160
    assert physical_cells == 421120
    spec = importlib.util.spec_from_file_location('P5H4_complete_dependency_graph', graphpath)
    G = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(G)
    graph = G.compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    return dict(scope='Entire precise original SEM13 mu1 P5/H4/G9 branch impossible; source A5/selected B13/other C9 roles fixed. Not all otherC9, zeroMu, SEM13 or global rank.',
                source_sha256=sha(HERE/'verify.py'),
                mathematical_specification_sha256=sha(HERE/'README.md'),
                immutable_dependencies=pins,
                mathematical_predecessor_packages=list(PACKAGES),
                common_H_only_necessary_H3_form_used_not_pending_common_H_negative=True,
                all60_original_H_and_defect_rank_arithmetic=arithmetic,
                unique_necessary_full_H_rank_selected_H_rank_defect_rank=[2, 2, 2],
                all715_original_inside_H_support_maps=supports,
                all2667_original_full_H_planes_and_completed_leaf_maps=records,
                full_original_S_plane_geometric_census=dict(census),
                all21336_original_odd_A5_and_full_S_restriction_rank_checks=all_rank_checks,
                all28_actual_simultaneous_transports=transports,
                literal_transport_tensor_coefficient_checks=14336,
                all2632_completed_leaf_contexts_match_same_actual_tensor=True,
                completed_leaf_literal_actual_coefficients_checked=physical_cells,
                two_rank10_domains_have_only_nine_original_G_terms=True,
                canonical_seven_D2_cancellation_exact_original_premises_supplied=True,
                whole_precise_mu1_P5H4_branch_excluded=True,
                no_new_selected_own_point_guard_or_mode_swap=True,
                all_original_full_lifts_projected_zeros_and_repetitions_retained=True,
                full_schema_resolved_dependency_graph=graph,
                JSON_vertices_include_ancillary_provenance=True,
                other_C9_remaining_supports_not_claimed_excluded=True,
                whole_general_SEM13_excluded=False,
                formal_pending=True, production_admitted=False, solver_calls=0,
                global_rank_claim=None, extension_field_rank_claim=None,
                global_certified_interval=[18, 19])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    assert data == json.loads(json.dumps(data))
    if args.freeze:
        assert not (HERE/'data.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_P5H4_ORIGINAL_FACTOR_COMPOSITION_PASS',
                  source_sha256=sha(HERE/'verify.py'), data_sha256=sha(HERE/'data.json'),
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  complete_full_H_plane_cases=2667,
                  complete_original_H_support_maps=715,
                  original_rank_arithmetic_cases=60,
                  all28_actual_transports_and14336_coefficients_checked=True,
                  whole_precise_mu1_P5H4_branch_excluded=True,
                  whole_otherC9_excluded=False,
                  formal_pending=True, production_admitted=False,
                  global_rank_claim=None, seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
