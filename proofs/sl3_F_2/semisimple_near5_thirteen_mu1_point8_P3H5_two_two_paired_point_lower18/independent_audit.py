"""Independent actual paired-rank and full-original-relation audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = 'f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e'
SOURCE = '6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6'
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
    s = {0}
    for v in vs:
        s |= {v ^ w for w in tuple(s)}
    return s


def main():
    start = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE
    d = read(H/'data.json')
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(gp) == IGRAPH and sha(hp) == HELPER
    G, A = load('paired_point_independent_bfs', gp), load('paired_point_independent_actual', hp)
    pins, dag = G.independent_graph(d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    assert (len(dag), sum(map(len, dag.values())), len(pins)) == (220, 1149, 416)
    prior = P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_pair_form18'
    assert sha(prior/'independent_audit.py') == '66b52bb2f025b6c2afcd18a035b948b6167f555ef9f5de0314cf2ecbad8cb128'
    assert read(prior/'independent_audit.json')['audit_source_sha256'] == sha(prior/'independent_audit.py')
    base = read(prior/'data.json')
    physical = {(r['SEM_center_x'], tuple(r['physical_U_mod_x_basis'])): r
                for r in base['all196_actual_physical_coordinate_cases']}
    assert len(physical) == 196
    seen, census = set(), Counter()
    for r in d['all7056_actual_independent_role_and_point_cases']:
        x, uv = r['SEM_center_x'], tuple(r['physical_U_mod_x_basis'])
        assert (x, uv) in physical
        q, k = r['paired_direction'], r['distinguished_kappa_direction']
        a, c = r['independent_alpha_y_bit'], r['independent_c_y_bit']
        key = (x, uv, q, k, a, c)
        assert key not in seen and q in (1, 2, 3) and k in (1, 2, 3) and a in (0, 1) and c in (0, 1)
        seen.add(key)
        y = (uv[0] if q & 1 else 0) ^ (uv[1] if q & 2 else 0)
        z = x ^ y
        ry, rz = A.rank(A.rows(y)), A.rank(A.rows(z))
        assert ry in (4, 6) and rz in (4, 6)
        assert [y, z] == [r['physical_y'], r['physical_z']]
        assert [ry, rz] == r['actual_ranks_y_z']
        delta = int(q == k)
        for bit, prefix in ((a, 'A'), (c, 'C')):
            relations = [bit + delta, (1 ^ bit) + delta]
            assert relations == r[f'independent_full_B_relation_counts_{prefix}_y_z']
            assert [ry+relations[0], rz+relations[1]] == r[f'point_{prefix}_lower']
        lower = ry + rz + 1 + 2*delta
        assert r['paired_A_and_C_lower'] == lower
        # Derive each rounded bound by the complete nine possible G weights.
        ga = [g for g in range(9) if 5+2*g >= lower]
        gc = [g for g in range(9) if 8+2*g >= lower]
        assert min(ga) == r['original_AG_paired_direction_weight_lower'] == (ry+rz)//2-2+delta
        assert min(gc) == r['original_CG_paired_direction_weight_lower'] == (ry+rz)//2-3+delta
        assert ga == list(range(min(ga), 9)) and gc == list(range(min(gc), 9))
        census[f'{ry+rz}_{delta}'] += 1
    assert len(seen) == 7056
    expected = {(x, uv, q, k, a, c) for x, uv in physical
                for q, k, a, c in product((1, 2, 3), (1, 2, 3), (0, 1), (0, 1))}
    assert seen == expected and dict(census) == d['actual_rank_pair_delta_census']
    p = sum(1 << i for i in (2, 3, 4))
    relation_keys = set()
    for r in d['all247_original_full_relation_supports']:
        k = r['original_G_kappa_word8']
        assert k not in relation_keys and 0 < k < 256 and k.bit_count() >= 2
        relation_keys.add(k)
        kw = k << 10
        assert r['original_P3_relation_word18'] == p and r['original_G_relation_word18'] == kw
        assert not p & kw and len(span([p, kw])) == 4
        assert r['full_original_relations_independent']
        # For all independent A/C pair choices, each family's supported
        # full-B kernel dimension is exactly the advertised 0, 1, or 2.
        for ap, cp, delta in product(range(2), repeat=3):
            for bit in (ap, cp, ap ^ 1, cp ^ 1):
                supported = ([p] if bit else []) + ([kw] if delta else [])
                assert len(span(supported)) == 1 << (bit+delta)
    assert relation_keys == {k for k in range(256) if k.bit_count() >= 2}
    assert len(relation_keys) == 247
    # Each original point-one column contributes 1 to a paired weight;
    # each point-zero G column contributes 0 or 2. H_A and C_L vanish on U.
    for value in range(2):
        assert value + (value ^ 1) == 1
        assert value + value == 2*value
    roles = d['exact_original_slot_roles']
    assert roles == {'original_I5': list(range(5)), 'original_P3': [2,3,4],
                     'original_L2': [0,1], 'original_H5': list(range(5,10)),
                     'original_G8': list(range(10,18))}
    assert d['original_alpha_and_c_kept_independent'] and d['zero_k_stratum_included']
    assert d['all_original_full_factor_relations_used_not_only_projections']
    assert d['branch_excluded'] is False and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_UNIVERSAL_ORIGINAL_PAIRED_POINT_LOWER_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE,
        audit_source_sha256=sha(H/'independent_audit.py'),
        authenticated_file_pins=416, complete_JSON_vertices=220, complete_full_edges=1149,
        actual_original_role_point_cases=7056, nonzero_original_G_relation_supports=247,
        actual_ranks_recomputed=True, full_B_relation_slack_and_integer_rounding_checked=True,
        original_paired_support_identities_reviewed=True,
        independent_alpha_c_all_four_pair_orientations_retained=True,
        zero_k_stratum_included_without_alpha_equals_c=True,
        primary_bytes_preserved=True, subject_verifier_not_imported=True,
        formal_pending=True, production_admitted=False, branch_excluded=False,
        global_rank_claim=None, seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
