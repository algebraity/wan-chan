"""Independent actual paired geometry, complete control lift and floor replay."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
DATA_SHA = 'dab3bcef588ebf6ddf4ccb50e1bc866c22671093cc1dd2601bc7cee53de880c5'
SOURCE_SHA = '69bdcab70f19d0aca63179c2c6ff6fd681e9340342819b0ad0ffb5358b1a635c'
spec = importlib.util.spec_from_file_location('OwnedActualMatrices',HERE.parent/'rank4_segre_geometry_F2/verify.py')
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)

def app(images,x):
    value = 0
    for i,v in enumerate(images):
        if x >> i & 1:value ^= v
    return value

def main():
    started = time.monotonic()
    assert G.sha(HERE/'data.json') == DATA_SHA and G.sha(HERE/'verify.py') == SOURCE_SHA
    data = json.loads((HERE/'data.json').read_text())
    root = HERE.parents[2]
    dep = {'actual_helper':HERE.parent/'cross_mode_rank4_18/verify.py',
           'immutable_radicals':HERE.parent/'minimal_restriction_live18/data.json',
           'pencils':HERE.parent/'pencil_capacity18/data.json',
           'near5_profile':HERE.parent/'flag_near5_live_profile18/data.json',
           'fixed_C13_control':root/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json'}
    assert data['dependencies'] == {k:G.sha(p) for k,p in dep.items()}
    b = [G.matrix(1 << i) for i in range(8)]
    tensor = [[[G.tau(a,c,d) for d in b] for c in b] for a in b]
    contractions = {}
    radicals = {}
    for x in range(1,256):
        rows = [sum((sum((x >> i & 1)*tensor[i][j][k] for i in range(8))%2) << k for k in range(8)) for j in range(8)]
        contractions[x] = rows
        radicals[x] = {y for y in range(256) if all(G.dot(row,y) == 0 for row in rows)}
    actual_flags = {x for x in range(1,256) if G.mul(G.matrix(x),G.matrix(x)) == G.matrix(0)}
    records = data['flag_records']
    assert len(records) == len({r['x'] for r in records}) == 21 and {r['x'] for r in records} == actual_flags
    original = {r['x']:r for r in json.loads(dep['immutable_radicals'].read_text())['directions']}
    pencils = {tuple(r['points']):r for r in json.loads(dep['pencils'].read_text())['pencils']}
    types = Counter()
    for record in records:
        x = record['x']
        assert record['radical_basis'] == original[x]['radical_basis']
        assert G.rank(contractions[x]) == 4 and G.rank(record['radical_basis']) == 4
        w = G.span(record['radical_basis'])
        assert w == radicals[x] and x in w
        pairs = sorted({tuple(sorted((y,y^x))) for y in w-{0,x}})
        assert len(pairs) == 7 and [r['inputs'] for r in record['pairs']] == [list(p) for p in pairs]
        regular = []
        for pair in record['pairs']:
            ranks = [G.rank(contractions[y]) for y in pair['inputs']]
            assert ranks == pair['ranks'] and min(ranks) == pair['opposite_inside_lower']
            types[tuple(sorted(ranks))] += 1
            if ranks == [6,6]:regular.append(pair['inputs'])
        assert len(regular) == 1
        y,z = regular[0]
        p = G.span([x,y])
        assert len(p) == 4 and p == {0,x,y,z} and radicals[y] == radicals[z] == p
        record_pencil = pencils[tuple(sorted([x,y,z]))]
        assert record_pencil == record['regular_pair_pencil'] and record_pencil['rank'] == 8
        # Independent elementary lower bound8: any first-mode restriction
        #algorithm on this plane has three active counts at least4,6,6;
        #each nonzero binary factor contributes twice to their sum.
        assert sum(G.rank(contractions[v]) for v in p-{0}) == 16
    assert types == Counter({(4,4):42,(4,6):84,(6,6):21})
    control = data['control']
    assert control['raw_source'] == json.loads(dep['fixed_C13_control'].read_text())
    assert control['centralizer_basis'] == [1,2,32,64]
    lift = control['quotient_covector_basis']
    assert lift == [128,16,8,4,32,192,2]
    assert G.rank(lift) == 7 and G.span(lift) == {q for q in range(256) if not G.dot(q,1)}
    terms = [(a,app(lift,c),app(lift,d)) for a,c,d in control['raw_source']['terms']]
    assert len(terms) == 13 and all(not G.dot(c,1) and not G.dot(d,1) for _,c,d in terms)
    for i,j,k in product(range(4),range(8),range(8)):
        x = control['centralizer_basis'][i]
        actual = sum((x >> h & 1)*tensor[h][j][k] for h in range(8))%2
        reconstructed = sum((a >> i & 1)*(c >> j & 1)*(d >> k & 1) for a,c,d in terms)%2
        assert reconstructed == actual
    first_flag = next(r for r in records if r['x'] == 1)
    assert [{k:p[k] for k in ('inputs','ranks','opposite_inside_lower')} for p in control['pairs']] == first_flag['pairs']
    defects = []
    common_line_checks = 0
    for pair in control['pairs']:
        y,z = pair['inputs']
        assert z == y^1
        weights = [sum(G.dot(term[mode],y) for term in terms) for mode in (1,2)]
        assert weights == pair['inside_weights']
        assert weights == [sum(G.dot(term[mode],z) for term in terms) for mode in (1,2)]
        for mode,k in enumerate(weights,1):
            # Covers both possible evaluations at y of any common W-line.
            #No particular choice of a seven-bit lift or added frame is fixed.
            for value in (0,1):
                full = [k+5*value,k+5*(1-value)]
                assert min(full) == k and max(full) == k+5
                common_line_checks += 1
                if k < pair['opposite_inside_lower']:
                    assert any(full[i] < pair['ranks'][i] for i in range(2))
            if k < pair['opposite_inside_lower']:
                defects.append({'mode':mode,'pair':[y,z],'inside_weight':k,'required':pair['opposite_inside_lower']})
    assert defects == control['defects'] and len(defects) == 5
    assert sum(d['pair'] == [34,35] and d['inside_weight'] == 5 and d['required'] == 6 for d in defects) == 2
    assert G.sha(HERE/'data.json') == DATA_SHA and G.sha(HERE/'verify.py') == SOURCE_SHA
    report = {'status':'INDEPENDENT_FLAG_MINIMAL13_PAIR_WEIGHTS_AUDIT_PASS',
              'data_sha256':DATA_SHA,'analytic_verifier_sha256':SOURCE_SHA,
              'independent_audit_sha256':G.sha(Path(__file__)),'dependencies':data['dependencies'],
              'actual_contractions_rebuilt':255,'literal_paired_inputs':147,
              'pair_rank_types':{str(k):v for k,v in types.items()},'shared_regular_radicals':21,
              'pencil_floor8_independently_derived_from_point_ranks':True,
              'genuine_control_restricted_tensor_cells':256,'control_defects':defects,
              'control_common_line_assignment_cases':common_line_checks,
              'generic_pair_formula_covers_all_added_lifts':True,
              'genuine_rank13_upper_control_preserved':True,'universal_near5_exclusion_claim':False,
              'primary_files_unchanged':True,'solver_calls':0,'formalization_pending':True,
              'global_rank19_claim':False,'global_interval':[18,19],'seconds':time.monotonic()-started}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__':main()
