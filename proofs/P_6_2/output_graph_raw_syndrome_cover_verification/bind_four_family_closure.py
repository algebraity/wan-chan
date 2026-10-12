#!/usr/bin/env python3
"""Bind the exact complete public closure for raw families 1,2,6,13."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('numerical_binder',HERE/'bind_complete_numerical_census.py')
n=importlib.util.module_from_spec(spec);spec.loader.exec_module(n)
sha=n.sha


def main():
    results=ROOT/'results/P_6_2/output_graph_raw_syndrome_cover_verification'
    path=results/'four_families_formal_verification.json'
    assert sha(path)=='0f37649e1c39352c347aeebd3bd60ddaea0edc4bf99e8957cbbf806515396303'
    audit=json.loads(path.read_text());assert audit['status']=='CHECKED'
    assert len(audit['checks'])==len(audit['reused_compilations'])==598
    assert audit['complete_raw_families']==[1,2,6,13] and audit['raw_record_count']==835691
    numerical_binding=HERE/'agent4_complete_numerical_binding.json'
    numeric=json.loads(numerical_binding.read_text())
    assert numeric['status']=='INDEPENDENT_COMPLETE_ORIGINAL_RAW_NUMERICAL_CENSUS_BINDING_PASSED'
    family_binding=HERE/'agent4_family13_binding.json';family=json.loads(family_binding.read_text())
    producer_paths=set();producer_maps={};axioms=set();rows={};sources=[];normalized={};new_wrapper_pairs=set()
    before_manifests={}
    for r in audit['checks']:
        source=r['source'];assert source not in rows;rows[source]=r
        assert r['exitcode']==0 and r['source_unchanged_during_check'] is True
        assert not r['stderr'] and not re.search(r'\bsorry\b|Lean\.ofReduceBool|Lean\.trustCompiler',r['stdout'])
        for group in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',r['stdout']):
            a={x.strip() for x in group.split(',') if x.strip()};assert a<=n.STANDARD;axioms|=a
        public=ROOT/source;sources.append(public);assert sha(public)==r['source_sha256']
        obj=ROOT/r['authenticated_copy_object'];assert obj.is_file() and not obj.is_symlink() and sha(obj)==r['olean_sha256']
        reuse=r['reuse_authentication'];producer_path=ROOT/reuse['audit'];producer_paths.add(producer_path)
        assert sha(producer_path)==reuse['audit_sha256']
        if producer_path not in producer_maps:
            p=json.loads(producer_path.read_text());assert p['status']=='CHECKED'
            producer_maps[producer_path]={x['source']:x for x in p['checks']}
        producer=producer_maps[producer_path][source]
        assert (producer['source_sha256'],producer['olean_sha256'])==(r['source_sha256'],r['olean_sha256'])
        assert (reuse['source'],reuse['source_sha256'],reuse['olean_sha256'])==(source,r['source_sha256'],r['olean_sha256'])
        if producer_path.name.startswith('raw_stream_join_normalized_'):
            assert producer['inputs_unchanged'] is True
            ip=ROOT/producer['inputs_before_compilation'];assert sha(ip)==producer['inputs_before_compilation_sha256']
            loaded=json.loads(ip.read_text());assert loaded['status']=='PINNED_BEFORE_COMPILATION'
            before_manifests[source]=dict(original_manifest_sha256=sha(ip),loaded_project_commitments={mod:dict(source='lean/'+mod.replace('.','/')+'.lean',source_sha256=item['source_sha256'],olean_sha256=item['object_sha256']) for mod,item in loaded['imports'].items()})
            new_wrapper_pairs.add(source)
        elif producer_path.name=='numerical_verification_000254.json':
            c=numeric['normalized_public_selected_source_object_commitments'][producer['selected_version_commitment']['module']]
            assert c==(dict(source=source,source_sha256=r['source_sha256'],olean_sha256=r['olean_sha256']))
        else:
            assert producer_path.name=='family13_formal_verification.json'
            assert family['artifact_sha256'][str(producer_path.relative_to(ROOT))]==sha(producer_path)
        normalized[source]=dict(source_sha256=r['source_sha256'],olean_sha256=r['olean_sha256'],successful_public_producer=str(producer_path.relative_to(ROOT)),successful_public_producer_sha256=sha(producer_path))
    for r in audit['reused_compilations']:
        assert r==rows[r['source']]['reuse_authentication']
    for source,r in rows.items():
        children=[child for line in re.findall(r'^import\s+([^\n]+)',(ROOT/source).read_text(),re.M) for child in line.split() if child.startswith('P_6_2.')]
        assert all('lean/'+child.replace('.','/')+'.lean' in rows for child in children)
    lengths={1:657800,2:177100,6:560,13:231}
    for f,N in lengths.items():
        accepted=ROOT/f'lean/P_6_2/output_graph_raw_syndrome_cover_verification/RawFamily{f:02d}AcceptedV2.lean'
        text=accepted.read_text();part_count=(N+8191)//8192
        assert f'CheckedParts (getRawFrame {f}) targetLengths[{f}]! (getNormalizedTarget {f}) {N}' in text
        assert f'theorem rawFamily{f:02d}_accepted : AcceptedFrame (getRawFrame {f}) targetLengths[{f}]! (getNormalizedTarget {f}) {N}' in text
        assert 'accepted_frame_of_stream' in text and 'accepted_frame_length_transfer' in text
        leaves=[int(v) for v in re.findall(r'exact RawPart'+f'{f:02d}'+r'(\d{3})_checked b',text)]
        assert leaves==list(range(part_count))
        for p in range(part_count):
            for kind in ['Lookup','Accepted']:
                assert f'lean/P_6_2/output_graph_raw_syndrome_cover_verification/RawPart{f:02d}{p:03d}{kind}.lean' in rows
    assert len(new_wrapper_pairs)==214
    paths=[Path(__file__),HERE/'bind_complete_numerical_census.py',HERE/'agent4_four_families_review.md',path,numerical_binding,family_binding,results/'four_families_formal_verification.md',*producer_paths,*sources]
    output=dict(status='INDEPENDENT_FOUR_EXHAUSTIVE_RAW_FAMILIES_PUBLIC_CLOSURE_BINDING_PASSED',artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},complete_raw_families=[1,2,6,13],actual_raw_records=835691,complete_public_dependency_pairs=598,newly_authenticated_structural_wrapper_pairs=214,previously_bound_numeric_pairs=208,previously_bound_family13_pairs=176,normalized_public_selected_source_object_commitments=normalized,original_structural_before_compilation_manifest_commitments=before_manifests,reported_axioms=sorted(axioms),all_current_public_sources_and_regular_copied_objects_rehashed=True,all_actual_frame_predicates_sizes_order_and_cardinality_joins_preserved=True,new_compilations_performed_by_binding=False,all14_global_raw_streams_accepted=False,all2431_saved_graphs_excluded=False,released_ordinary_rank_conclusion=False,scope='Four complete original raw families with their exhaustive AcceptedFrame endpoints and full selected public import closure. Other raw families and all graph exclusions remain separate.')
    p=HERE/'agent4_four_families_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if p.exists():assert p.read_text()==encoded,'Refusing to change frozen binding.'
    else:p.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','normalized_public_selected_source_object_commitments','original_structural_before_compilation_manifest_commitments']},indent=2))


if __name__=='__main__':main()
