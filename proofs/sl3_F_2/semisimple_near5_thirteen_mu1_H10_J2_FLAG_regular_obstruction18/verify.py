"""Positive original-outside-frame calibration for the three FLAG/regular J2 planes.

The complete README proof precedes this source. No exploratory model or
negative verifier is imported or run. The sole negative input is the
completed actual no-FLAG-five theorem, authenticated with its root receipt.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]
BM = [2, 4, 8, 32, 64, 128, 17, 272]
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
FLAG = 'proofs/sl3_F_2/flag_near5_exclusion18/'
FORMAL = 'lean/sl3_F_2/flag_near5_exclusion18/'
PINS = {
    FLAG+'README.md': '216b045edffdf0898efe06552d38018ab01315d89ac6a43d56b4632a3ce4e1ab',
    FLAG+'verify.py': '7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad',
    FLAG+'data.json': 'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d',
    FLAG+'verification.json': '6a9f2fbaa32f905b74f2cf8586d1569b46ad426f2c58cd9e69cd39dce9b4ee96',
    FLAG+'independent_audit.py': '27966ef72d12e98c256b2e74c7066922353e17fb11250edff1fa538076b784a8',
    FLAG+'independent_audit.json': '9df19c29e20c1a9b2a2343748a99b7196ef50ed894bda79ce891989a06628dc2',
    FLAG+'INDEPENDENT_REVIEW.md': '1a8519518651f692266ae1f48f44c16ca695aa75b14232877333d4f8ee955a7e',
    FLAG+'LEAN_ACTUAL_COMPOSITION.md': 'd41d819774eb0d9dfb4e07802af6c6d81b70b64d5801e795f36ed233205d705c',
    FORMAL+'Main.lean': 'bf00e20a56d01ccdb4098557820daeec74fb380077c14b045a778e4aa9f49ece',
    FORMAL+'ACTUAL_NO5.md': 'ce59f6cbfa216048b8e5ea642a799d92c50eecf955a5e82d271c80f07595bf40',
    FORMAL+'actual_verification.json': '26702c77862cb3ba1412564676e3f90973a893ae3a8ca8800cec8bd0273f36f4',
    'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json':
        '6b52baef891227b75fed625acf431daee0755c6595215ea7312bcd302b159452',
    'results/sl3_F_2/flag_near5_exclusion18/parent_audit.json':
        '9f47c4ea59fac98634525366424e3102346f72919dab4c5307cca52e902b351d',
    'code/sl3_F_2/verify_flag_no5_from_fresh_leaves.py':
        'a3415109aa3227e8e98546ff1c7da7c11abab466f51b6737618b032fa42cdade',
}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    out = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            out ^= b
    return out


def basis(vs):
    pivots = {}
    for v in sorted(vs):
        while v:
            j = v.bit_length()-1
            if j in pivots:
                v ^= pivots[j]
            else:
                pivots[j] = v
                break
    return [pivots[j] for j in sorted(pivots, reverse=True)]


def rank(vs):
    return len(basis(vs))


def span(bs):
    return [lin(bs, word) for word in range(1 << len(bs))]


def ann(bs):
    return [v for v in range(256) if all(not dot(v, b) for b in bs)]


def mul(a, b):
    out = 0
    for i, j, k in product(range(3), repeat=3):
        out ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return out


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def encode(a):
    assert trace(a) == 0
    return (sum(((a >> j) & 1) << i for i, j in enumerate([1, 2, 3, 5, 6, 7]))
            + ((a & 1) << 6) + (((a >> 8) & 1) << 7))


def actual():
    matrices = [lin(BM, a) for a in range(256)]
    assert all(encode(matrices[a]) == a for a in range(256))
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(BM)) for b in BM] for a in BM]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][a] == 0 and table[a][b] == table[b][a]
               for a in range(256) for b in range(256))
    gram = [sum(trace(mul(a, b)) << j for j, b in enumerate(BM)) for a in BM]
    assert rank(gram) == 8
    return matrices, primitive, table, gram


def outer8(b, c):
    return sum(c << (8*i) for i in range(8) if b >> i & 1)


def positive_minor(rows, d, width=8):
    inds, chosen = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            inds.append(i)
            chosen.append(row)
        if len(chosen) == d:
            break
    assert len(chosen) == d
    for cs in combinations(range(width), d):
        square = [sum(((r >> c) & 1) << j for j, c in enumerate(cs)) for r in chosen]
        if rank(square) == d:
            return dict(row_indices=inds, column_indices=list(cs),
                        literal_square_rows=square, determinant_F2=1)
    raise AssertionError('missing positive minor')


def inverse_form(T, x):
    N = basis(T[x][u] for u in UNITS)
    W = basis(ann(N))
    assert len(N) == len(W) == 4
    lifts = {}
    for d in range(256):
        lifts.setdefault(T[x][d], d)
    assert set(lifts) == set(span(N))
    assert all(T[x][lifts[c]] == c for c in span(N))
    form = [[dot(b, lifts[c]) for c in span(N)] for b in span(N)]
    assert all(form[i][i] == 0 and form[i][j] == form[j][i]
               for i in range(16) for j in range(16))
    assert rank([sum(dot(b, lifts[c]) << j for j, c in enumerate(N)) for b in N]) == 4
    return N, W, lifts, form


def authenticate_inputs():
    pins = dict(PINS)
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    analytic = read(ROOT/(FLAG+'data.json'))
    peer = read(ROOT/(FLAG+'independent_audit.json'))
    formal = read(ROOT/(FORMAL+'actual_verification.json'))
    parent = read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    assert analytic['field'] == 'F2' and len(analytic['case_packages']) == 5
    representatives = [r for package in analytic['case_packages'] for r in package['representatives']]
    assert sorted(representatives) == [0, 1, 2, 3, 4, 5, 10, 14, 26, 27]
    assert not analytic['solver_result_used_as_premise']
    assert peer['status'] == 'INDEPENDENT_ACYCLIC_FLAG_NEAR5_COMPOSITION_AND_EXACT64_UNION_PASS'
    assert peer['data_sha256'] == pins[FLAG+'data.json']
    assert peer['primary_manifest_sha256'] == pins[FLAG+'verify.py']
    assert peer['audit_sha256'] == pins[FLAG+'independent_audit.py']
    assert formal['status'] == 'ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert formal['formal_source_hashes'][FORMAL+'Main.lean'] == pins[FORMAL+'Main.lean']
    assert 'Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five' in formal['theorems']
    assert formal['axiom_count'] == len(parent['qualified_axioms']) == 74
    assert sorted(formal['qualified_axioms']) == sorted(parent['qualified_axioms'])
    assert formal['new_native_premises'] == parent['new_native_premises'] == 0
    assert parent['status'].endswith('_PASS') and parent['actual_no_FLAG_five_complete']
    assert parent['original_frozen_composition_receipt_preserved']
    assert parent['frozen_composition_receipt_sha256'] == pins[FORMAL+'actual_verification.json']
    assert parent['reproducer_sha256'] == pins['code/sl3_F_2/verify_flag_no5_from_fresh_leaves.py']
    main = (ROOT/(FORMAL+'Main.lean')).read_text()
    assert 'theorem first_weight_ne_five {r : ℕ} (hr : r≤18)' in main
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    spec = importlib.util.spec_from_file_location('owned_declared_dependency_graph', HERE/'dependency_graph.py')
    graph = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(graph)
    closure = graph.compute(pins)
    assert not closure['errors'] and closure['all_transitive_shortcuts_redundant']
    return pins, closure, dict(
        qualified_first_family_theorem='Sl3Rank.Sl3.FlagNoFive.first_weight_ne_five',
        exact_hypotheses=['r<=18', 'D.eval=tau', 'actual x in flagsL'],
        inherited_qualified_axioms=74, new_native_premises=0,
        inherited_formal_source_snapshot_count=len(formal['formal_source_hashes']),
        actual_parent_completed=True, no_new_formal_replay_claim=True)


def compute():
    pins, closure, negative_interface = authenticate_inputs()
    matrices, primitive, T, gram = actual()
    sems = [a for a in range(1, 256) if mul(matrices[a], matrices[a]) == matrices[a]]
    flags = [a for a in range(1, 256) if mul(matrices[a], matrices[a]) == 0]
    assert len(sems) == 28 and len(flags) == 21
    assert all(rank(T[a][u] for u in UNITS) == 4 for a in sems+flags)
    Nx, Wx, Ji, inverse_table = inverse_form(T, X)
    assert set(span(Nx)) == set(span(NB)) and set(span(Wx)) == set(span(WB))
    mx = sum(T[X][u] << (8*i) for i, u in enumerate(UNITS))

    # The complete actual 127-plane cover, without a decomposition catalogue.
    seen, planes, targets, image_census = set(), [], [], Counter()
    for v in range(1, 256):
        if v == X:
            continue
        E = tuple(sorted([X, v, v ^ X]))
        if E in seen:
            continue
        seen.add(E)
        v = min(set(E)-{X})
        z = v ^ X
        S = basis(ann([X, v]))
        assert len(S) == 6
        outputs = [T[v][w] for w in WB]
        j = rank(outputs)
        image_census[j] += 1
        pair = [rank(T[t][u] for u in UNITS) for t in [v, z]]
        row = dict(actual_E2_basis=[X, v], full_S6_annihilator_basis=S,
                   actual_all4_full_third_outputs=outputs,
                   actual_small_image_rank=j, actual_source_rank_pair=pair)
        low = [t for t in [v, z] if t in flags and T[X][t] == 0 and
               rank(T[t ^ X][u] for u in UNITS) == 6]
        if low:
            assert len(low) == 1 and j == 2
            y = low[0]
            Ny = basis(T[y][u] for u in UNITS)
            K = basis(set(span(Nx)) & set(span(Ny)))
            assert len(K) == 2
            form = [[dot(b, Ji[c]) for c in span(K)] for b in span(K)]
            assert all(not value for r in form for value in r)
            target = dict(actual_FLAG_y=y, actual_regular_z=y ^ X,
                          actual_E2_basis=[X, y], full_Ny_basis=Ny, full_K2_basis=K,
                          all16_inverse_form_pairings=form,
                          positive_FLAG_four_minor=positive_minor([T[y][u] for u in UNITS], 4),
                          positive_regular_six_minor=positive_minor([T[y ^ X][u] for u in UNITS], 6))
            targets.append(target)
            row['FLAG_regular_target_y'] = y
        planes.append(row)
    assert len(planes) == 127 and image_census == Counter({2: 13, 3: 36, 4: 78})
    targets.sort(key=lambda r: r['actual_FLAG_y'])
    assert [r['actual_FLAG_y'] for r in targets] == [1, 4, 69]

    # Canonical generic five-column frames, ALL circuit words and outside lifts.
    circuits, distinguished, all_c_lifts = [], [], 0
    for P in range(1, 32):
        pivot = (P & -P).bit_length()-1
        others = [i for i in range(5) if i != pivot]
        B = [0]*5
        for j, i in enumerate(others):
            B[i] = NB[j]
        B[pivot] = lin(B, P ^ (1 << pivot))
        assert rank(B) == 4
        assert [w for w in range(1, 32) if lin(B, w) == 0] == [P]
        duals = [next(d for d in range(256) if
                      [dot(B[k], d) for k in others] == [int(k == i) for k in others])
                 for i in others]
        families = []
        for c0 in range(256):
            if not dot(c0, X):
                continue
            C = [0]*5
            C[pivot] = c0
            for i, d in zip(others, duals):
                C[i] = T[X][d] ^ (c0 if P >> i & 1 else 0)
            assert sum(dot(c, X) << i for i, c in enumerate(C)) == P
            total = 0
            for b, c in zip(B, C):
                total ^= outer8(b, c)
            assert total == mx and rank(C) == 5
            families.append(C)
            all_c_lifts += 1
        rec = dict(original_kernel_word=P, canonical_full_BI_columns=B,
                   canonical_independent_slot_indices=others,
                   all128_full_CI_outside_lift_families=families)
        circuits.append(rec)
        for i in range(5):
            if P >> i & 1:
                continue
            assert rank(B[:i]+B[i+1:]) == 3
            d = next(d for d in range(256) if
                     [dot(b, d) for b in B] == [int(j == i) for j in range(5)])
            c = T[X][d]
            assert all(f[i] == c for f in families)
            assert dot(B[i], Ji[c]) == dot(B[i], d) == 1
            distinguished.append(dict(original_kernel_word=P, original_tight_I_slot=i,
                                      full_BI_column=B[i], physical_dual_input=d,
                                      all5_original_B_evaluations=[dot(b, d) for b in B],
                                      exact_original_CI_column=c, inverse_form_pairing=1))
    assert len(circuits) == 31 and len(distinguished) == 75 and all_c_lifts == 3968

    activities, activity_census, tight_slots = [], Counter(), []
    for iw, gw in product(range(32), range(8)):
        ay = iw.bit_count()+gw.bit_count()
        az = 5-iw.bit_count()+gw.bit_count()
        assert ay+az == 5+2*gw.bit_count()
        if ay < 4:
            case = 'ACTUAL_FLAG_RANK4_POINT_FLOOR'
        elif az < 6:
            case = 'ACTUAL_REGULAR_RANK6_POINT_FLOOR'
        elif ay == 5:
            case = 'COMPLETED_ACTUAL_SOURCE_FAMILY_NO_FLAG_FIVE'
        else:
            assert ay == 4 and az == 7 and gw == 7 and iw.bit_count() == 1
            case = 'ONE_ORIGINAL_I_SLOT_PLUS_ALL_THREE_G_TIGHT'
            tight_slots.append((iw & -iw).bit_length()-1)
        activity_census[case] += 1
        activities.append(dict(original_I_y_word=iw, original_G_y_word=gw,
                               A_y=ay, A_z=az, exact_activity_sum=ay+az, case=case))
    assert sorted(tight_slots) == list(range(5))
    joins = [dict(original_kernel_word=P, original_tight_I_slot=i,
                  case=('TIGHT_CI_X_ZERO_CONTRADICTS_ORIGINAL_PI_ONE' if P >> i & 1
                        else 'ESSENTIAL_FULL_COLUMN_PAIRING_ONE_VS_ACTUAL_K_ISOTROPY_ZERO'))
             for P in range(1, 32) for i in tight_slots]
    assert len(joins) == 155
    assert sum((r['original_kernel_word'] >> r['original_tight_I_slot'] & 1) == 0 for r in joins) == 75

    # Actual full GL3 conjugations; arbitrary GL4 frame changes are not used here.
    gl3 = [g for g in range(512) if rank((g >> (3*i)) & 7 for i in range(3)) == 3]
    assert len(gl3) == 168
    inverse3 = {g: next(h for h in gl3 if mul(g, h) == mul(h, g) == 273) for g in gl3}
    normalizers = {}
    for g in gl3:
        gi = inverse3[g]
        units = [encode(mul(mul(g, a), gi)) for a in BM]
        center = lin(units, X)
        normalizers.setdefault(center, (g, gi, units))
    assert set(normalizers) == set(sems)
    transports, actual_pairs, tensor_checks, dual_checks = [], [], 0, 0
    for center in sorted(normalizers):
        g, gi, units = normalizers[center]
        inv_units = [encode(mul(mul(gi, a), g)) for a in BM]
        inputs = [lin(units, a) for a in range(256)]
        inverse_inputs = [lin(inv_units, a) for a in range(256)]
        covectors = [sum(dot(c, inverse_inputs[u]) << i for i, u in enumerate(UNITS))
                     for c in range(256)]
        assert all(inverse_inputs[inputs[a]] == a for a in range(256))
        for a, b, c in product(range(8), repeat=3):
            assert dot(T[units[a]][units[b]], units[c]) == (primitive[a][b] >> c & 1)
            tensor_checks += 1
        for c, u in product(range(256), UNITS):
            assert dot(covectors[c], inputs[u]) == dot(c, u)
            dual_checks += 1
        Ncenter, Wcenter, Jcenter, omega = inverse_form(T, center)
        assert set(span(Ncenter)) == {covectors[n] for n in span(Nx)}
        assert set(span(Wcenter)) == {inputs[w] for w in span(Wx)}
        pairs = []
        for target in targets:
            y = inputs[target['actual_FLAG_y']]
            Ny = basis(T[y][u] for u in UNITS)
            K = basis(set(span(Ncenter)) & set(span(Ny)))
            assert len(K) == 2 and y in flags and T[center][y] == 0
            assert set(span(K)) == {covectors[k] for k in span(target['full_K2_basis'])}
            pairings = [[dot(b, Jcenter[c]) for c in span(K)] for b in span(K)]
            assert all(not value for r in pairings for value in r)
            rec = dict(actual_SEM_source=center, actual_commuting_FLAG=y,
                       actual_regular_point=center ^ y, full_actual_K2_basis=K,
                       all16_direct_inverse_form_pairings=pairings,
                       canonical_FLAG_preimage=target['actual_FLAG_y'])
            pairs.append(rec)
            actual_pairs.append((center, y))
        transports.append(dict(actual_SEM_source=center, physical_conjugating_matrix=g,
                               physical_inverse_matrix=gi, full_input_map=inputs,
                               full_inverse_input_map=inverse_inputs,
                               full_original_covector_map=covectors,
                               all3_original_pair_bindings=pairs))
    complete_pairs = {(x, y) for x in sems for y in flags if T[x][y] == 0}
    assert set(actual_pairs) == complete_pairs and len(actual_pairs) == 84
    assert tensor_checks == 14336 and dual_checks == 57344
    family_roles = []
    for perm in permutations(range(3)):
        for a, b, c in product(range(8), repeat=3):
            args = [1 << a, 1 << b, 1 << c]
            assert dot(T[args[perm[0]]][args[perm[1]]], args[perm[2]]) == (primitive[a][b] >> c & 1)
        family_roles.append(list(perm))
    return dict(
        scope='Precise original mu1 I5/H10/G3 at all3 commuting FLAG/regular J2 planes only',
        field='F2', source_sha256=sha(Path(__file__)), proof_sha256=sha(HERE/'README.md'),
        immutable_dependencies=pins, declared_dependency_graph=closure,
        completed_actual_no_FLAG_five_interface=negative_interface,
        literal_matrix_basis=BM, literal_trace_Gram_rows=gram,
        all512_actual_trace_coefficients=primitive,
        all127_actual_original_S6_E2_domains=planes,
        actual_small_image_rank_census={str(k): v for k, v in image_census.items()},
        all3_actual_FLAG_regular_J2_targets=targets,
        canonical_full_inverse_alternating_form=inverse_table,
        all31_original_selected_circuit_frames=circuits,
        all75_original_zero_circuit_coordinate_readouts=distinguished,
        all256_complete_original_two_point_activity_words=activities,
        activity_outcome_census=dict(activity_census), all155_same_original_tight_slot_circuit_joins=joins,
        all28_actual_input_inverse_original_covector_transports=transports,
        all6_original_family_role_permutations=family_roles,
        exact_counts=dict(actual_S6_planes=127, canonical_targets=3, physical_pairs=84,
                          circuit_words=31, full_outside_lift_families=3968,
                          distinguished_zero_coordinates=75, tight_slot_circuit_joins=155,
                          direct_K_inverse_form_pairings=1344,
                          actual_tensor_transport_coefficients=tensor_checks,
                          full_original_covector_transport_pairings=dual_checks),
        complete_precise_mu1_H10_J2_FLAG_regular_exclusion=True,
        all_original_zero_repeated_columns_and_full_lifts_retained=True,
        arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry=False,
        whole_H10_or_remaining_J2_exclusion_claim=False,
        new_actual_Lean_proof_or_production_admission_claim=False,
        extension_field_or_global_rank_claim=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    start = time.monotonic()
    payload = compute()
    assert payload == json.loads(json.dumps(payload))
    dp, vp = HERE/'data.json', HERE/'verification.json'
    if args.freeze:
        assert not dp.exists() and not vp.exists()
        dp.write_text(json.dumps(payload, indent=2)+'\n')
        assert read(dp) == payload
    else:
        assert read(dp) == payload
    receipt = dict(status='COMPLETE_ORIGINAL_FRAME_FLAG_REGULAR_J2_POSITIVE_CALIBRATION_PASS',
                   source_sha256=sha(Path(__file__)), data_sha256=sha(dp),
                   proof_sha256=sha(HERE/'README.md'), exact_counts=payload['exact_counts'],
                   complete_original_FLAG_regular_J2_exclusion=True,
                   whole_H10_claim=False, global_rank_claim=None,
                   seconds=time.monotonic()-start)
    if args.freeze:
        vp.write_text(json.dumps(receipt, indent=2)+'\n')
    print(json.dumps(receipt, indent=2))


if __name__ == '__main__':
    main()
