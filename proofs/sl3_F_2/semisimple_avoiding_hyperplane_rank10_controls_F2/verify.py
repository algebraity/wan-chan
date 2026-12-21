"""Genuine rank-ten H3 controls and complete168 inner physical transports."""
from pathlib import Path
from itertools import product
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
ACTUAL = P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
ACTUALPIN = 'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
PARENT = P/'semisimple_avoiding_hyperplane_lower11_F2/data.json'
PARENTPIN = 'eb36258d0cb552511deb14c5a87e8d0e2927ff7ae9690738dd2933cde0c8d14e'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def inverse3(g):
    rr = [((g >> (3*i)) & 7) | (1 << (3+i)) for i in range(3)]
    for i in range(3):
        p = next((j for j in range(i, 3) if rr[j] >> i & 1), None)
        if p is None:
            return None
        rr[i], rr[p] = rr[p], rr[i]
        for j in range(3):
            if j != i and rr[j] >> i & 1:
                rr[j] ^= rr[i]
    assert [r & 7 for r in rr] == [1, 2, 4]
    return sum((r >> 3) << (3*i) for i, r in enumerate(rr))


def compute():
    assert sha(ACTUAL) == ACTUALPIN and sha(PARENT) == PARENTPIN
    sp = importlib.util.spec_from_file_location('actual_H3_controls', ACTUAL)
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    inp = read(HERE/'inputs.json')
    HB = inp['hyperplane_basis3']
    x = inp['SEM_input']
    assert x == 64 and HB == [1, 4, 128]
    controls = inp['all4_actual_local_algorithms']
    assert len(controls) == 4
    source_cells = 0
    for r in controls:
        first, pairs = r['first_covectors_on_H3'], r['opposite_full_covector_pairs8']
        assert len(first) == len(pairs) == 10
        assert all(1 <= q < 8 for q in first)
        assert all(0 < v < 256 and not A.dot(v, x) for pair in pairs for v in pair)
        for i, j, k in product(range(3), range(8), range(8)):
            actual = A.dot(A.image(HB[i], 1 << j), 1 << k)
            rhs = sum((q >> i & 1)*(u >> j & 1)*(v >> k & 1) for q, (u, v) in zip(first, pairs)) % 2
            assert rhs == actual
            source_cells += 1
    parent = read(PARENT)
    expected = {(r['SEM_input'], tuple(sorted(A.span(r['avoiding_hyperplane_basis3'])))): r
                for r in parent['all224_SEM_avoiding_hyperplane_records']
                if r['kind'] == 'RETAINED_WITH_OLD_PENCIL_LOWER10'}
    assert len(expected) == 168
    matrices = {A.lin(A.BS, v): v for v in range(256)}
    assert len(matrices) == 256
    records = []
    covered = set()
    tensor_cells = 0
    local_cells = 0
    first, pairs = controls[0]['first_covectors_on_H3'], controls[0]['opposite_full_covector_pairs8']
    for g in range(512):
        gi = inverse3(g)
        if gi is None:
            continue
        assert A.mul(g, gi) == A.mul(gi, g) == 273
        forward = [matrices[A.mul(A.mul(g, b), gi)] for b in A.BS]
        backward = [matrices[A.mul(A.mul(gi, b), g)] for b in A.BS]
        assert A.rank(forward) == A.rank(backward) == 8
        assert [A.lin(backward, A.lin(forward, 1 << i)) for i in range(8)] == [1 << i for i in range(8)]
        for i, j, k in product(range(8), repeat=3):
            assert A.dot(A.image(forward[i], forward[j]), forward[k]) == A.dot(A.image(1 << i, 1 << j), 1 << k)
            tensor_cells += 1
        xx = A.lin(forward, x)
        hh = [A.lin(forward, h) for h in HB]
        key = xx, tuple(sorted(A.span(hh)))
        assert key in expected and key not in covered
        covered.add(key)
        transported = [[sum(A.dot(v, backward[j]) << j for j in range(8)) for v in pair] for pair in pairs]
        for i, j, k in product(range(3), range(8), range(8)):
            actual = A.dot(A.image(hh[i], 1 << j), 1 << k)
            rhs = sum((q >> i & 1)*(u >> j & 1)*(v >> k & 1) for q, (u, v) in zip(first, transported)) % 2
            assert actual == rhs
            local_cells += 1
        old = expected[key]
        records.append({'SEM_input': xx, 'normal_on_pinned_radical_basis': old['normal_on_W'],
                        'hyperplane_basis3': hh, 'inner_GL3_matrix9': g,
                        'inner_GL3_inverse_matrix9': gi,
                        'full_input_forward_images8': forward, 'full_input_inverse_images8': backward,
                        'first_covectors_on_H3': first,
                        'opposite_full_covector_pairs8': transported,
                        'inherited_rank10_physical_pencils': old['all_rank10_pencils'],
                        'ordinary_local_restriction_rank_exact': 10})
    assert covered == set(expected) and len(records) == 168
    return {
        'scope': 'All168 retained SEM avoiding hyperplanes have genuine ordinary local restriction rank exactly10; no fullSEM13 or rank18 completion.',
        'source_sha256': sha(HERE/'verify.py'), 'inputs_sha256': sha(HERE/'inputs.json'),
        'immutable_dependencies': {str(ACTUAL.relative_to(ROOT)): ACTUALPIN,
                                   str(PARENT.relative_to(ROOT)): PARENTPIN},
        'all4_canonical_actual_local_algorithms': controls,
        'canonical_hyperplane_basis3': HB,
        'all168_actual_transported_rank10_algorithms': records,
        'source_control_full_cells_checked': source_cells,
        'actual_full_tensor_transport_cells_checked': tensor_cells,
        'transported_local_full_cells_checked': local_cells,
        'ordinary_restriction_rank_exact': 10,
        'all_physical_full_factor_coordinates_retained': True,
        'full_SEM13_or_18term_algorithm_claimed': False,
        'solver_calls': 0, 'formal_pending': True, 'global_rank_claim': None,
    }


def main():
    st = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    d = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(d, indent=2)+'\n')
    else:
        assert d == read(HERE/'data.json')
    out = {'status': 'GENUINE168_SEM_AVOIDING_HYPERPLANES_LOCAL_RANK10_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           'inputs_sha256': sha(HERE/'inputs.json'),
           'canonical_actual_algorithms': 4, 'complete_actual_transports': 168,
           'actual_full_tensor_cells': d['actual_full_tensor_transport_cells_checked'],
           'actual_local_tensor_cells': d['source_control_full_cells_checked']+d['transported_local_full_cells_checked'],
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
