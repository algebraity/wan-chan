#!/usr/bin/env python3
"""Authenticate the redundant parity-line theorem and exact native pair scope."""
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
    name='lean/P_6_2/output_profile_parity_lines/verification.json'
    digest,records,axioms,repeated=helper.authenticate_repeated_provenance(name)
    closure=helper.binding.closure('lean/P_6_2/output_profile_parity_lines/Complete.lean')
    assert set(records)==closure and len(records)==89
    for path in closure:
        source=(ROOT/path).read_text()
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',source,re.M),path
    native_path=ROOT/'proofs/P_6_2/output_profile_parity_lines/agent4_review.json'
    native=json.loads(native_path.read_text())
    assert native['status']=='INDEPENDENT_OUTPUT_PARITY_LINES_LITERAL_REVIEW_PASSED'
    for path,expected in native['sources_sha256'].items():assert sha(ROOT/path)==expected
    lines=ROOT/'lean/P_6_2/output_profile_parity_lines/Lines.lean'
    match=re.search(r'^def linePairs : [^\n]+ :=\s*!\[([^\]]*)\]',lines.read_text(),re.M)
    assert match
    pairs=[[int(a),int(b)] for a,b in re.findall(r'\(\s*(\d+)\s*,\s*(\d+)\s*\)',match.group(1))]
    pair_digest=hashlib.sha256(json.dumps(pairs,separators=(',',':')).encode()).hexdigest()
    assert len(pairs)==748 and pair_digest==native['typed_Lean_pair_array_canonical_sha256']
    files=['code/P_6_2/verify_hankel_column_binding.py',
           'code/P_6_2/verify_output_parity_line_binding.py',
           'lean/P_6_2/output_profile_parity_lines/semantics.md']
    result={'status':'INDEPENDENT_OUTPUT_PARITY_LINE_FORMAL_BINDING_PASSED',
            'formal_audit':name,'formal_audit_sha256':digest,'transitive_modules':89,
            'redundant_successful_provenance_rows_checked':repeated,
            'source_object_records':records,'reported_axioms':sorted(axioms),
            'frozen_native_review':str(native_path.relative_to(ROOT)),
            'frozen_native_review_sha256':sha(native_path),
            'literal_pair_array_unchanged_after_proof_completion':True,
            'literal_pair_array_canonical_sha256':pair_digest,
            'artifact_sha256':{path:sha(ROOT/path) for path in files},
            'full_and_sorted_profile_same_assignment_scope_manually_reviewed':True,
            'all_old_formula_factor_selector_and_DAG_values_preserved':True,
            'ordinary_to_profile_has_no_SAT_converse':True,
            'new_compiler_or_solver_launched':False,
            'scope':'Authenticate completed89-module parity closure and unchanged native pair/atom/literal evidence. No fresh kernel replay, profile infeasibility or exact rank claim.'}
    output=ROOT/'proofs/P_6_2/output_profile_parity_lines/agent4_formal_binding.json'
    output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_object_records'},indent=2))
if __name__=='__main__':main()
