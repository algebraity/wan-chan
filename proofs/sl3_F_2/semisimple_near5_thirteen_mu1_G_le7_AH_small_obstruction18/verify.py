"""Count-independent small-full-AH obstruction for at most seven original G."""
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
ROOT = HERE.parents[2]
REF = 'semisimple_near5_thirteen_nonzero_relation_refinements18'
FIRST = 'semisimple_near5_thirteen_mu1_active_first_rank2_18'
R840 = 'semisimple_AnnS2_radical_restriction_rank10_F2'
R1785 = 'semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2'
D7 = 'semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18'
LOWER6 = 'semisimple_near5_common_C_quotient_defect_cancellation18'
LOWER5 = 'semisimple_AnnS3_radical_J5_rank8_common_kernel_middle_obstruction18'
PACKAGES = {
    REF: ('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
          '6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
          '77e43271ab63593020d1f232bcf47bda941b7305f3b1280b215067cf78aa89b2',
          'fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d',
          '5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),
    FIRST: ('115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963',
            '1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42',
            'c3010cc37d97253681998f3d40d0c134c8f9c0a8ed8959d7ae5279405fa4c41a',
            '481f33cfda7d8ae3a4573f915bf05a35227bcc940e9060fc51a0b50b18040ab7',
            '945b9269cba30dfacd8915acc2bf16ac78e13a543d26cf06206344be6e760875'),
    R840: ('077b1b10d5800beaec75b7112747abb719945e35325ca1dcaf6003d89f8be401',
           '954a8686da88793148c715b7fd0464c5059e0f0554ff9db02ad52bc0ccde257c',
           '56510e2672a10db6e3d7008a1b30be9dad8fabcd340a6f980a1461816b856f5e',
           '09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b',
           '720973c55d238c80126cea25015dfc68553437472eea053a4e8122bd79a00b1f'),
    R1785: ('4465067a68110632ef7a1665a9e9d91576b0ed45fc66a9ab7ef064ba9e807e87',
            'b86701638373939efc7cc0f21705f7fd781b6330f0cdc009566786f40b18f54c',
            '69f4c024b75ebf735b85571994eb7a099442e3fb9d13ae37eca852a42ab6186b',
            '4f22e575a3650491399f7f1afdace2788b0b28469c90c5e32ec26d2aa3b7ee45',
            'eb6e39afc4ba1ae077786f3a37611a9654c8b1d610db2055b7aa3fd40d05bc45'),
    D7: ('66a99ea5d2023acf5a36c97484c2cd6a4d54eb40741a4514bbb2ff04c2794e8b',
         '77ef58a5ed430bf8d8128944540939ad18534dd7d241e433db54e58e5a51f123',
         '56973f362646a9d3751e79b445395c2b31fd134bb0f099be303488ac6c25621f',
         'a28482d3c11af038a83d7bbbbeafab537c19dc117a680359739b46de7975d6a9',
         'fa8f066ef5a4218636a3b8fc3bd4c27d68c7845db811e6f77e0865a761e55398'),
    LOWER6: ('70419de8959917c3e944f7caa64df7048ca14579fc55a2896c21c5149b0969b6',
             'd5082b9dde9e7178f2ac5c97a85ef3f91e1bad56c05a8ebd410aa853f1c1c110',
             '39512a984a8ff43cbee0bb356c59deb5e7a8e556b28408e5000dc3eab77c9cfc',
             'd2f819f06e29dc40c37d4601f2f712b226c059539bc1c62ca943af0175bedd3e',
             'bcc6697a8be72b4ae3d5dae709c1460977eef17d166b68d95c180722cdf2df1b'),
    LOWER5: ('3335ba5d82768027baf20288b928587a0e4d4ba48b5aa5e67c2833cd21c8ba73',
             'f7b0cce82e973b9ae4ca0a3058ade0e827fa63c71b8bddd5aed0ba4b0e773dc5',
             '75c50ad5257bcd021a4de99d494ca907cd2fbf0b2bacfd50a70b0f773bde656b',
             'f35848876eb6e41d7a48cfc061b1270092b68387709664ee95781d3747b5d1ed',
             '0e68da18787258a0257f5b905fd00cdbd73c81a5819ae8884b94d978db112380'),
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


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


def pivots(vs):
    out = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in out:
                v ^= out[k]
            else:
                out[k] = v
                break
    return out


def rank(vs):
    return len(pivots(vs))


def rem(p, v):
    for k in sorted(p, reverse=True):
        if v >> k & 1:
            v ^= p[k]
    return v


def basis(space, initial=()):
    out = list(initial)
    seen = span(out)
    for v in sorted(space):
        if v not in seen:
            out.append(v)
            seen = span(out)
    return out


def positive(points, candidate):
    p = pivots(points)
    v = next(v for v in candidate if rem(p, v))
    m = rem(p, v)
    f = 1 << (m.bit_length()-1)
    for k in sorted(p):
        if dot(f, p[k]):
            f ^= 1 << k
    assert dot(f, v) == 1 and all(not dot(f, q) for q in points)
    return dict(full_positive_functional16=f, positive_actual_J_vector16=v,
                all_rankone_point_pairings_zero=True, actual_J_pairing_one=True)


def all_S3():
    axes = [1, 2, 4, 8, 16, 32, 128]
    seen = {}
    for ps in combinations(range(7), 3):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, 7) if j not in ps]
        for word in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if word >> k & 1:
                    rows[i] |= 1 << j
            S = [lin(axes, v) for v in rows]
            key = tuple(sorted(span(S)))
            assert key not in seen
            seen[key] = S
    assert len(seen) == 11811
    return [(key, seen[key]) for key in sorted(seen)]


