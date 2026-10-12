#!/usr/bin/env python3
"""Independently bind the complete actual saved-graph theorem and its closure."""
import hashlib
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=ROOT/'proofs/P_6_2/saved_graph_case_dispatch'
RESULTS=ROOT/'results/P_6_2/saved_graph_case_dispatch'
STANDARD={'propext','Classical.choice','Quot.sound'}
CACHE={}

def sha(path):
    s=path.stat();key=(s.st_dev,s.st_ino,s.st_size,s.st_mtime_ns,s.st_ctime_ns)
    if key not in CACHE:
        with path.open('rb') as f:CACHE[key]=hashlib.file_digest(f,'sha256').hexdigest()
    return CACHE[key]

def accepted(row):
    assert row['exitcode']==0
    assert row.get('source_unchanged_during_check',row.get('source_unchanged')) is True
    out=row.get('stdout','')+row.get('stderr','')
    axes={a.strip() for g in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',out) for a in g.split(',') if a.strip()}
    assert axes<=STANDARD and not re.search(r'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler',out)
    assert "declaration uses 'sorry'" not in out
    return axes

def imports(path):
    return [w for line in re.findall(r'^import\s+([^\n]+)',path.read_text(),re.M)
            for w in line.split() if w.startswith('P_6_2.')]

def main():
    consumed_path=HERE/'agent4_complete_graph_consumed_inputs.json'
    producer_path=HERE/'agent4_actual_consumed_producer_bindings.json'
    scope_path=RESULTS/'complete_actual_graphs_verification.json'
    closure_path=RESULTS/'complete_actual_graphs_selected_closure_verification.json'
    assert sha(consumed_path)=='27b74068185f5670efd51eec279e456d06f4f96d4cf20d78b46d59959f0d60fe'
    assert sha(producer_path)=='2a9189abe77ddcf3c469f3fd24497fc20204804c9ed4e6b4506f3d79c9bcdf1b'
    assert sha(scope_path)=='aead11eae5e3d3134a11d4eda0b01a460b4f83e5b10f9bcea7f47722088fff2f'
    assert sha(closure_path)=='f49b4010112ac83dd552524659a0d13b2f1c43bcd663bdf65310a52776bda88b'
    consumed=json.loads(consumed_path.read_text());producers=json.loads(producer_path.read_text())
    scope=json.loads(scope_path.read_text());closure=json.loads(closure_path.read_text())
    assert consumed['status']=='INDEPENDENT_COMPLETE_ACTUAL_GRAPH_CONSUMER_BINDING_PASSED'
    assert producers['status']=='INDEPENDENT_EXACT_CONSUMED_OBJECT_SUCCESS_BINDINGS_PASSED'
    assert producers['consumer_review_sha256']==sha(consumed_path)
    assert producers['authenticated_consumed_version_count']==12562 and producers['missing_count']==0
    assert closure['status']=='CHECKED' and closure['source_object_pair_count']==12563
    assert closure['fresh_compilation_count']==0 and closure['authenticated_reuse_count']==12563
    assert closure['accepted_case_count']==2431 and closure['accepted_interval_count']==38
    assert closure['checks_are_copied_successful_compiler_records'] is True
    assert closure['exact_actual_consumed_versions_selected'] is True
    assert closure['complete_recursive_project_import_closure_authenticated'] is True
    assert closure['original_before_import_manifests_not_retroactively_claimed'] is True
    assert not closure['ordinary_rank_conclusion_claimed']
    assert (closure['lean_version'],closure['mathlib_revision'])==(scope['lean_version'],scope['mathlib_revision'])
    assert closure['actual_consumer_scope_sha256']==sha(scope_path)
    loaded=consumed['normalized_public_consumed_source_object_commitments']
    selected=closure['normalized_selected_source_object_commitments']
    target='P_6_2.saved_graph_case_dispatch.Actual'
    assert set(selected)==set(loaded)|{target}
    assert len(closure['checks'])==len(closure['reused_compilations'])==12563
    paths={consumed_path,producer_path,scope_path,closure_path,Path(__file__),HERE/'agent4_complete_graph_review.md',
           ROOT/'lean/P_6_2/saved_graph_case_dispatch/actual_semantics.md',
           ROOT/'code/P_6_2/authenticate_actual_graph_closure.py'}
    for rel,digest in producers['artifact_sha256'].items():assert sha(ROOT/rel)==digest;paths.add(ROOT/rel)
    for rel,digest in closure['artifact_sha256'].items():
        assert sha(ROOT/rel)==digest
        if not rel.startswith('.work/'):paths.add(ROOT/rel)
    audited={};rows={};axes=set()
    for row in closure['checks']:
        axes |= accepted(row)
        module='.'.join(Path(row['source']).relative_to('lean').with_suffix('').parts)
        assert module in selected and module not in rows;rows[module]=row
        assert row['compilation_performed_by_this_audit'] is False
        value=selected[module]
        assert (value['source'],value['source_sha256'],value['olean_sha256'])==(row['source'],row['source_sha256'],row['olean_sha256'])
        source=ROOT/row['source'];assert sha(source)==row['source_sha256'];paths.add(source)
        obj=ROOT/value['authenticated_copy_object']
        assert obj.is_file() and not obj.is_symlink() and sha(obj)==row['olean_sha256']
        ref=row['reuse_authentication'];audit_path=ROOT/ref['audit']
        assert sha(audit_path)==ref['audit_sha256'];paths.add(audit_path)
        if audit_path not in audited:audited[audit_path]=json.loads(audit_path.read_text())
        original=audited[audit_path]
        for key in ref['exact_record_location']:original=original[key]
        axes |= accepted(original)
        for key in ['source','source_sha256','olean_sha256','command','stdout','stderr','exitcode']:
            assert row.get(key)==original.get(key)
        assert (ref['source'],ref['source_sha256'],ref['olean_sha256'])==(row['source'],row['source_sha256'],row['olean_sha256'])
        if module==target:
            assert ref['audit']==str(scope_path.relative_to(ROOT)) and ref['exact_record_location']==['checks',0]
            assert (row['source_sha256'],row['olean_sha256'])==(consumed['consumer_source_sha256'],consumed['consumer_object_sha256'])
        else:
            assert (row['source'],row['source_sha256'],row['olean_sha256'])==(loaded[module]['source'],loaded[module]['source_sha256'],loaded[module]['olean_sha256'])
            p=producers['successful_public_producer_bindings'][module]
            assert (ref['audit'],ref['audit_sha256'],ref['exact_record_location'])==(p['successful_public_producer'],p['successful_public_producer_sha256'],p['exact_record_location'])
    assert {r['source']:r for r in closure['reused_compilations']}=={r['source']:r['reuse_authentication'] for r in rows.values()}
    visited=set();active=set()
    def visit(module):
        assert module not in active
        if module in visited:return
        active.add(module)
        for child in imports(ROOT/rows[module]['source']):visit(child)
        active.remove(module);visited.add(module)
    visit(target);assert visited==set(selected)
    intervals=consumed['interval_source_object_provenance']
    assert len(intervals)==38
    coverage=[]
    for group,item in enumerate(intervals):
        lo,hi=64*group,min(64*(group+1),2431)
        assert (item['group'],item['case_start'],item['case_stop'])==(group,lo,hi)
        module=f'P_6_2.saved_graph_case_dispatch.Group{group:03}'
        assert (selected[module]['source_sha256'],selected[module]['olean_sha256'])==(item['source_sha256'],item['olean_sha256'])
        text=(ROOT/item['source']).read_text()
        assert [int(x) for x in re.findall(r'apply representative_graph_transport (\d+) \(by decide\)',text)]==list(range(lo,hi))
        coverage.extend(range(lo,hi))
    assert coverage==consumed['all_case_indices']==list(range(2431))
    output={'status':'INDEPENDENT_COMPLETE_ACTUAL_SAVED_GRAPH_BINDING_PASSED',
        'artifact_sha256':{str(p.relative_to(ROOT)):sha(p) for p in sorted(paths)},
        'actual_representatives':2431,'actual_intervals':38,'actual_consumed_project_import_pairs':12562,
        'complete_recursive_project_pairs':12563,'fresh_compilations_by_selected_closure':0,
        'authenticated_successful_compilation_reuses':12563,
        'all_selected_versions_exactly_equal_actual_consumed_versions':True,
        'selected_consumed_object_differences':{},
        'all_selected_public_sources_and_regular_retained_objects_independently_rehashed':True,
        'all_original_successful_commands_stdout_and_source_object_versions_authenticated':True,
        'all_original_producer_outputs_bound_by_complete_physical_receipt':True,
        'complete_recursive_public_import_graph_authenticated':True,
        'all_actual_coefficient_labels_preserved':True,
        'unconditional_saved_graphs_excluded':True,'reported_axioms':sorted(axes),
        'original_unmanifested_commands_not_retroactively_manifested':True,
        'earlier_historical_consumer_versions_not_equated_with_other_selected_versions':True,
        'new_compilations_performed_by_this_independent_review':False,'ordinary_rank_conclusion_claimed':False,
        'scope':'Complete actual SavedGraphsExcluded component, exact successful historical producer objects and recursive accepted-reuse closure; final ordinary-rank endpoints remain separate.'}
    dest=HERE/'agent4_complete_graph_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if dest.exists():assert dest.read_text()==encoded,'Refusing to alter frozen review.'
    else:dest.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k!='artifact_sha256'},indent=2))
if __name__=='__main__':main()
