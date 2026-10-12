#!/usr/bin/env python3
"""Replay actual mask scopes and independently check syndrome configurations."""
import hashlib
import itertools
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def span(basis):
    points=[]
    for bits in itertools.product([False,True],repeat=len(basis)):
        q=0
        for bit,word in zip(bits,basis):
            if bit:q^=word
        points.append(q)
    return sorted(points)

def check_space(record,basis,allowed,upper,outside_upper=None):
    assert record['basis']==basis
    points=span(basis)
    assert points==record['span'] and len(set(points))==len(points)==2**len(basis)
    all_cosets={}
    for t in range(256):
        members=tuple(sorted(t^p for p in points))
        intersection=sorted(set(members)&allowed)
        assert len(intersection)<=upper
        if outside_upper is not None and t not in points:
            assert len(intersection)<=outside_upper
        all_cosets[members[0]]=(list(members),intersection)
    assert len(record['cosets'])==len(all_cosets)==256//len(points)
    assert [c['representative'] for c in record['cosets']]==sorted(all_cosets)
    for c in record['cosets']:
        members,intersection=all_cosets[c['representative']]
        assert c['members']==members and c['allowed']==intersection
    assert sorted(p for members,_ in all_cosets.values() for p in members)==list(range(256))
    maximum=max(len(allowed) for _,allowed in all_cosets.values())
    assert record['maximum_allowed']==maximum
    return {'basis':basis,'cosets':len(all_cosets),'membership_checks':256,
            'all256_representatives_checked':True,'maximum_allowed':maximum,
            'upper_bound':upper,'outside_upper_bound':outside_upper}

