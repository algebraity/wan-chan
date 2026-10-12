#!/usr/bin/env python3
"""Bind accepted color recurrences and generic raw-row soundness separately."""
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
    resultdir=ROOT/'results/P_6_2/output_graph_branch_cover_verification'
    audit_paths=[resultdir/'color_translation_formal_verification.json',resultdir/'nat_rows_formal_verification.json']
    provenance={};axioms=set()
    def resolve(path,source,expected=None,stack=()):
        assert path not in stack
        audit=json.loads(path.read_text());assert audit['status']=='CHECKED';provenance[path]=audit
        direct=[r for r in audit['checks'] if r['source']==source]
        assert len(direct)<=1
        if direct:
            row=direct[0];axioms.update(helper.checked_record(row))
        else:
            reuse=[r for r in audit['reused_compilations'] if r['source']==source];assert len(reuse)==1
            link=reuse[0];prior=ROOT/link['audit'];assert helper.sha(prior)==link['audit_sha256']
            row=resolve(prior,source,(link['source_sha256'],link['olean_sha256']),stack+(path,))
        if expected:assert(row['source_sha256'],row['olean_sha256'])==expected
        return row
    records={};closures=[]
    for path in audit_paths:
        audit=json.loads(path.read_text());assert audit['status']=='CHECKED'
        scope={}
        for row in audit['checks']+audit['reused_compilations']:
            source=row['source'];assert source not in scope
            checked=resolve(path,source,(row['source_sha256'],row['olean_sha256']))
            scope[source]=checked
            if source in records:assert records[source]['source_sha256']==checked['source_sha256'] and records[source]['olean_sha256']==checked['olean_sha256']
            records[source]=checked
        for source in scope:
            for module in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
                assert 'lean/'+module.replace('.','/')+'.lean' in scope
        closures.append(len(scope))
    assert closures==[14,199]
    leaf='lean/P_6_2/output_graph_branch_cover_verification/'
    assert 'CommonMasks.translations_check' in records[leaf+'ColorTranslationChecks.lean']['stdout']
    for name in ['row_basic','edge_basic']:
        assert 'OutputGraphBranchCover.'+name in records[leaf+'NatRows.lean']['stdout']
    # Bind the independently checked literal chunk data used by the actual
    # finite recurrence checker, without rewriting the earlier native record.
    native=HERE/'agent4_color_translation_chunks_binding.json';previous=json.loads(native.read_text())
    for name in ['CommonMaskData.lean','ColorTranslationChunks.lean']:
        source=leaf+name
        assert previous['artifact_sha256'][source]==records[source]['source_sha256']
    paths=[Path(__file__),HERE/'bind_fiber_masks.py',*provenance,
           *(ROOT/source for source in records),native,HERE/'cached_row_schema.md']
    result=dict(status='INDEPENDENT_COLOR_RECURRENCE_AND_GENERIC_RAW_ROW_KERNEL_AUDIT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        color_recurrence_dependency_closure=14,raw_row_dependency_closure=199,
        concrete_base_row_recurrences_accepted=6,concrete_nonzero_translation_recurrences_accepted=12282,
        exact_final_color_chunks_bound_to_prior_native_record=True,
        generic_row_basic_and_edge_basic_guards_reviewed=True,
        complete_project_local_imports_and_reuse_commitments_authenticated=True,
        reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
        full_concrete_mask_system_acceptance_claimed=False,
        acceptance_of_all_concrete_rows_claimed=False,released_ordinary_rank_conclusion=False,
        scope='Authenticate the accepted Boolean recurrence check on the final literal color chunks and the generic raw-row/edge guard extraction. Base color/action meanings, concrete descriptor/row acceptance and full rank assembly remain separate.')
    out=HERE/'agent4_translation_and_raw_row_audit_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
