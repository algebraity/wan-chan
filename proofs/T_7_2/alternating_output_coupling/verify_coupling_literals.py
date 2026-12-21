#!/usr/bin/env python3
"""Independent read-only actual-matrix and complete literal precheck.

Finite corroboration and ordered clause identity only: this is not a joint
kernel release, production approval, solver execution or tensor-rank result.
The production emitter and Agent 2's verifier are not imported.
"""
import argparse
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'proofs/T_7_2/alternating_output_coupling/'
QUERIES = (2, 8, 10, 32, 34, 40, 42)
RANKS = (2, 4, 4, 6, 6, 6, 6)
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')
MATH_SHA256 = '8be0f91831a4ef389f54af29344da4ddefcd3cbfbcf20b202d441321ece805dc'
CANDIDATE_SHA256 = 'cbe57a52f811c27b4ed8bd7150c5638b8f8fc5a85a27bf3e485d1671694bab48'
PINS = {
    BASE + 'proof.md': '36c5a4ee63870a7788c1bcfc5b9d281f8f8f5921d5e288b741304d9215b1c3ec',
    BASE + 'certificate.json': '546ab05933f0a4ce7b293169d35579abf4a5f90f6dd89cf914ee3f7069fdbbe1',
    BASE + 'verify.py': '9d00d82fcf9e2c26dfd9c23a9820fb8fb71b209e1433eb483dc45eb028a21ef6',
    BASE + 'verification.json': '0203c7804bc10a7b55f26ce00e88bf4134858c51c38bd264e5151dfe1d76184b',
    BASE + 'packet_literal_certificate.json': 'de31a8cd3dbd8397897fa9628747e151d4f25824f4082d463371e9698cc0fc14',
    'code/T_7_2/alternating_output_coupling.py': 'ea367113adc98831db32946c03c20f9545d7f3c3831b0d56d621ebcbccace6d0',
    'proofs/T_7_2/normalized_residual_support/certificate.json': '010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8',
    'proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json': 'e3f1387339a10782a8e9ded19a89e36f932c617135d9f5fccc0b74828cb3e798',
    'proofs/T_7_2/residual_projection_support/agent4_packet_binding.json': '2c64e2da110c41b71ec347880e58ddf2e333623da1f5e05859a631e14523c2fb',
    'proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json': '7f802979cf2449e4fffcadaa4fc8643a25de812919fff2c50cd9d744cf4842bd',
    'proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json': '580c8a1e6a511699be4937178a0eec3ca8f2f5b441a36755706966cd33a44baa',
    'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json': 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7',
    'proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json': 'ee973ade8d50f110fa53ebee124ff5a6fb2e15f27f43e185d80ebf17563e5020',
    'proofs/T_7_2/residual_output_contractions/agent4_packet_binding.json': '385925316849e8ca5f57ae1fd323a6d033ae5db75757adf65f07520499c133aa',
    'proofs/T_7_2/residual_low_input_caps/agent4_packet_binding.json': '1758cc5baa26076ffb0db4f35b9dfc12d8009032c810ea5e28809c54d3bf1e74',
    'proofs/T_7_2/residual_input_flag_unions/agent4_packet_binding.json': 'faaf53f57656cbbcdf1e41675446ffc4ef2114eac0059038102484599902f6d5'
}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def subsets(size, start=0, prefix=()):
    if not size:
        return [prefix]
    return [tail for i in range(start, 16-size)
            for tail in subsets(size-1, i+1, prefix+(i,))]


def rank(rows):
    pivots = {}
    for word in rows:
        while word:
            i = word.bit_length()-1
            if i not in pivots:
                pivots[i] = word
                break
            word ^= pivots[i]
    return len(pivots)


def clause_holds(row, values):
    return any(values[abs(lit)] == (lit > 0) for lit in row)


