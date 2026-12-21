"""Separate exact-child Cartan composition, without executing child negatives.
Owned dense matrix and BFS/Kahn helpers are the only local imports.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import ast, hashlib, json, time
import independent_geometry as G
import independent_provenance as P

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
ANCHORS = {
    'README.md': '93213c21148c808cdcbd24c2df4d6c51a5610ce5e03b1ab547d578d32f7bc2a5',
    'verify.py': '8f72d8c67f44f6e628a12f69deb47cec9024323a71cc2ed3b7a11a46711d2271',
    'data.json': '79aba360370ccc51a555e4393c5fb567b1c4919638537c7012e68ceda5392ff4',
    'verification.json': '162749a3996b990a996786e4a0107114e3a10864c1690056143b7c53d8498f22',
    'SECOND_MATHEMATICAL_REVIEW.md': '6166117d5cb950fe26a50413cae8dce758c7907a895fc0eb0e07cf13aa016af9',
    'INDEPENDENT_MATHEMATICAL_REVIEW.md': '2f4b5786043d1152ee74b760bf46d7d47aae8b1e60e35abaa5e46662cfaa46d2',
    'SECOND_SOURCE_MATHEMATICAL_REVIEW.md': 'd5069c8cda4c1b4b366ab310ce618bef79464cfdc76acbd2ee9b56e122bec78a',
    'dependency_graph.py': '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
    'independent_geometry.py': '58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
    'independent_provenance.py': 'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
    'PRE_FREEZE_SOURCE_REVIEW.json': '723a8bfd8100a000196aa684ab4109595b5ebb62a49ecef8046364b3b0991c41',
    'ORDINARY_REPLAY.md': '26abcf4e5cf96d837df17697140e838bd060a5c8184244fc7ae44e65571ad57a',
}
CHILDREN = [
    'semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18',
    'semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18',
    'semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18',
]
PARENTS = [
    '1699ff3e64874debac40fb9cd72a11b1fd5b8c50c9ef865c2cc273dff4acc150',
    '696de2a62dac6eb358df2403e9b05c1314d4982ac2bb5f1e6c232e2b9993aa32',
    '0faf20942eeb238db5666b3993da78782a1d8b67010ebadc9ee4a59b959a7bcf',
]
W = [1, 4, 64, 128]
X = 64
UNITS = [1 << j for j in range(8)]


def sha(p):
    h = hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def interfaces(d, seed):
    results = []
    for ci, (name, digest) in enumerate(zip(CHILDREN, PARENTS)):
        h = ROOT/'proofs/sl3_F_2'/name
        root = ROOT/'results/sl3_F_2'/name
        assert sha(root/'parent_audit.json') == digest
        parent = json.loads((root/'parent_audit.json').read_text())
        child = json.loads((h/'data.json').read_text())
        primary = json.loads((h/'verification.json').read_text())
        peer = json.loads((h/'independent_verification.json').read_text())
        ordinary = json.loads((root/'ordinary_replay.json').read_text())
        assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        assert parent['historical_frozen_bytes_and_receipts_preserved']
        assert parent['full_primary_specification_source_helpers_and_peer_read']
        assert parent['full_mathematical_original_factor_scope_review_pass']
        assert len(parent['runs']) == 2 and all(r['complete_semantic_receipt_match'] for r in parent['runs'])
        assert parent['formal_pending'] and not parent['production_admitted']
        assert parent['global_rank_claim'] is None and parent['extension_field_rank_claim'] is None
        assert parent['certified_interval'] == [18, 19]
        for file, digest in parent['frozen_pins'].items():
            assert seed[str((h/file).relative_to(ROOT))] == digest
            assert sha(h/file) == digest
        assert primary['data_sha256'] == sha(h/'data.json')
        assert primary['source_sha256'] == child['source_sha256'] == sha(h/'verify.py')
        assert primary['proof_sha256'] == child['proof_sha256'] == sha(h/'README.md')
        assert peer['audit_source_sha256'] == sha(h/'independent_audit.py')
        for name, digest in peer['subject_hashes'].items():
            assert sha(h/name) == digest
        assert peer[['all_frozen_subject_bytes_preserved', 'all_frozen_subject_bytes_preserved',
                     'all_subject_frozen_bytes_preserved'][ci]]
        assert ordinary['all_frozen_bytes_preserved']
        assert all(sha(h/n) == digest for n, digest in ordinary['frozen_sha256'].items())
        assert primary['exact_counts'] == child['exact_counts'] == ordinary['exact_counts']
        assert child['field'] == 'F2'
        assert child[[
            'complete_Cartan_J2_two_active_G_original_factor_exclusion',
            'complete_Cartan_J2_three_G_source5_six_original_factor_exclusion',
            'complete_Cartan_J2_three_G_tight4_seven_original_factor_exclusion'][ci]]
        assert parent[[
            'complete_Cartan_J2_two_active_G_excluded',
            'complete_Cartan_J2_three_G_source5_six_excluded',
            'complete_Cartan_J2_three_G_tight4_seven_excluded'][ci]]
        results.append(child)
    assert d['completed_negative_children'] == CHILDREN and d['completed_parent_sha256'] == PARENTS
    return results


def geometry(d, children, T):
    assert d['literal_matrix_basis'] == [sum(G.mat(a)[j] << j for j in range(9)) for a in UNITS]
    assert d['all512_actual_trace_coefficients'] == [[T[a][b] for b in UNITS] for a in UNITS]
    sem = {v for v in range(1, 256) if G.mm(G.mat(v), G.mat(v)) == G.mat(v)}
    assert len(sem) == 28 and G.ann(T[X][a] for a in UNITS) == G.span(W)
    actual = G.all_spaces()
    published = {frozenset(G.span(r['full_original_AH_span_basis'])): r
                 for r in d['all127_actual_first_kernel_domains']}
    assert len(published) == 127 and set(published) == set(actual)
    census, roles = Counter(), {}
    for s, (e, _) in actual.items():
        r = published[s]
        assert r['full_actual_E2_points'] == sorted(e)
        y = min(e-{0, X})
        outputs = [T[y][w] for w in W]
        assert r['actual_small_output_rows'] == outputs
        rank = G.rank(outputs)
        census[rank] += 1
        assert r['actual_small_rank'] == rank
        cartan = e-{0} <= sem and not T[X][y]
        assert r['Cartan'] == cartan
        if cartan:
            assert rank == 2
            for t in e-{0, X}:
                assert G.rank(T[t][a] for a in UNITS) == 4
                roles[t] = t ^ X
    assert census == {2: 13, 3: 36, 4: 78} and len(roles) == 6
    assert d['all6_ordered_Cartan_roles'] == [list(x) for x in sorted(roles.items())]
    keys = ['all6_actual_Cartan_tight_y_new_source_z_roles', 'all6_actual_ordered_Cartan_source5_roles',
            'all6_actual_ordered_tight_Cartan_roles']
    ykeys = ['actual_tight_y', 'source_weight5_y', 'actual_tight_y']
    zkeys = ['actual_new_source_z', 'source_weight6_z', 'actual_source_seven_z']
    bindings = {(r['child'], r['child_y']): r for r in d['all18_exact_completed_child_role_bindings']}
    assert len(bindings) == 18
    for name, child, key, ykey, zkey in zip(CHILDREN, children, keys, ykeys, zkeys):
        child_roles = {r[ykey]: r for r in child[key]}
        assert {y: r[zkey] for y, r in child_roles.items()} == roles
        for y, z in roles.items():
            r = child_roles[y]
            ny, nz = [G.span(T[v][a] for a in UNITS) for v in [y, z]]
            q = G.span(T[y][w] for w in W)
            assert q == ny & nz == G.span(r['full_Q_basis']) and len(q) == 4
            assert G.span(r['full_Ny_basis']) == ny and G.span(r['full_Nz_basis']) == nz
            b = bindings[name, y]
            assert (b['source'], b['child_z'], b['full_original_Q']) == (X, z, sorted(q))
            assert (b['full_AH_rank'], b['restricted_BH_rank']) == (6, 4)
            assert b['source_selected_other'] == ['A', 'B', 'C']
            assert [b['original_I'], b['original_H'], b['original_G']] == [list(range(5)), list(range(5, 15)), [15, 16, 17]]
    return sem, roles


def original_words(d, roles):
    published = {(r['actual_y'], r['original_I_y_word'], r['same_original_G_y_and_z_word']): r
                 for r in d['all1536_full_original_I_G_word_controls']}
    assert len(published) == 1536
    routes, rejections, seen = Counter(), Counter(), set()
    for y, z in sorted(roles.items(), reverse=True):
        for ibits in product([1, 0], repeat=5):
            for gbits in product([1, 0], repeat=3):
                iw = sum(v << j for j, v in enumerate(ibits))
                gw = sum(v << j for j, v in enumerate(gbits))
                key = (y, iw, gw)
                assert key not in seen
                seen.add(key)
                p = published[key]
                a, c = sum(ibits)+sum(gbits), 5-sum(ibits)+sum(gbits)
                assert p['actual_z'] == z and p['original_I_z_word'] == iw ^ 31
                assert [p['source_activity_y'], p['source_activity_z']] == [a, c]
                assert a+c == 5+2*sum(gbits)
                child, target_y, child_i = None, None, None
                if sum(gbits) < 2:
                    reason = 'ACTUAL_Q_RANK2_EXCEEDS_ACTIVE_G_COUNT'
                elif a < 4 or c < 4:
                    reason = 'ACTUAL_SOURCE_MATRIX_RANK4_FLOOR'
                else:
                    reason = 'COMPLETED_EXACT_CHILD'
                    if sum(gbits) == 2:
                        assert (a, c) in [(4, 5), (5, 4)]
                        ci, weight = 0, 4
                    elif a in [5, 6]:
                        assert sum(gbits) == 3 and (a, c) in [(5, 6), (6, 5)]
                        ci, weight = 1, 5
                    else:
                        assert sum(gbits) == 3 and (a, c) in [(4, 7), (7, 4)]
                        ci, weight = 2, 4
                    child = CHILDREN[ci]
                    target_y = y if a == weight else z
                    child_i = iw if target_y == y else iw ^ 31
                    assert child_i.bit_count() == [2, 2, 1][ci]
                    assert gw.bit_count() == [2, 3, 3][ci]
                    routes[child] += 1
                if child is None:
                    rejections[reason] += 1
                assert p['classification'] == reason and p['completed_child'] == child
                assert p['child_y'] == target_y and p['child_z'] == (None if target_y is None else target_y ^ X)
                assert p['original_I_child_y_word'] == child_i and p['original_G_slot_word'] == gw
    assert set(published) == seen and len(seen) == 1536
    assert routes == d['route_counts'] and rejections == d['rejection_counts']
    assert [routes[n] for n in CHILDREN] == [360, 120, 60]
    assert sum(rejections.values()) == 996
    return dict(all_full_original_I_G_word_controls=1536, complete_original_child_routes=dict(routes),
                actual_Q_rank_or_matrix_floor_rejections=dict(rejections), total_exact_child_routes=540)


def transport(d, T, sem, roles):
    all_maps = {}
    for g, gi in G.gl3():
        units = tuple(G.coord(G.mm(G.mm(g, G.mat(a)), gi)) for a in UNITS)
        back = [G.coord(G.mm(G.mm(gi, G.mat(a)), g)) for a in UNITS]
        assert units not in all_maps
        all_maps[units] = back
    assert len(all_maps) == 168
    centers, actual_pairs, incidences = set(), set(), set()
    records = d['all28_physical_source_transports']
    assert len(records) == 28
    for r in records:
        x = r['actual_semisimple_center']
        images = r['full_input_images']
        assert x in sem and x not in centers and tuple(images) in all_maps
        centers.add(x)
        back = all_maps[tuple(images)]
        assert back == r['full_inverse_input_images'] and G.combo(images, x) == X
        dual = [sum(G.dot(a, v) << j for j, v in enumerate(back)) for a in UNITS]
        assert dual == r['full_original_covector_images']
        assert all(G.combo(back, G.combo(images, a)) == a for a in range(256))
        for a, b, c in product(UNITS, repeat=3):
            assert G.dot(T[G.combo(images, a)][G.combo(images, b)], G.combo(images, c)) == G.dot(T[a][b], c)
        for c, a in product(range(256), UNITS):
            assert G.dot(G.combo(dual, c), G.combo(images, a)) == G.dot(c, a)
        targets = {t['canonical_y']: t for t in r['all6_actual_Cartan_role_bindings']}
        assert set(targets) == set(roles)
        wx = G.ann(T[x][a] for a in UNITS)
        for y, z in roles.items():
            p = targets[y]
            yy, zz = G.combo(back, y), G.combo(back, z)
            assert [p['canonical_z'], p['actual_y'], p['actual_z']] == [z, yy, zz]
            e = G.span([x, yy])
            s = G.ann(e)
            q = G.span(T[yy][w] for w in wx)
            assert G.span(p['full_actual_AH_span_basis']) == s and len(s) == 64
            assert G.span(p['full_actual_Q_basis']) == q and len(q) == 4
            assert {G.combo(dual, v) for v in s} == G.ann([X, y])
            assert {G.combo(dual, v) for v in q} == G.span(T[y][w] for w in W)
            assert p['full_original_I_H_G_roles_unchanged']
            actual_pairs.add((x, yy))
            incidences.add((x, frozenset(e)))
    expected = {(x, y) for x, y in product(sem, repeat=2) if x != y and not T[x][y] and x ^ y in sem}
    assert centers == sem and actual_pairs == expected
    assert len(actual_pairs) == 168 and len(incidences) == 84
    return dict(actual_GL3_maps_independently_covered=168, full_selected_input_inverse_dual_maps=28,
                physical_source_Cartan_incidences=84, physical_ordered_roles=168,
                all_tensor_transport_coefficients=14336, all_full_original_dual_pairings=57344)


def main():
    start = time.monotonic()
    for n, digest in ANCHORS.items():
        assert sha(H/n) == digest, n
    d = json.loads((H/'data.json').read_text())
    v = json.loads((H/'verification.json').read_text())
    assert d['source_sha256'] == v['source_sha256'] == ANCHORS['verify.py']
    assert d['proof_sha256'] == v['proof_sha256'] == ANCHORS['README.md']
    assert v['data_sha256'] == ANCHORS['data.json'] and v['exact_counts'] == d['exact_counts']
    ordinary_path = ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    ordinary_sha = '6325bf95d0f16212f46bc335b4b4b14bd81368de39dc12827bc6d06265929ef6'
    assert sha(ordinary_path) == ordinary_sha
    ordinary = json.loads(ordinary_path.read_text())
    assert ordinary['status'] == 'UNCHANGED_ORDINARY_COMPLETE_PAYLOAD_JSON_ROUNDTRIP_AND_SEMANTIC_RECEIPT_PASS'
    assert ordinary['all_frozen_bytes_preserved']
    assert ordinary['full_receipts_equal_except_seconds'] and ordinary['complete_computed_payload_rebuilt_and_compared']
    assert ordinary['exact_counts'] == d['exact_counts']
    assert {k: value for k, value in ordinary['full_ordinary_receipt'].items() if k != 'seconds'} == {
        k: value for k, value in v.items() if k != 'seconds'}
    for n, digest in ordinary['frozen_sha256'].items():
        assert ANCHORS[n] == digest
    tree = ast.parse((H/'verify.py').read_text())
    seed = next(ast.literal_eval(n.value) for n in tree.body if isinstance(n, ast.Assign)
                and any(isinstance(t, ast.Name) and t.id == 'PINS' for t in n.targets))
    assert seed == d['immutable_dependencies']
    provenance = P.audit(ROOT, seed, d['declared_dependency_graph'], H/'dependency_graph.py')
    children = interfaces(d, seed)
    T = G.actual()
    sem, roles = geometry(d, children, T)
    words = original_words(d, roles)
    physical = transport(d, T, sem, roles)
    assert d['exact_counts'] == dict(
        actual_planes=127, J2=13, J3=36, J4=78, Cartan_planes=3, ordered_Cartan_roles=6,
        labeled_I_G_words_per_role=256, all_labeled_controls=1536, exact_child_routes=540,
        rank_floor_or_Q_rank_rejections=996, physical_semisimple_sources=28,
        physical_source_Cartan_incidences=84, physical_ordered_roles=168,
        actual_tensor_transport_coefficients=14336, full_covector_pairings=57344,
        declared_JSON_nodes=provenance['JSON_nodes'], declared_edges=provenance['full_edges'],
        declared_pins=provenance['unique_pins'])
    assert d['field'] == 'F2' and d['complete_precise_Cartan_J2_original_factor_exclusion']
    assert [d['full_original_AH_rank'], d['restricted_original_BH_rank']] == [6, 4]
    assert d['all_original_full_lifts_zero_and_repeated_columns_retained']
    assert d['no_child_negative_producer_imported_or_executed']
    for key in ['actual_GL4_tensor_symmetry_claim', 'whole_J2_excluded', 'whole_H10_excluded',
                'actual_Lean_assembly_complete', 'production_admitted']:
        assert not d[key]
    assert d['global_rank_claim'] is None and d['extension_field_claim'] is None
    for n, digest in ANCHORS.items():
        assert sha(H/n) == digest, n
    assert sha(ordinary_path) == ordinary_sha
    result = dict(
        status='INDEPENDENT_COMPLETE_PRECISE_CARTAN_J2_SAME_ORIGINAL_CHILD_COMPOSITION_PASS',
        audit_source_sha256=sha(__file__), subject_hashes=ANCHORS,
        ordinary_complete_payload_receipt_sha256=ordinary_sha,
        completed_children=CHILDREN, restored_completed_parent_sha256=PARENTS,
        complete_declared_provenance=provenance,
        all_actual_E2_S6_domains=127, small_rank_census={2: 13, 3: 36, 4: 78},
        actual_Cartan_planes=3, exact_original_completed_child_role_bindings=18,
        exact_original_word_cover=words, full_physical_transports=physical,
        same_original_full_lifts_zero_repeats_and_whole_slot_roles_retained=True,
        only_owned_pure_matrix_and_BFS_Kahn_helpers_imported=True,
        child_negative_or_subject_producer_execution=False,
        compiler_solver_or_protected_runtime_calls=0, all_frozen_bytes_preserved=True,
        complete_precise_Cartan_J2_only=True,
        whole_J2_H10_actual_Lean_production_global_or_extension_claim=False,
        seconds=time.monotonic()-start)
    dest = H/'independent_verification.json'
    assert not dest.exists()
    dest.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
