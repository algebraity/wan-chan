#!/usr/bin/env python3
"""Authenticate the complete unconditional common-case semantic closure."""
import importlib.util,json,re,sys
from pathlib import Path
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('helper',HERE/'bind_fiber_masks.py')
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)


def main():
    path=ROOT/'results/P_6_2/output_graph_branch_cover_verification/accepted_case_semantics_formal_verification.json'
    assert helper.sha(path)=='53291304acd124350ad307fc02f21b31b54af3bb43464bcbbd37d26ae6bc381b'
    audits={};resolved={};records={};axioms=set()
    def load(p):
        if p not in audits:
            a=json.loads(p.read_text());assert a['status']=='CHECKED';audits[p]=a
        return audits[p]
    def resolve(p,source,wanted,stack=()):
        assert p not in stack
        key=(p,source,wanted)
        if key in resolved:return resolved[key]
        a=load(p);direct=[r for r in a['checks'] if r['source']==source]
        assert len(direct)<=1
        if direct:
            row=direct[0]
            if source not in records:axioms.update(helper.checked_record(row))
        else:
            reused=[r for r in a['reused_compilations'] if r['source']==source];assert len(reused)==1
            link=reused[0];previous=ROOT/link['audit'];assert helper.sha(previous)==link['audit_sha256']
            row=resolve(previous,source,(link['source_sha256'],link['olean_sha256']),stack+(p,))
        assert (row['source_sha256'],row['olean_sha256'])==wanted
        if source in records:
            old=records[source];assert (old['source_sha256'],old['olean_sha256'])==wanted
        records[source]=row;resolved[key]=row;return row
    a=load(path);assert len(a['checks'])==0 and len(a['reused_compilations'])==984
    seen=set()
    for row in a['checks']+a['reused_compilations']:
        source=row['source'];assert source not in seen;seen.add(source)
        resolve(path,source,(row['source_sha256'],row['olean_sha256']))
    for source in seen:
        for module in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
            assert 'lean/'+module.replace('.','/')+'.lean' in seen
    leaf='lean/P_6_2/output_graph_branch_cover_verification/'
    endpoint=ROOT/(leaf+'AcceptedCaseSemantics.lean');text=endpoint.read_text()
    assert 'accepted_case_branch_semantics (count : Nat) (row : Nat → RawCachedBranchRow)' in text
    assert '(weight : Nat → Nat)' in text
    assert 'BranchSemantics (makeCaseLookup count row weight) masks' in text
    assert 'make_case_branch_semantics count row weight descriptor_getter_all' in text
    assert '.accepted_case_branch_semantics' in records[str(endpoint.relative_to(ROOT))]['stdout']
    for name,decl in [('DescriptorGetterAssembly.lean','descriptor_getter_all'),
                      ('FiberGetterAssembly.lean','fiber_getter_all'),
                      ('Agent4TransitionGetterAssemblyFinal.lean','transition_getter_meaning'),
                      ('FixedMaskFastAssembly.lean','fixed_mask_fast_eq')]:
        assert '.'+decl in records[leaf+name]['stdout']
    prior_paths=[HERE/'agent4_descriptor_getters_binding.json',HERE/'agent4_span_fiber_chunks_binding.json',
                 HERE/'agent4_fast_fixed_masks_binding.json',HERE/'agent4_common_concrete_bridge_binding.json']
    for prior in prior_paths:
        for source,h in json.loads(prior.read_text())['artifact_sha256'].items():
            if source in seen:assert h==records[source]['source_sha256']
    artifacts=[Path(__file__),HERE/'bind_fiber_masks.py',*audits,*(ROOT/p for p in seen),*prior_paths,
               HERE/'concrete_common_lookup_join.md',HERE/'row_payload_verification.md']
    result=dict(status='INDEPENDENT_UNCONDITIONAL_ACCEPTED_COMMON_CASE_SEMANTICS_CLOSURE_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in artifacts},
        authenticated_source_object_records=984,root_audit_fresh_records=0,root_audit_authenticated_reuses=984,
        every_project_local_import_and_recursive_audit_commitment_authenticated=True,
        all_descriptor_fiber_transition_and_fixed_lookup_components_authenticated=True,
        actual_branch_semantics_has_no_remaining_finite_premises=True,
        arbitrary_case_count_rows_and_weight_function_scope_reviewed=True,
        reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
        released_ordinary_rank_conclusion=False,
        scope='Complete common BranchSemantics for the actual shared mask system and makeCaseLookup. Actual case row/root acceptance, representative weights, complete syndrome coverage and final ordinary-rank assembly remain separate.')
    out=HERE/'agent4_accepted_case_semantics_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
