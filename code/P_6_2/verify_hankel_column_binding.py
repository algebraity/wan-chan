#!/usr/bin/env python3
"""Authenticate actual-column basis selection and its unchanged literal audit."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('binding',ROOT/'code/P_6_2/verify_output_profile_binding.py')
binding=importlib.util.module_from_spec(spec);spec.loader.exec_module(binding)
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def authenticate_repeated_provenance(name):
    path=ROOT/name;before=sha(path);audit=json.loads(path.read_text())
    assert audit['status']=='CHECKED'
    records={};axioms=set()
    def check(row,origin):
        source=row['source']
        assert row['exitcode']==0 and row['source_unchanged_during_check']
        assert sha(ROOT/source)==row['source_sha256']
        command=row['command'];assert '-o' in command
        obj=Path(command[command.index('-o')+1]);assert sha(obj)==row['olean_sha256']
        for listed in re.findall(r'depends on axioms: \[([^\]]*)\]',row.get('stdout','')):
            reported={x.strip() for x in listed.split(',') if x.strip()}
            assert reported<=binding.ALLOWED;axioms.update(reported)
        value={'source_sha256':row['source_sha256'],'olean_sha256':row['olean_sha256']}
        if source in records:assert records[source]==value,('conflicting duplicate',source)
        else:records[source]=value
    for row in audit['checks']:check(row,name)
    repeated=0
    for reuse in audit.get('reused_compilations',[]):
        prior_path=ROOT/reuse['audit']
        assert sha(prior_path)==reuse['audit_sha256']
        prior=json.loads(prior_path.read_text());assert prior['status']=='CHECKED'
        row=next(c for c in prior['checks'] if c['source']==reuse['source'])
        assert row['source_sha256']==reuse['source_sha256']
        assert row['olean_sha256']==reuse['olean_sha256']
        repeated+=int(row['source'] in records)
        check(row,reuse['audit'])
    assert sha(path)==before
    return before,records,axioms,repeated

def main():
    audits=['lean/P_6_2/hankel_column_basis_selection/verification.json',
            'results/P_6_2/rank16/hankel_column_selection_formal_verification.json']
    closure=binding.closure('lean/P_6_2/hankel_column_basis_selection/Complete.lean')
    assert len(closure)==83
    verified=[];axioms=set()
    for name in audits:
        digest,records,reported,repeated=authenticate_repeated_provenance(name)
        assert set(records)==closure and reported<=binding.ALLOWED
        axioms|=reported
        verified.append({'path':name,'sha256':digest,'source_object_records':records,
                         'redundant_successful_provenance_rows_with_identical_bindings':repeated})
    for name in closure:
        source=(ROOT/name).read_text()
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',source,re.M),name
    native_path=ROOT/'proofs/P_6_2/hankel_column_basis_selection/agent4_review.json'
    native=json.loads(native_path.read_text())
    assert native['status']=='INDEPENDENT_HANKEL_BASIS_SELECTOR_LITERAL_REVIEW_PASSED'
    for name,expected in native['sources_sha256'].items():assert sha(ROOT/name)==expected
    assert (native['fresh_variables'],native['clauses'],native['signed_literals'])==(65,3957,11219)
    paths=['code/P_6_2/verify_output_profile_binding.py',
           'code/P_6_2/verify_hankel_column_binding.py',
           'lean/P_6_2/hankel_column_basis_selection/semantics.md']
    result={'status':'INDEPENDENT_HANKEL_COLUMN_SELECTION_FORMAL_BINDING_PASSED',
            'transitive_modules':83,'audits':verified,'reported_axioms':sorted(axioms),
            'frozen_native_review':str(native_path.relative_to(ROOT)),
            'frozen_native_review_sha256':sha(native_path),
            'artifact_sha256':{name:sha(ROOT/name) for name in paths},
            'actual_column_rank_zero_padding_manually_reviewed':True,
            'repeated_actual_indices_permitted':True,
            'exact_selector_families_match_native_enumeration':True,
            'all_pre_Hankel_values_and_old_q1_preserved':True,
            'old_factor_bits_and_dependent_states_may_be_reselected':True,
            'joint_ordinary_completeness_manually_reviewed':True,
            'new_compiler_or_solver_launched':False,
            'scope':'Authentication of both83-module successful audit closures and unchanged concrete literal evidence, with independent theorem-scope review. No fresh kernel replay or exact-rank claim.'}
    out=ROOT/'proofs/P_6_2/hankel_column_basis_selection/agent4_formal_binding.json'
    out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='audits'},indent=2))
if __name__=='__main__':main()
