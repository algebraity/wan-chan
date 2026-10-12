#!/usr/bin/env python3
"""Authenticate generic mask and descriptor soundness, separately from data acceptance."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('fiber_binding',HERE/'bind_fiber_masks.py')
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)


def main():
    results=ROOT/'results/P_6_2/output_graph_branch_cover_verification'
    audit_names=['bit_masks_formal_verification.json','fiber_masks_formal_verification.json',
                 'mask_sets_formal_verification.json','nat_descriptors_formal_verification.json']
    audits={};records={};axioms=set();counts=[]
    for name in audit_names:
        path=results/name;audit=json.loads(path.read_text());assert audit['status']=='CHECKED'
        for row in audit['reused_compilations']:
            assert row['source'] in records
            original=records[row['source']]
            assert (row['source_sha256'],row['olean_sha256'])==(original['source_sha256'],original['olean_sha256'])
            assert any(row['audit_sha256']==helper.sha(p) for p in audits)
        for row in audit['checks']:
            axioms|=helper.checked_record(row)
            assert row['source'] not in records
            records[row['source']]=row
        counts.append((len(audit['checks']),len(audit['reused_compilations'])))
        audits[path]=audit
    assert counts==[(10,0),(2,10),(1,12),(2,13)] and len(records)==15
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
            assert 'lean/'+module.replace('.','/')+'.lean' in records
    key='lean/P_6_2/output_graph_branch_cover_verification/NatDescriptors.lean'
    for name in ['descriptor_survivor_mem','descriptor_cover_sound']:
        assert 'OutputGraphBranchCover.'+name in records[key]['stdout']
    source=(ROOT/key).read_text()
    assert '(hc : descriptorCover e d=true)' in source
    assert '(hv : DescriptorSurvives e d v)' in source
    assert 'structure MaskSystem where' in source
    paths=[Path(__file__),HERE/'bind_fiber_masks.py',*audits,
           *(ROOT/source for source in records),HERE/'descriptor_authentication.md',HERE/'cached_masks.md']
    result=dict(status='INDEPENDENT_GENERIC_DESCRIPTOR_KERNEL_AUDIT_AND_MASK_SYSTEM_PREMISES_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        authenticated_source_object_records=15,mask_set_dependency_closure=13,
        descriptor_dependency_closure=15,reported_axioms=sorted(axioms),
        exact_mask_system_color_translate_normalization_dependency_premises_reviewed=True,
        survivor_mask_iff_exact_descriptor_predicate_reviewed=True,
        checked_mask_inclusion_implies_actual_child_membership_reviewed=True,
        all_project_local_imports_covered=True,new_compilations_performed_by_binding=False,
        concrete_literal_mask_system_acceptance_claimed=False,
        concrete_node_to_descriptor_binding_claimed=False,released_ordinary_rank_conclusion=False,
        scope='Authenticate generic set-mask and descriptor soundness under explicit mathematical mask meanings. Concrete literal system acceptance, typed node correspondence for all cases and final rank assembly remain separate.')
    out=HERE/'agent4_descriptor_soundness_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
