#!/usr/bin/env python3
"""Read-only exact compiler provenance for the combined small-output endpoint."""
import argparse
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
source=ROOT/'proofs/T_7_2/residual_projection_support/verify_component_bindings.py'
spec=importlib.util.spec_from_file_location('independent_small_output_artifact_audit',source)
module=importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def verify():
    production=module.audit('results/T_7_2/rank17/small_output_formal_verification.json')
    assert production['targets']==['T_7_2/residual_hyperplane_multiplicities/CombinedSmallOutputs.lean']
    assert (production['recursive_public_project_sources'],production['fresh_successful_commands'],
            production['authenticated_exact_object_reuses'])==(49,2,47)
    historical=module.audit('lean/T_7_2/residual_hyperplane_multiplicities/combined_small_output_verification.json',False)
    assert (historical['recursive_public_project_sources'],historical['fresh_successful_commands'],
            historical['authenticated_exact_object_reuses'])==(49,1,48)
    old_rows={row['source']:row for row in historical['records']}
    versions=[]
    for row in production['records']:
        old=old_rows[row['source']]
        assert old['source_sha256']==row['source_sha256']
        versions.append({'source':row['source'],'source_sha256':row['source_sha256'],
                         'historical_accepted_object_sha256':old['object_sha256'],
                         'production_accepted_object_sha256':row['object_sha256'],
                         'both_actual_object_versions_independently_rehashed':True,
                         'object_bytes_equal':old['object_sha256']==row['object_sha256']})
    return {'status':'INDEPENDENT_T7_SMALL_OUTPUT_COMPONENT_BINDINGS_PASSED',
            'independent_audit_implementation':str(source.relative_to(ROOT)),
            'independent_audit_implementation_sha256':module.digest(source),
            'clean_production_closure':production,'historical_small_output_closure':historical,
            'historical_and_production_object_versions':versions,
            'source_equality_never_substituted_for_object_equality':True,
            'new_lean_or_solver_execution_by_this_check':False,
            'scope':'Actual complete accepted producer commands, objects and original import receipts for CombinedSmallOutputs, preserving all prior packets. Numeric literals, semantic review and solver outcomes are separate.'}


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    print(json.dumps(verify(),indent=2))
