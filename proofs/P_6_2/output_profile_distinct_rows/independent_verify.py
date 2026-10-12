#!/usr/bin/env python3
"""Independently replay actual mask facts and small combinatorial scopes.

This checks saved data and the finite ingredients of the analytic proof. It
does not replace the generic coding proof or assert that the profile is UNSAT.
"""
import hashlib
import itertools
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent

def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def combinations(basis):
    result=[]
    for selection in itertools.product([0,1],repeat=len(basis)):
        word=0
        for include,b in zip(selection,basis):
            if include:word^=b
        result.append(word)
    return sorted(result)

def main():
    source=HERE.parent/'output_quotient_tail_support/certificate.json'
    assert digest(source)=='1e7f097c375243b20d5f00ad139437b59fbaa99962e23953bec73ae145ba1eaa'
    certificate=HERE/'certificate.json'
    assert digest(certificate)=='6f09269cd558f7861ae9c28eecfd756c50b84f3859c266b3be45697e643eda64'
    original=json.loads(source.read_text());saved=json.loads(certificate.read_text())
    assert saved['field']==2 and saved['coordinate_dimension']==8
    assert saved['source_certificate_sha256']==digest(source)
    records=original['all_nonzero_quotient_words']
    assert len(records)==255 and [r['coordinate_word'] for r in records]==list(range(1,256))
    lower={r['coordinate_word']:r['lower'] for r in records}
    assert min(lower.values())==saved['minimum_lower']==2
    b2={q for q in lower if lower[q]==2};b3={q for q in lower if lower[q]<=3}
    assert sorted(b2)==saved['weight_two_allowed']==[1,73,146,170,219,255]
    assert sorted(b3)==saved['weight_at_most_three_allowed'] and len(b3)==26
    lines=[list(t) for t in itertools.combinations(sorted(b2),3) if t[0]^t[1]^t[2]==0]
    assert lines==saved['weight_two_lines']==[[73,146,219]]
    isolated=sorted(b2-set(lines[0]))
    assert isolated==saved['isolated_weight_two_masks']==[1,170,255]
    assert len(saved['spaces'])==3
    every_representative=0;membership_checks=0
    for pair,record in zip(itertools.combinations(isolated,2),saved['spaces']):
        assert list(pair)==record['isolated_pair']
        basis=[73,146,*pair]
        assert record['basis']==basis
        points=combinations(basis)
        assert len(points)==len(set(points))==16 and points==record['span']
        actual_cosets={}
        for t in range(256):
            members=tuple(sorted(t^x for x in points))
            allowed=sorted(set(members)&b3)
            assert len(allowed)<=5
            every_representative+=1
            actual_cosets[members[0]]=(list(members),allowed)
        assert len(actual_cosets)==16
        assert [c['representative'] for c in record['cosets']]==sorted(actual_cosets)
        for coset in record['cosets']:
            members,allowed=actual_cosets[coset['representative']]
            assert coset['members']==members and coset['allowed_at_most_three']==allowed
            membership_checks+=len(members)
        assert record['maximum_allowed_at_most_three']==max(len(v[1]) for v in actual_cosets.values())==5
        assert sorted(x for v in actual_cosets.values() for x in v[0])==list(range(256))
    # The only m=10 singleton-syndrome patterns compatible with the line bound.
    patterns=[list(t) for t in itertools.product(range(4),repeat=3)
              if sum(t)>=7 and sum(x==3 for x in t)<=1]
    assert patterns==[[2,2,3],[2,3,2],[3,2,2]]
    # All 12 selected triple coordinates differ from one fixed triple by
    # the four within-class pair generators, in the actual seven positions.
    pair_generators=[(1<<0)^(1<<1),(1<<0)^(1<<2),
                     (1<<3)^(1<<4),(1<<5)^(1<<6)]
    pair_span=set(combinations(pair_generators))
    assert len(pair_span)==16
    triples=[(1<<i)^(1<<j)^(1<<k)
             for i in [0,1,2] for j in [3,4] for k in [5,6]]
    assert len(triples)==len(set(triples))==12 and all(x for x in triples)
    assert all(x^triples[0] in pair_span for x in triples)
    # Exact adjacency equality extension counts, using 12 old high-bit flags.
    negative_triples=list(itertools.combinations(range(12),3))
    assert len(negative_triples)==220 and len(set(negative_triples))==220
    assert 12*2==24 and 12*4+12*3+len(negative_triples)==304
    assert 12*12+12*7+220*3==888
    result={'status':'INDEPENDENT_NATIVE_MASK_AND_COMBINATORIAL_CHECKS_PASSED',
            'certificate_sha256':digest(certificate),'source_certificate_sha256':digest(source),
            'reviewed_artifact_sha256':{str(p.relative_to(ROOT)):digest(p) for p in
                [HERE/'proof.md',HERE/'verify.py',Path(__file__).resolve()]},
            'source_lower_values':255,'weight_two_labels':6,'weight_two_lines':1,
            'weight_at_most_three_labels':26,'four_spaces':3,
            'distinct_cosets':48,'all_representative_coset_checks':every_representative,
            'saved_coset_membership_checks':membership_checks,
            'admissible_singleton_group_patterns':patterns,
            'actual_triple_coordinate_vectors':12,
            'specified_packet_variables':24,'specified_packet_clauses':304,
            'specified_packet_signed_literals':888,
            'generic_argument_manually_reviewed':True,
            'formal_or_literal_packet_certification_claimed':False,
            'profile_unsat_or_exact_tensor_rank_claimed':False,
            'scope':'Finite saved-data and analytic-scope corroboration; generic Lean closure and concrete emitter binding are separate.'}
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
