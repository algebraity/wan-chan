"""Independent read-only replay of twelve homogeneous minor obstructions.

Analytic generators, polynomial routines and Gaussian elimination are not
imported. Elementary 512-entry tensor arrays come from prior owned audits.
Canonical free-coordinate identities certify all linear-solution coverage.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
from functools import lru_cache
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
DATA_SHA = 'f0f620852f51b771d4b9fbf15be8006a2ca0b7727f1ef86506a81ce25b36d931'
SOURCE_SHA = 'ff49a959e833250bca9e58c0d9413309543a98cc476d7cc8bda8586240c9063f'
spec = importlib.util.spec_from_file_location('IndependentTensorHelpers', HERE.parent/'five_low_rank4_obstruction18/independent_audit.py')
F = importlib.util.module_from_spec(spec)
spec.loader.exec_module(F)
C = F.C

EXPECTED_CASES = {
    (0, (1,6,11,12,18,21)): 'binary_tensor_image_leaf',
    (0, (6,11,35,36,98,113)): 'direct_retained_radical',
    (0, (6,11,35,36,162,168)): 'direct_retained_radical',
    (0, (6,24,64,113,141,162)): 'direct_retained_radical',
    (0, (6,24,84,98,128,168)): 'direct_retained_radical',
    (1, (1,3,4,6,24,29)): 'direct_retained_radical',
    (1, (1,3,4,6,29,225)): 'binary_tensor_image_leaf',
    (1, (1,3,4,6,44,206)): 'direct_retained_radical',
    (1, (1,3,4,24,96,128)): 'direct_retained_radical',
    (1, (1,3,4,29,44,225)): 'binary_tensor_image_leaf',
    (1, (1,4,6,44,72,168)): 'direct_retained_radical',
    (1, (1,4,6,44,84,180)): 'direct_retained_radical',
}

def indices(values, size):
    assert len(values) == len(set(values))
    assert all(type(i) is int and 0 <= i < size for i in values)
    return values

def kernel_cover(rows, certificates, n, expected_free, counts):
    """A unit-pivot solution formula; no computed nullspace is trusted."""
    masks = []
    for cert in certificates:
        ids = indices(cert['source_row_indices'], len(rows))
        mask = cert['coefficient_mask']
        assert cert['rhs'] == 0 and 0 < mask < (1 << n)
        assert F.xor(rows[i] for i in ids) == mask
        masks.append(mask)
        counts['rref_xor_certificates'] += 1
    pivots = [mask.bit_length()-1 for mask in masks]
    assert len(pivots) == len(set(pivots))
    assert all((mask >> p & 1) == (i == j)
               for i, mask in enumerate(masks) for j, p in enumerate(pivots))
    free = [i for i in range(n) if i not in pivots]
    assert free == expected_free
    result = []
    for f in free:
        vector = 1 << f
        for mask, p in zip(masks, pivots):
            vector ^= (mask >> f & 1) << p
        result.append(vector)
    # Every source solution satisfies the derived unit-pivot equations,
    # hence is uniquely determined by these free coordinates. Conversely
    # each displayed unit-free vector satisfies every original equation.
    assert all(C.dot(row, vector) == 0 for row in rows for vector in result)
    assert all((vector >> f & 1) == (i == j)
               for i, vector in enumerate(result) for j, f in enumerate(free))
    counts['canonical_free_coordinate_vectors'] += len(result)
    return result

def support(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit

def reconstruct_minors(slots, kernel, source_count):
    dimension = len(kernel)
    monomials = [(i,i) for i in range(dimension)] + list(combinations(range(dimension),2))
    positions = {pair:i for i,pair in enumerate(monomials)}
    entries = [sum((vector >> j & 1) << i for i,vector in enumerate(kernel))
               for j in range(source_count)]
    @lru_cache(None)
    def multiply(left, right):
        # Equal indices contribute genuine squares; they are never
        # replaced by degree-one monomials, even for binary leaves.
        out = 0
        for a in support(left):
            for b in support(right):
                out ^= 1 << positions[(min(a,b),max(a,b))]
        return out
    polynomials, labels = [], []
    for slot in slots:
        d = len(slot['domain_basis'])
        matrix = [entries[j] for j in slot['coefficient_parameter_indices']]
        for a,b in combinations(range(d),2):
            for c,e in combinations(range(d),2):
                polynomials.append(multiply(matrix[a*d+c],matrix[b*d+e]) ^
                                   multiply(matrix[a*d+e],matrix[b*d+c]))
                labels.append([slot['slot'],a,b,c,e])
    return polynomials, labels, [list(m) for m in monomials]

def main():
    start = time.monotonic()
    assert C.sha(HERE/'data.json') == DATA_SHA
    assert C.sha(HERE/'verify.py') == SOURCE_SHA
    data = json.loads((HERE/'data.json').read_text())
    assert data['raw_quadratics_square_reduced'] is False
    assert data['boolean_square_reduction_used_in_direct_cases'] is False
    canonical = HERE.parent/'triangle_free_min6_equivalence18/data.json'
    analytic_helper = HERE.parent/'code19_tight_domain_obstruction18/verify.py'
    assert data['dependency_sha256'] == {'canonical_codes': C.sha(canonical),
                                        'intrinsic_helper': C.sha(analytic_helper)}
    codes = json.loads(canonical.read_text())['canonical_codes']
    actual_cases = [(r['code_index'],tuple(r['exceptional_inputs'])) for r in data['cases']]
    assert len(actual_cases) == len(set(actual_cases)) == 12
    assert set(actual_cases) == set(EXPECTED_CASES)
    counts, reports = Counter(), []
    for case in data['cases']:
        ci = case['code_index']
        q = codes[ci]['factor_columns']
        assert len(q) == 18 and all(0 < a < 256 for a in q)
        assert q == case['code_columns'] and C.rank(q) == 8
        y = [x for x in range(1,256) if sum(C.dot(a,x) for a in q) == 6]
        assert y == case['low_inputs'] and len(y) == (19 if ci == 0 else 20)
        e = case['exceptional_inputs']
        assert len(e) == len(set(e)) == 6 and e == sorted(e) and set(e) <= set(y)
        assert case['obstruction_kind'] == EXPECTED_CASES[(ci,tuple(e))]
        assert len(case['slots']) == 18
        tensors, equation_columns = [], []
        for t,slot in enumerate(case['slots']):
            assert slot['slot'] == t
            active = [x for x in y if x not in e and C.dot(q[t],x)]
            db = slot['domain_basis']
            assert all(0 < d < 256 for d in db) and C.rank(db) == len(db)
            domain = {d for d in range(256) if all(C.dot(d,x) == 0 for x in active)}
            assert C.span(db) == domain
            ids = []
            for b,c in product(db,repeat=2):
                ids.append(len(tensors))
                tensor,equations = F.elementary(q[t],b,c)
                tensors.append(tensor)
                equation_columns.append(equations)
            assert ids == slot['coefficient_parameter_indices']
            counts['slot_domains_reconstructed'] += 1
        rows = F.source_rows(equation_columns)
        assert len(rows) == 1088
        kernel = kernel_cover(rows,case['source_rref_certificates'],len(tensors),
                              case['source_free_coordinates'],counts)
        assert len(case['rounds']) == (2 if (ci,tuple(e)) == (0,(1,6,11,12,18,21)) else 1)
        last_tensor_basis = last_linear_rows = None
        for round_ in case['rounds']:
            assert kernel == round_['parameter_kernel_basis']
            minors,labels,order = reconstruct_minors(case['slots'],kernel,len(tensors))
            assert minors == round_['minor_polynomials'] and labels == round_['minor_labels']
            assert order == round_['raw_monomial_order']
            linear = []
            for cert in round_['pure_square_rows']:
                ids = indices(cert['source_minor_indices'],len(minors))
                target = cert['coefficient_mask']
                assert 0 < target < (1 << len(kernel))
                assert F.xor(minors[i] for i in ids) == target
                linear.append(target)
                counts['pure_square_xor_certificates'] += 1
            assert len(linear) == len(set(linear))
            next_kernel = kernel_cover(linear,round_['linear_rref_certificates'],len(kernel),
                                       round_['linear_free_coordinates'],counts)
            assert next_kernel == round_['linear_kernel_basis']
            last_tensor_basis = [F.app(tensors,k) for k in kernel]
            last_linear_rows = linear
            kernel = [F.app(kernel,k) for k in next_kernel]
            counts['raw_minor_polynomials'] += len(minors)
            counts['homogeneous_reduction_rounds'] += 1
        assert kernel == case['final_kernel_basis']
        image = [F.app(tensors,k) for k in kernel]
        report = {'code_index':ci,'exceptional_inputs':e,'kind':case['obstruction_kind'],
                  'source_coefficients':len(tensors),'source_free_dimension':len(case['source_free_coordinates']),
                  'final_free_dimension':len(kernel)}
        if case['obstruction_kind'] == 'direct_retained_radical':
            x,w = case['radical_input'],case['radical_basis']
            assert x in set(y)-set(e)
            assert 3 <= len(w) == C.rank(w) <= 8 and all(0 < v < 256 for v in w)
            certs = case['radical_entry_certificates']
            assert len(certs) == 8*len(w)
            assert {(z['matrix_row'],z['radical_vector']) for z in certs} == set(product(range(8),w))
            matrices = [F.contraction(t,x) for t in last_tensor_basis]
            for cert in certs:
                j,v = cert['matrix_row'],cert['radical_vector']
                target = sum(C.dot(matrix[j],v) << i for i,matrix in enumerate(matrices))
                ids = indices(cert['linear_row_indices'],len(last_linear_rows))
                assert target == cert['coefficient_mask'] == F.xor(last_linear_rows[i] for i in ids)
                counts['direct_radical_entry_certificates'] += 1
            assert all(C.dot(row,v) == 0 for t in image for row in F.contraction(t,x) for v in w)
            report.update({'retained_input':x,'radical_dimension':len(w),'forced_rank_upper_bound':8-len(w),
                           'field_scope':'every characteristic-two field with these fixed binary first factors'})
            counts['direct_cases'] += 1
        else:
            tb = case['final_tensor_image_basis']
            assert 0 < len(tb) == C.rank(tb) <= 3
            assert all(0 < t < (1 << 512) for t in tb)
            coords = case['tensor_image_coordinates']
            assert len(coords) == len(image) and all(type(z) is int and 0 <= z < (1 << len(tb)) for z in coords)
            assert all(F.app(tb,z) == t for t,z in zip(image,coords))
            leaves = case['binary_leaf']
            assert [l['image_coordinates'] for l in leaves] == list(range(1 << len(tb)))
            for leaf in leaves:
                t = F.app(tb,leaf['image_coordinates'])
                x,w = leaf['input'],leaf['radical_basis']
                assert 0 < x < 256 and 6 <= len(w) == C.rank(w) <= 8
                assert all(0 < v < 256 for v in w)
                assert all(C.dot(row,v) == 0 for row in F.contraction(t,x) for v in w)
                counts['binary_leaf_candidates'] += 1
            report.update({'binary_image_dimension':len(tb),'covered_binary_tensors':len(leaves),
                           'minimum_leaf_radical_dimension':min(len(l['radical_basis']) for l in leaves),
                           'field_scope':'F2 only'})
            counts['binary_cases'] += 1
        reports.append(report)
    assert counts['direct_cases'] == 9 and counts['binary_cases'] == 3
    assert counts['slot_domains_reconstructed'] == 216
    assert counts['raw_minor_polynomials'] == 12654
    assert counts['pure_square_xor_certificates'] == 214
    assert counts['direct_radical_entry_certificates'] == 264
    assert counts['binary_leaf_candidates'] == 16
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    result = {'status':'INDEPENDENT_TWELVE_CASE_MINOR_AUDIT_PASS','data_sha256':DATA_SHA,
              'analytic_verifier_sha256':SOURCE_SHA,'independent_audit_sha256':C.sha(Path(__file__)),
              'dependency_sha256':data['dependency_sha256'],
              'independent_helper_sha256':C.sha(Path(F.__file__)),
              'independent_array_helper_sha256':C.sha(Path(C.__file__)),
              'counts':dict(counts),'cases':reports,'seconds':time.monotonic()-start,
              'exact_case_set_checked':True,'exception_sets_six_distinct_low_inputs_checked':True,
              'direct_row_vector_coverage_checked_as_sets':True,'all_hint_bounds_and_uniqueness_checked':True,
              'canonical_free_coordinate_bijections_checked':True,'squares_not_boolean_reduced':True,
              'all_binary_leaf_radical_dimensions_at_least_six':True,
              'primary_files_unchanged':True,'no_solver':True,'formalization_pending':True,
              'global_rank19_claim':False,'complete_six_exception_cover_claim':False,'global_interval':[18,19]}
    (HERE/'independent_audit.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))

if __name__ == '__main__':
    main()
