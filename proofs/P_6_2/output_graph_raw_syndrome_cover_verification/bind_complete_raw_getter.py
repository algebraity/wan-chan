#!/usr/bin/env python3
"""Bind the complete raw getter and distinguish exact consumed/selected objects."""
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
RESULTS = ROOT / 'results/P_6_2/output_graph_raw_syndrome_cover_verification'
RAW = ROOT / 'lean/P_6_2/output_graph_raw_syndrome_cover_verification'
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
CACHE = {}


def sha(path):
    stat = path.stat()
    key = (str(path.resolve()),stat.st_ino,stat.st_size,stat.st_mtime_ns,stat.st_ctime_ns)
    if key not in CACHE:
        with path.open('rb') as stream:
            CACHE[key] = hashlib.file_digest(stream,'sha256').hexdigest()
    return CACHE[key]


def accepted(record):
    output = record.get('stdout','') + record.get('stderr','')
    axes = {a.strip() for group in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',output)
            for a in group.split(',') if a.strip()}
    assert record['exitcode']==0 and record.get('source_unchanged_during_check',record.get('source_unchanged')) is True
    assert record['olean_sha256'] and axes <= STANDARD
    assert not re.search(r'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler',output)
    assert "declaration uses 'sorry'" not in output
    return axes


def imports(source):
    return [word for line in re.findall(r'^import\s+([^\n]+)',source.read_text(),re.M)
            for word in line.split() if word.startswith('P_6_2.')]


