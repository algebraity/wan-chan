"""Independent affine tensor-map and ordinary minor-XOR replay; no solver."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
from functools import lru_cache
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
DATA_SHA = '927f7e1045aea81cd94e9806fbc87b12041f9c2eff60105634f77d8bf4c76712'
SOURCE_SHA = 'a639dee152d9738e97ad6113bc56d29a86d3cc910ffb0739f2a245df13c9f7e3'
spec = importlib.util.spec_from_file_location('IndependentHomogeneousAudit', HERE.parent/'six_low_rankone_minor_obstruction18/independent_audit.py')
N = importlib.util.module_from_spec(spec)
spec.loader.exec_module(N)
F, C = N.F, N.C

def affine_minors(slots, entries, m):
    monomials = [()] + [(i,) for i in range(m)] + [(i,i) for i in range(m)] + list(combinations(range(m),2))
    positions = {monomial:i for i,monomial in enumerate(monomials)}
    @lru_cache(None)
    def multiply(left,right):
        result = 0
        for i in N.support(left):
            for j in N.support(right):
                # Bit zero represents the constant; every positive bit
                # represents one variable. Repeated variables stay square.
                pair = tuple(sorted(k-1 for k in (i,j) if k != 0))
                result ^= 1 << positions[pair]
        return result
    minors,labels = [],[]
    for slot in slots:
        d = len(slot['domain_basis'])
        matrix = [entries[i] for i in slot['coefficient_parameter_indices']]
        for a,b in combinations(range(d),2):
            for c,e in combinations(range(d),2):
                minors.append(multiply(matrix[a*d+c],matrix[b*d+e]) ^
                              multiply(matrix[a*d+e],matrix[b*d+c]))
                labels.append([slot['slot'],a,b,c,e])
    return minors,labels,[list(x) for x in monomials]

def main():
    start = time.monotonic()
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    data = json.loads((HERE/'data.json').read_text())
    positive_path = HERE.parent/'code19_six_relaxed_gl8_equivalence18/input.json'
    helper_path = HERE.parent/'six_low_rankone_minor_obstruction18/verify.py'
    assert data['dependencies'] == {'minor_helper':C.sha(helper_path),'gl8_positive_input':C.sha(positive_path)}
    positive = json.loads(positive_path.read_text())['explicit_tensor_maps']
    canonical = json.loads((HERE.parent/'triangle_free_min6_equivalence18/data.json').read_text())['canonical_codes'][0]
    q = data['code_columns']
    assert q == canonical['factor_columns'] and len(q) == 18
    e = data['exceptional_inputs']
    assert e == [6,11,35,36,98,113]
    y = [x for x in range(1,256) if sum(C.dot(a,x) for a in q) == 6]
    assert len(y) == 19 and set(e) <= set(y)
    assert len(data['slots']) == 18
    counts = Counter()
    tensors = []
    for t,slot in enumerate(data['slots']):
        assert slot['slot'] == t
        active = [x for x in y if x not in e and C.dot(q[t],x)]
        db = slot['domain_basis']
        assert all(0 < b < 256 for b in db) and C.rank(db) == len(db)
        assert C.span(db) == {b for b in range(256) if all(C.dot(b,x) == 0 for x in active)}
        ids = []
        for b,c in product(db,repeat=2):
            ids.append(len(tensors))
            tensors.append(F.elementary(q[t],b,c)[0])
        assert ids == slot['coefficient_parameter_indices']
        counts['domains_reconstructed'] += 1
    assert len(tensors) == 270
    rows = F.source_rows(tensors,512)
    kernel = N.kernel_cover(rows,data['full_tensor_map_rref_certificates'],270,
                            data['full_tensor_map_free_coordinates'],counts)
    assert kernel == data['full_tensor_map_kernel_basis'] and len(kernel) == 29
    assert len(data['full_tensor_map_rref_certificates']) == 241
    expected_masks = {3585327,3650877,3650863,3460074,2455265,2584935}
    assert len(positive) == len(data['cases']) == len(expected_masks) == 6
    assert {c['parameter_mask'] for c in positive} == expected_masks
    assert {c['source_parameter_mask'] for c in data['cases']} == expected_masks
    controls = {c['parameter_mask']:c for c in positive}
    assert len(controls) == 6
    reports = []
    for case in data['cases']:
        mask = case['source_parameter_mask']
        tensor = case['tensor']
        assert tensor == controls[mask]['source_tensor_integer'] and 0 < tensor < (1 << 512)
        base = case['particular_coefficient_mask']
        assert type(base) is int and 0 <= base < (1 << 270)
        assert F.app(tensors,base) == tensor
        assert all(C.dot(row,base) == (tensor >> i & 1) for i,row in enumerate(rows))
        entry_forms = [(base >> j & 1) | sum((k >> j & 1) << (i+1) for i,k in enumerate(kernel)) for j in range(270)]
        assert entry_forms == case['affine_entry_masks']
        minors,labels,order = affine_minors(data['slots'],entry_forms,29)
        assert len(minors) == 948 and minors == case['raw_affine_minor_polynomials']
        assert labels == data['minor_labels'] and order == data['raw_affine_monomial_order']
        hints = N.indices(case['contradiction_minor_indices'],len(minors))
        assert hints and F.xor(minors[i] for i in hints) == 1
        # Reconstruct each relaxed slot's entire 8x8 matrix directly from
        # its ordered domain coefficients, without an outer rank-one claim.
        matrices = []
        for slot in data['slots']:
            db = slot['domain_basis']
            d = len(db)
            ids = slot['coefficient_parameter_indices']
            matrices.append([F.xor(((b >> j & 1)*c) for a,b in enumerate(db) for z,c in enumerate(db)
                                   if base >> ids[a*d+z] & 1) for j in range(8)])
        assert matrices == case['particular_slot_matrix_rows']
        full = [sum(C.dot(q[t],1 << i)*(matrices[t][j] >> k & 1) for t in range(18)) % 2
                for i,j,k in product(range(8),repeat=3)]
        assert sum(bit << i for i,bit in enumerate(full)) == tensor
        counts['raw_affine_minors_reconstructed'] += len(minors)
        counts['particular_slot_matrices_reconstructed'] += len(matrices)
        counts['particular_tensor_cells_checked'] += 512
        counts['constant_one_polynomial_certificates'] += 1
        reports.append({'source_parameter_mask':mask,'raw_minor_count':len(minors),
                        'distinct_bounded_minor_hints':len(hints),'polynomial_xor_rhs':1})
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    result = {'status':'INDEPENDENT_SIX_FIXED_TARGET_RAW_MINOR_AUDIT_PASS',
              'data_sha256':DATA_SHA,'analytic_verifier_sha256':SOURCE_SHA,
              'independent_audit_sha256':C.sha(Path(__file__)),
              'independent_kernel_helper_sha256':C.sha(Path(N.__file__)),
              'dependency_sha256':data['dependencies'],'counts':dict(counts),'targets':reports,
              'tensor_map_rank':241,'affine_preimage_dimension':29,
              'full_free_coordinate_affine_cover_checked':True,
              'six_unique_target_labels_checked':True,'all_minor_hint_bounds_and_uniqueness_checked':True,
              'ordinary_polynomial_constant_one_checked':True,'square_reduction_used':False,
              'field_scope':'any characteristic-two field, with these fixed binary factors/domains/targets',
              'primary_files_unchanged':True,'no_solver':True,'formalization_pending':True,
              'global_rank19_claim':False,'global_interval':[18,19],'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))

if __name__ == '__main__':
    main()
