"""Independent full-original-cross geometry and complete rankone-coset audit."""
from pathlib import Path
from itertools import product
from collections import Counter, defaultdict
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = '98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef'
SOURCE = 'aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'
IGRAPH = 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELPER = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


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


def rank(vs):
    piv = {}
    for v in vs:
        while v:
            j = v.bit_length()-1
            if j in piv:
                v ^= piv[j]
            else:
                piv[j] = v
                break
    return len(piv)


def dot(a, b):
    return (a & b).bit_count() % 2


def lin(bs, mask):
    out = 0
    for j, b in enumerate(bs):
        if mask >> j & 1:
            out ^= b
    return out


def pair(a, c):
    return sum(((a >> i) & 1)*((c >> j) & 1) << (3*i+j)
               for i in range(4) for j in range(3))


def main():
    start = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE
    d = read(H/'data.json')
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(gp) == IGRAPH and sha(hp) == HELPER
    G, A = load('full_cross_independent_bfs', gp), load('full_cross_independent_actual', hp)
    pins, dag = G.independent_graph(d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    assert (len(dag), sum(map(len, dag.values())), len(pins)) == (218, 1147, 411)
    prior = P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18'
    assert sha(prior/'independent_audit.py') == '29920c761d8253627684f3f2358259c36fe66f2b46527c40fdc50c485caea875'
    assert read(prior/'independent_audit.json')['audit_source_sha256'] == sha(prior/'independent_audit.py')
    base = read(prior/'data.json')
    x, wb, db = 64, [1,4,64,128], [1,4,128]
    W, D = span(wb), span(db)
    assert W == {z for z in range(256) if not A.image(x, z)}
    V = {v for v in range(256) if all(not dot(v, z) for z in D)} - W
    assert len(V) == 30
    vq = {v: span(A.image(v, w) for w in wb) for v in V}
    vk = {v: A.image(x, v) for v in V}
    spaces = {tuple(sorted(span(s['full_original_AH_S_basis']))): s
              for s in base['all980_physical_AH_S_spaces']}
    assert len(spaces) == 980
    rankones = {pair(a, c) for a, c in product(range(1,16), range(1,8))}
    assert len(rankones) == 105 and rankones == set(d['all105_nonzero_rankone_effective_four_by_three_matrices'])
    seen, census, ranks, points = set(), Counter(), Counter(), Counter()
    minors = failed = extensions = vcontexts = local_coeffs = 0
    noext = 0
    for r in d['all7840_full_original_S_c_physical_geometries']:
        ss = tuple(sorted(span(r['full_original_AH_S_basis'])))
        c = r['original_c_W_coordinates']
        key = ss, c
        assert key not in seen and ss in spaces and c in range(16) and c & 4
        seen.add(key)
        S = set(ss)
        L = span(r['original_C_L_plane_basis'])
        assert L == span(spaces[ss]['original_C_L_plane_basis'])
        annS = {a for a in range(256) if all(not dot(a, s) for s in S)}
        ab, tb = r['physical_AnnS_mod_x_basis'], r['physical_T_basis']
        assert len(ab) == 4 and len(span(ab)) == 16 and x not in span(ab)
        assert span([x]+ab) == annS
        T = {lin(wb, z) for z in range(16) if not dot(c, z)}
        assert len(tb) == 3 and span(tb) == T and x not in T
        mid = [A.image(a, t) for a, t in product(ab, tb)]
        J = span(mid)
        jr = rank(mid + db)
        assert J == span(r['actual_full_middle_image_basis'])
        assert jr == r['actual_full_middle_image_plus_D_rank']
        assert all(not dot(z, x) for z in J | D)
        census[r['reason']] += 1
        if jr == 7:
            assert r['reason'] == 'full_BG_rank7_x_odd_contradicts_J_plus_D_rank7_in_Annx'
            m = r['positive_full_rank7_minor']
            ii, jj = m['row_indices'], m['column_indices']
            assert len(ii) == len(jj) == len(set(ii)) == len(set(jj)) == 7
            full = mid + db
            assert all(0 <= i < len(full) for i in ii) and all(0 <= j < 8 for j in jj)
            square = [sum(((full[i] >> j) & 1) << k for k, j in enumerate(jj)) for i in ii]
            assert square == m['positive_minor_rows'] and rank(square) == 7 and m['minor_size'] == 7
            minors += 1
            continue
        assert jr in (5,6)
        rows = [sum(A.tau(a, 1 << b, t) << (3*i+j)
                    for i, a in enumerate(ab) for j, t in enumerate(tb)) for b in range(8)]
        K = span(rows)
        kr = rank(rows)
        assert kr == rank(J) == r['actual_effective_pair_image_rank']
        assert K == span(r['actual_effective_pair_image_basis']) and kr in (5,6)
        inside = rankones & K
        assert inside == set(r['all_rankone_points_in_actual_image'])
        assert rank(inside) == r['rankone_span_of_actual_image'] < kr
        # Enumerate all rankone cosets using complete K, independently of
        # the primary Gaussian normal form and its extension basis choices.
        cosets = defaultdict(set)
        for p in rankones - K:
            cosets[min(p ^ z for z in K)].add(p)
        expected_good, expected_bad = {}, {}
        for q, ps in cosets.items():
            rp = inside | ps
            if rank(rp) == kr+1:
                expected_good[q] = rp
            else:
                assert rank(rp) < kr+1
                expected_bad[q] = rp
        got_bad = set()
        for e in r['all_failed_rankone_coset_extensions']:
            q = e['rankone_coset_representative']
            assert q not in got_bad and q in expected_bad
            got_bad.add(q)
            assert set(e['all_rankone_points_in_extension']) == expected_bad[q]
            assert e['rankone_span_dimension'] == rank(expected_bad[q])
            failed += 1
        assert got_bad == set(expected_bad)
        if not expected_good:
            assert r['reason'] == 'no_rankone_generated_r_plus1_extension_of_actual_pair_image'
            noext += 1
            continue
        assert r['reason'] == 'retained_complete_original_pair_space_and_kernel_domain'
        got_good = set()
        for e in r['complete_admissible_rankone_extensions']:
            q = e['extension_extra_coset']
            assert q not in got_good and q in expected_good
            got_good.add(q)
            Sf = K | {q ^ z for z in K}
            rp = expected_good[q]
            assert set(e['all_nonzero_rankone_points']) == rp == rankones & Sf
            assert span(e['full_projected_pair_space_basis']) == Sf
            rb = e['rankone_basis']
            assert len(rb) == rank(rb) == kr+1 and set(rb) <= rp and span(rb) == Sf
            factors = e['rankone_basis_factors']
            assert len(factors) == len(rb)
            for p, ac in zip(rb, factors):
                assert len(ac) == 2 and 0 < ac[0] < 16 and 0 < ac[1] < 8
                assert pair(*ac) == p
            middle = e['local_minimum_expression_full_middle_columns']
            assert len(middle) == len(rb) and all(0 <= b < 256 for b in middle)
            for b in range(8):
                assert rows[b] == lin(rb, sum(((m >> b) & 1) << j for j, m in enumerate(middle)))
                local_coeffs += 12
            assert e['local_cross_rank'] == kr+1
            extensions += 1
            points[f'{kr}_{len(rp)}'] += 1
        assert got_good == set(expected_good)
        goodv = {v for v in V if not any(dot(v, b) for b in J)
                 and vq[v] <= span([*L, vk[v]])}
        assert goodv == set(r['compatible_original_full_BG_common_kernel_inputs'])
        assert len(goodv) == (2 if kr == 6 else 6)
        assert r['original_eight_slots_zero_products_and_repetitions_retained']
        ranks[str(kr)] += 1
        vcontexts += len(goodv)
    expected_keys = {(ss, c) for ss in spaces for c in range(16) if c & 4}
    assert seen == expected_keys and len(seen) == 7840
    assert dict(census) == d['complete_geometry_census']
    assert minors == 5488 and noext == 1200
    assert dict(ranks) == d['retained_geometry_middle_rank_census'] == {'6':912, '5':240}
    assert dict(points) == d['complete_admissible_extension_point_census']
    assert extensions == d['admissible_pair_spaces'] == 3492
    assert vcontexts == d['compatible_original_common_kernel_contexts'] == 3264
    transports = {r['SEM_center']: r for r in base['all28_actual_simultaneous_transports']}
    tkeys, cells = set(), 0
    for r in d['all28_actual_simultaneous_transports']:
        x1 = r['SEM_center']
        assert x1 not in tkeys and r == transports[x1]
        tkeys.add(x1)
        fw, bw = r['full_input_forward_images8'], r['full_input_inverse_images8']
        assert lin(fw, x) == x1 and all(lin(bw, lin(fw, 1 << i)) == 1 << i for i in range(8))
        for i,j,k in product(range(8), repeat=3):
            assert A.tau(fw[i], fw[j], fw[k]) == A.tau(1 << i, 1 << j, 1 << k)
            cells += 1
    assert tkeys == set(transports) and cells == d['actual_transport_coefficient_checks'] == 14336
    assert d['first_effective_space_is_actual_AnnS_mod_x']
    assert d['both_projected_zero_product_orientations_and_all_full_lifts_retained']
    assert d['original_alpha_and_c_remain_independent']
    assert d['retained_local_cross_rank_exact_r_plus1_is_not_full_tensor_algorithm']
    assert d['branch_excluded'] is False and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_ORIGINAL_FULL_CROSS_NECESSARY_DOMAIN_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE,
        audit_source_sha256=sha(H/'independent_audit.py'), authenticated_file_pins=411,
        complete_JSON_vertices=218, complete_full_edges=1147,
        full_original_geometries=7840, positive_literal_rank7_minors=5488,
        no_rankone_generated_extension_obstructions=1200, retained_geometries=1152,
        complete_admissible_pair_spaces=3492, compatible_original_common_v_contexts=3264,
        all_nonzero_effective_rankone_matrices=105, rejected_rankone_cosets=failed,
        all_local_minimum_expression_literal_coefficient_checks=local_coeffs,
        actual_transport_coefficients=14336, exact_local_cross_rank_r_plus1_only=True,
        original_full_factor_cross_and_Sylvester_bridge_reviewed=True,
        all_cosets_enumerated_with_independent_complete_subspace_method=True,
        alpha_c_independent_and_all_zero_products_full_lifts_retained=True,
        primary_bytes_preserved=True, subject_verifier_not_imported=True,
        formal_pending=True, production_admitted=False, branch_excluded=False,
        global_rank_claim=None, seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
