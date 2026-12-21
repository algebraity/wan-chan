"""Independent six-cover, homogeneous square and hybrid leaf replay.

Only owned tensor-array and polynomial helpers are imported. No analytic
generator, verifier, row-reduction algorithm or solver is used.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
from functools import lru_cache
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
DATA_SHA = 'a7a629a91f204ce4371482ab0d6a67379f05afd00dea0f75578c7fcd361ecec3'
COVER_SHA = 'e9965bfe71a67cea011c28c26d44215d7bd22c30af7871e0d08e10feeab24130'
SOURCE_SHA = '4af31c5bd7c5b3428811ee73608442e3b19acdcb9c30f979d0e9a1fbacc3bf0b'
spec = importlib.util.spec_from_file_location('OwnedMinorAudit', HERE.parent/'six_low_rankone_minor_obstruction18/independent_audit.py')
N = importlib.util.module_from_spec(spec)
spec.loader.exec_module(N)
F,C = N.F,N.C

def covered_kernel(rows,rref,n,counts):
    free = [i for i in range(n) if i not in {r['coefficient_mask'].bit_length()-1 for r in rref}]
    return N.kernel_cover(rows,rref,n,free,counts)

def affine_hint(slots,entries,m,hints):
    """Expand selected ordinary affine minors; their XOR is exactly one."""
    labels = [(slot['slot'],a,b,c,e) for slot in slots
              for a,b in combinations(range(len(slot['domain_basis'])),2)
              for c,e in combinations(range(len(slot['domain_basis'])),2)]
    N.indices(hints,len(labels))
    assert hints
    monomials = [()] + [(i,) for i in range(m)] + [(i,i) for i in range(m)] + list(combinations(range(m),2))
    positions = {monomial:i for i,monomial in enumerate(monomials)}
    @lru_cache(None)
    def multiply(a,b):
        polynomial = 0
        for i in N.support(a):
            for j in N.support(b):
                monomial = tuple(sorted(z-1 for z in (i,j) if z))
                polynomial ^= 1 << positions[monomial]
        return polynomial
    out = 0
    for index in hints:
        t,a,b,c,e = labels[index]
        slot = slots[t]
        d = len(slot['domain_basis'])
        ids = slot['coefficient_parameter_indices']
        out ^= multiply(entries[ids[a*d+c]],entries[ids[b*d+e]])
        out ^= multiply(entries[ids[a*d+e]],entries[ids[b*d+c]])
    assert out == 1
    # The contradiction is an ordinary polynomial identity, with no use
    # of z_i^2=z_i and no evaluation of binary parameter assignments.
    return False

def main():
    started = time.monotonic()
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    assert C.sha(HERE/'six_cover.json') == COVER_SHA
    data = json.loads((HERE/'data.json').read_text())
    cover = json.loads((HERE/'six_cover.json').read_text())['code_six_covers']
    canonical_path = HERE.parent/'triangle_free_min6_equivalence18/data.json'
    assert data['dependencies'] == {'minor_helper':C.sha(HERE.parent/'six_low_rankone_minor_obstruction18/verify.py'),
                                    'canonical_codes':C.sha(canonical_path),'six_cover':COVER_SHA}
    assert data['raw_square_reduction_used_in_homogeneous_rounds'] is False
    assert data['affine_minor_leaves_use_explicit_F2_square_reduction'] is False
    assert data['all_affine_selected_xors_are_ordinary_constant_one'] is True
    codes = json.loads(canonical_path.read_text())['canonical_codes']
    assert len(codes) == len(cover) == 2
    counts = Counter()
    low,rep_keys = [],set()
    for ci,code in enumerate(codes):
        q,rows = code['factor_columns'],code['generator_rows']
        assert len(q) == 18 and len(rows) == 8 and C.rank(q) == 8
        assert rows == [sum((a >> i & 1) << t for t,a in enumerate(q)) for i in range(8)]
        words = [sum(C.dot(a,x) << t for t,a in enumerate(q)) for x in range(256)]
        assert all(F.app(rows,x) == words[x] for x in range(256))
        y = [x for x in range(1,256) if words[x].bit_count() == 6]
        assert len(y) == (19 if ci == 0 else 20)
        low.append(set(y))
        record = cover[ci]
        assert record['code_index'] == ci
        representatives = [tuple(e) for e in record['representatives']]
        representative_set = set(representatives)
        possible = set(combinations(y,6))
        assert len(representatives) == len(set(representatives)) == (443 if ci == 0 else 138)
        assert set(representatives) <= possible
        maps = record['six_maps']
        assert len(maps) == len(possible) == (27132 if ci == 0 else 38760)
        assert {tuple(m['source_six']) for m in maps} == possible
        for transport in maps:
            h,pi = transport['input_linear_images'],transport['coordinate_permutation']
            assert len(h) == 8 and all(0 < a < 256 for a in h) and C.rank(h) == 8
            assert len(pi) == 18 and sorted(pi) == list(range(18))
            assert tuple(sorted(F.app(h,x) for x in transport['source_six'])) == tuple(transport['representative_six']) in representative_set
            for x in (1 << i for i in range(8)):
                assert sum((words[x] >> j & 1) << pi[j] for j in range(18)) == words[F.app(h,x)]
                counts['basis_word_transport_identities'] += 1
            counts['literal_subset_maps'] += 1
        rep_keys |= {(ci,e) for e in representatives}
    case_keys = [(r['code_index'],tuple(r['exceptional_six'])) for r in data['cases']]
    assert len(case_keys) == len(set(case_keys)) == len(rep_keys) == 581
    assert set(case_keys) == rep_keys
    reports = []
    for number,case in enumerate(data['cases'],1):
        ci = case['code_index']
        q = codes[ci]['factor_columns']
        e = case['exceptional_six']
        assert e == sorted(e) and len(e) == len(set(e)) == 6 and set(e) <= low[ci]
        slots = case['slots']
        assert len(slots) == 18
        tensors,eqcols = [],[]
        for t,slot in enumerate(slots):
            assert slot['slot'] == t
            active = [x for x in low[ci]-set(e) if C.dot(q[t],x)]
            db = slot['domain_basis']
            assert all(0 < b < 256 for b in db) and len(db) == C.rank(db)
            assert C.span(db) == {b for b in range(256) if all(C.dot(b,x) == 0 for x in active)}
            ids = []
            for b,c in product(db,repeat=2):
                ids.append(len(tensors))
                tensor,equations = F.elementary(q[t],b,c)
                tensors.append(tensor)
                eqcols.append(equations)
            assert slot['coefficient_parameter_indices'] == ids
            counts['slot_domains_reconstructed'] += 1
        source_rows = F.source_rows(eqcols)
        kernel = covered_kernel(source_rows,case['source_rref_certificates'],len(tensors),counts)
        last_basis,last_linear = None,None
        for round_ in case['square_rounds']:
            assert len(kernel) == round_['parameter_dimension']
            minors,labels,order = N.reconstruct_minors(slots,kernel,len(tensors))
            assert len(minors) == round_['minor_count']
            linear = []
            for cert in round_['pure_square_rows']:
                ids = N.indices(cert['source_minor_indices'],len(minors))
                target = cert['coefficient_mask']
                assert 0 < target < (1 << len(kernel)) and F.xor(minors[i] for i in ids) == target
                linear.append(target)
                counts['homogeneous_square_hints'] += 1
            assert linear
            next_kernel = covered_kernel(linear,round_['linear_rref_certificates'],len(kernel),counts)
            last_basis,last_linear = [F.app(tensors,k) for k in kernel],linear
            kernel = [F.app(kernel,k) for k in next_kernel]
            counts['raw_minor_reconstructions'] += len(minors)
        image = [F.app(tensors,k) for k in kernel]
        case_report = {'code_index':ci,'exceptional_six':e,'method':case['method']}
        if case['method'] == 'DIRECT_RADICAL':
            x,w = case['contraction_input'],case['radical_basis']
            premise = case['rank_premise']
            assert 0 < x < 256 and len(w) == C.rank(w) and all(0 < v < 256 for v in w)
            if premise == 'retained6':
                assert x in low[ci]-set(e) and len(w) >= 3
            else:
                assert premise == 'minimum4' and len(w) >= 5
            certs = case['entry_certificates']
            assert len(certs) == 8*len(w)
            assert {(r['matrix_row'],r['radical_vector']) for r in certs} == set(product(range(8),w))
            preimage = last_basis if last_basis is not None else tensors
            linear = last_linear if last_linear is not None else [r['coefficient_mask'] for r in case['source_rref_certificates']]
            matrices = [F.contraction(t,x) for t in preimage]
            for cert in certs:
                row,v = cert['matrix_row'],cert['radical_vector']
                target = sum(C.dot(matrix[row],v) << j for j,matrix in enumerate(matrices))
                ids = N.indices(cert['source_indices'],len(linear))
                assert target == cert['coefficient_mask'] == F.xor(linear[i] for i in ids)
                counts['direct_entry_certificates'] += 1
            assert all(C.dot(row,v) == 0 for tensor in image for row in F.contraction(tensor,x) for v in w)
            counts['direct_radical_cases'] += 1
            counts['direct_'+premise+'_cases'] += 1
            case_report.update({'input':x,'premise':premise,'radical_dimension':len(w)})
        else:
            assert case['method'] == 'BINARY_IMAGE_LEAF'
            tb,coords = case['tensor_image_basis'],case['tensor_image_coordinates']
            assert len(tb) == C.rank(tb) <= 12 and all(0 < t < (1 << 512) for t in tb)
            assert len(coords) == len(image) and all(type(z) is int and 0 <= z < (1 << len(tb)) for z in coords)
            assert all(F.app(tb,z) == tensor for tensor,z in zip(image,coords))
            leaves = case['binary_leaf']
            assert [r['image_coordinates'] for r in leaves] == list(range(1 << len(tb)))
            affine = any(r['kind'] == 'AFFINE_MINOR_CONTRADICTION' for r in leaves)
            if affine:
                tensor_rows = F.source_rows(tensors,512)
                affine_kernel = covered_kernel(tensor_rows,case['full_tensor_rref_certificates'],len(tensors),counts)
                counts['full_tensor_rref_rows'] += len(case['full_tensor_rref_certificates'])
            for leaf in leaves:
                tensor = F.app(tb,leaf['image_coordinates'])
                if leaf['kind'] == 'AFFINE_MINOR_CONTRADICTION':
                    base = leaf['particular_coefficient_mask']
                    assert type(base) is int and 0 <= base < (1 << len(tensors)) and F.app(tensors,base) == tensor
                    entries = [(base >> j & 1) | sum((k >> j & 1) << (i+1) for i,k in enumerate(affine_kernel)) for j in range(len(tensors))]
                    reduced = affine_hint(slots,entries,len(affine_kernel),leaf['minor_indices'])
                    counts['affine_minor_hints'] += 1
                    counts['selected_affine_minors'] += len(leaf['minor_indices'])
                    counts['affine_hints_requiring_binary_square_identity'] += reduced
                else:
                    x = leaf['input']
                    assert 0 < x < 256
                    matrix = F.contraction(tensor,x)
                    if leaf['rank_premise'] == 'retained6':
                        assert x in low[ci]-set(e)
                        threshold = 3
                    else:
                        assert leaf['rank_premise'] == 'minimum4'
                        threshold = 5
                    if leaf['kind'] == 'RADICAL':
                        w = leaf['radical_basis']
                        assert threshold <= len(w) == C.rank(w) <= 8 and all(0 < v < 256 for v in w)
                        assert all(C.dot(row,v) == 0 for row in matrix for v in w)
                        counts['binary_radical_witnesses'] += 1
                    else:
                        assert leaf['kind'] == 'RETAINED_RANK8' and leaf['rank_premise'] == 'retained6'
                        assert list(matrix) == leaf['matrix_rows'] and C.rank(matrix) == 8
                        counts['binary_retained_rank8_witnesses'] += 1
                    counts['binary_rank_witnesses'] += 1
            counts['binary_image_cases'] += 1
            counts['binary_image_candidates'] += len(leaves)
            case_report.update({'image_dimension':len(tb),'image_candidates':len(leaves)})
        counts['representative_cases'] += 1
        reports.append(case_report)
        if number % 64 == 0:
            print(json.dumps({'independent_cases_checked':number,'of':581}),flush=True)
    assert counts['literal_subset_maps'] == 65892 and counts['basis_word_transport_identities'] == 527136
    assert counts['representative_cases'] == 581 and counts['slot_domains_reconstructed'] == 10458
    assert counts['direct_radical_cases'] == 526 and counts['binary_image_cases'] == 55
    assert counts['affine_minor_hints'] == 381
    assert counts['affine_hints_requiring_binary_square_identity'] == 0
    assert counts['direct_retained6_cases'] == 261 and counts['direct_minimum4_cases'] == 265
    assert counts['raw_minor_reconstructions'] == 386376 and counts['homogeneous_square_hints'] == 8346
    assert counts['direct_entry_certificates'] == 20080 and counts['binary_image_candidates'] == 13124
    assert C.sha(HERE/'data.json') == DATA_SHA and C.sha(HERE/'verify.py') == SOURCE_SHA
    assert C.sha(HERE/'six_cover.json') == COVER_SHA
    result = {'status':'INDEPENDENT_COMPLETE_SIX_OMISSION_HYBRID_AUDIT_PASS',
              'data_sha256':DATA_SHA,'six_cover_sha256':COVER_SHA,'analytic_verifier_sha256':SOURCE_SHA,
              'independent_audit_sha256':C.sha(Path(__file__)),
              'independent_helper_sha256':C.sha(Path(N.__file__)),
              'counts':dict(counts),'case_reports':reports,'seconds':time.monotonic()-started,
              'all_six_subsets_and_unique_representative_cases_checked':True,
              'transport_basis_identity_and_invertibility_checked':True,
              'canonical_unit_free_coordinate_coverage_checked':True,
              'hint_uniqueness_and_bounds_checked':True,'direct_row_vector_sets_checked':True,
              'homogeneous_raw_squares_preserved':True,'affine_xors_ordinary_constant_one':True,
              'boolean_square_reduction_used':False,
              'field_scope':'complete theorem over F2; no field-extension classification claim',
              'selected_code_branch_rank4_low_count_lower_bound':7,
              'global_minimum6_assumed':False,'formalization_pending':True,
              'primary_files_unchanged':True,'solver_calls':0,'global_rank19_claim':False,'global_interval':[18,19]}
    (HERE/'independent_audit.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k != 'case_reports'},indent=2))

if __name__ == '__main__':
    main()
