"""Independent domain/minor chain and direct factor-coordinate radical replay."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent/'six_low_rankone_minor_obstruction18'
DATA_SHA = '3897d4169a3a6e59b0460ffa7fed689e41d709f0c8284c56d5b06e0a0939fb85'
SOURCE_SHA = '7114e5b5200be9e39886903b1d274de8acc34638fd27e2146c6b1e244953b889'
spec = importlib.util.spec_from_file_location('OwnedHomogeneousProof',PARENT/'independent_audit.py')
N = importlib.util.module_from_spec(spec)
spec.loader.exec_module(N)
F,C = N.F,N.C
EXPECTED = {(0,(1,6,11,12,18,21)):31,
            (1,(1,3,4,6,29,225)):254,
            (1,(1,3,4,29,44,225)):254}

def main():
    started = time.monotonic()
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    assert C.sha(PARENT/'data.json') == N.DATA_SHA
    parent_audit_sha = C.sha(PARENT/'independent_audit.py')
    data = json.loads((HERE/'data.json').read_text())
    assert data['parent_data_sha256'] == N.DATA_SHA
    assert data['parent_independent_audit_sha256'] == parent_audit_sha
    keys = [(r['code_index'],tuple(r['exceptional_inputs'])) for r in data['cases']]
    assert len(keys) == len(set(keys)) == 3 and set(keys) == set(EXPECTED)
    source = json.loads((PARENT/'data.json').read_text())
    cases = {(r['code_index'],tuple(r['exceptional_inputs'])):r for r in source['cases']}
    canonical = json.loads((HERE.parent/'triangle_free_min6_equivalence18/data.json').read_text())['canonical_codes']
    counts = Counter()
    reports = []
    for record in data['cases']:
        key = (record['code_index'],tuple(record['exceptional_inputs']))
        case = cases[key]
        q = canonical[key[0]]['factor_columns']
        assert q == case['code_columns'] and case['obstruction_kind'] == 'binary_tensor_image_leaf'
        y = {x for x in range(1,256) if sum(C.dot(a,x) for a in q) == 6}
        e = set(key[1])
        assert len(e) == 6 and e <= y
        factors, columns = [],[]
        assert len(case['slots']) == 18
        for t,slot in enumerate(case['slots']):
            assert slot['slot'] == t
            active = [x for x in y-e if C.dot(q[t],x)]
            db = slot['domain_basis']
            assert C.rank(db) == len(db)
            assert C.span(db) == {d for d in range(256) if all(C.dot(d,x) == 0 for x in active)}
            ids = []
            for b,c in product(db,repeat=2):
                ids.append(len(factors))
                factors.append((q[t],b,c))
                columns.append(F.elementary(q[t],b,c)[1])
            assert ids == slot['coefficient_parameter_indices']
        assert len(factors) == record['source_slot_tensor_generators']
        rows = F.source_rows(columns)
        kernel = N.kernel_cover(rows,case['source_rref_certificates'],len(factors),case['source_free_coordinates'],counts)
        for round_ in case['rounds']:
            assert kernel == round_['parameter_kernel_basis']
            minors,labels,monomials = N.reconstruct_minors(case['slots'],kernel,len(factors))
            assert minors == round_['minor_polynomials'] and labels == round_['minor_labels']
            assert monomials == round_['raw_monomial_order']
            linear = []
            for cert in round_['pure_square_rows']:
                indices = N.indices(cert['source_minor_indices'],len(minors))
                mask = cert['coefficient_mask']
                assert 0 < mask < (1 << len(kernel)) and F.xor(minors[i] for i in indices) == mask
                linear.append(mask)
                counts['square_only_xor_certificates_replayed'] += 1
            next_kernel = N.kernel_cover(linear,round_['linear_rref_certificates'],len(kernel),round_['linear_free_coordinates'],counts)
            assert next_kernel == round_['linear_kernel_basis']
            kernel = [F.app(kernel,k) for k in next_kernel]
            counts['unreduced_minors_reconstructed'] += len(minors)
        assert kernel == case['final_kernel_basis']
        assert len(kernel) == record['final_parameter_tensor_generators']
        x,w = record['contraction_input'],record['common_radical_basis']
        assert x == EXPECTED[key] and 0 < x < 256
        assert len(w) == C.rank(w) == 6 and len(C.span(w)) == 64
        assert all(0 < v < 256 for v in w)
        for k in kernel:
            assert 0 <= k < (1 << len(factors))
            for v in w:
                # Directly evaluate T(x,-,v) from factor coordinates. This
                # does not construct or contract the parent's packed tensor.
                middle_covector = 0
                for i in N.support(k):
                    a,b,c = factors[i]
                    if C.dot(a,x) and C.dot(c,v):
                        middle_covector ^= b
                assert middle_covector == 0
                counts['zero_scalar_radical_entries'] += 8
        counts['source_domain_generators'] += len(factors)
        counts['final_parameter_generators'] += len(kernel)
        reports.append({'code_index':key[0],'omitted_inputs':list(key[1]),'nonzero_contraction_input':x,
                        'common_radical_basis':w,'radical_dimension':6,'forced_rank_upper_bound':2})
    assert counts['source_domain_generators'] == 834 and counts['final_parameter_generators'] == 129
    assert counts['zero_scalar_radical_entries'] == 6192
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    assert C.sha(PARENT/'data.json') == N.DATA_SHA
    report = {'status':'INDEPENDENT_THREE_FIELD_GENERIC_COMMON_RADICALS_PASS',
              'data_sha256':DATA_SHA,'verifier_sha256':SOURCE_SHA,
              'independent_audit_sha256':C.sha(Path(__file__)),
              'parent_data_sha256':N.DATA_SHA,'parent_independent_audit_sha256':parent_audit_sha,
              'counts':dict(counts),'cases':reports,'parent_homogeneous_chain_independently_replayed':True,
              'binary_tensor_image_enumeration_used':False,'raw_squares_boolean_reduced':False,
              'field_scope':'all characteristic-two fields with the fixed binary factors and contraction premises',
              'primary_files_unchanged':True,'solver_calls':0,'formalization_pending':True,
              'global_rank_claim':False,'complete_six_exception_cover_claim':False,
              'seconds':time.monotonic()-started}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__':
    main()
