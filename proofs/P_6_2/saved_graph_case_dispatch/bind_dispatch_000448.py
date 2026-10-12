#!/usr/bin/env python3
"""Incremental exact-version authentication of the 448-case getter dispatch."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE.parent/'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    results = ROOT/'results/P_6_2/saved_graph_case_dispatch'
    full_path = results/'formal_verification_000448.json'
    scoped_path = results/'scoped_verification_000448.json'
    old_full_path = results/'formal_verification_000320.json'
    original_path = ROOT/'results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000448.json'
    old_binding_path = HERE/'agent4_dispatch_000320_binding.json'
    original_binding_path = HERE.parent/'output_graph_branch_cover_verification/agent4_grouped_rows_000448_binding.json'
    expected_hashes = {
        full_path:'df7110a4197771030a726e204ea327245cfe178fbbc415e6255264afe05813f4',
        scoped_path:'de105206176dba35c34f2c9ffb1acaaa8cd225b20d9e36ad68c1d758240989c8',
        old_binding_path:'711017a6d2257289335b1bf322aa899c717e5ff28c79c9bb1c7b5ebd39a368a5',
        original_binding_path:'15b68e1394e3d30d7d79a110ffe1ab725ce30ce8aa42769db5f9bbe664eae73c'}
    for p,h in expected_hashes.items(): assert helper.sha(p)==h
    full,scoped,old,original = [json.loads(p.read_text()) for p in [full_path,scoped_path,old_full_path,original_path]]
    old_binding,original_binding = [json.loads(p.read_text()) for p in [old_binding_path,original_binding_path]]
    assert old_binding['artifact_sha256'][str(old_full_path.relative_to(ROOT))]==helper.sha(old_full_path)
    assert original_binding['artifact_sha256'][str(original_path.relative_to(ROOT))]==helper.sha(original_path)
    assert all(d['status']=='CHECKED' for d in [full,scoped,old,original])
    assert not full['checks'] and len(full['reused_compilations'])==3347 and len(scoped['checks'])==8
    known={}
    for d in [old,original]:
        for r in d['checks']+d['reused_compilations']:
            known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    for r in old_binding['normalized_public_loaded_input_commitments'].values():
        known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    for r in original_binding['new_group_loaded_source_object_union'].values():
        known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    rows={r['source']:r for r in full['reused_compilations']}
    scoped_rows={r['source']:r for r in scoped['checks']}
    prefix='lean/P_6_2/saved_graph_case_dispatch/'
    groups=[0,1,2,3,4,10,12]
    assert set(scoped_rows)=={prefix+'Base.lean',*(prefix+f'Group{g:03d}.lean' for g in groups)}
    new_sources={prefix+'Group004.lean',prefix+'Group012.lean'}
    assert len(rows)==3347
    axioms=set(old_binding['reported_axioms'])|set(original_binding['reported_axioms'])
    audits={full_path,scoped_path,old_full_path,original_path}
    cache={}
    for source,r in rows.items():
        p=ROOT/r['audit'];audits.add(p)
        if p not in cache: cache[p]=helper.sha(p)
        assert cache[p]==r['audit_sha256']
        assert helper.sha(ROOT/source)==r['source_sha256']
        pair=(r['source_sha256'],r['olean_sha256'])
        if source in new_sources:
            n=scoped_rows[source]
            assert pair==(n['source_sha256'],n['olean_sha256']) and p==scoped_path
            axioms.update(helper.checked_record(n))
            assert helper.sha(ROOT/n['checked_source'])==n['source_sha256']
            assert n['public_source_byte_identical_to_checked_source'] is True
        else: assert pair in known[source],(source,'unbound object version')
        for mod in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
            assert 'lean/'+mod.replace('.','/')+'.lean' in rows
    old_scoped=json.loads((results/'scoped_verification_000320.json').read_text())
    assert scoped['checks'][:6]==old_scoped['checks']
    leaves=[]
    for g in groups:
        text=(ROOT/(prefix+f'Group{g:03d}.lean')).read_text();lo,hi=64*g,64*(g+1)
        assert f'SavedGraphsExcludedOn {lo} {hi}' in text
        equations=[int(v) for v in re.findall(r'have he : j=(\d+) := by omega',text)]
        transfers=[int(v) for v in re.findall(r'apply representative_graph_transport (\d+) \(by decide\)',text)]
        cases=[int(v) for v in re.findall(r'exact GroupedCase(\d{4})\.no_ordered_weight_graph',text)]
        assert equations==transfers==cases==list(range(lo,hi));leaves+=cases
    assert len(leaves)==len(set(leaves))==448
    assert set(leaves)==set(range(320))|set(range(640,704))|set(range(768,832))
    input_union={};views=[];alternates=[];snapshots=[]
    for source in sorted(scoped_rows):
        name=Path(source).stem
        folder='saved_graph_dispatch_000448' if source in new_sources else 'saved_graph_dispatch'
        snapshot=ROOT/f'.work/agent1/P_6_2/{folder}/audits/{name}.inputs.json'
        snapshots.append(snapshot);inputs=json.loads(snapshot.read_text())
        if source in new_sources:
            assert helper.sha(snapshot)==scoped_rows[source]['pre_compilation_input_manifest_sha256']
        views.append(dict(consumer_source=source,original_manifest_sha256=helper.sha(snapshot),loaded_modules=sorted(inputs)))
        for mod,item in inputs.items():
            src='lean/'+mod.replace('.','/')+'.lean';pair=(item['source_sha256'],item['olean_sha256'])
            assert pair in known.get(src,set()) or (src in new_sources and pair==(scoped_rows[src]['source_sha256'],scoped_rows[src]['olean_sha256']))
            assert item['source_sha256']==rows[src]['source_sha256']
            if item['olean_sha256']!=rows[src]['olean_sha256']:
                assert src.endswith(('RepresentativeSmallPart000.lean','RepresentativeSmallPart002.lean'))
                alternates.append(dict(consumer=source,imported_source=src,loaded_object_sha256=item['olean_sha256'],selected_closure_object_sha256=rows[src]['olean_sha256']))
            assert all(m in inputs for m in item['imports'])
            normalized=dict(source=src,source_sha256=item['source_sha256'],olean_sha256=item['olean_sha256'],project_imports=item['imports'])
            if mod in input_union: assert input_union[mod]==normalized
            input_union[mod]=normalized
    assert len(alternates)==16
    assert all(input_union[m]==r for m,r in old_binding['normalized_public_loaded_input_commitments'].items())
    artifacts=[Path(__file__),HELPER,HERE/'agent4_dispatch_000448_review.md',
       ROOT/'lean/P_6_2/saved_graph_case_dispatch/checkpoint_000448_semantics.md',
       old_binding_path,original_binding_path,*audits,*snapshots,*(ROOT/s for s in sorted(rows))]
    output=dict(status='INDEPENDENT_INCREMENTAL_ACTUAL_GETTER_448_CASE_BINDING_PASSED',
       artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in artifacts},
       complete_selected_closure_records=3347,newly_authenticated_dispatch_compilations=2,
       reused_previously_authenticated_source_object_pairs=3345,scoped_successful_compiler_records=8,
       actual_getter_case_indices=leaves,checked_group_intervals=[[64*g,64*(g+1)] for g in groups],
       normalized_public_loaded_input_commitments=input_union,
       per_compilation_input_manifest_commitments_and_membership=views,
       immutable_input_manifest_union_records=len(input_union),
       previously_authenticated_loaded_versions_distinct_from_selected_closure=alternates,
       original_case_labels_and_fixed_coefficient_labels_preserved=True,
       all_project_local_imports_preserved=True,reported_axioms=sorted(axioms),
       repeated_bulk_rehash_of_all_prior_import_objects=False,new_compilations_performed_by_binding=False,
       complete_case_census_excluded=False,complete_concrete_Certificate_constructed=False,
       released_ordinary_rank_conclusion=False,
       scope='Exact actual-getter graph exclusions for 448 of 2431 representatives; selected and actual loaded object versions are authenticated separately.')
    p=HERE/'agent4_dispatch_000448_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if p.exists(): assert p.read_text()==encoded,'Refusing to change frozen binding.'
    else: p.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','actual_getter_case_indices','normalized_public_loaded_input_commitments','per_compilation_input_manifest_commitments_and_membership','previously_authenticated_loaded_versions_distinct_from_selected_closure']},indent=2))


if __name__=='__main__': main()
