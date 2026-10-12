#!/usr/bin/env python3
"""Authenticate updated abstract syndrome, heavy, raw-cover and branch bridges."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('fiber',HERE/'bind_fiber_masks.py')
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)


def main():
    names=['output_graph_branch_cover_verification','thirteen_syndrome_normalization',
           'heavy_syndrome_shape_cover','output_graph_raw_syndrome_cover_verification']
    counts=[281,131,128,1];records={};audits=[];axioms=set()
    for name,count in zip(names,counts,strict=True):
        path=ROOT/'results/P_6_2'/name/'generic_bridge_formal_verification.json'
        audit=json.loads(path.read_text());assert audit['status']=='CHECKED'
        assert len(audit['checks'])==count and not audit['reused_compilations']
        audits.append(path);seen=set()
        for row in audit['checks']:
            assert row['source'] not in seen;seen.add(row['source'])
            axioms|=helper.checked_record(row)
            if row['source'] in records:
                old=records[row['source']]
                assert (old['source_sha256'],old['olean_sha256'])==(row['source_sha256'],row['olean_sha256'])
            records[row['source']]=row
        for source in seen:
            for module in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
                assert 'lean/'+module.replace('.','/')+'.lean' in seen
    leaf='lean/P_6_2/output_graph_branch_cover_verification/'
    endpoints={
        leaf+'TypedDescriptors.lean':['typed_survives_descriptor','checked_descriptor_covers_typed'],
        leaf+'CacheSteps.lean':['cache_valid_extension','projectedSpan_root','cache_valid_root'],
        leaf+'TypedRows.lean':['checked_queries_bound','checked_rows_conditional_cover','checked_case_no_embedding'],
    }
    for source,decls in endpoints.items():
        for name in decls:assert 'OutputGraphBranchCover.'+name in records[source]['stdout']
    typed=(ROOT/(leaf+'TypedRows.lean')).read_text()
    assert '(hc : CheckedRows c)' in typed and '(he : BranchSemantics c e)' in typed
    assert '(hs : e.spans (c.spanIndex root.val)=1)' in typed
    assert '(hst : c.stabilizerMask root.val=63)' in typed
    heavy=ROOT/'lean/P_6_2/heavy_syndrome_shape_cover/Checks.lean'
    text=heavy.read_text();assert 'a.toList.all (recordCheck marked k) && strictBlockCheck marked a' in text
    raw='lean/P_6_2/output_graph_raw_syndrome_cover_verification/Cover.lean'
    for name in ['exhaustive_list','choice_domain_card','exhaustive_choices','transport_of_exhaustive_cover']:
        assert 'RawSyndromeCover.'+name in records[raw]['stdout']
    extra=[HERE/'cached_masks.md',HERE/'descriptor_authentication.md',HERE/'cached_row_schema.md',
           HERE.parent/'heavy_syndrome_shape_cover/agent4_review.json',
           HERE.parent/'output_graph_raw_syndrome_cover_verification/agent4_review.json',
           HERE.parent/'prefix_refined_output_code_obstruction/agent4_representative_transport_review.json']
    paths=[Path(__file__),HERE/'bind_fiber_masks.py',*audits,*(ROOT/source for source in records),*extra]
    result=dict(status='INDEPENDENT_UPDATED_GENERIC_SYNDROME_COVER_AND_CONDITIONAL_BRANCH_BRIDGES_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        branch_closure=281,syndrome_closure=131,heavy_predicate_closure=128,raw_finite_cardinality_cover_closure=1,
        authenticated_unique_source_object_records=len(records),all_project_local_imports_covered=True,
        raw_predicate_to_exact_typed_conditional_cover_interface_reviewed=True,
        parent_carried_cache_meanings_and_exact_child_propagation_reviewed=True,
        explicit_concrete_rows_descriptors_transitions_fixed_masks_and_root_premises_reviewed=True,
        actual_heavy_point_field_maps_and_bounded_inverse_predicate_reviewed=True,
        within_block_strict_order_guard_present=True,
        equal_cardinality_injective_raw_choice_cover_theorem_authenticated=True,
        reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
        complete_literal_heavy_or_raw_cover_acceptance_claimed=False,
        concrete_all_case_branch_acceptance_claimed=False,released_ordinary_rank_conclusion=False,
        scope='Authenticate the updated generic interfaces and their explicit finite premises. Complete literal coverage, direct transports, representative meanings, all concrete row predicates and final ordinary-rank assembly remain separate.')
    out=HERE/'agent4_updated_generic_bridges_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
