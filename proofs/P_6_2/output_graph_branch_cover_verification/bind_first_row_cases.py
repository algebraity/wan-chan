#!/usr/bin/env python3
"""Authenticate the first immutable row-case publication and its exact census."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
LEAF = ROOT/'lean/P_6_2/output_graph_branch_cover_verification'
RESULTS = ROOT/'results/P_6_2/output_graph_branch_cover_verification'
spec = importlib.util.spec_from_file_location('helper',HERE/'bind_fiber_masks.py')
helper = importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)


def main():
    manifest_path = LEAF/'row_case_manifest.json'
    manifest = json.loads(manifest_path.read_text())
    original_path = ROOT/'.work/agent2/P_6_2/full_cached_rows_lean/ExportBinding.json'
    assert helper.sha(original_path) == manifest['original_export_metadata_sha256'] == '6b2291840b85e353f901683f52527d0a73edd22f867f0b07cfcf88fefff19095'
    original = json.loads(original_path.read_text())
    for field in ['node_count','edge_count','selected_tests','block_size','blocks_per_module','cases']:
        assert manifest[field] == original[field]
    assert manifest['frozen_source_digests'] == original['sources']
    schema = ROOT/manifest['typed_row_schema']
    assert helper.sha(schema) == manifest['typed_row_schema_sha256'] == '5dee23ad94555651997b4d2b129d5439d821e46ca20f393ee0cc9f99f253c657'
    original_files = {r['name']:r for r in original['files']}
    assert original_files[schema.name]['sha256'] == helper.sha(schema)
    # The original schema_sha256 names the mathematical schema note, whereas
    # files[0] names the datatype source; these are different commitments.
    assert helper.sha(HERE/'cached_row_schema.md') == original['schema_sha256']
    cases = manifest['cases']
    assert len(cases) == 2431 and [c['index'] for c in cases] == list(range(2431))
    assert len({c['key'] for c in cases}) == 2431
    schedule = []
    for c in cases:
        n = c['node_count']; blocks = c['block_count']; parts = c['part_count']
        assert n > 0 and 0 <= c['root'] < n
        assert blocks == (n+63)//64 and parts == (blocks+31)//32
        assert sum(min(64,n-64*b) for b in range(blocks)) == n
        schedule.append([c['index'],n,c['root'],blocks,parts])
    schedule_sha = hashlib.sha256(json.dumps(schedule,separators=(',',':')).encode()).hexdigest()
    assert schedule_sha == 'c8894577d2d32f72f73ab2dfcabab15b82e05e937cd85f030895891ce6c80d7b'
    assert sum(c['node_count'] for c in cases) == 4435396
    assert sum(c['block_count'] for c in cases) == 70859
    assert sum(c['part_count'] for c in cases) == 4055
    projection_path = RESULTS/'row_public_projection_bridge.json'
    projection = json.loads(projection_path.read_text())
    projection_records = {r['source']:r for r in projection['records']}
    audits = [RESULTS/'row_cases_kernel_verification.json',
              RESULTS/'payload_row_scoped_verification.json',
              RESULTS/'numeric_data_formal_provenance.json']
    records = {}; axioms = set()
    for path in audits:
        a = json.loads(path.read_text())
        assert a['status'] == 'CHECKED'
        if str(path.relative_to(ROOT)) in projection_records:
            p = projection_records[str(path.relative_to(ROOT))]
            assert helper.sha(path) == p['public_record_sha256']
            assert a['unprojected_record_sha256'] == p['unprojected_record_sha256']
            assert sum('compiler_stderr_sha256' in r for r in a['checks']) == p['projected_compiler_output_records']
        for r in a['checks']:
            assert r['source'] not in records
            axioms |= helper.checked_record(r)
            if 'checked_source' in r:
                assert r['public_source_byte_identical_to_checked_source'] is True
                assert helper.sha(ROOT/r['checked_source']) == r['source_sha256']
            if 'compiler_stderr_sha256' in r:
                assert re.fullmatch('[0-9a-f]{64}',r['compiler_stderr_sha256'])
                assert r['stderr'] == '' and 'execution profiler output omitted.' in r['compiler_stderr_projection'].lower()
            records[r['source']] = r
    row_audit = json.loads(audits[0].read_text())
    assert helper.sha(manifest_path) == row_audit['case_manifest_sha256']
    assert row_audit['accepted_case_count'] == len(row_audit['accepted_cases']) == 47
    accepted = row_audit['accepted_cases']; indices = [a['case_index'] for a in accepted]
    assert len(set(indices)) == 47
    assert sum(cases[i]['node_count'] for i in indices) == row_audit['accepted_node_count'] == 18397
    assert sum(cases[i]['block_count'] for i in indices) == row_audit['accepted_block_count'] == 305
    expected_sources = set()
    for a in accepted:
        c = cases[a['case_index']]; key = f"{c['index']:04d}"
        assert a == dict(case_index=c['index'],key=c['key'],nodes=c['node_count'],blocks=c['block_count'],root=c['root'],status='CHECKED')
        names = [f'Case{key}Part{p:03d}' for p in range(c['part_count'])]+[f'Case{key}',f'Case{key}Lookup']
        names += [f'Case{key}Rows{p:03d}' for p in range(c['part_count'])]+[f'Case{key}Accepted']
        for name in names:
            source = LEAF/(name+'.lean'); expected_sources.add(str(source.relative_to(ROOT)))
            assert str(source.relative_to(ROOT)) in records
            if name+'.lean' in original_files:
                assert helper.sha(source) == original_files[name+'.lean']['sha256']
        lookup = (LEAF/f'Case{key}Lookup.lean').read_text()
        assert f'makeCaseLookup Case{key}.nodeCount Case{key}.getRow Case{key}.getWeight' in lookup
        assert f'blockSizesCheck caseLookup.nodeCount Case{key}.rowBlock=true := by decide +kernel' in lookup
        assert f'ParentBinding caseLookup i (getRowFromBlocks Case{key}.rowBlock i)' in lookup
        for fact in ['root_bound','root_depth','root_prefix','root_span','root_stabilizer']:
            assert re.search(r'^theorem '+fact+r'\b',lookup,re.M)
        seen = []
        for p in range(c['part_count']):
            text = (LEAF/f'Case{key}Rows{p:03d}.lean').read_text()
            found = re.findall(r'theorem block_(\d{5}) : blockCheck caseLookup (\d+) Case'+key+r'\.rowBlock(\d{5})=true := by decide \+kernel',text)
            scope = list(range(32*p,min(32*(p+1),c['block_count'])))
            assert found == [(f'{b:05d}',str(64*b),f'{b:05d}') for b in scope]
            seen += scope
        assert seen == list(range(c['block_count']))
        text = (LEAF/f'Case{key}Accepted.lean').read_text()
        assert re.findall(r'^import (\S+)',text,re.M) == [f'P_6_2.output_graph_branch_cover_verification.Case{key}Rows{p:03d}' for p in range(c['part_count'])]
        assert re.findall(r'exact block_(\d{5})',text) == [f'{b:05d}' for b in seen]
        assert re.findall(r'have he : b=(\d+)',text) == [str(b) for b in seen]
        assert f'change b<{c["block_count"]} at hb' in text
        assert f'all_rows_of_blocks caseLookup Case{key}.rowBlock blocks_checked' in text
        assert '(checked_block_sizes _ _ block_sizes_check) parent_binding i hi' in text
    assert expected_sources == {r['source'] for r in row_audit['checks']}
    assert len(expected_sources) == 235
    generic_sources = [LEAF/'PayloadRows.lean',LEAF/'CaseLookup.lean',LEAF/'CaseSemantics.lean']
    assert {r['source'] for r in json.loads(audits[1].read_text())['checks']} == {str(p.relative_to(ROOT)) for p in generic_sources}
    for theorem in ['payload_edge_eq','payload_row_eq','checked_block_payload','get_row_block','all_rows_of_blocks','checked_block_sizes']:
        assert '.'+theorem+"'" in records[str(generic_sources[0].relative_to(ROOT))]['stdout']
    assert '.make_case_parent_binding' in records[str(generic_sources[1].relative_to(ROOT))]['stdout']
    assert '.make_case_branch_semantics' in records[str(generic_sources[2].relative_to(ROOT))]['stdout']
    semantics = generic_sources[2].read_text()
    assert '(hd : ∀ i : Nat,descriptorCoverNat (getDescriptor i)=true)' in semantics
    assert 'fiber_getter_all' in semantics and 'transition_getter_meaning t ht' in semantics
    assert 'fixed_mask_fast_eq v' in semantics
    paths = [Path(__file__),HERE/'bind_fiber_masks.py',manifest_path,schema,projection_path,*audits,
             HERE/'cached_row_schema.md',HERE/'row_payload_verification.md',HERE/'concrete_common_lookup_join.md',
             *(ROOT/p for p in records)]
    result = dict(status='INDEPENDENT_FIRST_47_CASE_PUBLIC_CENSUS_AND_KERNEL_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        full_ordered_case_census=2431, full_row_count=4435396,full_block_count=70859,full_part_count=4055,
        normalized_schedule_sha256=schedule_sha,
        accepted_distinct_cases=47,accepted_rows=18397,accepted_blocks=305,
        authenticated_case_source_object_records=235,authenticated_generic_records=3,
        authenticated_shared_literal_provenance_records=3,
        exact_partial_block_sizes_and_five_parent_bindings_checked=True,
        every_published_case_data_source_matches_original_export_commitment=True,
        datatype_source_hash_and_mathematical_schema_note_hash_distinguished=True,
        public_profiler_projection_commitments_authenticated=True,
        shared_semantics_still_requires_complete_descriptor_acceptance=True,
        reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
        separate_imported_dependency_authentication_required=True,
        released_ordinary_rank_conclusion=False,
        scope='First immutable47case batch only. Exact original row predicates and bounded block/size/root proofs are authenticated. Full imported closure, the remaining2384cases, complete descriptor acceptance, actual representative-weight semantics and final code-cover/rank assembly are separate obligations.')
    out = HERE/'agent4_first_row_cases_binding.json'; encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to alter an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__ == '__main__':
    main()
