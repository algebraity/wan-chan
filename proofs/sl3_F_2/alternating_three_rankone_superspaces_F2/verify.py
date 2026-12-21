"""Complete binary dim5/6 rank-one-spanned superspaces of Alt3; no solver."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('OwnedSmallSpans',HERE.parent/'rank4_segre_geometry_F2/verify.py')
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)
ALT = [10,68,160]

def sigma(m):
    return ((m >> 0 & 1) | (m >> 4 & 1) << 1 | (m >> 8 & 1) << 2 |
            ((m >> 1 ^ m >> 3) & 1) << 3 |
            ((m >> 2 ^ m >> 6) & 1) << 4 |
            ((m >> 5 ^ m >> 7) & 1) << 5)

def lift(q):
    return sum((q >> i & 1) << j for i,j in enumerate([0,4,8,1,2,5]))

def main():
    started = time.monotonic()
    rankone = []
    for a,b in product(range(1,8),repeat=2):
        m = sum((a >> i & 1)*(b >> j & 1) << (3*i+j) for i,j in product(range(3),repeat=2))
        rankone.append({'left':a,'right':b,'matrix':m,'quadratic_image':sigma(m)})
    assert len({p['matrix'] for p in rankone}) == 49
    assert {p['matrix'] for p in rankone} == {m for m in range(1,512) if G.rank([(m >> (3*i)) & 7 for i in range(3)]) == 1}
    assert G.span(ALT) == {m for m in range(512) if sigma(m) == 0}
    assert all(sigma(lift(q)) == q for q in range(64))
    records = []
    histograms = {}
    for k in (2,3):
        quotient_spaces = {tuple(sorted(G.span(c))) for c in combinations(range(1,64),k) if G.rank(c) == k}
        assert len(quotient_spaces) == (651 if k == 2 else 1395)
        histogram = Counter()
        for qs in sorted(quotient_spaces):
            qb = G.basis(qs)
            assert len(qb) == k and G.span(qb) == set(qs)
            p = G.span(ALT+[lift(q) for q in qb])
            assert len(p) == 1 << (3+k)
            assert p == {m for m in range(512) if sigma(m) in qs}
            ranks = [r for r in rankone if r['quadratic_image'] in qs]
            generators = [r['matrix'] for r in ranks]
            generated = G.span(generators)
            dim = G.rank(generators)
            assert len(generated) == 1 << dim and generated <= p
            spanning = dim == 3+k
            if spanning:
                assert generated == p
                basis = G.basis(generators)
                assert len(basis) == 3+k
                if k == 2:
                    assert len(ranks) == 6
                    missing = set(range(1,8))-{r['left'] for r in ranks}
                    assert len(missing) == 1
                    z = next(iter(missing))
                    assert {r['left'] for r in ranks} == {r['right'] for r in ranks}
                    assert all(r['right'] == r['left'] ^ z for r in ranks)
                    total = 0
                    for r in ranks:total ^= r['matrix']
                    assert total == 0
                if k == 3 and len(ranks) == 7:
                    diagonal = [r for r in ranks if r['left'] == r['right']]
                    assert len(diagonal) in (1,7)
                    if len(diagonal) == 1:
                        z = diagonal[0]['left']
                        assert {r['left'] for r in ranks if r not in diagonal} == set(range(1,8))-{z}
                        assert all(r['right'] == r['left'] ^ z for r in ranks if r not in diagonal)
                    else:
                        assert {r['left'] for r in ranks} == set(range(1,8))
            else:
                basis = []
            histogram[(len(ranks),dim,spanning)] += 1
            records.append({'dimension':3+k,'quotient_basis':qb,
                            'nonzero_rankone_matrices':ranks,'rankone_span_dimension':dim,
                            'rankone_spanned':spanning,'rankone_basis':basis})
        histograms[3+k] = [{'rankone_points':n,'generated_dimension':d,'rankone_spanned':ok,'spaces':count}
                           for (n,d,ok),count in sorted(histogram.items())]
    data = {'scope':'Complete binary rank-one-spanned dimension5/6 superspaces of Alt3; no decomposition existence claim',
            'alternating_basis':ALT,'quadratic_coordinate_order':['diag0','diag1','diag2','cross01','cross02','cross12'],
            'all_rankone_matrices':rankone,'quotient_space_counts':{'2':651,'3':1395},
            'space_records':records,'histograms':histograms,'formalization_pending':True,'global_rank_claim':False}
    path = HERE/'data.json'
    if path.exists(): assert json.loads(path.read_text()) == json.loads(json.dumps(data))
    else:path.write_text(json.dumps(data,indent=2)+'\n')
    five = [r for r in records if r['dimension'] == 5 and r['rankone_spanned']]
    six = [r for r in records if r['dimension'] == 6 and r['rankone_spanned']]
    report = {'status':'COMPLETE_BINARY_ALT3_DIM5_6_SUPERSPACE_CLASSIFICATION_PASS',
              'dimension5_spaces':651,'dimension6_spaces':1395,
              'rankone_spanned_dimension5_spaces':len(five),'rankone_spanned_dimension6_spaces':len(six),
              'rankone_point_counts_dimension5':dict(Counter(len(r['nonzero_rankone_matrices']) for r in five)),
              'rankone_point_counts_dimension6':dict(Counter(len(r['nonzero_rankone_matrices']) for r in six)),
              'data_sha256':G.sha(path),'source_sha256':G.sha(Path(__file__)),
              'seconds':time.monotonic()-started,'solver_calls':0,'global_interval':[18,19]}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__':main()
