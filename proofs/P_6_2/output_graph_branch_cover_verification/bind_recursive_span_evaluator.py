#!/usr/bin/env python3
"""Incremental authentication of the universal recursive span evaluator."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE/'bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def body(text, name):
    match = re.search(r'^def '+name+r'\b(.*?)(?=^def |^theorem |^#print|^end )', text, re.M|re.S)
    assert match
    value = match.group(1).split(':=',1)[1]
    return re.sub(r'\s+', '', value)


def main():
    audit_path = ROOT/'results/P_6_2/output_graph_branch_cover_verification/recursive_span_evaluator_verification.json'
    prior_audit_path = ROOT/'results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000320.json'
    prior_binding_path = HERE/'agent4_grouped_rows_000320_binding.json'
    assert helper.sha(audit_path)=='192dbebf5f9c5f80554235d3a5b8efdedfbc798405e7b8e92c5b52e166dde42a'
    assert helper.sha(prior_binding_path)=='f9fae861c7479b002bca5fba9a31238d2fd32fb91c278e9e65ad3dd79e9f257d'
    audit, prior_audit, prior_binding = [json.loads(p.read_text()) for p in [audit_path,prior_audit_path,prior_binding_path]]
    assert prior_binding['artifact_sha256'][str(prior_audit_path.relative_to(ROOT))]==helper.sha(prior_audit_path)
    assert audit['status']==prior_audit['status']=='CHECKED'
    assert audit['lean_version']==prior_audit['lean_version']
    assert audit['mathlib_revision']==prior_audit['mathlib_revision']
    assert len(audit['checks'])==1 and len(audit['frozen_imports'])==201
    prior={r['source']:r for r in prior_audit['reused_compilations']}
    records={}
    for mod,item in audit['frozen_imports'].items():
        source='lean/'+mod.replace('.', '/')+'.lean'
        old=prior[source]
        assert (item['source_sha256'],item['olean_sha256'])==(old['source_sha256'],old['olean_sha256'])
        assert helper.sha(ROOT/source)==item['source_sha256']==prior_binding['artifact_sha256'][source]
        assert item['imports']==re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M)
        for imported in item['imports']:
            assert imported in audit['frozen_imports']
        records[source]=item
    row=audit['checks'][0]
    source='lean/P_6_2/output_graph_branch_cover_verification/RecursiveSpanEvaluator.lean'
    assert row['source']==source
    axioms=helper.checked_record(row)
    assert helper.sha(ROOT/row['checked_source'])==row['source_sha256']
    assert row['public_source_byte_identical_to_checked_source'] is True
    text=(ROOT/source).read_text()
    for theorem in ['span_core_zero','early_eq_core','prefix_span_cap','core_bounded',
                    'prefix_span_fast_eq','fast_queries_eq','fast_payload_eq','fast_block_eq','original_block_of_fast']:
        assert '.'+theorem in row['stdout']
    assert 'theorem prefix_span_fast_eq (p d q : Nat)' in text
    assert 'spanEarly p (min d 8) q' in text
    payload_source='lean/P_6_2/output_graph_branch_cover_verification/PayloadRows.lean'
    payload=(ROOT/payload_source).read_text()
    fast_payload=body(text,'fastPayloadRowCheck').replace('fastQueries','rowQueries')
    fast_payload=fast_payload.replace('PayloadRows.payloadEdgeCheck','payloadEdgeCheck')
    assert fast_payload==body(payload,'payloadRowCheck')
    assert body(text,'fastBlockCheck').replace('fastPayloadRowCheck','payloadRowCheck')==body(payload,'blockCheck')
    assert 'c.weight (2^n.depth+q)' in text
    assert '(h : fastBlockCheck c start a=true)' in text
    assert 'PayloadRows.blockCheck c start a=true := by' in text
    paths=[Path(__file__),HELPER,HERE/'agent4_recursive_span_review.md',
           HERE/'prefix_span_recursive_evaluation.md',ROOT/'lean/P_6_2/output_graph_branch_cover_verification/recursive_span_evaluator_semantics.md',
           audit_path,prior_audit_path,prior_binding_path,ROOT/source,*(ROOT/s for s in records)]
    result=dict(status='INDEPENDENT_UNIVERSAL_RECURSIVE_SPAN_EVALUATOR_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        newly_authenticated_compiler_records=1, previously_authenticated_exact_import_records=201,
        exact_import_source_and_object_versions_match_prior_independent_closure=True,
        universal_all_natural_prefix_depth_query_equality_reviewed=True,
        capped_depth_and_early_zero_semantics_reviewed=True,
        complete_payload_and_block_boolean_bodies_preserved_by_query_substitution=True,
        original_query_order_weight_indices_and_coefficient_labels_preserved=True,
        all_project_local_imports_authenticated=True,
        reported_new_theorem_axioms=sorted(axioms),
        repeated_bulk_rehash_of_all_prior_import_objects=False,
        new_compilations_performed_by_binding=False, accepted_finite_branch_census=False,
        released_ordinary_rank_conclusion=False,
        scope='Universal evaluator equality and exact substitution into the original Boolean predicates; finite row and rank certificates remain separate.')
    output=HERE/'agent4_recursive_span_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if output.exists():
        assert output.read_text()==encoded,'Refusing to change a frozen binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':
    main()
