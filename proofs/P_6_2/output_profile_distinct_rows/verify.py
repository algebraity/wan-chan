#!/usr/bin/env python3
"""Check saved finite actual-mask facts, without any search or rank finder."""
from pathlib import Path
import hashlib,itertools,json


def span(basis):
    points=[0]
    for word in basis:points +=[p^word for p in points]
    return sorted(points)


def main():
    directory=Path(__file__).resolve().parent
    source=directory.parent/'output_quotient_tail_support/certificate.json'
    original=source.read_bytes()
    data=json.loads(original)
    target=directory/'certificate.json'
    raw=target.read_bytes();cert=json.loads(raw)
    assert cert['field']==2 and cert['coordinate_dimension']==8
    assert cert['source_certificate_sha256']==hashlib.sha256(original).hexdigest()
    lower={r['coordinate_word']:r['lower'] for r in data['all_nonzero_quotient_words']}
    assert sorted(lower)==list(range(1,256))
    assert min(lower.values())==cert['minimum_lower']==2
    b2=sorted(q for q in lower if lower[q]<=2)
    b3=sorted(q for q in lower if lower[q]<=3)
    assert b2==cert['weight_two_allowed']==[1,73,146,170,219,255]
    assert b3==cert['weight_at_most_three_allowed'] and len(b3)==26
    lines=[list(t) for t in itertools.combinations(b2,3) if t[0]^t[1]^t[2]==0]
    assert lines==cert['weight_two_lines']==[[73,146,219]]
    assert cert['isolated_weight_two_masks']==[1,170,255]
    assert len(cert['spaces'])==3
    for record,pair in zip(cert['spaces'],itertools.combinations([1,170,255],2)):
        assert record['isolated_pair']==list(pair)
        assert record['basis']==[73,146,*pair]
        points=span(record['basis'])
        assert points==record['span'] and len(points)==len(set(points))==16
        assert len(record['cosets'])==16
        all_points=[]
        for coset in record['cosets']:
            representative=coset['representative']
            expected=sorted(representative^p for p in points)
            assert coset['members']==expected and representative==expected[0]
            assert all(0<=q<256 for q in expected)
            permitted=[q for q in expected if q in b3]
            assert coset['allowed_at_most_three']==permitted
            assert len(permitted)<=5
            all_points.extend(expected)
        assert sorted(all_points)==list(range(256))
        assert record['maximum_allowed_at_most_three']==5
    print(json.dumps({'status':'PASSED_NATIVE_ACTUAL_MASK_BINDING',
        'certificate_sha256':hashlib.sha256(raw).hexdigest(),
        'source_certificate_sha256':hashlib.sha256(original).hexdigest(),
        'source_lower_values':255,'weight_two_labels':6,'weight_two_lines':1,
        'weight_at_most_three_labels':26,'actual_four_space_cosets':48,
        'coset_membership_checks':768,
        'scope':'Finite saved-mask corroboration; generic coding proof and kernel verification remain separate.'},indent=2))


if __name__=='__main__':main()
