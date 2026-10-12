#!/usr/bin/env python3
"""Incremental exact original-row proof authentication for group 9."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
HELPER=HERE/'bind_fiber_masks.py'
spec=importlib.util.spec_from_file_location('helper',HELPER)
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
uncached=helper.sha;cache={}
def sha(p):
    p=Path(p);st=p.stat();key=(p.resolve(),st.st_ino,st.st_size,st.st_mtime_ns)
    if key not in cache:cache[key]=uncached(p)
    return cache[key]
helper.sha=sha


def main():
    results=ROOT/'results/P_6_2/output_graph_branch_cover_verification'
    full_path=results/'grouped_rows_formal_000512.json';scoped_path=results/'grouped_rows_kernel_000512.json'
    group_path=results/'grouped_rows_kernel_group009.json'
    old_path=results/'grouped_rows_formal_000448.json';old_scoped_path=results/'grouped_rows_kernel_000448.json'
    old_binding_path=HERE/'agent4_grouped_rows_000448_binding.json'
    weight_path=results/'case_weight_bindings_kernel_verification.json';weight_binding_path=HERE/'agent4_all_case_weights_binding.json'
    rep_path=ROOT/'results/P_6_2/prefix_refined_output_code_obstruction/representative_formal_verification.json'
    rep_binding_path=HERE.parent/'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json'
    for p,h in {full_path:'754aff5621bf79ad1ee0d0f170d197accfa2a9ae973f01c3a9e918ff88e45274',scoped_path:'7060544a54f88b1d761e986d3264d3a33cc98cb7635d05d71a2f093ef6f39ea7',group_path:'d84f34b110246a4a12de112f6cb222b42069f4fd0fbfb3b4d2ec70c03ce8b014',old_binding_path:'15b68e1394e3d30d7d79a110ffe1ab725ce30ce8aa42769db5f9bbe664eae73c'}.items():assert sha(p)==h
    full,scoped,group,old,old_scoped,old_binding,weight,weight_binding,rep,rep_binding=[json.loads(p.read_text()) for p in [full_path,scoped_path,group_path,old_path,old_scoped_path,old_binding_path,weight_path,weight_binding_path,rep_path,rep_binding_path]]
    for p,b in [(old_path,old_binding),(old_scoped_path,old_binding),(weight_path,weight_binding),(rep_path,rep_binding)]:assert b['artifact_sha256'][str(p.relative_to(ROOT))]==sha(p)
    assert full['status']==scoped['status']==group['status']=='CHECKED'
    assert not full['checks'] and len(full['reused_compilations'])==3414
    current={r['source']:r for r in full['reused_compilations']};previous={r['source']:r for r in old['reused_compilations']}
    known={s:{(r['source_sha256'],r['olean_sha256'])} for s,r in previous.items()}
    for a in [weight,rep]:
        for r in a.get('checks',[])+a.get('reused_compilations',[]):known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    assert len(previous)==3199 and set(previous)<=set(current)
    for s,r in previous.items():assert (current[s]['source_sha256'],current[s]['olean_sha256'])==(r['source_sha256'],r['olean_sha256'])
    added=set(current)-set(previous);assert len(added)==215
    audits={};resolved={};checked=set();axioms=set(old_binding['reported_axioms'])
    def resolve(p,s,pair,stack=()):
        assert p not in stack
        key=(p,s,pair)
        if key in resolved:return resolved[key]
        if p not in audits:audits[p]=json.loads(p.read_text());assert audits[p]['status']=='CHECKED'
        a=audits[p];direct=[r for r in a.get('checks',[]) if r['source']==s]
        if direct:
            assert len(direct)==1;r=direct[0]
            assert (r['source_sha256'],r['olean_sha256'])==pair
            if s not in checked:
                axioms.update(helper.checked_record(r));checked.add(s)
                if r.get('checked_source'):assert sha(ROOT/r['checked_source'])==r['source_sha256']
        else:
            candidates=[r for r in a.get('reused_compilations',[]) if r['source']==s];assert len(candidates)==1
            link=candidates[0];p2=ROOT/link['audit'];assert sha(p2)==link['audit_sha256']
            r=resolve(p2,s,(link['source_sha256'],link['olean_sha256']),stack+(p,))
            assert (r['source_sha256'],r['olean_sha256'])==pair
        resolved[key]=r;return r
    known_added=[];new_added=[]
    for s,r in current.items():
        assert sha(ROOT/s)==r['source_sha256'];p=ROOT/r['audit'];assert sha(p)==r['audit_sha256']
        for mod in re.findall(r'^import (P_6_2\.\S+)',(ROOT/s).read_text(),re.M):assert 'lean/'+mod.replace('.','/')+'.lean' in current
        if s in added:
            pair=(r['source_sha256'],r['olean_sha256'])
            if pair in known.get(s,set()):known_added.append(s)
            else:resolve(p,s,pair);new_added.append(s)
            copied=ROOT/'.work/agent1/P_6_2/grouped_rows_closure_000512_olean'/(s.removeprefix('lean/').removesuffix('.lean')+'.olean')
            assert copied.is_file() and not copied.is_symlink() and sha(copied)==r['olean_sha256']
    old_pairs={(r['source'],r['source_sha256'],r['olean_sha256']) for r in old_scoped['checks']}
    assert len(scoped['checks'])==1157 and len(group['checks'])==214
    assert {(r['source'],r['source_sha256'],r['olean_sha256']) for r in scoped['checks']}==old_pairs|{(r['source'],r['source_sha256'],r['olean_sha256']) for r in group['checks']}
    assert all(scoped['frozen_imports'][m]==r for m,r in old_scoped['frozen_imports'].items())
    snapshot=ROOT/'.work/agent1/P_6_2/grouped_case_rows/audits/GroupedCaseRows009.inputs.json'
    loaded=json.loads(snapshot.read_text());normalized={}
    assert len(loaded)==1201
    for mod,r in loaded.items():
        s='lean/'+mod.replace('.','/')+'.lean';n=dict(r,source=s)
        assert n==group['frozen_imports'][mod]==scoped['frozen_imports'][mod]
        assert sha(ROOT/r['source'])==r['source_sha256']
        assert r['imports']==re.findall(r'^import (P_6_2\.\S+)',(ROOT/s).read_text(),re.M)
        assert all(m in loaded for m in r['imports']);normalized[mod]=n
    manifest=ROOT/scoped['case_manifest'];assert sha(manifest)==scoped['case_manifest_sha256']
    cases={r['index']:r for r in json.loads(manifest.read_text())['cases']}
    groups=[g['group'] for g in scoped['accepted_groups']];assert groups==[0,1,2,3,4,9,10,12]
    selected=[i for g in groups for i in range(64*g,64*(g+1))]
    assert len(selected)==scoped['accepted_case_count']==512
    assert sum(cases[i]['node_count'] for i in selected)==scoped['accepted_node_count']==349799
    source='lean/P_6_2/output_graph_branch_cover_verification/GroupedCaseRows009.lean'
    text=(ROOT/source).read_text();ids=[int(x) for x in re.findall(r'^namespace TanukiP62.OutputGraphBranchCover.GroupedCase(\d{4})$',text,re.M)]
    assert ids==list(range(576,640))
    statistics=dict(cases=64,nodes=0,blocks=0,whole_case_reuses=0,fresh_blocks=0,retained_blocks=0)
    proof_record=resolve(ROOT/current[source]['audit'],source,(current[source]['source_sha256'],current[source]['olean_sha256']))
    for i in ids:
        c=cases[i];statistics['nodes']+=c['node_count'];statistics['blocks']+=c['block_count']
        segment=re.search(rf'namespace TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}\n(.*?)end TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}',text,re.S).group(1)
        assert f'makeCaseLookup Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in segment
        assert f'accepted_case_no_embedding Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in segment
        assert 'Coeff →ₗ[F2] Packed' in segment and f'AcceptedCase{i:04d}.weight_binding q' in segment
        if f'AcceptedCase{i:04d}.rows_checked i hi' in segment:statistics['whole_case_reuses']+=1
        else:
            blocks=re.findall(r'theorem block_(\d{5}) : blockCheck caseLookup (\d+) 'rf'Case{i:04d}\.rowBlock\d{{5}}=true := ([^\n]+)',segment)
            assert [(int(b),int(offset)) for b,offset,_ in blocks]==[(b,64*b) for b in range(c['block_count'])]
            for b,_,proof in blocks:
                if proof=='by decide +kernel':statistics['fresh_blocks']+=1
                else:assert proof==f'TanukiP62.OutputGraphBranchCover.AcceptedCase{i:04d}.block_{b}';statistics['retained_blocks']+=1
            assert 'all_rows_of_blocks' in segment and 'parent_binding i hi' in segment
        for name in ['root_bound','root_depth','root_span','root_stabilizer','rows_checked','no_embedding','no_ordered_weight_graph']:assert f'GroupedCase{i:04d}.{name}' in proof_record['stdout']
    assert statistics['nodes']==51648
    paths=[Path(__file__),HELPER,HERE/'agent4_grouped_rows_000512_review.md',full_path,scoped_path,group_path,old_path,old_scoped_path,
      old_binding_path,weight_path,weight_binding_path,rep_path,rep_binding_path,snapshot,manifest,*audits,*(ROOT/s for s in current)]
    output=dict(status='INDEPENDENT_INCREMENTAL_512_CASE_ORIGINAL_GRAPH_BINDING_PASSED',artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},
      complete_current_source_object_commitments=3414,unchanged_previously_authenticated_pairs=3199,
      added_previously_authenticated_pairs=len(known_added),newly_authenticated_source_object_pairs=len(new_added),new_regular_closure_objects_rehashed=215,
      scoped_successful_compiler_records=1157,accepted_original_case_indices=selected,accepted_original_nodes=349799,
      added_group009_statistics=statistics,new_group009_manifest_sha256=sha(snapshot),new_group009_loaded_commitments=normalized,
      before_compilation_union_commitments=len(scoped['frozen_imports']),original_predicates_and_coefficient_labels_preserved=True,
      all_project_local_imports_and_exact_object_versions_authenticated=True,reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
      all2431_graph_exclusions_claimed=False,concrete_full_Certificate_constructed=False,released_ordinary_rank_conclusion=False)
    p=HERE/'agent4_grouped_rows_000512_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if p.exists():assert p.read_text()==encoded,'Refusing to change frozen binding.'
    else:p.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','accepted_original_case_indices','new_group009_loaded_commitments']},indent=2))


if __name__=='__main__':main()
