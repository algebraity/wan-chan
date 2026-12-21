"""Independent full-original P3/H5 (2,2) H3/BG7 necessary-form review."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = 'd3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032'
SOURCE = '33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'
GRAPH = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
IGRAPH = 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELP = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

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

def basis(vs):
    bs, out = [], {0}
    for v in sorted(set(vs)):
        if v not in out:
            bs.append(v)
            out |= {v ^ w for w in tuple(out)}
    return bs

def dot(a, b):
    return (a & b).bit_count() % 2

def ann(vs):
    return {v for v in range(256) if all(not dot(v, q) for q in vs)}

def lin(vs, word):
    v = 0
    for i, q in enumerate(vs):
        if word >> i & 1:
            v ^= q
    return v

def main():
    st = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE and before['dependency_graph.py'] == GRAPH
    d = json.loads((H/'data.json').read_text())
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    assert sha(gp) == IGRAPH
    G = load('p3h5_22_independent_full_bfs', gp)
    graph = d['full_schema_resolved_dependency_graph']
    pins, dag = G.independent_graph(d['immutable_dependencies'], graph)
    assert (len(dag), sum(map(len, dag.values())), graph['direct_edges'], len(pins)) == (217, 1143, 697, 408)
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELP
    A = load('p3h5_22_independent_actual_coefficients', hp)
    x = 64
    W = {v for v in range(256) if not A.image(x, v)}
    N = span(A.rows(x))
    D = span([1, 4, 128])
    V = ann(D)
    assert W == span(d['canonical_W_basis']) and N == span(d['canonical_N_basis'])
    assert D == span(d['canonical_cross_middle_D_basis']) and V & W == {0, x}
    crosses = d['all7_actual_cross_ordinary_rank4_positive_classifications']
    assert len(crosses) == 7
    seen = set()
    for r in crosses:
        beta = r['original_H_beta_W_coordinates']
        assert beta and not beta & 4 and beta not in seen
        seen.add(beta)
        U = {lin(d['canonical_W_basis'], t) for t in range(16) if not dot(beta, t)}
        assert U == span(r['physical_U_basis']) and len(U) == 8 and x in U
        ub, cb = r['effective_U_mod_x_basis'], r['effective_W_mod_x_basis']
        assert len(ub) == 2 and span([x, *ub]) == U
        assert len(cb) == 3 and span([x, *cb]) == W
        rows = [sum(A.tau(a, 1 << j, c) << (3*i+k)
                    for i, a in enumerate(ub) for k, c in enumerate(cb)) for j in range(8)]
        R = span(rows)
        assert R == span(r['actual_middle_pair_image_basis']) and len(R) == 8
        rp = {p for p in R-{0} if len(span([p & 7, p >> 3])) == 2}
        assert sorted(rp) == r['all_nonzero_rankone_points_in_actual_image']
        assert len(rp) == 3 and len(span(rp)) == 4
        assert span(A.image(a, c) for a in ub for c in cb) == D == span(r['actual_middle_image_basis'])
    assert seen == {b for b in range(1, 16) if not b & 4}
    Ls = sorted({tuple(sorted(span((a, b)))) for a, b in combinations(sorted(N-{0}), 2)})
    Ks = sorted({tuple(sorted(span((a, b)))) for a, b in combinations(sorted(V-{0}), 2)
                 if x not in span((a, b))})
    assert len(Ls) == 35 and len(Ks) == 140
    assert {tuple(sorted(span(bs))) for bs in d['all140_physical_K_bases']} == set(Ks)
    assert all(not (set(K) & W-{0}) for K in Ks)
    spaces = {(tuple(sorted(span(r['original_C_L_plane_basis']))),
               tuple(sorted(span(r['full_original_AH_S_basis'])))): r for r in d['all980_physical_AH_S_spaces']}
    expected_spaces = set()
    for Lt in Ls:
        full = {tuple(sorted(span([*Lt, u]))) for u in ann([x])-N}
        assert len(full) == 28
        for St in full:
            expected_spaces.add((Lt, St))
            r = spaces[Lt, St]
            assert set(St) & N == set(Lt)
            assert span(r['literal_AnnS_basis']) == ann(St) and len(r['literal_AnnS_basis']) == 5
    assert set(spaces) == expected_spaces and len(spaces) == 980
    vs = sorted(V-W)
    assert len(vs) == 30
    kx = {v: A.image(x, v) for v in vs}
    Q = {v: span(A.image(v, w) for w in W) for v in vs}
    assert all(q <= N for q in Q.values())
    vcounts = Counter()
    records = d['all35_original_C_L_planes_and1050_actual_v_witnesses']
    assert len(records) == 35
    good = {}
    for i, Lt in enumerate(Ls):
        L = set(Lt)
        r = records[i]
        assert span(r['original_C_L_plane_basis']) == L
        vr = {r0['v']: r0 for r0 in r['all30_actual_v_necessary_equations']}
        assert set(vr) == set(vs) and len(vr) == 30
        good[i] = set()
        for v in vs:
            r0 = vr[v]
            assert r0['actual_Mx_v'] == kx[v]
            assert span(r0['actual_Mv_W_image_basis']) == Q[v]
            assert r0['quotient_k_mod_L'] == min(kx[v] ^ l for l in L)
            required = span([*L, kx[v]])
            if Q[v] <= required:
                assert r0['reason'] == 'passes_original_P_W_necessary_equation'
                good[i].add(v)
            else:
                assert r0['reason'] == 'original_common_C_P_W_quotient_image_fail'
                u, v0, w, value = r0['positive_full_coefficient']
                assert v0 == v and value == A.tau(u, v, w) == 1
                assert w in W and all(not dot(u, a) for a in required)
            vcounts[r0['reason']] += 1
    assert vcounts == d['actual_v_witness_census'] == {
        'original_common_C_P_W_quotient_image_fail': 822, 'passes_original_P_W_necessary_equation': 228}
    census = Counter()
    cover = []
    remaining = set()
    for i, Lt in enumerate(Ls):
        L = set(Lt)
        for Kt in Ks:
            nz = sorted(set(Kt)-{0})
            rank = len(basis(min(kx[v] ^ l for l in L) for v in nz))
            bad_v = None
            if rank == 2:
                kind = 'shared_original_c_plus_d_forbids_rank2_k_map'
            elif not set(nz) <= good[i]:
                bad_v = min(set(nz)-good[i])
                kind = 'original_common_C_P_W_quotient_image_fail'
            else:
                assert rank == 0
                kind = 'zero_P_on_K_actual_joint_first_image_exceeds_AL2_plus_AH3'
                remaining.add((i, Kt))
            census[kind] += 1
            cover.append([i, list(Kt), kind, bad_v])
    assert census == d['complete4900_L_K_case_census'] == {
        'shared_original_c_plus_d_forbids_rank2_k_map': 2240,
        'original_common_C_P_W_quotient_image_fail': 2652,
        'zero_P_on_K_actual_joint_first_image_exceeds_AL2_plus_AH3': 8}
    assert hashlib.sha256(json.dumps(cover, separators=(',', ':'), sort_keys=True).encode()).hexdigest() == d['complete4900_L_K_cover_digest']
    seen = set()
    for r in d['all8_remaining_zero_P_actual_joint_first_image_positive_rank6_cases']:
        Kb = r['physical_K_basis']
        key = r['L_index'], tuple(sorted(span(Kb)))
        assert key in remaining and key not in seen
        seen.add(key)
        rows = [row for v in Kb for row in A.rows(v)]
        assert span(rows) == span(r['actual_joint_first_image_basis']) and len(span(rows)) >= 64
        minor = r['positive_rank6_minor']
        ii, jj = minor['row_indices'], minor['column_indices']
        square = [sum(((rows[i] >> j) & 1) << k for k, j in enumerate(jj)) for i in ii]
        assert len(set(ii)) == len(set(jj)) == minor['minor_size'] == 6
        assert square == minor['positive_minor_rows'] and len(span(square)) == 64
        assert r['original_first_image_upper'] == 5
    assert seen == remaining and len(seen) == 8
    quad = d['all961_formal_quadratic_nonzero_witnesses']
    assert len(quad) == 961 and {(k, l) for k, l, w in quad} == {
        (k, l) for k in range(1, 32) for l in range(32) if k != l}
    for k, l, w in quad:
        assert 0 <= w < 32 and dot(k, w)*dot(k ^ l, w) == 1
    cells = 0
    transports = d['all28_actual_simultaneous_transports']
    centers = {x for x in range(1, 256) if A.mm(A.M[x], A.M[x]) == A.M[x]}
    assert len(transports) == 28 and {t['SEM_center'] for t in transports} == centers
    for t in transports:
        fw, bw = t['full_input_forward_images8'], t['full_input_inverse_images8']
        assert lin(fw, x) == t['SEM_center']
        assert all(lin(bw, lin(fw, 1 << i)) == 1 << i for i in range(8))
        for i, j, k in product(range(8), repeat=3):
            assert A.tau(fw[i], fw[j], fw[k]) == A.tau(1 << i, 1 << j, 1 << k)
            cells += 1
    assert cells == d['actual_transport_coefficient_checks'] == 14336
    assert d['full_original_AH_rank'] == 3 and d['original_AH_radical_restriction_rank'] == 1
    assert d['original_AH_beta_at_x'] == 0 and d['full_original_BG_rank7_necessary'] is True
    assert d['original_projected_U_by_W_G_pair_span_exact4'] is True
    assert d['complete_P3H5_two_two_exclusion'] is False and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_PRECISE_POINT8_P3H5_TWO_TWO_FULL_BG_RANK7_NECESSARY_FORM_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE, audit_source_sha256=sha(H/'independent_audit.py'),
        independent_graph_audit_sha256=IGRAPH, independent_breadth_first_JSON_payload_vertices=217,
        complete_full_edges=1143, direct_edges=697, authenticated_file_pins=408,
        actual_cross_rankone_span_classifications=7, complete_original_CL_planes=35,
        full_original_AH_S_spaces=980, physical_common_kernel_K_planes=140,
        complete_L_K_cases=4900, positive_actual_v_records=1050, positive_containment_failures=822,
        remaining_actual_joint_rank6_positive_minors=8, full_S_K_contexts_represented_by_last8=224,
        nonzero_formal_quadratic_witnesses=961, actual_transport_coefficient_checks=cells,
        actual_full_H_rank_and_CL_inclusion_and_shared_c_d_bridge_reviewed=True,
        actual_cross_ordinary_rank4_not_flattening4_reviewed=True,
        selected_middle_kernel_constrains_opposite_images_only=True,
        same_original_c_plus_d_at_all_K_points_reviewed=True,
        actual_Mv_W_in_N_and_intersection_with_full_S_reviewed=True,
        zero_P_remaining_joint_image_upper5_contradiction_reviewed=True,
        full_BG_rank7_and_eight_projected_pair_span4_necessary_only=True,
        full_lifts_missing_A_L_projected_zeros_and_repeats_retained=True,
        primary_bytes_preserved=True, no_subject_verifier_or_subject_resolver_import=True,
        formal_pending=True, production_admitted=False, complete_branch_not_excluded=True,
        global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