def compute():
    pins = {str((P/n/f).relative_to(ROOT)): h for n, hs in PACKAGES.items()
            for f, h in zip(('data.json', 'verify.py', 'README.md',
                             'independent_audit.py', 'independent_audit.json'), hs)}
    pins[ACTUAL] = ACTUAL_SHA
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    ds = {n: json.loads((P/n/'data.json').read_text()) for n in PACKAGES}
    for n in PACKAGES:
        r = json.loads((P/n/'independent_audit.json').read_text())
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == PACKAGES[n][1]
        assert r.get('subject_data_sha256', r.get('data_sha256')) == PACKAGES[n][0]
        assert r.get('audit_source_sha256', r.get('independent_source_sha256')) == PACKAGES[n][3]
    assert ds[REF]['full_defect_rank_interval'] == [2, 4]
    assert ds[FIRST]['entire_precise_mu1_active_first_line_excluded']
    assert ds[R840]['all840_restricted_tensor_ranks_at_least10']
    assert ds[R1785]['all1785_restricted_tensor_ranks_at_least10']
    A = load('small_AH_Gle7_full_matrix_trace', ROOT/ACTUAL)
    x = 64
    WB = [1, 4, 64, 128]
    W = span(WB)
    N = span([2, 8, 16, 32])
    D = span([1, 4, 128])
    AX = {v for v in range(256) if not dot(v, x)}
    assert A.radical(x) == W
    table = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
              for j in range(8)] for i in range(8)]
    TW = {(a, w): lin([lin(row, w) for row in table], a)
          for a in range(256) for w in WB}
    s2leaves = {}
    coefficient_checks = 0
    for n, field, rho in [(R840, 'all840_complete_actual_restrictions_and_quotient_covers', 10),
                          (R1785, 'all1785_complete_actual_restrictions_and_quotient_covers', 10),
                          (D7, 'all7_actual_contexts_and_complete_pair_space_covers', 9)]:
        for r in ds[n][field]:
            key = tuple(sorted(span(r['full_S_basis'])))
            assert key not in s2leaves
            ab = r['physical_AnnS_mod_x_basis']
            assert rank([x]+ab) == 6
            assert all(not dot(s, a) for s in key for a in [x]+ab)
            cols = [sum(dot(TW[a, w], 1 << k) << (4*i+j)
                        for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
            assert cols == r['all8_actual_third_slice_matrices20']
            coefficient_checks += 160
            if n == D7:
                assert rank(cols) == 6
                for dim in (6, 7, 8):
                    cc = r['complete_containing_space_catalogue'][f'dimension{dim}']
                    assert cc['generated_spaces'] == 0
                    assert cc['candidates'] == cc['cardinality_failures']+cc['positive_proper_span_failures']
            else:
                assert rank(cols) == 7
            s2leaves[key] = dict(actual_ordinary_rank_lower=rho,
                                 exact_unconditional_rank_component=n)
    assert len(s2leaves) == 2632 and coefficient_checks == 421120
    s2cases = []
    s2census = Counter()
    for ps in sorted({tuple(sorted((a, b, a ^ b)))
                      for a, b in combinations(sorted(AX-{0}), 2)}):
        key = (0,)+ps
        ni = rank(set(key) & N)
        if ni == 2:
            assert key not in s2leaves
            leaf = 'ORIGINAL_FIRST_LINE'
            details = dict(exact_original_factor_input=FIRST)
        else:
            assert key in s2leaves and s2leaves[key]['actual_ordinary_rank_lower'] > 7
            leaf = 'UNCONDITIONAL_ACTUAL_RANK_GREATER_THAN_SEVEN'
            details = s2leaves[key]
        s2census[leaf] += 1
        s2cases.append(dict(full_original_S_points=list(key), S_N_intersection_dimension=ni,
                            exact_original_factor_leaf=leaf, details=details))
    assert len(s2cases) == 2667 and s2census == {'ORIGINAL_FIRST_LINE': 35, 'UNCONDITIONAL_ACTUAL_RANK_GREATER_THAN_SEVEN': 2632}
    lower6 = {tuple(sorted(span(r['full_original_S_basis']))): r
              for r in ds[LOWER6]['all309_actual_lower_J_contexts']}
    lower5 = {tuple(sorted(span(r['full_original_S_basis']))): r
              for r in ds[LOWER5]['all56_actual_rank8_and_common_kernel_obstructions']}
    control5 = {tuple(sorted(span(r['full_original_S_basis']))): r
                for r in ds[LOWER5]['all6_actual_rank7_positive_controls']}
    R1 = [sum(b << (4*i) for i in range(4) if a >> i & 1)
          for a in range(1, 16) for b in range(1, 16)]
    assert len(set(R1)) == 225
    s3cases = []
    spectrum = Counter()
    s3census = Counter()
    positives = 0
    positive_pairings = 0
    all_J7_R1_membership_checks = 0
    for key, S in all_S3():
        ni = rank(set(key) & N)
        annS = {v for v in range(256) if all(not dot(s, v) for s in S)}
        ab = basis(annS, [x])[1:]
        assert len(ab) == 4
        cols = [sum(dot(TW[a, w], 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        coefficient_checks += 128
        jr = rank(cols)
        spectrum[f'J{jr}'] += 1
        row = dict(full_original_S_basis=S, full_original_S_points=list(key),
                   S_N_intersection_dimension=ni, physical_AnnS_mod_x_basis=ab,
                   all8_actual_full_third_slice_matrices=cols, actual_third_image_rank=jr)
        if jr == 7:
            J = span(cols)
            inside = [p for p in R1 if p in J]
            assert rank(inside) < 7
            f = positive(inside, cols)
            row.update(all_rankone_points_inside_actual_J=inside,
                       new_positive_no_rankone_generation_certificate=f,
                       actual_ordinary_rank_lower=8,
                       exact_actual_rank_input='DIRECT_LITERAL_J7_R1_GENERATION_OBSTRUCTION')
            positives += 1
            positive_pairings += len(inside)+1
            all_J7_R1_membership_checks += len(R1)
        elif jr == 6:
            r = lower6[key]
            assert r['all8_actual_third_slice_matrices16'] == cols
            assert r['rho_actual_ordinary_rank_lower'] == 8
            assert r['complete_unconditional_rank_lower_cover']['actual_ordinary_restriction_rank_lower'] == 8
            row.update(actual_ordinary_rank_lower=8,
                       exact_actual_rank_input='UNCONDITIONAL_J6_COMPONENT_OF_'+LOWER6)
        elif jr == 5:
            r = lower5[key] if ni == 2 else control5[key]
            assert r['all8_actual_full_third_slice_matrices'] == cols
            if ni == 2:
                assert r['actual_ordinary_restriction_rank_lower'] == 8
                row.update(actual_ordinary_rank_lower=8,
                           exact_actual_rank_input='UNCONDITIONAL_J5_COMPONENT_OF_'+LOWER5)
            else:
                assert ni == 3 and r['actual_rank8_claim'] is False
                row.update(no_actual_rank8_claim=True, exact_actual_rank_input='POSITIVE_J5_N_CONTROL')
        else:
            assert jr == 4 and set(key) == D
            r = lower6[key]
            assert r['all8_actual_third_slice_matrices16'] == cols
            assert r['rho_actual_ordinary_rank_lower'] == 6 and r['k_dimension'] == 4
            all_counts = []
            for g in range(8):
                conclusion = 'ACTUAL_RHO6_EXCEEDS_G' if g < 6 else 'GENERIC_COMMON_C_QUOTIENT_DEFECT'
                if g >= 6:
                    assert 6+4 >= g+2
                all_counts.append(dict(original_G_slots=g, actual_rho=6, actual_k=4,
                                       exact_original_factor_conclusion=conclusion))
            row.update(all_original_G_counts_0_through7=all_counts,
                       exact_actual_rank_input='UNCONDITIONAL_J4_COMPONENT_OF_'+LOWER6)
        if ni == 3:
            assert jr in (5, 6) and set(key) <= N
            leaf = 'ORIGINAL_FIRST_LINE'
        elif jr == 4:
            leaf = 'COMMON_C_RHO6_K4_ALL_G_LE7'
        else:
            assert row['actual_ordinary_rank_lower'] == 8
            leaf = 'UNCONDITIONAL_ACTUAL_RANK8_EXCEEDS_G_LE7'
        row['exact_original_factor_leaf'] = leaf
        s3census[leaf] += 1
        s3cases.append(row)
    assert spectrum == {'J7': 11502, 'J6': 246, 'J5': 62, 'J4': 1}
    assert s3census == {'UNCONDITIONAL_ACTUAL_RANK8_EXCEEDS_G_LE7': 11795,
                        'ORIGINAL_FIRST_LINE': 15, 'COMMON_C_RHO6_K4_ALL_G_LE7': 1}
    assert positives == 11502 and all_J7_R1_membership_checks == 2587950
    assert coefficient_checks == 1932928
    # Every possible original outside P circuit, independently of H count.
    circuits = []
    for w in range(1, 32):
        slots = [i for i in range(5) if w >> i & 1]
        p = len(slots)
        bp = [1 << i for i in range(p-1)]+[(1 << (p-1))-1]
        allowed = [v for v in range(1 << p) if lin(bp, v) == 0]
        assert rank(bp) == p-1 and allowed == [0, (1 << p)-1]
        circuits.append(dict(original_P_slots=slots, original_B_P_rank=p-1,
                             all_allowed_original_P_coefficient_words=allowed,
                             original_A_P_W_forced_one_odd_line_if_AH_W_zero=True))
    supports = []
    count_census = Counter()
    for g in range(8):
        h = 13-g
        for gg in combinations(range(5, 18), g):
            hh = [i for i in range(5, 18) if i not in gg]
            perm = list(range(5))+hh+list(gg)
            assert len(hh) == h and sorted(perm) == list(range(18))
            supports.append(dict(original_H_slots=hh, original_G_slots=list(gg),
                                 original_H_count=h, original_G_count=g,
                                 canonical_to_original_simultaneous_slot_map=perm))
            count_census[str(g)] += 1
    assert len(supports) == 5812 and sum(count_census.values()) == 5812
    assert 5812*31 == 180172
    # Complete actual transports are already literal in the unconditional
    # lower6 input; recheck them with the changed full-matrix primitive.
    maps = ds[LOWER6]['all28_actual_simultaneous_transports']
    assert len(maps) == 28
    trace_cells = 0
    dual_cells = 0
    for r in maps:
        imgs = r['physical_input_images']
        back = r['inverse_input_images']
        dual = r['full_covector_images']
        xx = r['original_actual_SEM_center']
        assert lin(imgs, xx) == x and rank(imgs) == rank(back) == 8
        assert all(lin(back, lin(imgs, v)) == v for v in range(256))
        assert {lin(imgs, v) for v in A.radical(xx)} == W
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(imgs[i], imgs[j], imgs[k]) == A.tr(1 << i, 1 << j, 1 << k)
            trace_cells += 1
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), imgs[i]) == dot(c, 1 << i)
                dual_cells += 1
    assert trace_cells == 14336 and dual_cells == 57344
    graph = load('small_AH_Gle7_complete_ancestry', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Precise ordinary binary mu1 G<=7, equivalently H>=6, forces full original AH rank>=4. Unconditional actual rank8 on11795 non-N/non-D S3 is included. No H5 negative used.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins,
               mathematical_predecessor_packages=list(PACKAGES),
               all2667_count_independent_original_S2_cases=s2cases,
               complete_original_S2_leaf_census=dict(s2census),
               all11811_actual_S3_and_count_independent_original_cases=s3cases,
               complete_actual_S3_J_census=dict(spectrum),
               complete_original_S3_leaf_census=dict(s3census),
               all225_actual_first_middle_rankone_matrices=R1,
               new_direct_J7_positive_functionals=positives,
               all_J7_actual_rankone_membership_checks=all_J7_R1_membership_checks,
               all_positive_J7_generator_target_pairings=positive_pairings,
               unconditional_actual_rank8_non_N_non_D_S3_contexts=11795,
               directly_matched_actual_tensor_coefficients=coefficient_checks,
               all31_original_P_circuit_cases=circuits,
               all5812_original_H6_through13_G0_through7_support_maps=supports,
               exact_original_G_count_census=dict(count_census),
               original_P_H_support_combinations_covered=180172,
               precise_mu1_G_at_most7_full_AH_rank_lower=4,
               equivalent_precise_mu1_H_at_least6_full_AH_rank_lower=4,
               no_H3_H4_H5_original_count_negative_applied=True,
               unconditional_components_only_from_S2_J6_J5_inputs=True,
               all_original_factors_lifts_zero_products_and_repetitions_retained=True,
               no_selected_own_point_or_new_other_point_bound=True,
               all28_actual_input_and_full_covector_transports=maps,
               full_trace_transport_cells=trace_cells, full_covector_dual_pairings=dual_cells,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               whole_H6_higher_H_or_mu1_excluded=False,
               extension_field_rank_claim=None, global_rank_claim=None,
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
    r = dict(status='COUNT_INDEPENDENT_PRECISE_MU1_G_LE7_SMALL_FULL_AH_OBSTRUCTION_PASS',
             source_sha256=sha(HERE/'verify.py'),
             mathematical_specification_sha256=sha(HERE/'README.md'),
             original_S2_contexts=2667, original_S3_contexts=11811,
             unconditional_actual_rank8_S3_contexts=11795,
             new_positive_J7_functionals=11502, all_J7_R1_membership_checks=2587950,
             original_H_G_support_maps=5812,
             full_AH_rank_lower_for_precise_mu1_H_at_least6=4,
             no_H3_H4_H5_count_specific_negative_used=True,
             formal_pending=True, production_admitted=False, global_rank_claim=None,
             seconds=time.monotonic()-start)
    if args.preflight:
        assert not args.freeze
        print(json.dumps(dict(r, preflight_only=True), indent=2))
        return
    if args.freeze:
        assert not (HERE/'data.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == json.loads((HERE/'data.json').read_text())
    r['data_sha256'] = sha(HERE/'data.json')
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(r, indent=2)+'\n')
    print(json.dumps(r, indent=2))


if __name__ == '__main__':
    main()
