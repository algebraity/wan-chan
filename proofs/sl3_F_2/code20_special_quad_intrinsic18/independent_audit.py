"""Independent read-only replay of the intrinsic five-vector radical identity."""
from pathlib import Path
from itertools import product, permutations
from collections import Counter
import importlib.util
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
DATA_SHA = '2296f3eb22415c88da4012b3c92cf2d3ec2ce9114eda0ec3b949405f558b0ce4'
SOURCE_SHA = 'c719a6c83c53002957150e5bbd11d9e651af5c265bbdaff95bc2b3300e1f417a'


def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a, b): return (a & b).bit_count() & 1
def xor(xs):
    v = 0
    for x in xs: v ^= x
    return v
def span(xs):
    s = {0}
    for x in xs: s |= {y ^ x for y in s}
    return s
def rank(xs):
    b = {}
    for x in xs:
        while x:
            k = x.bit_length() - 1
            if k not in b: b[k] = x; break
            x ^= b[k]
    return len(b)


def main():
    start = time.monotonic()
    assert sha(HERE/'data.json') == DATA_SHA and sha(HERE/'verify.py') == SOURCE_SHA
    d = json.loads((HERE/'data.json').read_text())
    deps = {}
    for rel, h in d['dependency_sha256'].items():
        p = HERE.parents[2]/rel
        assert sha(p) == h
        deps[p.parent.name] = json.loads(p.read_text())
    s = deps['code20_special_quad_sixspace18']
    g = deps['code20_regular_low_parity18']
    q = s['code_columns']; hb = s['hook_input_basis']; z = s['sum_input']
    assert q == d['code_columns'] and hb == [4,2,40,30,100,254] and z == 254
    u = span(hb); kb = hb[1:]; k = span(kb)
    assert rank(hb) == 6 and rank(kb) == 5 and z in k and k == set(d['forced_radical_elements'])
    assert u == {x for x in range(256) if not dot(120,x) and not dot(1,x)}
    e = {1,3,29,225}; y = {x for x in range(1,256) if sum(dot(c,x) for c in q) == 6}-e
    assert len(y) == 16 and y <= u and y == set(g['regular_low_inputs'])
    # Recompute domains after every allowed omitted tight word, including4.
    omission_checks = 0
    for omitted in sorted(y):
        retained = y-{omitted}
        assert retained and retained <= u
        for t,c in enumerate(q):
            active = [x for x in retained if dot(c,x)]
            dom = {b for b in range(256) if all(not dot(b,x) for x in active)}
            assert dom == set(s['slot_domains'][t]['domain_elements'])
            omission_checks += 1
    reg = [t for t in range(18) if t not in (2,5)]
    r = {}
    for t in reg:
        dom = s['slot_domains'][t]['domain_elements']
        restrictions = {sum(dot(b,x)<<i for i,x in enumerate(hb)) for b in dom}
        assert len(restrictions) == 2 and 0 in restrictions
        r[t] = next(iter(restrictions-{0}))
        qu = sum(dot(q[t],x)<<i for i,x in enumerate(hb))
        assert qu^r[t] == 1
    # Check BOTH possible restrictions, including zero, for EVERY w in K.
    # No hook scalar or exact-product certificate is needed.
    identity_checks = 0
    for t in reg:
        qu = sum(dot(q[t],x)<<i for i,x in enumerate(hb))
        assert qu^r[t] == 1 and dot(q[t],z) == 1
        lifts = s['slot_domains'][t]['domain_elements']; assert len(lifts) == 8
        for w,c in product(k,lifts):
            assert dot(q[t],w)*dot(c,w) == dot(q[t],z)*dot(c,w)
            identity_checks += 1
    for t in (2,5):
        assert all(not dot(q[t],x) for x in u)
        for w,c in product(k,range(256)):
            assert dot(q[t],w)*dot(c,w) == dot(q[t],z)*dot(c,w) == 0
            identity_checks += 1
    # The claim is aboutK, not allU: record a genuine outsideK failure.
    assert hb[0] not in k
    assert any(dot(q[t],hb[0])*dot(c,hb[0]) != dot(q[t],z)*dot(c,hb[0])
               for t in reg for c in s['slot_domains'][t]['domain_elements']
               if sum(dot(c,x)<<i for i,x in enumerate(hb)) == r[t])
    # Check recorded retained-input XORs without the generator's elimination.
    cases = d['retained_active_span_cases']
    assert len(cases) == 17 and {v['omitted_regular_input'] for v in cases} == y|{None}
    span_checks = 0
    for case in cases:
        omitted = case['omitted_regular_input']; records = case['span_witnesses']
        expected = {(t,w) for t in range(18) for w in kb if dot(q[t],z) != dot(q[t],w)}
        assert len(records) == 32 and {(v['slot'],v['radical_vector']) for v in records} == expected
        for record in records:
            t = record['slot']; w = record['radical_vector']; used = record['retained_active_inputs_used']
            assert len(used) == len(set(used)) and all(x in y-{omitted} and dot(q[t],x) for x in used)
            assert xor(used) == w
            span_checks += 1
    # Independently rebuild1088 necessary rows and replay40 zero-entry XORs.
    spec = importlib.util.spec_from_file_location('IndependentShape',HERE.parent/'code20_special_quad_sixspace18/independent_audit.py')
    shape = importlib.util.module_from_spec(spec); spec.loader.exec_module(shape)
    c = shape.C; descriptions = s['matrix_generators']
    gens = [c.outer(q[v['slot']],v['b'],v['c']) for v in descriptions]
    bits = [c.equations(v)[0] for v in gens]
    rows = [sum(v[i]<<j for j,v in enumerate(bits)) for i in range(1088)]
    assert rows == s['necessary_source_rows']
    certs = d['forty_contraction_zero_certificates']
    assert len(certs) == 40 and {(v['middle_input_basis_index'],v['radical_vector']) for v in certs} == set(product(range(8),kb))
    for cert in certs:
        i = cert['middle_input_basis_index']; w = cert['radical_vector']
        target = sum((dot(q[v['slot']],z)*dot(v['b'],1<<i)*dot(v['c'],w))<<j for j,v in enumerate(descriptions))
        ids = cert['source_row_indices']
        assert len(ids) == len(set(ids)) and all(0 <= j < 1088 for j in ids)
        assert xor(rows[j] for j in ids) == cert['coefficient_mask'] == target and cert['rhs'] == 0
    # Actual rank floor from our earlier independent packed3x3 helper only;
    # neither the new analytic verifier nor a solver is imported.
    spec = importlib.util.spec_from_file_location('IndependentActual',HERE.parent/'code20_special_quad_hosts18/verify.py')
    a = importlib.util.module_from_spec(spec); spec.loader.exec_module(a)
    census = Counter()
    for x in range(1,256):
        rr = [sum(a.tau(a.matrix(x),a.matrix(1<<i),a.matrix(1<<j))<<j for j in range(8)) for i in range(8)]
        census[rank(rr)] += 1
    assert census == Counter({4:49,6:206})
    report = {'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
              'independent_verifier_sha256':sha(Path(__file__)),'omission_domains_rebuilt':omission_checks,
              'omitted4_case_rebuilt':True,'recorded_retained_span_witnesses_checked':span_checks,
              'necessary_source_rows_rebuilt':1088,'zero_contraction_entry_certificates_checked':40,
              'common_coordinate_identities':16,'full_K_scalar_identity_checks':identity_checks,
              'forced_radical_dimension':5,'actual_slice_rank_census':dict(census),
              'no_exceptional_input_rank_premise':True,'no_opposite_factor_independence_premise':True,
              'no_physical_host_or_mixed_cover_needed':True,'mu_and_nonzero_hook_not_used':True,
              'generic_fixed_binary_basis_char2_extension_consequence':True,
              'code20_regular_low_rank4_count_lower_bound':2,'quad_composed_low_rank4_count_lower_bound':5,
              'global_rank18_excluded':False,'formal_pending':True,'solver_calls':0,
              'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__ == '__main__': main()
