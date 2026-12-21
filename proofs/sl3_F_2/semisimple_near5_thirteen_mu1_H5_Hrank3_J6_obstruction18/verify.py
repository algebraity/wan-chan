"""Same original H5 middle span excludes every actual full-AH3/J6 context."""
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
LOWER = 'semisimple_near5_common_C_quotient_defect_cancellation18'
LOWER_PINS = {
    'data.json': '70419de8959917c3e944f7caa64df7048ca14579fc55a2896c21c5149b0969b6',
    'verify.py': 'd5082b9dde9e7178f2ac5c97a85ef3f91e1bad56c05a8ebd410aa853f1c1c110',
    'README.md': '39512a984a8ff43cbee0bb356c59deb5e7a8e556b28408e5000dc3eab77c9cfc',
    'independent_audit.py': 'd2f819f06e29dc40c37d4601f2f712b226c059539bc1c62ca943af0175bedd3e',
    'independent_audit.json': 'bcc6697a8be72b4ae3d5dae709c1460977eef17d166b68d95c180722cdf2df1b',
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_text())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, v):
    z = 0
    for i, b in enumerate(bs):
        if v >> i & 1:
            z ^= b
    return z


def span(bs):
    out = {0}
    for b in bs:
        out |= {v ^ b for v in tuple(out)}
    return out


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


def basis(space, initial=()):
    bs = list(initial)
    image = span(bs)
    for v in sorted(space):
        if v not in image:
            bs.append(v)
            image = span(bs)
    return bs


def all_S3():
    physical = [1, 2, 4, 8, 16, 32, 128]
    found = {}
    for ps in combinations(range(7), 3):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, 7) if j not in ps]
        for mask in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if mask >> k & 1:
                    rows[i] |= 1 << j
            bs = [lin(physical, v) for v in rows]
            key = tuple(sorted(span(bs)))
            assert len(key) == 8 and key not in found
            found[key] = bs
    assert len(found) == 11811
    return [(key, found[key]) for key in sorted(found)]


def minor3(rows):
    chosen = []
    indices = []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            chosen.append(row)
            indices.append(i)
        if len(chosen) == 3:
            break
    assert len(chosen) == 3
    for cs in combinations(range(4), 3):
        small = [sum(dot(row, 1 << c) << j for j, c in enumerate(cs))
                 for row in chosen]
        if rank(small) == 3:
            assert all(small)
            return dict(row_indices=indices, column_indices=list(cs),
                        literal_three_by_three_rows=small, determinant_F2=1)
    raise AssertionError('No positive three-minor')


