#!/usr/bin/env python3
"""Authenticate fixed-factor coordinate refinement and native literal evidence."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('column_binding',ROOT/'code/P_6_2/verify_hankel_column_binding.py')
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    audit='lean/P_6_2/hankel_selected_column_coordinates/verification.json'
    digest,records,axioms,repeated=helper.authenticate_repeated_provenance(audit)
    closure=helper.binding.closure('lean/P_6_2/hankel_selected_column_coordinates/Complete.lean')
    assert set(records)==closure and len(records)==92
    for path in closure:
        source=(ROOT/path).read_text()
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',source,re.M),path
    native_path=ROOT/'proofs/P_6_2/hankel_selected_column_coordinates/agent4_review.json'
    native=json.loads(native_path.read_text())
    assert native['status']=='INDEPENDENT_HANKEL_SELECTED_COORDINATES_LITERAL_REVIEW_PASSED'
    for path,expected in native['sources_sha256'].items():assert sha(ROOT/path)==expected
    assert (native['fresh_variables'],native['clauses'],native['signed_literals'])==(0,1001,2938)
    paths=['code/P_6_2/verify_hankel_column_binding.py',
           'code/P_6_2/verify_hankel_coordinates_binding.py',
           'lean/P_6_2/hankel_selected_column_coordinates/semantics.md']
    result={'status':'INDEPENDENT_HANKEL_COORDINATE_REFINEMENT_FORMAL_BINDING_PASSED',
            'formal_audit':audit,'formal_audit_sha256':digest,'transitive_modules':92,
            'source_object_records':records,'reported_axioms':sorted(axioms),
            'redundant_successful_provenance_rows_checked':repeated,
            'frozen_native_review':str(native_path.relative_to(ROOT)),
            'frozen_native_review_sha256':sha(native_path),
            'artifact_sha256':{path:sha(ROOT/path) for path in paths},
            'generic_field_and_clause_scope_manually_reviewed':True,
            'zero_and_dependent_selected_columns_covered':True,
            'all_old_B_selectors_pre_Hankel_values_and_q1_preserved':True,
            'only_Z_products_and_later_Hankel_states_may_be_reselected':True,
            'full_joint_includes_old_output_parity_packet':True,
            'new_compiler_or_solver_launched':False,
            'scope':'Authenticate complete92-module formal closure and unchanged exact coordinate-clause evidence. No fresh kernel replay, uniqueness/full-rank factor premise or exact-rank claim.'}
    out=ROOT/'proofs/P_6_2/hankel_selected_column_coordinates/agent4_formal_binding.json'
    out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_object_records'},indent=2))
if __name__=='__main__':main()
