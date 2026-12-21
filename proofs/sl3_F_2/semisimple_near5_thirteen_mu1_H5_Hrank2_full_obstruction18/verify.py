"""Complete original H5/G8 full-AH rank-two application over F2."""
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
FIRST = 'semisimple_near5_thirteen_mu1_active_first_rank2_18'
R840 = 'semisimple_AnnS2_radical_restriction_rank10_F2'
R1785 = 'semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2'
D7 = 'semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18'
PACKAGES = {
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
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name, p):
    spec = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    v = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            v ^= b
    return v


def span(bs):
    s = {0}
    for b in bs:
        s |= {v ^ b for v in tuple(s)}
    return s


def rank(vs):
    piv = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in piv:
                v ^= piv[k]
            else:
                piv[k] = v
                break
    return len(piv)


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
    assert ds[FIRST]['entire_precise_mu1_active_first_line_excluded']
    assert ds[R840]['all840_restricted_tensor_ranks_at_least10']
    assert ds[R1785]['all1785_restricted_tensor_ranks_at_least10']
    A = load('H5_rank2_actual_literal_matrix', ROOT/ACTUAL)
    x = 64
    WB = [1, 4, 64, 128]
    N = span([2, 8, 16, 32])
    D = span([1, 4, 128])
    W = span(WB)
    AX = {a for a in range(256) if not dot(a, x)}
    assert AX == {n ^ d for n in N for d in D} and N & D == {0}
    assert A.radical(x) == W
    tensor = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
               for j in range(8)] for i in range(8)]
    TW = {(a, w): lin([lin(row, w) for row in tensor], a)
          for a in range(256) for w in WB}
    leafrows = [(R840, ds[R840]['all840_complete_actual_restrictions_and_quotient_covers'], 10),
                (R1785, ds[R1785]['all1785_complete_actual_restrictions_and_quotient_covers'], 10),
                (D7, ds[D7]['all7_actual_contexts_and_complete_pair_space_covers'], 9)]
    leaves = {}
    physical_cells = 0
    for n, rows, lower in leafrows:
        seen = set()
        for r in rows:
            S = r['full_S_basis']
            key = tuple(sorted(span(S)))
            assert key not in leaves and key not in seen and len(key) == 4
            seen.add(key)
            ab = r['physical_AnnS_mod_x_basis']
            assert len(ab) == rank(ab) == 5 and rank([x]+ab) == 6
            assert span([x]+ab) == {v for v in range(256) if all(not dot(s, v) for s in S)}
            assert r['physical_middle_W_basis'] == WB
            columns = [sum(dot(TW[a, w], 1 << k) << (4*i+j)
                           for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
            assert columns == r['all8_actual_third_slice_matrices20']
            physical_cells += 160
            if n == D7:
                assert rank(columns) == 6
                cat = r['complete_containing_space_catalogue']
                for dim in range(6, 9):
                    c = cat[f'dimension{dim}']
                    assert c['generated_spaces'] == 0
                    assert c['candidates'] == c['cardinality_failures']+c['positive_proper_span_failures']
                assert cat['dimension9']['generated_spaces'] > 0
                assert span(S) <= D
                reason = 'UNCONDITIONAL_SEVEN_D2_RESTRICTION_RANK9'
            else:
                assert rank(columns) == 7
                reason = 'UNCONDITIONAL_LINE_RESTRICTION_RANK10' if n == R840 else 'UNCONDITIONAL_NON_D_RESTRICTION_RANK10'
            leaves[key] = dict(full_original_S_basis=S, same_full_original_S_points=list(key),
                               physical_AnnS_mod_x_basis=ab,
                               all8_same_actual_third_slice_matrices20=columns,
                               unconditional_actual_ordinary_rank_lower=lower,
                               same_original_G_slots=8, strict_rank_contradiction=lower > 8,
                               exact_completed_rank_lower_package=n,
                               exact_original_factor_leaf=reason)
        assert len(seen) == len(rows)
    assert len(leaves) == 2632 and physical_cells == 421120
    planes = sorted({tuple(sorted((a, b, a ^ b)))
                     for a, b in combinations(sorted(AX-{0}), 2)})
    assert len(planes) == 2667
    census = Counter()
    cover = []
    for ps in planes:
        key = (0,)+ps
        ni = rank(set(key) & N)
        sw = [sum(dot(s, w) << j for j, w in enumerate(WB)) for s in ps]
        assert rank(sw) == 2-ni
        if ni == 2:
            assert set(key) <= N and key not in leaves
            row = dict(full_original_S_basis=list(ps[:2]), same_full_original_S_points=list(key),
                       S_intersection_N_dimension=2, full_original_AH_W_rank=0,
                       same_original_A_P_W_common_odd_line=True,
                       original_C_active_first_rank=1,
                       exact_original_factor_leaf='ALL_PRECISE_MU1_FIRST_LINE',
                       exact_completed_first_line_package=FIRST)
        else:
            assert key in leaves
            row = dict(leaves[key], S_intersection_N_dimension=ni,
                       full_original_AH_W_rank=2-ni)
        census[row['exact_original_factor_leaf']] += 1
        cover.append(row)
    assert census == {'ALL_PRECISE_MU1_FIRST_LINE': 35,
                       'UNCONDITIONAL_LINE_RESTRICTION_RANK10': 840,
                       'UNCONDITIONAL_NON_D_RESTRICTION_RANK10': 1785,
                       'UNCONDITIONAL_SEVEN_D2_RESTRICTION_RANK9': 7}
    # The original P circuit has no additional relation. Include unit P
    # as a safe relaxed control instead of invoking full-column minimality.
    circuits = []
    odd = [v for v in range(16) if v >> 2 & 1]
    tuples_checked = 0
    for pword in range(1, 32):
        slots = [i for i in range(5) if pword >> i & 1]
        p = len(slots)
        bp = [1 << i for i in range(p-1)]+[(1 << (p-1))-1]
        assert rank(bp) == p-1
        coefficients = [v for v in range(1 << p) if lin(bp, v) == 0]
        assert coefficients == [0, (1 << p)-1]
        common = []
        for aa in product(odd, repeat=p):
            z = 0
            for a, b in zip(aa, bp):
                z ^= sum(b << ((p-1)*j) for j in range(4) if a >> j & 1)
            if z == 0:
                assert len(set(aa)) == 1
                common.append(list(aa))
            tuples_checked += 1
        assert common == [[a]*p for a in odd]
        circuits.append(dict(original_P_word_on_I5=pword, original_P_slots=slots,
                             original_B_P_rank=p-1,
                             complete_original_P_kernel_coefficient_words=coefficients,
                             all8_original_common_odd_A_P_restrictions=common))
    assert tuples_checked == 59048 and len(circuits) == 31
    supports = []
    support_combinations = 0
    for hh in combinations(range(5, 18), 5):
        gg = [i for i in range(5, 18) if i not in hh]
        assert len(gg) == 8 and sorted(list(range(5))+list(hh)+gg) == list(range(18))
        for r in circuits:
            active = r['original_P_slots']+list(hh)
            assert len(active) == len(r['original_P_slots'])+5
            assert not(set(gg) & set(active))
            support_combinations += 1
        supports.append(dict(original_I5=list(range(5)), original_H5=list(hh),
                             exact_original_G8=gg,
                             all31_original_P_words_covered=True))
    assert len(supports) == 1287 and support_combinations == 39897
    # Construct the actual normalizations with the same literal matrix
    # primitive; transport full covectors contragrediently, not just W bits.
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        a = [cols[j] >> i & 1 for i, j in product(range(3), repeat=2)]
        back = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        ai = [back[j] >> i & 1 for i, j in product(range(3), repeat=2)]
        gl.append((a, ai))
    assert len(gl) == 168
    centers = [v for v in range(1, 256)
               if A.mul(A.mat(v), A.mat(v)) == A.mat(v) and rank(A.rows(v)) == 4]
    assert len(centers) == 28
    transports = []
    dual_checks = 0
    transport_cells = 0
    for xx in centers:
        a, ai = next((a, ai) for a, ai in gl if A.mul(A.mul(a, A.mat(xx)), ai) == A.mat(x))
        imgs = [A.coord(A.mul(A.mul(a, A.mat(1 << i)), ai)) for i in range(8)]
        back = [A.coord(A.mul(A.mul(ai, A.mat(1 << i)), a)) for i in range(8)]
        dual = [sum((back[j] >> i & 1) << j for j in range(8)) for i in range(8)]
        assert lin(imgs, xx) == x and rank(imgs) == rank(back) == 8
        assert all(lin(back, lin(imgs, v)) == v for v in range(256))
        assert {lin(imgs, v) for v in A.radical(xx)} == W
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), imgs[i]) == dot(c, 1 << i)
                dual_checks += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(imgs[i], imgs[j], imgs[k]) == A.tr(1 << i, 1 << j, 1 << k)
            transport_cells += 1
        transports.append(dict(actual_SEM_center=xx, full_input_images=imgs,
                               inverse_input_images=back, full_covector_images=dual))
    assert dual_checks == 57344 and transport_cells == 14336
    graph = load('H5_full_rank2_complete_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Complete precise mu1 H5/G8 with full original AH-rank2 exclusion, every P support; 35 firstline plus 840/1785 actual rank10 plus7 unconditional actual rank9 contexts.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins,
               mathematical_negative_predecessor_packages=list(PACKAGES),
               all2667_full_original_AH_planes_and_exact_leaves=cover,
               complete_original_S2_geometric_census=dict(census),
               all2632_actual_rank_lower_domains_matched=True,
               literal_same_actual_tensor_coefficients_matched=physical_cells,
               all31_original_P_circuit_coefficient_cases=circuits,
               complete_odd_original_P_tuple_count=tuples_checked,
               all1287_original_H5_and_exact_G8_supports=supports,
               all31_by1287_same_original_P_H_support_cases_checked=support_combinations,
               all28_actual_simultaneous_full_input_and_covector_transports=transports,
               full_trace_transport_coefficients=transport_cells,
               full_dual_covector_pairings=dual_checks,
               seven_D2_input_used_only_for_unconditional_rank9_catalogue=True,
               no_H4_or_H3_term_count_negative_applied=True,
               no_selected_own_point_bound_full_CG_rank_or_transfer_premise=True,
               proper_P_zero_products_repeated_restrictions_and_all_full_lifts_retained=True,
               all_precise_mu1_H5_full_AH_rank2_excluded=True,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               solver_calls=0, formal_pending=True, production_admitted=False,
               whole_H5_or_general_SEM13_excluded=False,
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
    r = dict(status='COMPLETE_PRECISE_MU1_H5_FULL_AH_RANK2_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
             source_sha256=sha(HERE/'verify.py'),
             mathematical_specification_sha256=sha(HERE/'README.md'),
             actual_S2_planes=2667, original_P_circuits=31,
             original_P_odd_tuples_checked=59048, original_H5_G8_supports=1287,
             original_P_H_support_cases=39897, literal_actual_coefficients_matched=421120,
             actual_SEM_centers=28, full_trace_transport_cells=14336,
             full_covector_dual_pairings=57344,
             all_precise_mu1_H5_full_AH_rank2_excluded=True,
             H4_or_H3_count_negative_used=False,
             whole_H5_or_global_rank_claim=False,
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