def main():
    closure_path=RESULTS/'complete_raw_getter_formal_verification.json'
    assert sha(closure_path)=='1dc8f95fb68d52b2ac0b2679ce4beb46969e394092203d997dcc4920ac1c9fce'
    closure=json.loads(closure_path.read_text())
    assert closure['status']=='CHECKED' and len(closure['checks'])==len(closure['reused_compilations'])==1574
    assert (closure['raw_record_count'],closure['raw_part_count'],closure['raw_block_count'],closure['raw_boundary_count'])==(2731613,344,10677,10663)
    assert closure['complete_raw_families']==list(range(14))
    consumed_path=HERE/'agent4_complete_raw_consumed_inputs.json'
    assert sha(consumed_path)=='b9f42cfa18d63fdc7975768b038f5297ae0f6db76288c98009591317b06b527c'
    consumed=json.loads(consumed_path.read_text())
    assert consumed['status']=='INDEPENDENT_COMPLETE_RAW_GLOBAL_CONSUMED_INPUT_BINDING_PASSED'
    assert consumed['all_consumed_public_sources_original_sources_and_regular_objects_rehashed'] is True
    assert consumed['expected_length_index_preserves_i_val'] is True
    assert sha(HERE/'check_complete_raw_consumers.py')==consumed['artifact_sha256']['.work/agent4/P_6_2/check_complete_raw_consumers.py']
    historical_path=RESULTS/'raw_historical_object_versions.json'
    assert sha(historical_path)=='3489372978f18b968e188fa5b1e4cd165ccb5eb30d2ac5cf158d821dba714c81'
    historical=json.loads(historical_path.read_text())
    assert historical['status']=='CHECKED_HISTORICAL_OBJECT_VERSION_BINDINGS_ONLY'
    assert (closure['lean_version'],closure['mathlib_revision'])==(historical['lean_version'],historical['mathlib_revision'])
    numerical_path=HERE/'agent4_complete_numerical_binding.json'
    assert sha(numerical_path)=='f456ff2345c2ee065da0451be93a271b8d17f7f5599952fb3310250a302033d5'
    numerical=json.loads(numerical_path.read_text())
    loaded=consumed['normalized_public_consumed_source_object_commitments']
    assert len(loaded)==1573 and all(loaded[m]==v for m,v in numerical['normalized_public_selected_source_object_commitments'].items())
    producer_cache={};rows={};selected={};axes=set();paths={closure_path,consumed_path,historical_path,numerical_path,
        Path(__file__),HERE/'check_complete_raw_consumers.py',HERE/'agent4_complete_raw_review.md',
        RESULTS/'complete_raw_getter_formal_verification.md',RESULTS/'raw_historical_object_versions.md'}
    for relative,value in consumed['artifact_sha256'].items():
        assert sha(ROOT/relative)==value
    for record in closure['checks']:
        axes |= accepted(record)
        source=record['source'];assert source not in rows;rows[source]=record
        public=ROOT/source;assert sha(public)==record['source_sha256']
        obj=ROOT/record['authenticated_copy_object']
        assert obj.is_file() and not obj.is_symlink() and sha(obj)==record['olean_sha256']
        reuse=record['reuse_authentication'];producer_path=ROOT/reuse['audit'];paths.add(producer_path)
        assert sha(producer_path)==reuse['audit_sha256']
        if producer_path not in producer_cache:
            p=json.loads(producer_path.read_text());assert p['status']=='CHECKED'
            assert (p['lean_version'],p['mathlib_revision'])==(closure['lean_version'],closure['mathlib_revision'])
            producer_cache[producer_path]={r['source']:r for r in p['checks']}
        producer=producer_cache[producer_path][source];axes |= accepted(producer)
        assert (producer['source_sha256'],producer['olean_sha256'])==(record['source_sha256'],record['olean_sha256'])
        assert (reuse['source'],reuse['source_sha256'],reuse['olean_sha256'])==(source,record['source_sha256'],record['olean_sha256'])
        module='.'.join(Path(source).relative_to('lean').with_suffix('').parts)
        selected[module]=dict(source=source,source_sha256=record['source_sha256'],olean_sha256=record['olean_sha256'],
                              successful_public_producer=reuse['audit'],successful_public_producer_sha256=reuse['audit_sha256'])
        paths.add(public)
    assert {r['source']:r for r in closure['reused_compilations']}=={s:r['reuse_authentication'] for s,r in rows.items()}
    visited=set()
    def visit(module):
        if module in visited:return
        visited.add(module);assert module in selected
        for child in imports(ROOT/selected[module]['source']):visit(child)
    visit('P_6_2.output_graph_raw_syndrome_cover_verification.RawExpectedFrameGetterV2')
    assert visited==set(selected)==set(loaded)|{'P_6_2.output_graph_raw_syndrome_cover_verification.RawExpectedFrameGetterV2'}
    differences={};consumed_producers={}
    old={r['module']:r for r in historical['checks']};assert len(old)==3
    for module,value in loaded.items():
        now=selected[module];assert value['source']==now['source'] and value['source_sha256']==now['source_sha256']
        if value['olean_sha256']==now['olean_sha256']:
            consumed_producers[module]=dict(audit=now['successful_public_producer'],audit_sha256=now['successful_public_producer_sha256'])
            continue
        entry=old[module];original=entry['original_successful_compiler_record'];axes |= accepted(original)
        assert entry['original_before_import_manifest_available'] is False
        assert (entry['public_source'],entry['source_sha256'],entry['retained_original_object_sha256'])==(value['source'],value['source_sha256'],value['olean_sha256'])
        assert (original['source_sha256'],original['olean_sha256'])==(value['source_sha256'],value['olean_sha256'])
        assert sha(ROOT/entry['original_producer_record'])==entry['original_producer_record_sha256']
        obj=ROOT/entry['retained_original_object'];assert not obj.is_symlink() and sha(obj)==value['olean_sha256']
        later=entry['later_authenticated_consumer_version']
        assert (later['source_sha256'],later['object_sha256'])==(value['source_sha256'],value['olean_sha256'])
        differences[module]=dict(source=value['source'],source_sha256=value['source_sha256'],consumed_object_sha256=value['olean_sha256'],
            selected_object_sha256=now['olean_sha256'],consumed_successful_public_producer=str(historical_path.relative_to(ROOT)),
            consumed_successful_public_producer_sha256=sha(historical_path),selected_successful_public_producer=now['successful_public_producer'],
            selected_successful_public_producer_sha256=now['successful_public_producer_sha256'],original_producer_record_sha256=entry['original_producer_record_sha256'],
            original_before_import_manifest_available=False)
        consumed_producers[module]=dict(audit=str(historical_path.relative_to(ROOT)),audit_sha256=sha(historical_path))
    assert set(differences)==set(old)
    for short,record in consumed['global_endpoints'].items():
        module='P_6_2.output_graph_raw_syndrome_cover_verification.'+short
        assert (record['source_sha256'],record['olean_sha256'])==(selected[module]['source_sha256'],selected[module]['olean_sha256'])
    provenance=closure['producer_object_version_provenance']
    for field in ['normalized_final_scope','standalone_correspondence','historical_supplement']:
        p=ROOT/provenance[field];assert sha(p)==provenance[field+'_sha256'];paths.add(p)
    output=dict(status='INDEPENDENT_COMPLETE_RAW_EXPECTED_LENGTH_GETTER_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in sorted(paths)},
        complete_raw_families=list(range(14)),actual_raw_records=2731613,actual_parts=344,
        original_record_blocks=10677,strict_cross_block_boundaries=10663,selected_public_dependency_pairs=1574,
        global_consumed_input_pair_count=1573,global_consumer_manifest_views=consumed['global_consumer_manifest_views'],
        normalized_public_consumed_source_object_commitments=loaded,normalized_public_selected_source_object_commitments=selected,
        successful_public_producer_for_each_consumed_version=consumed_producers,
        exact_selected_consumed_object_differences=differences,reported_axioms=sorted(axes),
        all_selected_public_sources_and_regular_copied_objects_rehashed=True,
        all_consumed_sources_objects_and_manifests_bound_to_independent_physical_review=True,
        all688_consumed_numerical_pairs_equal_frozen_complete_review=True,
        expected_length_index_preserves_i_val=True,original_unmanifested_commands_not_retroactively_manifested=True,
        unconditional_actual_raw_stream_getter_closed=True,new_compilations_performed=False,
        all2431_saved_graph_exclusions_claimed=False,ordinary_rank_conclusion_claimed=False,
        scope='Complete actual fourteen-family raw-domain acceptance and exact selected/consumed producer object bindings. Graph exclusions and rank endpoints remain separate.')
    destination=HERE/'agent4_complete_raw_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if destination.exists():assert destination.read_text()==encoded,'Refusing to change frozen review.'
    else:destination.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','global_consumer_manifest_views',
        'normalized_public_consumed_source_object_commitments','normalized_public_selected_source_object_commitments',
        'successful_public_producer_for_each_consumed_version','exact_selected_consumed_object_differences']},indent=2))


if __name__=='__main__':
    main()
