#!/usr/bin/env python3
"""Independently authenticate both complete raw consumers and their scopes."""
import hashlib
import json
from pathlib import Path
import re

ROOT = Path('/hdd/math/wan-chan-ranks')
HERE = Path(__file__).parent
RAW = ROOT / 'lean/P_6_2/output_graph_raw_syndrome_cover_verification'
RESULTS = ROOT / 'results/P_6_2/output_graph_raw_syndrome_cover_verification'
PROOFS = ROOT / 'proofs/P_6_2/output_graph_raw_syndrome_cover_verification'
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
LENGTHS = [1562275,657800,177100,33649,4845,1540,560,105,153,230230,53130,8855,1140,231]
CACHE = {}


def sha(path):
    stat = path.stat()
    key = (str(path.resolve()), stat.st_ino, stat.st_size, stat.st_mtime_ns, stat.st_ctime_ns)
    if key not in CACHE:
        with path.open('rb') as stream:
            CACHE[key] = hashlib.file_digest(stream, 'sha256').hexdigest()
    return CACHE[key]


def imports(path):
    return [word for line in re.findall(r'^import\s+([^\n]+)', path.read_text(), re.M)
            for word in line.split() if word.startswith('P_6_2.')]


def main():
    producer_path = RAW / 'raw_stream_join_verification_010.json'
    assert sha(producer_path) == '9ac2067ed741a7770e9f122417c640821987ba98d90cc289f8afcdfb5a4d5e0a'
    producer = json.loads(producer_path.read_text())
    normalized_path = RESULTS / 'raw_stream_join_normalized_010.json'
    assert sha(normalized_path) == '11c3cf981372234656316f30fcc95ab7fb69fadd0e1f6d0ca29f558924fb4cb8'
    normalized = json.loads(normalized_path.read_text())
    assert normalized['status'] == 'CHECKED' and len(normalized['checks']) == 41
    numerical_path = PROOFS / 'agent4_complete_numerical_binding.json'
    assert sha(numerical_path) == 'f456ff2345c2ee065da0451be93a271b8d17f7f5599952fb3310250a302033d5'
    numerical = json.loads(numerical_path.read_text())
    numerical_pairs = numerical['normalized_public_selected_source_object_commitments']
    assert len(numerical_pairs) == 688
    views, union, endpoints = [], {}, {}
    paths = [Path(__file__), producer_path, normalized_path, numerical_path,
             RAW / 'raw_stream_global_semantics.md']
    for short, count in [('RawAcceptedFramesV2',1572), ('RawExpectedFrameGetterV2',1573)]:
        public_check = next(r for r in producer['checks'] if r['module'] == short)
        check = next(r for r in normalized['checks'] if r['module'] == short)
        assert check['exitcode'] == 0 and check['source_unchanged_during_check'] is True
        assert check['inputs_unchanged'] is True and not check['stderr']
        axioms = {a.strip() for group in re.findall(r'depends on axioms:\s*\[([^\]]*)\]', check['stdout'])
                  for a in group.split(',') if a.strip()}
        assert axioms <= STANDARD and 'sorryAx' not in check['stdout']
        assert "declaration uses 'sorry'" not in check['stdout']
        source = ROOT / check['source']
        assert sha(source) == check['source_sha256'] == public_check['source_sha256']
        object_path = Path(check['command'][check['command'].index('-o')+1])
        assert object_path.is_file() and not object_path.is_symlink()
        assert sha(object_path) == check['olean_sha256'] == public_check['accepted_object_sha256']
        manifest_path = ROOT / check['inputs_before_compilation']
        assert sha(manifest_path) == check['inputs_before_compilation_sha256'] == public_check['imports_pinned_before_compilation_sha256']
        manifest = json.loads(manifest_path.read_text())
        assert manifest['status'] == 'PINNED_BEFORE_COMPILATION'
        actual, public = manifest['imports'], producer['import_sets'][short]
        assert len(actual) == len(public) == count and set(actual) == set(public)
        assert set(imports(source)) <= set(actual)
        for module, item in actual.items():
            shared = public[module]
            public_source = ROOT / shared['source']
            original_source = ROOT / item['source']
            obj = ROOT / item['object']
            assert obj.is_file() and not obj.is_symlink()
            assert sha(public_source) == sha(original_source) == item['source_sha256'] == shared['source_sha256']
            assert sha(obj) == item['object_sha256'] == shared['object_sha256']
            assert set(imports(public_source)) <= set(actual)
            value = dict(source=shared['source'],source_sha256=item['source_sha256'],olean_sha256=item['object_sha256'])
            if module in union:
                assert union[module] == value
            union[module] = value
        views.append(dict(consumer_source=check['source'],consumer_source_sha256=check['source_sha256'],
                          consumer_object_sha256=check['olean_sha256'],original_before_manifest_sha256=sha(manifest_path),
                          loaded_modules=sorted(actual),reported_axioms=sorted(axioms)))
        endpoints[short] = dict(source=check['source'],source_sha256=check['source_sha256'],olean_sha256=check['olean_sha256'])
        paths.extend([source,manifest_path])
    assert len(union) == 1573
    assert all(union[module] == value for module,value in numerical_pairs.items())
    parts = []
    for family, length in enumerate(LENGTHS):
        part_count = (length + 8191)//8192
        family_source = RAW / f'RawFamily{family:02d}AcceptedV2.lean'
        text = family_source.read_text()
        assert f'theorem rawFamily{family:02d}_accepted : AcceptedFrame (getRawFrame {family}) targetLengths[{family}]! (getNormalizedTarget {family}) {length}' in text
        leaves = [int(i) for i in re.findall(r'exact RawPart'+f'{family:02d}'+r'(\d{3})_checked b', text)]
        assert leaves == list(range(part_count))
        assert 'accepted_frame_of_stream' in text and 'accepted_frame_length_transfer' in text
        for part in range(part_count):
            for kind in ['Lookup','Accepted']:
                module = f'P_6_2.output_graph_raw_syndrome_cover_verification.RawPart{family:02d}{part:03d}{kind}'
                assert module in union
            parts.append(dict(family=family,part=part,records=min(8192,length-8192*part)))
        paths.append(family_source)
    assert len(parts)==344 and sum(v['records'] for v in parts)==2731613
    final = (RAW/'RawExpectedFrameGetterV2.lean').read_text()
    assert 'def expectedFrameRawGet (f : Nat) (i : Fin (getRawFrame f).expectedLength) : RawChoiceRecord :=' in final
    assert 'FiniteCertificateBlocks.get (hierarchicalRawBlocks f) i.val' in final
    assert re.search(r'theorem expected_frame_raw_accepted \(f : Nat\) \(hf : f<14\) :\s*AcceptedFrame \(getRawFrame f\) targetLengths\[f\]! \(getNormalizedTarget f\)\s*\(getRawFrame f\).expectedLength \(expectedFrameRawGet f\)', final)
    globals_text=(RAW/'RawAcceptedFramesV2.lean').read_text()
    assert [int(x) for x in re.findall(r'exact rawFamily(\d{2})_accepted',globals_text)]==list(range(14))
    output=dict(status='INDEPENDENT_COMPLETE_RAW_GLOBAL_CONSUMED_INPUT_BINDING_PASSED',
                artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},complete_raw_families=list(range(14)),
                actual_raw_records=2731613,actual_parts=344,original_record_blocks=10677,strict_cross_block_boundaries=10663,
                global_endpoints=endpoints,global_consumer_manifest_views=views,
                normalized_public_consumed_source_object_commitments=union,
                numerical_source_object_pairs_equal_to_frozen_complete_review=688,
                all_consumed_public_sources_original_sources_and_regular_objects_rehashed=True,
                expected_length_index_preserves_i_val=True,new_compilations_performed=False,
                complete_selected_dependency_closure_bound=False,graph_exclusions_claimed=False,rank_conclusion_claimed=False)
    destination=HERE/'complete_raw_consumers_review.json'
    encoded=json.dumps(output,indent=2)+'\n'
    if destination.exists():
        assert destination.read_text()==encoded,'Refusing to alter frozen review.'
    else:
        destination.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','global_consumer_manifest_views','normalized_public_consumed_source_object_commitments']},indent=2))


if __name__=='__main__':
    main()