def verify(candidate=None):
    for source, expected in PINS.items():
        assert sha(source) == expected, source
    cert = json.loads(path(BASE + 'certificate.json').read_text())
    source = json.loads(path('proofs/T_7_2/normalized_residual_support/certificate.json').read_text())
    assert cert['query_order'] == list(QUERIES) and cert['rank_order'] == list(RANKS)
    assert cert['tensor_dimensions'] == [6, 6, 7] and cert['rank_sum'] == 34
    assert cert['schema'] == 'T72_alternating_odd_output_coupling_v1'
    assert cert['field'] == 'F2' and cert['odd_output_coordinates'] == [1,3,5]
    assert source['tensor_dimensions'] == [6, 6, 7]
    tensor = [[[int(i+j == k) for k in range(7)] for j in range(6)] for i in range(6)]
    assert tensor[3][3][6] == 1 and sum(tensor[i][j][6] for i,j in itertools.product(range(6),repeat=2)) == 5
    assert all(not any(tensor[i][j]) for i,j in itertools.product(range(6),repeat=2) if i+j >= 7)
    matrices = inverse_cases = quadratic_cases = triangular_cases = 0
    for q, n, record in zip(QUERIES, RANKS, cert['records']):
        assert record['mask'] == q and record['bound'] == n
        old = next(row for row in source['outputs'] if row['mask'] == q)
        keys=('mask','bound','rows','columns','inverse_columns')
        assert {key: record[key] for key in keys} == {key:old[key] for key in keys}
        assert old['highest_index'] == n-1
        matrix = [[sum(((q >> k)&1)*tensor[i][j][k] for k in range(7))%2 for j in range(6)] for i in range(6)]
        rows = [sum(v << j for j,v in enumerate(row)) for row in matrix]
        assert rows == record['matrix_rows'] and rank(rows) == n == q.bit_length()
        assert [matrix[i][i] for i in range(6)] == record['diagonal'] == [0]*6
        assert all(matrix[i][j] == matrix[j][i] for i,j in itertools.product(range(6), repeat=2))
        assert all(not matrix[i][j] for i in range(n,6) for j in range(6))
        for i,j in itertools.product(range(n), repeat=2):
            if i >= j:
                assert matrix[i][n-1-j] == int(i == j)
                triangular_cases += 1
        assert record['quadratic_values'] == [0]*64
        for word in range(64):
            assert sum(((word >> i)&1) * ((rows[i]&word).bit_count()%2) for i in range(6))%2 == 0
            quadratic_cases += 1
        rr,cc,columns = (record[k] for k in ('rows','columns','inverse_columns'))
        assert len(rr) == len(cc) == len(columns) == len(set(rr)) == len(set(cc)) == n
        assert all(0 <= x < 6 for x in rr+cc) and all(0 <= x < 1 << n for x in columns)
        minor = [[matrix[i][j] for j in cc] for i in rr]
        inv = [[(columns[j] >> i)&1 for j in range(n)] for i in range(n)]
        for a,b in ((minor,inv),(inv,minor)):
            for i,j in itertools.product(range(n), repeat=2):
                assert sum(a[i][k]*b[k][j] for k in range(n))%2 == int(i == j)
                inverse_cases += 1
        matrices += 1
    patterns = []
    for z in range(8):
        actual = sum(((z >> i)&1) << bit for i,bit in enumerate((1,3,5)))
        values = [(q&actual).bit_count()%2 for q in QUERIES]
        assert sum(values) == 4*bool(z)
        patterns.append({'odd_word':z,'actual_output_mask':actual,'values':values,'true_count':sum(values)})
    assert patterns == cert['patterns']
    trigger_patterns = set()
    span_records = {}
    for selected in range(256):
        generators = [z for z in range(8) if selected & (1 << z)]
        values = [any(patterns[z]['values'][q] for z in generators) for q in range(7)]
        count = sum(values)
        assert count in (0,4,6,7) and bool(count) == any(generators)
        span = {0}
        for z in generators:
            span |= {a^z for a in tuple(span)}
        assert (count == 7) == (len(span) == 8)
        assert count == 8-(8//len(span))
        trigger_patterns.add(tuple(values))
        span_records[sum(1 << z for z in span)] = {
            'points':sorted(span),'dimension':len(span).bit_length()-1,
            'trigger_values':[int(v) for v in values],'trigger_count':count,
            'union_lower':(34+count+3)//4}
    assert len(trigger_patterns) == 16
    assert [span_records[k] for k in sorted(span_records)] == cert['spans']
    assert cert['support_conclusions'] == {
        'unconditional_union':9,'some_equal_input_odd_output_union':10,
        'all_seven_equal_input_query_triggers_union':11}
    packet = json.loads(path(BASE + 'packet_literal_certificate.json').read_text())
    assert set(packet) == set(FIELDS)
    assert hashlib.sha256(json.dumps(packet,sort_keys=True,separators=(',',':')).encode()).hexdigest() == MATH_SHA256
    assert tuple(packet[k] for k in FIELDS[:-1]) == ('alternating_output_coupling','truncated',7,7,2,17,12352,12645)
    raw = None
    if candidate is not None:
        assert sha(candidate) == CANDIDATE_SHA256
        raw = json.loads(path(candidate).read_text())
        assert raw['lean_verified'] is False and {k:raw[k] for k in FIELDS} == packet
    eb = [12353+i for i in range(90)]
    ew = [12443+i for i in range(15)]
    parity = {q:[12458+15*j+t for t in range(15)] for j,q in enumerate((10,34,40,42))}
    active = {q:[12518+15*j+t for t in range(15)] for j,q in enumerate(QUERIES)}
    g = [12623+j for j in range(7)]
    y = [12630+t for t in range(15)]
    h = 12645
    layout = {'equal_bits_tail_major_bit_major':eb,'equal_words_tail_major':ew,
              'output_parity_query_major':{str(q):v for q,v in parity.items()},
              'equal_input_and_active_query_major':{str(q):v for q,v in active.items()},
              'query_existence_triggers':g,'odd_output_union_tail_major':y,'some_query_trigger':h}
    if raw is not None:
        assert raw['auxiliary_layout'] == layout
    expected = []
    gates = []
    def primary(family,t,b):
        return (1,120,239)[family]+7*(t+2)+b
    def gate(kind,out,inputs):
        if kind == 'xnor':
            a,b=inputs;rows=[[a,b,out],[a,-b,-out],[-a,b,-out],[-a,-b,out]]
        elif kind == 'xor':
            a,b=inputs;rows=[[a,b,-out],[a,-b,out],[-a,b,out],[-a,-b,-out]]
        elif kind == 'and':
            rows=[[-out,x] for x in inputs]+[[out]+[-x for x in inputs]]
        else:
            assert kind == 'or';rows=[[-x,out] for x in inputs]+[[-out]+list(inputs)]
        gates.append((kind,out,list(inputs),rows));expected.extend(rows)
    ends = []
    for t in range(15):
        for b in range(6):gate('xnor',eb[6*t+b],[primary(0,t,b),primary(1,t,b)])
    ends.append(len(expected))
    for t in range(15):gate('and',ew[t],eb[6*t:6*t+6])
    ends.append(len(expected))
    for q in (10,34,40,42):
        for t in range(15):
            pair = {10:(primary(2,t,1),primary(2,t,3)),34:(primary(2,t,1),primary(2,t,5)),
                    40:(primary(2,t,3),primary(2,t,5)),42:(parity[10][t],primary(2,t,5))}[q]
            gate('xor',parity[q][t],pair)
    ends.append(len(expected))
    for q in QUERIES:
        for t in range(15):
            query=primary(2,t,q.bit_length()-1) if q in (2,8,32) else parity[q][t]
            gate('and',active[q][t],[ew[t],query])
    ends.append(len(expected))
    for j,q in enumerate(QUERIES):gate('or',g[j],active[q])
    ends.append(len(expected))
    for t in range(15):gate('or',y[t],[primary(2,t,b) for b in (1,3,5)])
    ends.append(len(expected))
    gate('or',h,g);ends.append(len(expected))
    assert ends == [360,465,705,1020,1132,1192,1200]
    assert sum(map(len,expected)) == 3314 and len(gates) == 293
    assert {out for _,out,_,_ in gates} == set(range(12353,12646))
    assert all(all(x <= 357 or 12352 < x < out for x in inputs) for _,out,inputs,_ in gates)
    local_cases=0
    kinds={}
    for kind,out,inputs,rows in gates:
        key=(kind,len(inputs))
        if key in kinds:continue
        kinds[key]=True
        for word in range(1 << len(inputs)):
            parents={x:bool(word & (1 << i)) for i,x in enumerate(inputs)}
            truth = (parents[inputs[0]] == parents[inputs[1]]) if kind=='xnor' else \
                ((parents[inputs[0]] != parents[inputs[1]]) if kind=='xor' else \
                 (all(parents.values()) if kind=='and' else any(parents.values())))
            for value in (False,True):
                assert all(clause_holds(row,parents|{out:value}) for row in rows) == (value == truth)
                local_cases += 1
    for a,b in itertools.product(range(64),repeat=2):
        assert all(((a>>i)&1)==((b>>i)&1) for i in range(6)) == (a==b)
    for word in range(128):
        assert sum((word&q).bit_count()%2 for q in QUERIES) == 4*bool(word&42)
    full_models=0
    for seed in range(128):
        values={}
        words=[]
        for t in range(15):
            a=(seed+7*t)%64;b=a if (seed+t)%3==0 else (3*seed+11*t)%64;c=(37*seed+19*t)%128
            words.append((a,b,c))
            for family,word in enumerate((a,b,c)):
                for bit in range(7):values[primary(family,t,bit)]=bool(word & (1 << bit))
        for kind,out,inputs,rows in gates:
            vv=[values[x] for x in inputs]
            values[out]=(vv[0]==vv[1]) if kind=='xnor' else \
                ((vv[0]!=vv[1]) if kind=='xor' else (all(vv) if kind=='and' else any(vv)))
            assert all(clause_holds(row,values) for row in rows)
            assert not all(clause_holds(row,values|{out:not values[out]}) for row in rows)
        for t,(a,b,c) in enumerate(words):
            assert values[ew[t]] == (a==b) and values[y[t]] == bool(c&42)
            for q in QUERIES:
                assert values[active[q][t]] == ((a==b) and bool((q&c).bit_count()%2))
        for j,q in enumerate(QUERIES):assert values[g[j]] == any(a==b and (q&c).bit_count()%2 for a,b,c in words)
        assert values[h] == any(values[x] for x in g)
        full_models += 1
    cardinality_patterns=[]
    for size,lower,guard in [(7,9,[]),(6,10,[-h]),(5,11,[-x for x in g])]:
        chosen=subsets(size)
        masks=[sum(1 << t for t in subset) for subset in chosen]
        for subset in chosen:expected.append(guard+[y[t] for t in subset])
        accepted=0
        for inactive in range(1 << 15):
            holds=not any(inactive&mask==mask for mask in masks)
            assert holds == (15-inactive.bit_count()>=lower)
            accepted += holds
        cardinality_patterns.append({'subset_size':size,'union_lower':lower,'clause_count':len(chosen),
                                     'all_tail_patterns_checked':32768,'satisfying_patterns':accepted})
    for count in range(16):
        assert (4*count>=34)==(count>=9)
        assert (4*count>=38)==(count>=10)
        assert (4*count>=41)==(count>=11)
    assert expected == packet['clauses']
    assert len(expected)==15643 and sum(map(len,expected))==119430
    assert all(all(type(x) is int and 0 < abs(x) <= 12645 for x in row) for row in expected)
    return {
        'status':'INDEPENDENT_T7_ALTERNATING_ANALYTIC_AND_LITERAL_PRECHECK_PASSED',
        'actual_residual_tensor_dimensions':[6,6,7],'actual_output_degree_six_retained':True,
        'actual_residual_tensor_scalar_entries':252,'actual_nonzero_degree_six_entries':5,
        'actual_query_order':list(QUERIES),'actual_slice_rank_order':list(RANKS),'rank_sum':34,
        'actual_slice_matrices':matrices,'actual_slice_scalar_entries':252,
        'two_order_inverse_scalar_checks':inverse_cases,'triangular_rank_scalar_checks':triangular_cases,
        'actual_zero_quadratic_checks':quadratic_cases,'all_256_equal_input_odd_generator_sets_checked':True,
        'exact_possible_trigger_patterns':16,'trigger_count_values':[0,4,6,7],
        'all_nonzero_three_bit_words_have_four_actual_true_queries':True,
        'input_variables':12352,'variables':12645,'new_variables':293,
        'clauses':15643,'literal_count':119430,'definition_clauses':1200,'definition_literals':3314,
        'exact_definition_group_clause_counts':[360,105,240,315,112,60,8],
        'exact_cardinality_group_clause_counts':[6435,5005,3003],
        'local_gate_both_output_value_truth_cases':local_cases,
        'all_4096_low_six_input_word_pairs_checked':True,'all_128_output_words_checked':True,
        'full_fifteen_tail_exact_definition_models':full_models,
        'every_model_every_new_flag_wrong_value_rejected':True,
        'all_293_outputs_unique_and_strictly_topologically_after_dependencies':True,
        'cardinality_subset_equivalence_checks':cardinality_patterns,
        'mathematical_nine_field_sha256':MATH_SHA256,
        'public_literal_certificate_authenticated':True,
        'original_unapproved_candidate_bytes_and_auxiliary_layout_authenticated':candidate is not None,
        'original_unapproved_candidate_sha256':CANDIDATE_SHA256,
        'new_literals_only_existing_primaries_and_new_flags_no_old_auxiliary_outputs_reassigned':True,
        'all_nine_frozen_prior_packet_binding_bytes_rehashed_unchanged':True,
        'universal_rank_tight_argument_is_reviewed_analytic_proof_not_native_enumeration':True,
        'joint_kernel_semantic_release_or_production_approval_claimed':False,
        'compiler_solver_production_replay_or_new_rank_result_claimed':False,
        'artifact_sha256':PINS|{str(Path(__file__).resolve().relative_to(ROOT)):sha(Path(__file__).resolve())}}


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--candidate',help='Optional exact original unapproved candidate bytes.')
    args=parser.parse_args()
    print(json.dumps(verify(args.candidate),indent=2))
