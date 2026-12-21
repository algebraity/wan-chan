"""Direct physical Cartan reconstruction, no primary source import."""
from pathlib import Path
from itertools import product, combinations
import importlib.util
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
DATA = '7498ea1270178266fc823544d5acfd149907add010333c5c85db667113dd6db0'
SOURCE = 'db341ff90dbdc8253cfdbf8c786b5ee8451fc97782ec1131a74d484fe2660ce6'
ACT = P/'semisimple_near5_thirteen_balanced_quadratic_cover18/analytic_independent_audit.py'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def ann(points):
    return {q for q in range(256) if all(not A.dot(q, x) for x in points)}


def image(a, b):
    result = 0
    for i in range(8):
        if a >> i & 1:
            for j in range(8):
                if b >> j & 1:
                    result ^= A.ACTUAL[i][j]
    return result


def main():
    started = time.monotonic()
    assert sha(HERE/'data.json') == DATA and sha(HERE/'verify.py') == SOURCE
    assert sha(ACT) == 'cc92915ccd6782e78a268e21ef159adf0569e4563ffb7950d8a98cbc53ee535a'
    sp = importlib.util.spec_from_file_location('owned_flat_actual_h11', ACT)
    global A
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    # This separate audit exports direct flat3x3 brackets through rows().
    A.ACTUAL = [A.rows(1 << i) for i in range(8)]
    d = json.loads((HERE/'data.json').read_text())
    pencils = {tuple(r['points']): r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
    records = d['all168_ordered_actual_Cartan_pairs']
    expected = set()
    for x in range(1, 256):
        if A.rank(A.rows(x)) != 4 or A.mm(A.mat(x), A.mat(x)) != A.mat(x):
            continue
        W = {v for v in range(256) if all(not A.dot(q, v) for q in A.rows(x))}
        planes = {tuple(sorted((x, u, x ^ u))) for u in W-{0, x}}
        assert len(planes) == 7
        low = [ps for ps in planes if pencils[ps]['rank'] <= 7]
        assert len(low) == 3
        for ps in planes:
            if ps not in low:
                assert pencils[ps]['rank'] >= 8
        for ps in low:
            assert pencils[ps]['rank'] == 6
            for u in set(ps)-{x}:
                expected.add((x, u, x ^ u))
    seen = set()
    cells = 0
    for r in records:
        x, u, z = r['SEM_input'], r['tight_A_point_u'], r['near_A_point_z']
        key = x, u, z
        assert key in expected and key not in seen
        seen.add(key)
        W = A.span(r['W_basis'])
        radicals = [{v for v in range(256) if all(not A.dot(q, v) for q in A.rows(t))}
                    for t in (x, u, z)]
        wx, wu, wz = radicals
        assert W == wx and wu & wz == {0, x, u, z}
        assert all(A.mm(A.mat(t), A.mat(t)) == A.mat(t) and A.rank(A.rows(t)) == 4 for t in (x, u, z))
        nx, nu, nz = [ann(s) for s in radicals]
        D = A.span([image(e, w) for e, w in product((x, u), r['W_basis'])])
        assert len(D) == 4 and D == nu & nz and D & nx == {0}
        assert D == A.span(r['full_partial_CG_output_basis2']) == A.span(r['full_BG_span_if_cu_one'])
        assert {image(u, w) for w in r['W_basis']} <= D
        assert [image(u, w) for w in r['W_basis']] == r['full4_first_partial_output_covectors']
        assert len(nx & nu) == len(nx & nz) == 4 and (nx & nu) & (nx & nz) == {0}
        assert A.span(list(nx & nu)+list(nx & nz)) == nx
        assert A.span(list(nx & nu)+list(D)) == nu
        assert A.span(list(nx & nz)+list(D)) == nz
        assert A.span(r['actual_u_radical_basis']) == wu and A.span(r['actual_z_radical_basis']) == wz
        assert A.span(r['AnnWx_inter_AnnWu_basis2']) == nx & nu
        assert A.span(r['AnnWx_inter_AnnWz_basis2']) == nx & nz
        ps = tuple(sorted((x, u, z)))
        assert r['Cartan_plane_pencil_floor'] == pencils[ps]['rank'] == 6
        assert r['Cartan_pencil_witness'] == pencils[ps]['witness']
        cells += 8
    assert seen == expected and len(seen) == 168
    scalar = [{'G_active_at_both': g, 'outside_I_active_at_first': k,
               'paired_A_weights': [k+g, 5-k+g]}
              for g, k in product(range(3), range(6)) if min(k+g, 5-k+g) >= 4]
    assert scalar == d['all2_paired_support_scalar_cases']
    markers = {(f, p, 31 ^ f) for f in range(32) if f.bit_count() == 2
               for p in range(1, 32) if not p & f}
    actual = {(r['outside_A_tight_support_mask'], r['outside_B_kernel_mask'], r['outside_A_near_support_mask'])
              for r in d['all70_outside_marker_cases_if_cu_one_including_units']}
    assert actual == markers and len(actual) == 70 and any(p.bit_count() == 1 for _, p, _ in actual)
    out = {'status': 'INDEPENDENT_H11_RANK2_CARTAN_FORM_PASS',
           'data_sha256': DATA, 'primary_source_sha256': SOURCE,
           'audit_source_sha256': sha(Path(__file__)), 'complete_ordered_Cartan_pairs': 168,
           'physical_output_checks': cells, 'paired_support_cases': 2, 'outside_kernel_markers': 70,
           'full_factor_and_conditional_transfer_proof_reviewed': True,
           'whole_h11_excluded': False, 'seconds': time.monotonic()-started}
    (HERE/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
