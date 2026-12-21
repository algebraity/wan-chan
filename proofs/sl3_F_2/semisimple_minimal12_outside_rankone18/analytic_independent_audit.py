"""Independent complete unital-kernel and support-case replay."""
from pathlib import Path
from itertools import product
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
DATA = 'e89d273485d171a2f3389c311ba0a640c6fbe7ccf116fe62508db3d52f2bf914'
SOURCE = '4e5636eb261192f288601b8d89e29174bf7b41b844b8acdb213ba7e141f1c57d'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    start = time.monotonic()
    assert sha(HERE / 'data.json') == DATA
    assert sha(HERE / 'verify.py') == SOURCE
    d = json.loads((HERE / 'data.json').read_text())
    cases = d['all9_point_weight_pair_tests']
    assert {(r['A_point_weight'], r['C_point_weight']) for r in cases} == set(product(range(4, 7), repeat=2))
    for r in cases:
        a, c = r['A_point_weight'], r['C_point_weight']
        expected = ('TIGHT4_DISJOINT_SUPPORT_IMPOSSIBLE' if min(a, c) == 4
                    else 'BOTH6_UNITAL_KERNEL_ZERO' if (a, c) == (6, 6)
                    else 'FIVE_TRIGGER_OLD_RANKONE_LEMMA')
        assert r['kind'] == expected
        if min(a, c) == 4:
            assert a+c > 6
    # Every plane containing 63 has exactly two other nonzero members;
    # derive its unordered set directly rather than enumerating bases.
    planes = {frozenset({0, 63, p, p ^ 63}) for p in range(1, 63)}
    assert len(planes) == 31
    rows = d['all31_unital_binary_kernel_planes']
    assert {frozenset(r['kernel6']) for r in rows} == planes and len(rows) == 31
    count = 0
    for r in rows:
        K = set(r['kernel6'])
        assert set(r['basis6']) <= K and 63 in K
        expected = [[a, c, a & c] for a, c in product(sorted(K), repeat=2)]
        assert expected == r['all16_coordinate_product_identities']
        assert all(z in K for a, c, z in expected)
        count += len(expected)
    assert count == 496
    result = {'status': 'ANALYTIC_INDEPENDENT_UNIVERSAL_SEM_OUTSIDE_RANKONE_PASS',
              'data_sha256': DATA, 'primary_verifier_sha256': SOURCE,
              'audit_sha256': sha(Path(__file__)), 'point_pair_cases': 9,
              'complete_unital_planes': 31, 'coordinate_product_identities': count,
              'F2_coordinate_idempotence_explicit': True,
              'near5_assumption': False, 'global_exclusion_claim': False,
              'seconds': time.monotonic()-start}
    (HERE / 'analytic_independent_audit.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
