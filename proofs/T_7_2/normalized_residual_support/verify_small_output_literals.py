#!/usr/bin/env python3
"""Independent read-only binding of the four actual residual XOR/support families."""
import argparse
from collections import Counter
import hashlib
import importlib.util
import json
from math import comb
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
FIELDS = ('name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses')


def digest(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def vector(text, name):
    return [int(x) for x in re.search(r'^def '+name+r' : [^\n]+ := !\[([\d, ]+)\]$',text,re.M).group(1).split(',')]


def subsets():
    def extend(prefix,start,left):
        if left == 0:
            yield prefix
        else:
            for value in range(start,16-left):
                yield from extend(prefix+(value,),value+1,left-1)
    return list(extend((),0,10))


def satisfied(rows, values):
    return all(any(values[abs(lit)] == (lit > 0) for lit in row) for row in rows)


def rank(rows):
    pivots={}
    for value in rows:
        while value:
            pivot=value.bit_length()-1
            if pivot not in pivots:
                pivots[pivot]=value
                break
            value ^= pivots[pivot]
    return len(pivots)


def verify(packet_path,exact_fields=True):
    packet=json.loads(Path(packet_path).read_text())
    if exact_fields:
        assert set(packet)==set(FIELDS)
    assert packet['name']=='residual_small_output_support' and packet['tensor']=='truncated'
    for key,value in [('dimension',7),('output_dimension',7),('field',2),('rank',17),
                      ('input_variables',12292),('variables',12352)]:
        assert type(packet[key]) is int and packet[key]==value
    source=ROOT/'lean/T_7_2/normalized_residual_support/Selections.lean'
    selected=source.read_text()
    actual_queries=[index+1 for index in vector(selected,'smallOutput')]
    low_bits=vector(selected,'smallOutputBit')
    assert actual_queries==[65,72,80,96] and low_bits==[0,3,4,5]
    assert actual_queries==[(1 << low)|(1 << 6) for low in low_bits]
    chosen=subsets()
    assert len(chosen)==comb(15,10)==3003
    expected,gate_records,groups=[],[],[]
    for query,low in enumerate(low_bits):
        start=len(expected)
        flags=[]
        for tail in range(15):
            actual_term=tail+2
            x=1+2*119+7*actual_term+low
            y=1+2*119+7*actual_term+6
            output=12292+1+15*query+tail
            rows=[[x,y,-output],[x,-y,output],[-x,y,output],[-x,-y,-output]]
            expected.extend(rows)
            flags.append(output)
            gate_records.append((query,tail,x,y,output,rows))
        for positions in chosen:
            expected.append([flags[tail] for tail in positions])
        groups.append({'query_index':query,'chosen_lean_index':query,
                       'actual_output_mask':actual_queries[query],
                       'selected_actual_bits':[low,6],'support_lower_bound':6,
                       'first_clause_offset_zero_based':start,'gate_clauses':60,
                       'positive_ten_position_clauses':3003,'clauses':3063,
                       'first_fresh_flag':flags[0],'last_fresh_flag':flags[-1]})
    assert packet['clauses']==expected
    assert len(expected)==12252 and sum(map(len,expected))==120840
    assert all(type(lit) is int and 0 < abs(lit) <= 12352 for row in packet['clauses'] for lit in row)
    old={abs(lit) for row in expected for lit in row if abs(lit)<=12292}
    fresh={abs(lit) for row in expected for lit in row if abs(lit)>12292}
    assert old=={239+7*(tail+2)+bit for tail in range(15) for bit in [0,3,4,5,6]}
    assert fresh==set(range(12293,12353))
    counts=Counter(lit for row in expected for lit in row)
    assert all(counts[flag]==2004 and counts[-flag]==2 for flag in fresh)
    assert len(gate_records)==60 and len({record[4] for record in gate_records})==60
    for group in groups:
        rows=expected[group['first_clause_offset_zero_based']+60:group['first_clause_offset_zero_based']+3063]
        assert all(len(row)==len(set(row))==10 and all(lit>12292 for lit in row) for row in rows)

    spec=importlib.util.spec_from_file_location('independent_small_output_emitter',ROOT/'code/T_7_2/encode.py')
    emitter=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(emitter)
    cnf,factors=emitter.encode(7,17)
    assert (cnf.variables,len(cnf.clauses),cnf.primary_variables)==(12166,41258,357)
    assert factors==[[[1+119*family+7*term+bit for bit in range(7)] for term in range(17)] for family in range(3)]
    truth_cases=word_flag_cases=0
    for query,tail,x,y,output,rows in gate_records:
        assert x==factors[2][tail+2][low_bits[query]] and y==factors[2][tail+2][6]
        for a in range(2):
            for b in range(2):
                for flag in range(2):
                    assert satisfied(rows,{x:bool(a),y:bool(b),output:bool(flag)})==(flag==(a^b))
                    truth_cases+=1
        for word in range(128):
            values={variable:bool(word & (1 << bit)) for bit,variable in enumerate(factors[2][tail+2])}
            dot_product=bool((word & actual_queries[query]).bit_count()%2)
            accepted=[]
            for flag in [False,True]:
                values[output]=flag
                holds=satisfied(rows,values)
                assert holds==(flag==dot_product)
                if holds:
                    accepted.append(flag)
                word_flag_cases+=1
            assert accepted==[dot_product]
    assert truth_cases==480 and word_flag_cases==15360

    # Use the actual positive subset tables to compute their upward false-set
    # closure; this exhaustively checks all 15-flag support patterns.
    failure=bytearray(1 << 15)
    for positions in chosen:
        failure[sum(1 << tail for tail in positions)]=1
    for bit in range(15):
        step=1 << bit
        for zero_positions in range(1 << 15):
            if zero_positions & step:
                failure[zero_positions] |= failure[zero_positions ^ step]
    valid=0
    for flags in range(1 << 15):
        holds=not failure[((1 << 15)-1)^flags]
        assert holds==(flags.bit_count()>=6)
        valid+=holds
    assert valid==27824==sum(comb(15,weight) for weight in range(6,16))

    # Actual output-functional matrices on the genuine 6x6x7 tensor.
    actual_matrices=[]
    for query in actual_queries:
        rows=[sum(((query >> (i+j)) & 1) << j for j in range(6) if i+j<7) for i in range(6)]
        assert rank(rows)==6
        actual_matrices.append({'actual_output_mask':query,'packed_matrix_rows':rows,'actual_rank':6})
    return {'status':'INDEPENDENT_ALL_RESIDUAL_SMALL_OUTPUT_LITERALS_PASSED',
            'packet_file_sha256':digest(packet_path),
            'mathematical_packet_sha256':hashlib.sha256(json.dumps({k:packet[k] for k in FIELDS},sort_keys=True,separators=(',',':')).encode()).hexdigest(),
            'input_variables':12292,'maximum_variable':12352,'fresh_variables':60,
            'exact_fresh_variable_range':[12293,12352],
            'ordered_clauses':12252,'literal_count':120840,
            'exact_query_groups':groups,'actual_xor_gates':60,'xor_gate_clauses':240,
            'positive_support_clauses':12012,'distinct_actual_output_primary_bits':len(old),
            'actual_gate_truth_cases':truth_cases,'all_actual_seven_bit_words_and_flag_cases':word_flag_cases,
            'complete_fifteen_flag_cardinality_patterns':32768,'satisfying_support_patterns':valid,
            'all_flags_uniquely_forced_by_actual_output_words':True,
            'actual_full_rank_residual_output_matrices':actual_matrices,
            'accepted_selection_source_sha256':digest(source),
            'input_prefix_baseline_or_comparator_auxiliary_literals_used':False,
            'output_coordinate_six_retained_and_used':True,
            'production_generator_imported':False,
            'scope':'Exact signed XOR gates, unique fresh flag allocation, genuine seven-coordinate evaluations and exhaustive six-support clauses. Ordinary completeness requires the accepted CombinedSmallOutputs endpoint retaining the prior input caps.'}


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('packet',type=Path)
    parser.add_argument('--candidate',action='store_true')
    args=parser.parse_args()
    print(json.dumps(verify(args.packet,not args.candidate),indent=2))
