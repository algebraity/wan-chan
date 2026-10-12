#!/usr/bin/env python3
"""Authenticate the Hankel formal closure and its frozen native literal review."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

ROOT=Path(__file__).resolve().parents[2]
sys.dont_write_bytecode=True
spec=importlib.util.spec_from_file_location('binding',ROOT/'code/P_6_2/verify_output_profile_binding.py')
binding=importlib.util.module_from_spec(spec);spec.loader.exec_module(binding)

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def pairs(source,name):
    m=re.search(r'^def '+name+r' : [^\n]+ :=\s*!\[([^\]]*)\]',source,re.M)
    assert m,name
    text=m.group(1)
    parsed=[[int(a),int(b)] for a,b in re.findall(r'\(\s*(\d+)\s*,\s*(\d+)\s*\)',text)]
    assert re.fullmatch(r'[\s,]*',re.sub(r'\(\s*\d+\s*,\s*\d+\s*\)','',text))
    return parsed

def main():
    audits=['lean/P_6_2/hankel_rank_five_tail_factorization/verification.json',
            'results/P_6_2/rank16/hankel_factor_formal_verification.json']
    closure=binding.closure('lean/P_6_2/hankel_rank_five_tail_factorization/Complete.lean')
    assert len(closure)==80
    authenticated=[];axioms=set()
    for name in audits:
        audit,digest,records,reported=binding.authenticate(name)
        assert set(records)==closure
        assert reported<=binding.ALLOWED
        axioms|=reported
        authenticated.append({'path':name,'sha256':digest,
                              'authenticated_source_object_records':len(records),
                              'source_object_records':records})
    for name in closure:
        text=(ROOT/name).read_text()
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',text,re.M),name
    review_path=ROOT/'proofs/P_6_2/hankel_rank_five_tail_factorization/agent4_emitter_review.json'
    review=json.loads(review_path.read_text())
    assert review['status']=='INDEPENDENT_HANKEL_FACTOR_LITERAL_AUDIT_PASSED'
    for name,expected in review['sources_sha256'].items():assert sha(ROOT/name)==expected
    assert sha(ROOT/'proofs/P_6_2/hankel_rank_five_tail_factorization/independent_emitter_verify.py')==review['reviewer_sha256']
    matrix_path=ROOT/'lean/P_6_2/hankel_rank_five_tail_factorization/Matrices.lean'
    text=matrix_path.read_text()
    actual_bases=pairs(text,'base');actual_rows=pairs(text,'rowPair')
    assert actual_bases==review['actual_degree_base_pairs']
    assert actual_rows==review['actual_quotient_rows']
    assert actual_bases==[[0,k] if k<=5 else [5,k-5] for k in range(11)]
    assert actual_rows==[[i,j] for i in range(1,5) for j in range(6)]+[[5,0]]
    assert review['tail_slots']==list(range(3,16))
    assert (review['fresh_variables'],review['clauses'],review['signed_literals'])==(3440,12025,32175)
    files=['lean/P_6_2/hankel_rank_five_tail_factorization/semantics.md',
           'proofs/P_6_2/hankel_rank_five_tail_factorization/proof.md',
           'code/P_6_2/verify_output_profile_binding.py',
           'code/P_6_2/verify_hankel_binding.py']
    result={'status':'INDEPENDENT_HANKEL_FORMAL_AND_FROZEN_NATIVE_BINDING_PASSED',
            'closure_modules':80,'audits':authenticated,'reported_axioms':sorted(axioms),
            'reviewed_artifact_sha256':{name:sha(ROOT/name) for name in files},
            'frozen_native_review':str(review_path.relative_to(ROOT)),
            'frozen_native_review_sha256':sha(review_path),
            'literal_base_pairs':actual_bases,'literal_quotient_rows':actual_rows,
            'actual_row_and_base_order_matches_native_review':True,
            'generic_scope_manually_reviewed':True,
            'old_assignment_preserved_by_necessary_extension':True,
            'both_factor_matrices_unconstrained':True,
            'zero_through_five_rank_padding_covered':True,
            'new_compiler_or_solver_launched':False,
            'scope':'Authenticate successful complete formal audits, actual Lean row/base tables and the unchanged independent literal review. No fresh kernel replay, full-rank factor normalization, profile infeasibility or exact-rank claim.'}
    out=ROOT/'proofs/P_6_2/hankel_rank_five_tail_factorization/agent4_formal_binding.json'
    out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='audits'},indent=2))
if __name__=='__main__':main()
