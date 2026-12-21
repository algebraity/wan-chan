"""Thirteen nonzero columns force a low rank-four point in flag W; no solver."""
from pathlib import Path
from itertools import product
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('OwnedActualMatrices',HERE.parent/'rank4_segre_geometry_F2/verify.py')
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)
W = [1,2,32,64]
OPPOSITE_LIFT = [128,16,8,4,32,192,2]
CONTROL = HERE.parents[2]/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json'

def app(images,x):
    out = 0
    for i,v in enumerate(images):
        if x >> i & 1: out ^= v
    return out

def main():
    started = time.monotonic()
    b = [G.matrix(1 << i) for i in range(8)]
    tensor = [[[G.tau(a,c,d) for d in b] for c in b] for a in b]
    points = []
    for y in range(1,16):
        x = app(W,y)
        m = [sum((sum((x >> i & 1)*tensor[i][j][k] for i in range(8))%2) << k for k in range(8)) for j in range(8)]
        rank = G.rank(m)
        physical = G.matrix(x)
        type_ = 'REG' if rank == 6 else 'SEM' if G.mul(physical,physical) == physical else 'FLAG'
        assert rank in (4,6)
        points.append({'W_input':y,'physical_input':x,'contraction_rows':m,'rank':rank,'type':type_})
    r4 = [p['W_input'] for p in points if p['rank'] == 4]
    reg = [p['W_input'] for p in points if p['rank'] == 6]
    assert r4 == [1,2,3,4,5,8,10,12,15] and reg == [6,7,9,11,13,14]
    assert G.span(W) == {app(W,y) for y in range(16)} and G.rank(W) == 4
    parity_cases,contradictions = [],[]
    for p in range(16):
        minimum = []
        for x in range(1,16):
            lower = 7 if x in r4 else 6
            minimum.append(lower + ((G.dot(p,x)-lower) % 2))
        total = sum(minimum)
        assert total >= 104
        record = {'parity_covector':p,'minimum_weights':minimum,'minimum_sum':total}
        if total == 104:
            assert p in reg
            w = [0]+minimum
            numerators = [-sum((-1 if G.dot(q,x) else 1)*w[x] for x in range(16)) for q in range(1,16)]
            bad_q = next(q for q in range(1,16) if numerators[q-1] % 8 != 0)
            assert numerators[bad_q-1] == 4
            record['forced_equality_weights'] = w
            record['multiplicity_numerator_q'] = bad_q
            record['multiplicity_numerator'] = 4
            contradictions.append(record)
        else:
            assert total > 104
        parity_cases.append(record)
    assert len(contradictions) == 6
    # Each nonzero column is one at eight inputs. Signed weight sums
    #recover its multiplicity times eight. These are integer identities.
    identities = []
    for a,q in product(range(1,16),repeat=2):
        value = -sum((-1 if G.dot(q,x) else 1)*G.dot(a,x) for x in range(16))
        assert value == (8 if a == q else 0)
        identities.append({'column':a,'frequency':q,'signed_sum':value})
    assert all(sum(G.dot(a,x) for x in range(1,16)) == 8 for a in range(1,16))
    control = json.loads(CONTROL.read_text())
    assert control['shape'] == [4,7,7] and len(control['terms']) == 13
    terms = [(a,app(OPPOSITE_LIFT,c),app(OPPOSITE_LIFT,d)) for a,c,d in control['terms']]
    assert all(0 < a < 16 for a,_,_ in terms)
    for i,j,k in product(range(4),range(8),range(8)):
        actual = sum((W[i] >> h & 1)*tensor[h][j][k] for h in range(8)) % 2
        reconstructed = sum((a >> i & 1)*(c >> j & 1)*(d >> k & 1) for a,c,d in terms) % 2
        assert actual == reconstructed
    columns = [a for a,_,_ in terms]
    weights = [sum(G.dot(a,x) for a in columns) for x in range(1,16)]
    assert all(weights[p['W_input']-1] >= p['rank'] for p in points)
    low_r4 = [x for x in r4 if weights[x-1] <= 6]
    assert low_r4 and weights[12-1] == 4
    data = {'scope':'Binary selected thirteen-live flag-centralizer branch; necessary local low-direction cut only',
            'W_basis':W,'actual_W_point_table':points,'rank4_W_inputs':r4,'regular_W_inputs':reg,
            'nonzero_column_count':13,'total_weight_identity':104,
            'parity_cases':parity_cases,'integer_multiplicity_identities':identities,
            'positive_control_source_sha256':G.sha(CONTROL),'positive_control_W_columns':columns,
            'positive_control_weights':weights,'positive_control_rank4_inputs_weight_at_most6':low_r4,
            'positive_control_restricted_tensor_cells':256,'formalization_pending':True,
            'near5_exclusion_claim':False,'global_rank_claim':False}
    path = HERE/'data.json'
    if path.exists(): assert json.loads(path.read_text()) == data
    else: path.write_text(json.dumps(data,indent=2)+'\n')
    report = {'status':'FLAG_CENTRALIZER13_FORCED_LOCAL_RANK4_WEIGHT_LE6_PASS',
              'W_points':15,'rank4_points':9,'regular_points':6,'parity_cases':16,
              'total_weight_contradictions':10,'integer_multiplicity_contradictions':6,
              'signed_column_identities':225,'positive_control_tensor_cells':256,
              'positive_control_low_rank4_inputs':low_r4,'positive_control_sem_input12_weight':4,
              'data_sha256':G.sha(path),'source_sha256':G.sha(Path(__file__)),
              'seconds':time.monotonic()-started,'solver_calls':0,'global_interval':[18,19]}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__': main()
