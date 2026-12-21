"""Independent original c,d affine lift completeness by full linear solving."""
from pathlib import Path
from itertools import permutations, product
from collections import Counter
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = 'ed9c18d13791dd0f2e5a765c469cae166576e724bd5454996bb6da712e67a42c'
SOURCE = '93df6c8b516e9d514830a9bdffffbed5d5363829858b663742bc34cda4ff27dc'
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


def dot(a, b):
    return (a & b).bit_count() % 2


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


def solve(equations):
    """Solve all sixteen full c,d bits; no affine-family input is used."""
    piv = {}
    for row, rhs in equations:
        while row:
            j = row.bit_length()-1
            if j not in piv:
                piv[j] = row, rhs
                break
            r, b = piv[j]
            row ^= r
            rhs ^= b
        else:
            assert not rhs, 'Inconsistent actual rectangle'
    free = [j for j in range(16) if j not in piv]
    solutions = set()
    for bits in range(1 << len(free)):
        value = sum(((bits >> i) & 1) << j for i,j in enumerate(free))
        # Every pivot row has only lower-coordinate terms beside its pivot.
        for j in sorted(piv):
            row, rhs = piv[j]
            value |= (rhs ^ dot(row, value)) << j
        solutions.add(value)
    return len(piv), solutions


def main():
    start = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE
    d = read(H/'data.json')
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(gp) == IGRAPH and sha(hp) == HELPER
    G, A = load('cd_lifts_independent_bfs', gp), load('cd_lifts_independent_actual', hp)
    pins, dag = G.independent_graph(d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    assert (len(dag), sum(map(len, dag.values())), len(pins)) == (218, 1147, 411)
    prior = P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18'
    assert sha(prior/'independent_audit.py') == '29920c761d8253627684f3f2358259c36fe66f2b46527c40fdc50c485caea875'
    base = read(prior/'data.json')
    physical = {tuple(sorted(span(r['full_original_AH_S_basis']))): r
                for r in base['all980_physical_AH_S_spaces']}
    allowedv = {tuple(sorted(span(r['original_C_L_plane_basis']))):
                {q['v'] for q in r['all30_actual_v_necessary_equations']
                 if q['reason'] == 'passes_original_P_W_necessary_equation'}
                for r in base['all35_original_C_L_planes_and1050_actual_v_witnesses']}
    expected = {(ss,v) for ss,r in physical.items()
                for v in allowedv[tuple(sorted(span(r['original_C_L_plane_basis']))) ]}
    assert len(expected) == 6384
    seen = set()
    census = Counter()
    paircount = coefficients = zero = nonzero = 0
    for is_zero, table in ((True, d['all336_zero_k_contexts_with_no_cd_restriction']),
                           (False, d['all6048_nonzero_k_full_original_lift_contexts'])):
        for r in table:
            ss = tuple(sorted(span(r['full_original_AH_S_basis'])))
            v = r['common_full_G_middle_kernel_v']
            key = ss, v
            assert key not in seen and key in expected
            seen.add(key)
            S, L = set(ss), span(r['original_C_L_plane_basis'])
            assert L == span(physical[ss]['original_C_L_plane_basis'])
            ab, cb = r['literal_AnnS_basis'], r['literal_AnnL_basis']
            annS = {a for a in range(256) if all(not dot(a,s) for s in S)}
            annL = {a for a in range(256) if all(not dot(a,l) for l in L)}
            assert len(ab) == 5 and len(cb) == 6 and span(ab) == annS and span(cb) == annL
            k = A.image(64, v)
            assert k == r['actual_k_Mx_v'] and (k in L) == is_zero
            rows = [sum(A.tau(a,v,b) << j for j,b in enumerate(cb)) for a in ab]
            assert rows == r['actual_full_rectangle_rows']
            if is_zero:
                assert rank(rows) == 0 and k in S
                assert r['zero_P_word'] and r['full_c_and_d_not_restricted_by_this_rectangle']
                zero += 1
                continue
            assert rank(rows) == 2 and k not in S and k not in L
            equations = [( (b if dot(k,a) else 0) | ((a << 8) if dot(k,b) else 0),
                           A.tau(a,v,b) ^ (dot(k,a)*dot(k,b)))
                         for a,b in product(ab,cb)]
            matrix_rank, exact_solutions = solve(equations)
            assert matrix_rank == 10 and len(exact_solutions) == 64
            a0, b0 = r['positive_k_first_pivot'], r['positive_k_third_pivot']
            assert a0 in annS and b0 in annL and dot(k,a0) == dot(k,b0) == 1
            t0 = A.tau(a0,v,b0)
            assert t0 == r['actual_pivot_bit']
            c0, d0 = r['full_original_c0'], r['full_original_d0']
            assert c0 == A.image(a0,v) ^ k
            assert d0 == A.image(v,b0) ^ (k if t0 else 0)
            assert not dot(d0,a0)
            gens = r['all_full_pair_affine_generators_packed_c_low_d_high']
            homogeneous = span(gens)
            expected_homogeneous = {l | (s << 8) for l,s in product(L,S)}
            expected_homogeneous |= {(l ^ k) | ((s ^ k) << 8) for l,s in product(L,S)}
            assert homogeneous == expected_homogeneous and len(homogeneous) == 64
            family = {(c0 | (d0 << 8)) ^ h for h in homogeneous}
            assert family == exact_solutions and r['full_pair_family_size'] == 64
            nullc, nulld = v in annL, v in annS
            assert nullc == r['v_annihilates_original_L'] and nulld == r['v_annihilates_original_S']
            for pair in exact_solutions:
                c, dd = pair & 255, pair >> 8
                assert dot(c,64) == dot(dd,64) == 1
                assert all(dot(row,pair) == rhs for row,rhs in equations)
                assert c ^ dd ^ k in S
                assert not nullc or not dot(c,v)
                assert not nulld or not dot(dd,v)
                paircount += 1
                coefficients += len(equations)
            assert r['all_full_c_at_v_zero_if_v_annL'] and r['all_full_d_at_v_zero_if_v_annS']
            census[f'{int(nullc)}_{int(nulld)}'] += 1
            nonzero += 1
    assert seen == expected and zero == 336 and nonzero == 6048
    assert paircount == d['full_original_pairs_checked'] == 387072
    assert coefficients == d['literal_full_rectangle_coefficient_checks'] == 11612160
    assert dict(census) == d['full_affine_pair_consequence_census']
    relabels = set()
    for r in d['all6_original_P_relabellings']:
        q = r['new_P2_original_slot'], r['new_P3_original_slot'], r['new_P4_original_slot']
        assert q not in relabels and q in set(permutations([2,3,4]))
        relabels.add(q)
        assert r['original_B_P_v_active_word18'] == (1 << q[0]) | (1 << q[2])
        assert r['new_P_middle_word'] == [1,0,1]
        assert r['full_c_is_original_C_slot'] == r['full_d_is_original_A_slot'] == q[2]
    assert len(relabels) == 6
    for field in ('same_original_c_d_and_coupled_epsilon_used_throughout_each_context',
                  'all_free_full_L_and_S_lifts_retained',
                  'affine_family_complete_by_rank2_rectangle_identity_in_README',
                  'actual_simultaneous_transports_inherited_from_matched_original_form'):
        assert d[field]
    assert d['branch_excluded'] is False and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_FULL_ORIGINAL_CD_AFFINE_LIFT_COMPLETENESS_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE,
        audit_source_sha256=sha(H/'independent_audit.py'), authenticated_file_pins=411,
        complete_JSON_vertices=218, complete_full_edges=1147,
        complete_original_S_v_contexts=6384, nonzero_k_contexts=6048,
        zero_k_contexts_retained_without_cd_restriction=336,
        independent_full_sixteen_variable_systems_solved=6048,
        every_system_rank=10, every_full_solution_family_size=64,
        original_full_affine_pairs=387072, literal_rectangle_coefficients=11612160,
        all_original_active_P_relabellings=6,
        independent_solution_sets_equal_recorded_full_affine_families=True,
        actual_rank2_rectangle_and_original_factor_bridge_reviewed=True,
        original_full_c_d_coupled_epsilon_and_all_L_S_lifts_preserved=True,
        full_evaluations_at_v_only_asserted_with_indicated_annihilator=True,
        zero_k_keeps_alpha_c_independent=True,
        primary_bytes_preserved=True, subject_verifier_not_imported=True,
        formal_pending=True, production_admitted=False, branch_excluded=False,
        global_rank_claim=None, seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