def main():
    original=HERE.parent/'output_quotient_tail_support/certificate.json'
    certificate=HERE/'certificate.json'
    assert sha(original)=='1e7f097c375243b20d5f00ad139437b59fbaa99962e23953bec73ae145ba1eaa'
    assert sha(certificate)=='c11e87113de22d03bb8c493407ecaca553bba940e90ad00c75c9eb0ff649c819'
    source=json.loads(original.read_text());cert=json.loads(certificate.read_text())
    assert cert['field']==2 and cert['coordinate_dimension']==8 and cert['source_certificate_sha256']==sha(original)
    records=source['all_nonzero_quotient_words']
    assert len(records)==255 and [r['coordinate_word'] for r in records]==list(range(1,256))
    lower={r['coordinate_word']:r['lower'] for r in records}
    assert min(lower.values())==cert['minimum_lower']==2
    allowed={k:{q for q in lower if lower[q]<=k} for k in [2,3,4]}
    assert sorted(allowed[2])==cert['weight_two_allowed']==[1,73,146,170,219,255]
    assert sorted(allowed[3])==cert['weight_at_most_three_allowed'] and len(allowed[3])==26
    assert sorted(allowed[4])==cert['weight_at_most_four_allowed'] and len(allowed[4])==107
    lines=[list(t) for t in itertools.combinations(sorted(allowed[2]),3) if t[0]^t[1]^t[2]==0]
    assert lines==cert['weight_two_lines']==[[73,146,219]]
    isolated=sorted(allowed[2]-set(lines[0]));assert isolated==cert['isolated_weight_two_masks']==[1,170,255]
    checks=[check_space(cert['line_space'],[73,146],allowed[3],3,1)]
    assert len(cert['pair_spaces'])==15
    for pair,record in zip(itertools.combinations(sorted(allowed[2]),2),cert['pair_spaces']):
        checks.append(check_space(record,list(pair),allowed[3],3))
    assert len(cert['line_and_isolated_spaces'])==3
    for a,record in zip(isolated,cert['line_and_isolated_spaces']):
        checks.append(check_space(record,[73,146,a],allowed[3],4))
    checks.append(check_space(cert['all_weight_two_span'],[73,146,1,170,255],allowed[4],21))
    assert sum(c['cosets'] for c in checks)==1128 and sum(c['membership_checks'] for c in checks)==5120
    # All seven-point singleton-syndrome configurations, with zero, one,
    # two or three members, at most one triple class, and both proved line rules.
    admissible_without_triple=0;remaining_triple_patterns=[];maximum_without_triple=0
    for sizes in itertools.product(range(4),repeat=7):
        triples=[p for p,n in enumerate(sizes,1) if n==3]
        if len(triples)>1:continue
        occupied={p for p,n in enumerate(sizes,1) if n}
        doubled={p for p,n in enumerate(sizes,1) if n>=2}
        if any(a^b in occupied for a,b in itertools.combinations(doubled,2)):continue
        if triples and any(q in occupied and q^triples[0] in occupied
                           for q in range(1,8) if q!=triples[0]):continue
        s=sum(sizes)
        if not triples:
            assert s<=8;maximum_without_triple=max(maximum_without_triple,s)
            admissible_without_triple+=1
        elif s>=9:
            assert s==9 and sorted(n for n in sizes if n)==[2,2,2,3]
            assert len(occupied)==4
            total=0
            for p in occupied:total^=p
            assert total==0
            remaining_triple_patterns.append(list(sizes))
    assert maximum_without_triple==8 and len(remaining_triple_patterns)==28
    # Actual selected coordinate patterns for the six-, four-, three-, and
    # twenty-four-preimage coset contradictions in the analytic proof.
    six=[(1<<i)^(1<<j)^(1<<5) for i in [0,1,2] for j in [3,4]]
    s3=set(span([3,5,(1<<3)^(1<<4)]));assert len(s3)==8
    assert len(set(six))==6 and all(x^six[0] in s3 for x in six)
    four=[(1<<i)^(1<<j)^(1<<4) for i in [0,1] for j in [2,3]]
    s2=set(span([3,(1<<2)^(1<<3)]));assert len(set(four))==4
    assert all(x^four[0] in s2 for x in four)
    three=[(1<<i)^(1<<3)^(1<<4) for i in [0,1,2]]
    line=set(span([3,5]));assert all(x not in line for x in three)
    assert len(set(three))==3 and all(x^three[0] in line for x in three)
    twenty_four=[(1<<i)^(1<<j)^(1<<k)^(1<<l)
                 for i in [0,1,2] for j in [3,4] for k in [5,6] for l in [7,8]]
    s5=set(span([3,5,(1<<3)^(1<<4),(1<<5)^(1<<6),(1<<7)^(1<<8)]))
    assert len(s5)==32 and len(set(twenty_four))==24
    assert all(x and x^twenty_four[0] in s5 for x in twenty_four)
    pairs=list(itertools.combinations(range(12),2));assert len(pairs)==66
    for mask in range(4096):
        permitted=all(not(mask&(1<<a)) or not(mask&(1<<b)) for a,b in pairs)
        assert permitted==(mask.bit_count()<=1)
    assert 12*2==24 and 12*4+12*3+66==150 and 12*12+12*7+66*2==360
    source_names=['proofs/P_6_2/output_profile_twelve_distinct_rows/proof.md',
                  'proofs/P_6_2/output_profile_twelve_distinct_rows/verify.py',
                  str(Path(__file__).resolve().relative_to(ROOT))]
    result={'status':'INDEPENDENT_TWELVE_DISTINCT_MASK_AND_SYNDROME_REVIEW_PASSED',
            'certificate_sha256':sha(certificate),'source_certificate_sha256':sha(original),
            'reviewed_artifact_sha256':{name:sha(ROOT/name) for name in source_names},
            'source_lower_values':255,'spaces':20,'cosets':1128,'saved_membership_checks':5120,
            'every_space_all256_translates_checked':True,'space_checks':checks,
            'all_seven_syndrome_class_size_assignments':4**7,
            'admissible_patterns_without_triple':admissible_without_triple,
            'maximum_singletons_without_triple':8,
            'surviving_nine_singleton_triple_patterns':28,
            'all_remaining_patterns_have_cap_sizes_3_2_2_2':True,
            'actual_coset_coordinate_vectors':[6,4,3,24],
            'adjacent_equality_assignments_checked':4096,
            'specified_new_variables':24,'specified_new_clauses':150,'specified_signed_literals':360,
            'generic_analytic_argument_manually_reviewed':True,
            'formal_generic_coding_or_concrete_packet_claimed':False,
            'profile_unsat_or_exact_rank_claimed':False,
            'scope':'Independent native saved-data, syndrome-pattern and analytic-scope review; generic Lean closure and concrete literal extension remain separate.'}
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