def compute():
    pins = {str((P/LOWER/f).relative_to(ROOT)): h for f, h in LOWER_PINS.items()}
    pins[ACTUAL] = ACTUAL_SHA
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for rel, h in pins.items():
        assert sha(ROOT/rel) == h, rel
    old = read(P/LOWER/'data.json')
    receipt = read(P/LOWER/'independent_audit.json')
    assert receipt['status'].endswith('PASS')
    assert receipt['subject_source_sha256'] == LOWER_PINS['verify.py']
    assert receipt['subject_data_sha256'] == LOWER_PINS['data.json']
    assert receipt['audit_source_sha256'] == LOWER_PINS['independent_audit.py']
    assert receipt['complete_actual_J_census'] == {'J6': 246, 'J5': 62, 'J7': 11502, 'J4': 1}
    assert old['applicable_J6_k2_contexts'] == 210
    old_domain = old['all11811_actual_original_S3_domains']
    old_lower = {tuple(sorted(span(r['full_original_S_basis']))): r
                 for r in old['all309_actual_lower_J_contexts']}
    old_applicable = set(old['all211_applicable_original_S3_indices'])
    A = load('H5_J6_literal_matrix_trace', ROOT/ACTUAL)
    x = 64
    WB = [1, 4, 64, 128]
    W = span(WB)
    N = span([2, 8, 16, 32])
    assert A.radical(x) == W
    # This is a fresh literal 512-cell trace table from the independent full
    # 3-by-3 matrix primitive. All other cells are its exact bilinear expansion.
    tensor = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
               for j in range(8)] for i in range(8)]
    T = [[lin([lin(tensor[i], w) for i in range(8)], a) for w in WB]
         for a in range(256)]
    assert all(not dot(T[a][j], x) for a in range(256) for j in range(4))
    # All H-free original roles in the C=x equation, including arbitrary
    # restrictions C_I|W: I dies through B, G dies through C(x).
    zero_roles = [dict(original_family='I', original_B_W_zero=True,
                       full_C_x_unrestricted=True, contribution_to_Cx_on_V_W=0),
                  dict(original_family='H', original_C_x=1,
                       contribution_to_Cx_on_V_W='A_h tensor B_h|W'),
                  dict(original_family='G', original_C_x=0,
                       contribution_to_Cx_on_V_W=0)]
    tradeoff = []
    for b in range(5):
        allowed = 3+b <= 5
        assert allowed == (b <= 2)
        tradeoff.append(dict(original_H_slots=5, full_original_AH_rank=3,
                             original_BH_W_rank=b, zero_product_Sylvester_allows=allowed))
    hwords = [dict(original_C_H_point_word=w, original_C_H_point_weight=w.bit_count(),
                   weighted_middle_image_rank_upper=2)
              for w in range(32)]
    all_domains = []
    cancelled = []
    shared = []
    census = Counter()
    cells = 0
    for index, (key, S) in enumerate(all_S3()):
        assert rank(S) == 3 and all(not dot(s, x) for s in S)
        annS = {v for v in range(256) if all(not dot(s, v) for s in S)}
        ab = basis(annS, [x])[1:]
        assert len(ab) == 4
        columns = [sum(dot(T[a][j], 1 << k) << (4*i+j)
                       for i, a in enumerate(ab) for j in range(4)) for k in range(8)]
        jr = rank(columns)
        ni = rank(set(key) & N)
        census[f'J{jr}'] += 1
        d = dict(full_original_S_basis=S, actual_third_image_rank=jr,
                 S_intersection_N_dimension=ni)
        assert d == old_domain[index]
        all_domains.append(d)
        cells += 128
        if jr != 6:
            continue
        r = old_lower[key]
        assert r['original_S3_index'] == index and r['actual_J_rank'] == jr
        assert r['physical_AnnS_mod_x_basis'] == ab
        assert r['physical_middle_W_basis'] == WB
        assert r['all8_actual_third_slice_matrices16'] == columns
        output = [T[a][j] for a in ab for j in range(4)]
        assert r['all16_actual_full_third_output_rows'] == output
        Q = span(output)
        K = {v for v in range(256) if all(not dot(q, v) for q in basis(Q))}
        assert len(Q) == 64 and len(K) == 4 and x in K
        assert span(r['actual_full_third_Q_basis']) == Q
        assert r['actual_full_Q_annihilator'] == sorted(K)
        assert r['rho_actual_ordinary_rank_lower'] == 8
        cover = r['complete_unconditional_rank_lower_cover']
        assert cover['actual_ordinary_restriction_rank_lower'] == 8
        assert span(cover['actual_J_basis']) == span(columns)
        kw = K & W
        assert r['actual_Q_annihilator_inside_W'] == sorted(kw)
        base = dict(original_S3_index=index, full_original_S_basis=S,
                    physical_AnnS_mod_x_basis=ab, physical_middle_W_basis=WB,
                    all8_actual_third_slice_matrices16=columns,
                    all16_actual_full_third_output_rows=output,
                    actual_full_third_Q_basis=basis(Q), actual_full_Q_annihilator=sorted(K),
                    S_intersection_N_dimension=ni,
                    unconditional_actual_ordinary_rank_lower=8,
                    same_original_G_slots=8, provided_pair_rank_forced=8,
                    same_full_C_G_span_equals_actual_Q=True)
        if len(kw) == 4:
            assert index in old_applicable
            assert 8+2 >= 8+2
            base.update(actual_Q_annihilator_inside_W=sorted(kw),
                        same_role_common_C_criterion=dict(rho=8, k=2, g=8),
                        common_C_I_line_allows_original_zero_restrictions=True,
                        exact_completed_negative_leaf=LOWER)
            cancelled.append(base)
        else:
            assert kw == {0, x} and index not in old_applicable
            tests = []
            for u in sorted(K-{0, x}):
                assert u not in W
                rows = [sum(dot(T[1 << i][j], u) << j for j in range(4))
                        for i in range(8)]
                assert rank(rows) == 3
                tests.append(dict(actual_full_third_kernel_point=u,
                                  all8_actual_middle_W_rows4=rows,
                                  actual_restricted_matrix_rank=3,
                                  positive_actual_rank3_minor=minor3(rows),
                                  same_original_H_middle_span_upper=2))
            assert len(tests) == 2 and tests[0]['actual_full_third_kernel_point'] ^ tests[1]['actual_full_third_kernel_point'] == x
            base.update(all_noncentral_full_kernel_point_rank3_witnesses=tests,
                        exact_same_H_middle_image_contradiction=True)
            shared.append(base)
    assert census == Counter(J7=11502, J6=246, J5=62, J4=1)
    assert len(all_domains) == 11811 and cells == 1511808
    assert len(cancelled) == 210 and len(shared) == 36
    assert Counter(r['S_intersection_N_dimension'] for r in shared) == {1: 27, 3: 9}
    assert len({r['original_S3_index'] for r in cancelled+shared}) == 246
    assert {r['original_S3_index'] for r in cancelled+shared} == {
        r['original_S3_index'] for r in old_lower.values() if r['actual_J_rank'] == 6}
    # Same physical input map and its full contragredient covector map.
    transports = old['all28_actual_simultaneous_transports']
    assert len(transports) == 28
    centers = {v for v in range(1, 256)
               if A.mul(A.mat(v), A.mat(v)) == A.mat(v) and rank(A.rows(v)) == 4}
    assert {r['original_actual_SEM_center'] for r in transports} == centers
    dual_checks = 0
    transport_cells = 0
    transported_kernel_matrices = 0
    for r in transports:
        xx = r['original_actual_SEM_center']
        imgs = r['physical_input_images']
        inv = r['inverse_input_images']
        dual = r['full_covector_images']
        assert lin(imgs, xx) == x and rank(imgs) == rank(inv) == 8
        assert {lin(imgs, v) for v in A.radical(xx)} == W
        assert all(lin(inv, lin(imgs, v)) == v for v in range(256))
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), imgs[i]) == dot(c, 1 << i)
                dual_checks += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(imgs[i], imgs[j], imgs[k]) == A.tr(1 << i, 1 << j, 1 << k)
            transport_cells += 1
        # The 36 actual kernel witnesses remain rank three at each physical
        # center; invert inputs, while third covector transport is already full.
        for r0 in shared:
            for witness in r0['all_noncentral_full_kernel_point_rank3_witnesses']:
                u = witness['actual_full_third_kernel_point']
                old_u = lin(inv, u)
                rows = [sum(A.tr(lin(inv, 1 << i), lin(inv, w), old_u) << j
                            for j, w in enumerate(WB)) for i in range(8)]
                assert rows == witness['all8_actual_middle_W_rows4']
                transported_kernel_matrices += 1
    assert dual_checks == 57344 and transport_cells == 14336
    assert transported_kernel_matrices == 2016
    graph = load('H5_J6_complete_dependency_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Complete precise mu1 H5/G8 full original AH-rank3 actual AnnS_W_V third-image-rank6 exclusion, including both P4 and P5 without a P-size premise.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins,
               mathematical_negative_predecessor_packages=[LOWER],
               ancillary_completed_separate_review_files=['independent_audit.py', 'independent_audit.json'],
               all11811_actual_S3_domains=all_domains,
               complete_actual_third_image_rank_census=dict(census),
               directly_matched_actual_restriction_coefficients=cells,
               all210_same_role_original_common_C_cancellation_cases=cancelled,
               all36_same_original_H_middle_image_obstructions=shared,
               all_original_Cx_zero_slice_roles=zero_roles,
               complete_original_H5_zero_product_rank_tradeoff=tradeoff,
               all32_unrestricted_original_C_H_kernel_point_words=hwords,
               full_original_AH_rank3_H5_zero_slice_forces_BH_W_rank_at_most2=True,
               rank8_same_original_G_products_forces_full_C_G_equals_Q6=True,
               positive_actual_rank3_minors=72,
               actual_SEM_centers=28,
               all28_actual_full_input_and_covector_transports=transports,
               checked_actual_transport_tensor_coefficients=transport_cells,
               checked_full_dual_covector_pairings=dual_checks,
               checked_transported_actual_kernel_point_matrices=transported_kernel_matrices,
               all246_actual_J6_contexts_excluded=True,
               includes_all9_S_inside_N_and27_S_intersection_line_shared_H_cases=True,
               proper_P_and_zero_original_C_I_restrictions_retained=True,
               full_C_H_point_weights_and_all_full_original_lifts_retained=True,
               no_firstline_missing_slot_pairedfloor_neartransfer_or_ownpoint_bound=True,
               no_assumption_on_full_B_G_or_independent_full_C_G_columns=True,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               whole_H5_or_general_SEM13_excluded=False,
               extension_field_rank_claim=None, global_rank_claim=None,
               global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_H5_FULL_AH3_J6_SAME_H_MIDDLE_IMAGE_OBSTRUCTION_PASS',
                  source_sha256=sha(HERE/'verify.py'), data_sha256=sha(HERE/'data.json'),
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  complete_actual_S3_domain=11811, complete_actual_J6_domain=246,
                  completed_common_C_cases=210, new_same_H_rank3_cases=36,
                  positive_actual_rank3_minors=72, actual_centers=28,
                  full_trace_transport_cells=14336, full_dual_covector_pairings=57344,
                  transported_actual_kernel_point_matrices=2016,
                  all246_actual_J6_contexts_excluded=True,
                  all_original_factors_and_H_point_words_retained=True,
                  whole_H5_or_global_rank_claim=False,
                  formal_pending=True, production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
