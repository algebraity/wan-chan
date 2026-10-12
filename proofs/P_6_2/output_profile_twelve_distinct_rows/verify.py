#!/usr/bin/env python3
"""Check saved actual-mask cosets and the small three-dimensional count facts."""
from pathlib import Path
import hashlib,itertools,json


def span(basis):
    result=[0]
    for q in basis:result += [p^q for p in result]
    return sorted(result)


def check_space(record,basis,allowed):
    assert record['basis']==basis
    points=span(basis)
    assert points==record['span'] and len(points)==len(set(points))==1<<len(basis)
    seen=[];maximum=0
    for coset in record['cosets']:
        representative=coset['representative']
        members=sorted(representative^p for p in points)
        assert coset['members']==members and representative==members[0]
        assert all(0<=p<256 for p in members)
        permitted=[p for p in members if p in allowed]
        assert coset['allowed']==permitted
        maximum=max(maximum,len(permitted));seen.extend(members)
    assert sorted(seen)==list(range(256))
    assert record['maximum_allowed']==maximum
    return maximum,len(record['cosets']),len(seen)


def main():
    directory=Path(__file__).resolve().parent
    source=directory.parent/'output_quotient_tail_support/certificate.json'
    raw_source=source.read_bytes();source_data=json.loads(raw_source)
    raw=(directory/'certificate.json').read_bytes();cert=json.loads(raw)
    assert cert['field']==2 and cert['coordinate_dimension']==8
    assert cert['source_certificate_sha256']==hashlib.sha256(raw_source).hexdigest()
    lower={r['coordinate_word']:r['lower'] for r in source_data['all_nonzero_quotient_words']}
    assert sorted(lower)==list(range(1,256)) and min(lower.values())==cert['minimum_lower']==2
    b2=sorted(q for q in lower if lower[q]<=2)
    b3=sorted(q for q in lower if lower[q]<=3)
    b4=sorted(q for q in lower if lower[q]<=4)
    assert b2==cert['weight_two_allowed']==[1,73,146,170,219,255]
    assert b3==cert['weight_at_most_three_allowed'] and len(b3)==26
    assert b4==cert['weight_at_most_four_allowed'] and len(b4)==107
    assert [list(t) for t in itertools.combinations(b2,3) if t[0]^t[1]^t[2]==0]==cert['weight_two_lines']==[[73,146,219]]
    assert cert['isolated_weight_two_masks']==[1,170,255]
    line=cert['line_space'];checks=[check_space(line,[73,146],b3)]
    assert all(len(c['allowed'])<=1 for c in line['cosets'] if c['representative'])
    assert len(cert['pair_spaces'])==15
    for record,pair in zip(cert['pair_spaces'],itertools.combinations(b2,2)):
        result=check_space(record,list(pair),b3);assert result[0]<=3;checks.append(result)
    assert len(cert['line_and_isolated_spaces'])==3
    for record,a in zip(cert['line_and_isolated_spaces'],[1,170,255]):
        result=check_space(record,[73,146,a],b3);assert result[0]==4;checks.append(result)
    result=check_space(cert['all_weight_two_span'],[73,146,1,170,255],b4)
    assert result[0]==21;checks.append(result)
    # This is only a concrete seven-point corroboration of the elementary proof.
    valid_patterns=0;maximum=0
    for states in itertools.product(range(3),repeat=7):
        occupied={p for p,s in enumerate(states,1) if s}
        doubled={p for p,s in enumerate(states,1) if s==2}
        if any(p^q in occupied for p,q in itertools.combinations(doubled,2)):continue
        count=len(occupied)+len(doubled)
        assert count<=8;maximum=max(maximum,count);valid_patterns+=1
    cap_count=0
    for cap in itertools.combinations(range(1,8),4):
        if any(p^q in cap for p,q in itertools.combinations(cap,2)):continue
        assert cap[0]^cap[1]^cap[2]^cap[3]==0;cap_count+=1
    assert cap_count==7 and maximum==8
    print(json.dumps(dict(status='PASSED_NATIVE_ACTUAL_MASK_BINDING',
        certificate_sha256=hashlib.sha256(raw).hexdigest(),
        source_certificate_sha256=hashlib.sha256(raw_source).hexdigest(),
        lower_values=255,actual_cosets=sum(c[1] for c in checks),
        coset_membership_checks=sum(c[2] for c in checks),
        syndrome_patterns_checked=3**7,admissible_syndrome_patterns=valid_patterns,
        four_point_syndrome_caps=cap_count,
        scope='Finite saved-mask and elementary seven-point corroboration; generic coding proof and kernel verification are separate.'),indent=2))


if __name__=='__main__':main()
