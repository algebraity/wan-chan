#!/usr/bin/env python3
"""Bind the accepted original and actual-getter interval at 512--575."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
HELPER=HERE.parent/'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec=importlib.util.spec_from_file_location('helper',HELPER)
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
base_sha=helper.sha;cache={}
def sha(p):
    p=Path(p);st=p.stat();key=(p.resolve(),st.st_ino,st.st_size,st.st_mtime_ns)
    if key not in cache:cache[key]=base_sha(p)
    return cache[key]
helper.sha=sha


def main():
    original_path=ROOT/'results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_group008.json'
    getter_path=ROOT/'results/P_6_2/saved_graph_case_dispatch/scoped_verification_group008.json'
    full_path=ROOT/'results/P_6_2/saved_graph_case_dispatch/formal_verification_000512.json'
    old_binding_path=HERE/'agent4_dispatch_000512_binding.json'
    typed_path=ROOT/'results/P_6_2/output_graph_branch_cover_verification/typed_row_corpus_formal_provenance.json'
    weight_path=ROOT/'results/P_6_2/output_graph_branch_cover_verification/case_weight_bindings_kernel_verification.json'
    weight_binding_path=HERE.parent/'output_graph_branch_cover_verification/agent4_all_case_weights_binding.json'
    assert sha(original_path)=='25c13673ab9048ecd838f790964ec3d14c05ea92dec6d194d221aba86cc8d8f8'
    assert sha(getter_path)=='2a983b35107e614756d87469df7a7e0e62285b12a03875d52e7e21341f3481f5'
    assert sha(old_binding_path)=='32b896e90d21a980a85daf94ee0611c91071b7c9d1adbc2430003f1cfad3d459'
    original,getter,full,binding,typed,weights,weight_binding=[json.loads(p.read_text()) for p in [original_path,getter_path,full_path,old_binding_path,typed_path,weight_path,weight_binding_path]]
    assert binding['artifact_sha256'][str(full_path.relative_to(ROOT))]==sha(full_path)
    assert weight_binding['artifact_sha256'][str(weight_path.relative_to(ROOT))]==sha(weight_path)
    assert original['status']==getter['status']=='CHECKED' and len(original['checks'])==227 and len(getter['checks'])==1
    known={}
    for r in full['reused_compilations']:known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    for variants in binding['normalized_public_loaded_input_commitment_variants'].values():
        for r in variants:known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    for r in weights['checks']:known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    typed_rows={r['source']:r for r in typed['checks']}
    all_records=original['checks']+getter['checks'];accepted={r['source']:r for r in all_records}
    newly_checked=set();new_typed=set();axioms=set(binding['reported_axioms'])
    for r in all_records:
        source=r['source'];pair=(r['source_sha256'],r['olean_sha256'])
        assert sha(ROOT/source)==r['source_sha256']
        if pair not in known.get(source,set()):
            axioms.update(helper.checked_record(r))
            if source in typed_rows:
                t=typed_rows[source];assert pair==(t['source_sha256'],t['olean_sha256'])
                new_typed.add(source)
            else:newly_checked.add(source)
            assert r['public_source_byte_identical_to_checked_source'] is True
            assert sha(ROOT/r['checked_source'])==r['source_sha256']
        known.setdefault(source,set()).add(pair)
    assert newly_checked=={'lean/P_6_2/output_graph_branch_cover_verification/GroupedCaseRows008.lean','lean/P_6_2/saved_graph_case_dispatch/Group008.lean'}
    manifests=[ROOT/'.work/agent1/P_6_2/grouped_case_rows/audits/GroupedCaseRows008.inputs.json',ROOT/'.work/agent1/P_6_2/graph_interval_connections/group008/audits/Group008.inputs.json']
    public_views=[];source_paths=set()
    for audit,manifest in zip([original,getter],manifests):
        inputs=json.loads(manifest.read_text());assert len(inputs)==len(audit['frozen_imports'])
        if audit is getter:assert sha(manifest)==getter['pre_compilation_input_manifest_sha256']
        normalized={}
        for mod,r in inputs.items():
            source='lean/'+mod.replace('.','/')+'.lean';source_paths.add(ROOT/source)
            n=dict(r,source=source);public_n=dict(audit['frozen_imports'][mod],source=source)
            assert n==public_n and sha(ROOT/source)==r['source_sha256']
            pair=(r['source_sha256'],r['olean_sha256'])
            if pair not in known.get(source,set()):
                t=typed_rows[source];assert pair==(t['source_sha256'],t['olean_sha256'])
                if source not in new_typed:
                    axioms.update(helper.checked_record(t));new_typed.add(source)
                    assert sha(ROOT/t['checked_source'])==t['source_sha256']
            known.setdefault(source,set()).add(pair)
            assert r['imports']==re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M)
            assert all(child in inputs for child in r['imports']);normalized[mod]=n
        public_views.append(dict(consumer_source='lean/P_6_2/'+('output_graph_branch_cover_verification/GroupedCaseRows008.lean' if audit is original else 'saved_graph_case_dispatch/Group008.lean'),original_manifest_sha256=sha(manifest),loaded_source_object_commitments=normalized))
    assert len(new_typed)==162
    manifest_path=ROOT/original['case_manifest'];assert sha(manifest_path)==original['case_manifest_sha256']
    cases={r['index']:r for r in json.loads(manifest_path.read_text())['cases']}
    text=(ROOT/'lean/P_6_2/output_graph_branch_cover_verification/GroupedCaseRows008.lean').read_text()
    ids=[int(x) for x in re.findall(r'^namespace TanukiP62.OutputGraphBranchCover.GroupedCase(\d{4})$',text,re.M)];assert ids==list(range(512,576))
    node_count=sum(cases[i]['node_count'] for i in ids);blocks=0
    assert node_count==original['accepted_node_count']
    for i in ids:
        c=cases[i];blocks+=c['block_count'];body=re.search(rf'namespace TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}\n(.*?)end TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}',text,re.S).group(1)
        assert f'makeCaseLookup Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in body
        terms=re.findall(r'theorem block_(\d{5}) : blockCheck caseLookup (\d+) 'rf'Case{i:04d}\.rowBlock\d{{5}}=true := ([^\n]+)',body)
        assert [(int(k),int(offset)) for k,offset,_ in terms]==[(k,64*k) for k in range(c['block_count'])]
        assert all(proof=='by decide +kernel' for _,_,proof in terms)
        assert 'all_rows_of_blocks' in body and 'make_case_parent_binding _ _ _ i' in body
        assert f'accepted_case_no_embedding Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in body
        assert 'Coeff →ₗ[F2] Packed' in body and f'AcceptedCase{i:04d}.weight_binding q' in body
        for name in ['root_bound','root_depth','root_span','root_stabilizer','rows_checked','no_embedding','no_ordered_weight_graph']:
            assert f'GroupedCase{i:04d}.{name}' in accepted['lean/P_6_2/output_graph_branch_cover_verification/GroupedCaseRows008.lean']['stdout']
    assert blocks==1539
    dispatch=(ROOT/'lean/P_6_2/saved_graph_case_dispatch/Group008.lean').read_text()
    assert 'SavedGraphsExcludedOn 512 576' in dispatch
    equations=[int(v) for v in re.findall(r'have he : j=(\d+) := by omega',dispatch)]
    transfer=[int(v) for v in re.findall(r'apply representative_graph_transport (\d+) \(by decide\)',dispatch)]
    applied=[int(v) for v in re.findall(r'exact GroupedCase(\d{4})\.no_ordered_weight_graph',dispatch)]
    assert equations==transfer==applied==ids
    paths=[Path(__file__),HELPER,HERE/'agent4_interval_group008_review.md',original_path,getter_path,full_path,old_binding_path,typed_path,weight_path,weight_binding_path,manifest_path,*manifests,ROOT/'lean/P_6_2/saved_graph_case_dispatch/interval_000008_semantics.md',*source_paths,*(ROOT/r['source'] for r in all_records)]
    output=dict(status='INDEPENDENT_ORIGINAL_AND_ACTUAL_GETTER_GROUP008_BINDING_PASSED',artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},
      case_start=512,case_stop=576,actual_cases=64,actual_nodes=node_count,original_row_blocks=blocks,
      newly_authenticated_graph_proof_compilations=2,prior_authenticated_case_weight_pairs=64,newly_authenticated_literal_data_pairs=162,
      original_input_manifest_records=1214,actual_getter_input_manifest_records=1362,per_compilation_public_loaded_versions=public_views,
      all_original_root_parent_row_gates_and_coefficient_labels_preserved=True,all_project_local_input_pairs_match_exact_successful_producers=True,
      reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,new_fresh_complete_import_closure_claimed=False,
      all2431_representatives_excluded=False,complete_Certificate_constructed=False,released_ordinary_rank_conclusion=False,
      scope='Individual original and actual-getter graph exclusions for indices 512--575. All other intervals, exhaustive raw coverage and the final concrete certificate remain separate.')
    p=HERE/'agent4_interval_group008_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if p.exists():assert p.read_text()==encoded,'Refusing to change frozen binding.'
    else:p.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','per_compilation_public_loaded_versions']},indent=2))


if __name__=='__main__':main()
