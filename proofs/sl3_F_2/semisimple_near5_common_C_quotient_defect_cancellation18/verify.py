"""Actual binary applications of the full-C quotient-defect cancellation lemma."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter, defaultdict
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ACTUAL = 'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
ACTUAL_SHA = '09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(name, path):
    sp = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(module)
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
    s = {0}
    for b in bs:
        s |= {v ^ b for v in tuple(s)}
    return s


def pivots(bs):
    p = {}
    for v in bs:
        while v:
            k = v.bit_length()-1
            if k in p:
                v ^= p[k]
            else:
                p[k] = v
                break
    return p


def rank(bs):
    return len(pivots(bs))


def remainder(p, v):
    for k in sorted(p, reverse=True):
        if v >> k & 1:
            v ^= p[k]
    return v


def physical_basis(space, start=()):
    bs = list(start)
    image = span(bs)
    for v in sorted(space):
        if v not in image:
            bs.append(v)
            image = span(bs)
    return bs


def proper_functional(points, candidate_basis):
    p = pivots(points)
    witness = next(v for v in candidate_basis if remainder(p, v))
    missing = remainder(p, witness)
    f = 1 << (missing.bit_length()-1)
    for k in sorted(p):
        if dot(f, p[k]):
            f ^= 1 << k
    assert dot(f, witness) == 1
    assert all(dot(f, v) == 0 for v in points)
    return [f, witness]


def positive_four_minor(rows):
    ri = []
    chosen = []
    for i, v in enumerate(rows):
        if rank(chosen+[v]) > len(chosen):
            chosen.append(v)
            ri.append(i)
        if len(chosen) == 4:
            break
    assert len(chosen) == 4
    for ci in combinations(range(8), 4):
        small = [sum(dot(v, 1 << c) << j for j, c in enumerate(ci))
                 for v in chosen]
        if rank(small) == 4:
            return dict(row_indices=ri, column_indices=list(ci), literal_minor_rows=small)
    raise AssertionError('No positive actual four-minor')


def all_S3():
    # Unique RREF over the seven physical covector directions in Ann(64).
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
            ss = [lin(physical, v) for v in rows]
            key = tuple(sorted(span(ss)))
            assert key not in found and len(key) == 8
            found[key] = ss
    assert len(found) == 11811
    assert (127*126*124)//(7*6*4) == len(found)
    return [(key, found[key]) for key in sorted(found)]


def complete_line_cover(columns, R1):
    jp = pivots(columns)
    j = len(jp)
    assert j in (4, 6)
    jb = [jp[k] for k in sorted(jp, reverse=True)]
    groups = defaultdict(list)
    for point in R1:
        groups[remainder(jp, point)].append(point)
    inside = groups.pop(0, [])
    assert rank(inside) < j
    if len(inside) < j:
        zero = dict(kind='POINT_CARDINALITY', points=len(inside))
    else:
        zero = dict(kind='POSITIVE_PROPER_SPAN_FUNCTIONAL',
                    functional_and_positive_candidate=proper_functional(inside, jb))
    census = Counter()
    positives = []
    pairings = 0
    for q in sorted(groups):
        points = inside+groups[q]
        candidate = jb+[groups[q][0]]
        assert rank(candidate) == j+1
        census['all_occupied_quotient_lines'] += 1
        if len(points) < j+1:
            census['point_cardinality_failures'] += 1
        else:
            # No rank-only negative is accepted: check the displayed dual
            # functional on every contained R1 point and an actual candidate.
            f, v = proper_functional(points, candidate)
            assert dot(f, v) == 1 and all(not dot(f, p) for p in points)
            positives.append([q, f, v])
            census['positive_proper_span_failures'] += 1
            pairings += len(points)
    assert census['all_occupied_quotient_lines'] == (
        census['point_cardinality_failures']+census['positive_proper_span_failures'])
    return dict(actual_J_basis=jb, all_R1_points_inside_J=inside,
                actual_J_not_generated=zero, complete_quotient_line_census=dict(census),
                all_positive_quotient_line_functionals=positives,
                directly_checked_positive_generator_pairings=pairings,
                actual_ordinary_restriction_rank_lower=j+2)


def actual_transports(M, T):
    primitive = [M.matrix_rows(v) for v in [2, 4, 8, 32, 64, 128, 17, 272]]

    def matrix(v):
        return tuple(lin([a[j] for a in primitive], v) for j in range(3))

    coordinates = {matrix(v): v for v in range(256)}
    gl = [M.matrix_rows(v) for v in range(512) if rank(M.matrix_rows(v)) == 3]
    assert len(gl) == 168
    identity = (1, 2, 4)
    centers = {v for v in range(1, 256)
               if M.multiply(matrix(v), matrix(v)) == matrix(v) and rank(T[v]) == 4}
    assert len(centers) == 28
    by_center = {}
    for g in gl:
        inv = next(v for v in gl if M.multiply(g, v) == identity)
        imgs = [coordinates[M.multiply(M.multiply(g, p), inv)] for p in primitive]
        inverse = [coordinates[M.multiply(M.multiply(inv, p), g)] for p in primitive]
        x = lin(inverse, 64)
        if x in by_center:
            continue
        dual = [sum((inverse[j] >> i & 1) << j for j in range(8)) for i in range(8)]
        assert x in centers and lin(imgs, x) == 64
        assert all(lin(inverse, lin(imgs, v)) == v for v in range(256))
        for a in range(256):
            for j in range(8):
                assert dot(lin(dual, a), imgs[j]) == dot(a, 1 << j)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[imgs[i]][imgs[j]], imgs[k]) == dot(T[1 << i][1 << j], 1 << k)
        oldW = {v for v in range(256) if T[x][v] == 0}
        assert {lin(imgs, v) for v in oldW} == span([1, 4, 64, 128])
        by_center[x] = dict(original_actual_SEM_center=x,
                            physical_input_images=imgs, inverse_input_images=inverse,
                            full_covector_images=dual)
    assert set(by_center) == centers
    return [by_center[x] for x in sorted(centers)]


def compute():
    pins = {ACTUAL: ACTUAL_SHA,
            str((HERE/'dependency_graph.py').relative_to(ROOT)): GRAPH_SHA}
    for p, h in pins.items():
        assert sha(ROOT/p) == h, p
    M = load('quotient_defect_actual_sparse_primitive', ROOT/ACTUAL)
    T, _ = M.actual()
    x = 64
    WB = [1, 4, 64, 128]
    W = span(WB)
    N = span([2, 8, 16, 32])
    D = span([1, 4, 128])
    assert {v for v in range(256) if T[x][v] == 0} == W
    R1 = [sum(b << (4*i) for i in range(4) if a >> i & 1)
          for a in range(1, 16) for b in range(1, 16)]
    assert len(set(R1)) == 225 and all(rank([p >> (4*i) & 15 for i in range(4)]) == 1
                                      for p in R1)
    domains = []
    lower = []
    applicable = []
    census = Counter()
    line_census = Counter()
    physical_cells = 0
    for index, (space, S) in enumerate(all_S3()):
        assert rank(S) == 3 and all(not dot(s, x) for s in S)
        annS = {v for v in range(256) if all(not dot(s, v) for s in S)}
        ab = physical_basis(annS, [x])[1:]
        assert len(ab) == 4 and span([x]+ab) == annS
        columns = [sum((T[a][w] >> k & 1) << (4*i+j)
                       for i, a in enumerate(ab) for j, w in enumerate(WB))
                   for k in range(8)]
        physical_cells += 128
        jr = rank(columns)
        ni = rank(set(space) & N)
        census[f'J{jr}'] += 1
        domains.append(dict(full_original_S_basis=S, actual_third_image_rank=jr,
                            S_intersection_N_dimension=ni))
        if jr == 7:
            continue
        assert jr in (4, 5, 6)
        output_rows = [T[a][w] for a in ab for w in WB]
        qp = pivots(output_rows)
        Q = span(qp.values())
        K = {v for v in range(256) if lin(columns, v) == 0}
        assert len(Q) == 1 << jr
        assert K == {v for v in range(256) if all(not dot(q, v) for q in qp.values())}
        kw = sorted(K & W)
        k = rank(kw)
        r = dict(original_S3_index=index, full_original_S_basis=S,
                 physical_AnnS_mod_x_basis=ab, physical_middle_W_basis=WB,
                 all8_actual_third_slice_matrices16=columns,
                 actual_J_rank=jr, S_intersection_N_dimension=ni,
                 all16_actual_full_third_output_rows=output_rows,
                 actual_full_third_Q_basis=[qp[z] for z in sorted(qp, reverse=True)],
                 actual_full_Q_annihilator=sorted(K),
                 actual_Q_annihilator_inside_W=kw, k_dimension=k)
        if jr in (4, 6):
            r['complete_unconditional_rank_lower_cover'] = complete_line_cover(columns, R1)
            rho = jr+2
            line_census.update(r['complete_unconditional_rank_lower_cover']['complete_quotient_line_census'])
            r['rho_actual_ordinary_rank_lower'] = rho
            if rho+k >= 10:
                assert (jr, k) in [(6, 2), (4, 4)]
                cases = []
                for g in range(9):
                    if g < rho:
                        cases.append(dict(original_G_slots=g, conclusion='ACTUAL_RANK_LOWER_EXCEEDS_G'))
                    else:
                        assert k-(g-rho) >= 2
                        cases.append(dict(original_G_slots=g,
                                          full_C_G_annihilator_inside_W_dimension_lower=k-(g-rho),
                                          common_c_kernel_intersection_dimension_lower=k-(g-rho)-1,
                                          conclusion='COMMON_C_CANCELLATION_LEAVES_ONLY_S3_FIRST_IMAGE'))
                r['all_original_G_counts_at_most_eight'] = cases
                applicable.append(index)
        else:
            r['not_covered_by_current_rank_lower_or_cancellation'] = True
        lower.append(r)
    assert len(domains) == 11811 and len(lower) == 309
    assert census == {'J7': 11502, 'J6': 246, 'J5': 62, 'J4': 1}
    assert physical_cells == 1511808
    chosen = [r for r in lower if r['original_S3_index'] in applicable]
    assert len(chosen) == 211
    assert Counter((r['actual_J_rank'], r['k_dimension']) for r in chosen) == {(6, 2): 210, (4, 4): 1}
    special = [r for r in chosen if r['actual_J_rank'] == 4]
    assert len(special) == 1 and span(special[0]['full_original_S_basis']) == D
    point_floors = []
    for q in sorted(W-{0}):
        rows = [T[1 << i][q] for i in range(8)]
        assert rank(rows) in (4, 6)
        point_floors.append(dict(actual_nonzero_W_input=q,
                                 actual_full_third_contraction_rows=rows,
                                 observed_actual_matrix_rank=rank(rows),
                                 positive_actual_rank4_minor=positive_four_minor(rows)))
    transports = actual_transports(M, T)
    G = load('quotient_defect_full_provenance_graph', HERE/'dependency_graph.py')
    graph = G.compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Generic full-C quotient-defect cancellation criterion plus actual binary211 canonical S3 applications, with arbitrary original partition, B_I killsW, C_I|W in one line, A_H in S3, original G at most8. No independence or P/H count hypothesis.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins,
               mathematical_negative_predecessor_packages=[],
               actual_helper_used_only_for_literal_matrix_trace_tensor=True,
               all11811_actual_original_S3_domains=domains,
               complete_actual_third_image_rank_census=dict(census),
               directly_reconstructed_actual_restriction_coefficients=physical_cells,
               all309_actual_lower_J_contexts=lower,
               all247_actual_J4_or_J6_unconditional_quotient_line_census=dict(line_census),
               all211_applicable_original_S3_indices=applicable,
               applicable_J6_k2_contexts=210, applicable_J4_k4_contexts=1,
               all_original_G_counts_0_through8_covered=True,
               generic_dimension_criterion='rho+k>=g+2',
               hidden_full_C_quotient_rank_upper='g-d<=g-rho',
               provided_pair_independence_not_assumed=True,
               all15_actual_nonzero_W_positive_rank4_minors=point_floors,
               all28_actual_simultaneous_transports=transports,
               actual_transport_tensor_coefficients=14336,
               actual_full_covector_dual_checks=57344,
               full_S3_and_actual_W_point_matrix_floor_forces_final_contradiction=True,
               all_original_full_lifts_zeros_and_repetitions_retained=True,
               common_line_C_I_restrictions_allow_zeros_and_proper_P=True,
               remaining_lower_J_context_count=98,
               whole_P4H5_or_P5H5_branch_excluded=False,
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
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == json.loads((HERE/'data.json').read_text())
    result = dict(status='GENERIC_FULL_C_QUOTIENT_DEFECT_AND211_ACTUAL_S3_CANCELLATIONS_PASS',
                  source_sha256=sha(HERE/'verify.py'),
                  data_sha256=sha(HERE/'data.json'),
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  actual_S3_domains=11811, actual_lower_J_contexts=309,
                  complete_rank_lower_J6_covers=246, complete_rank_lower_J4_covers=1,
                  complete_actual_cancellation_contexts=211,
                  provided_pair_independence_assumed=False,
                  whole_H5_or_global_rank_claim=False,
                  formal_pending=True, production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
