"""Independent original five-column H code audit; never imports verify.py."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, json, time

H = Path(__file__).resolve().parent
P = H.parent
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def span(vs):
    s = {0}
    for v in vs: s |= {v ^ w for w in tuple(s)}
    return s
def xor(vs):
    r = 0
    for v in vs: r ^= v
    return r
def rank(vs): return len(span(vs)).bit_length() - 1

def main():
    st = time.monotonic()
    frozen = {f: sha(H / f) for f in ('data.json', 'verify.py', 'verification.json')}
    assert frozen['data.json'] == '5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271'
    assert frozen['verify.py'] == '987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f'
    d = json.loads((H / 'data.json').read_text())
    for name, pin in d['immutable_dependencies'].items():
        assert sha(H.parents[2] / name) == pin
    # Enumerate actual abstract full first columns, rather than code row pairs.
    # All full-rank maps F2^5 -> F2^3 realize every kernel, with GL3 fibres.
    fibres = Counter()
    reps = {}
    count = 0
    for cols in product(range(8), repeat=5):
        if rank(cols) != 3: continue
        count += 1
        kernel = tuple(w for w in range(32)
                       if xor(cols[i] for i in range(5) if w >> i & 1) == 0)
        assert len(kernel) == 4
        fibres[kernel] += 1
        reps.setdefault(kernel, cols)
    assert count == 26040 and len(fibres) == 155
    assert set(fibres.values()) == {168}
    admissible = {}
    census = Counter()
    active_checks = 0
    for code, cols in reps.items():
        nz = [w for w in code if w]
        if any(a == 0 for a in cols): continue
        if any(all(not (w >> i & 1) for w in code) for i in range(5)): continue
        assert not any(w.bit_count() == 1 for w in nz)
        a, b = nz[:2]
        typ = [(a >> i & 1) | ((b >> i & 1) << 1) for i in range(5)]
        assert all(typ)
        mult = sorted((typ.count(i) for i in range(1, 4)), reverse=True)
        weights = sorted(w.bit_count() for w in nz)
        if mult == [3, 2, 0]:
            word = next(w for w in nz if w.bit_count() == 2)
            ij = [i for i in range(5) if word >> i & 1]
            i, j = ij
            assert cols[i] == cols[j] != 0 and typ[i] == typ[j] != 0
            rec = dict(full_H_relation_code=list(code),
                abstract_selected_H_radical_basis_words=[a, b],
                abstract_selected_H_column_types=typ,
                sorted_selected_H_type_multiplicities=mult,
                three_nonzero_relation_weights=weights,
                outcome='EXACT_COMMON_FULL_A_COMMON_RADICAL_B_TWO_SLOT_ABSORPTION',
                equal_full_A_original_slots=ij,
                equal_nonzero_selected_B_restriction_type=typ[i])
            census['excluded_two_types'] += 1
        else:
            assert mult in ([3, 1, 1], [2, 2, 1])
            assert weights in ([2, 4, 4], [3, 3, 4])
            witnesses = []
            for word in nz:
                if word.bit_count() != 4: continue
                selected = [cols[i] for i in range(5) if word >> i & 1]
                assert rank(selected) == rank(cols) == 3
                sub = [w for w in code if w & ~word == 0]
                assert sub == [0, word]
                witnesses.append(dict(original_weight4_H_word=word,
                    active_full_AH_rank=3, active_relation_code=sub))
                active_checks += 1
            rec = dict(full_H_relation_code=list(code),
                abstract_selected_H_radical_basis_words=[a, b],
                abstract_selected_H_column_types=typ,
                sorted_selected_H_type_multiplicities=mult,
                three_nonzero_relation_weights=weights,
                outcome='RETAINED_ALL_THREE_TYPES',
                all_weight4_original_active_AH_rank3_witnesses=witnesses)
            census['retained_three_types'] += 1
        admissible[code] = rec
    assert len(admissible) == 35
    assert dict(census) == d['code_census'] == dict(excluded_two_types=10, retained_three_types=25)
    assert sorted(admissible.values(), key=lambda r:r['full_H_relation_code']) == d['all_complete_H_code_leaves']
    assert d['all155_two_dimensional_five_slot_codes_considered'] == 155
    assert d['full_support_no_unit_code_count'] == 35
    # Formal coefficient identity: duplicate commutative monomials cancel.
    monomials = [('a','b1','c1'), ('a','b2','c2'), ('a','b1','c1'),
                 ('a','b1','c2'), ('a','b1','c2'), ('a','b2','c2')]
    assert all(n % 2 == 0 for n in Counter(tuple(sorted(m)) for m in monomials).values())
    identities = []
    for a,b1,b2,c1,c2 in product(range(2), repeat=5):
        lhs = a*b1*c1 ^ a*b2*c2
        rhs = a*b1*(c1^c2) ^ a*(b1^b2)*c2
        assert lhs == rhs
        identities.append([a,b1,b2,c1,c2,lhs,rhs])
    assert identities == d['all32_full_two_slot_scalar_identities']
    assert d['zero_H_middle_point_word_retained'] is True
    assert d['selected_H_radical_rowspace_equals_full_AH_relation_code'] is True
    assert d['possible_nonzero_H_middle_point_weights'] == [2,3,4]
    assert {f:sha(H/f) for f in frozen} == frozen
    out = dict(status='INDEPENDENT_ORIGINAL_H5_FULL_RANK3_CODE_AND_ABSORPTION_PASS',
        subject_data_sha256=frozen['data.json'], subject_source_sha256=frozen['verify.py'],
        audit_source_sha256=sha(H/'independent_audit.py'),
        abstract_full_first_column_maps_examined=32768, full_rank_maps=26040,
        complete_kernel_codes=155, every_kernel_fibre_size=168,
        full_support_nonzero_original_column_codes=35, code_census=dict(census),
        actual_abstract_weight4_full_first_span_checks=active_checks,
        formal_full_two_slot_tensor_identity_checked=True,
        full_selected_rowspace_equals_kernel_and_SEM12_absorption_reviewed=True,
        zero_H_point_word_retained=True, primary_bytes_preserved=True,
        no_subject_import=True, formal_pending=True, global_rank_claim=None,
        seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))
if __name__ == '__main__': main()
