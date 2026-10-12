#!/usr/bin/env python3
"""Authenticate all selected original raw numerical theorem commitments."""
import hashlib
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
CACHE = {}


def sha(p):
    p = Path(p); s = p.stat()
    key = (p.resolve(), s.st_ino, s.st_size, s.st_mtime_ns)
    if key not in CACHE:
        with p.open('rb') as f: CACHE[key] = hashlib.file_digest(f, 'sha256').hexdigest()
    return CACHE[key]


def main():
    result_dir = ROOT/'results/P_6_2/output_graph_raw_syndrome_cover_verification'
    audit_path = result_dir/'numerical_verification.json'
    assert sha(audit_path) == 'a7c93b57e2afc44a9366cddebc7eb31656a40efc673da30fb152ffe48d24048d'
    audit = json.loads(audit_path.read_text())
    previous_path = ROOT/audit['previously_authenticated_audit']
    assert sha(previous_path) == audit['previously_authenticated_audit_sha256']
    previous = json.loads(previous_path.read_text())
    selection_path = ROOT/audit['selected_versions_manifest']
    inputs_path = ROOT/audit['numerical_import_manifest']
    assert sha(selection_path) == audit['selected_versions_manifest_sha256']
    assert sha(inputs_path) == audit['numerical_import_manifest_sha256']
    selection, inputs = [json.loads(p.read_text()) for p in [selection_path, inputs_path]]
    assert selection['status'] == 'FIRST_PINNED_NUMERICAL_VERSIONS'
    assert selection['matching_import_authentication_sha256'] == sha(inputs_path)
    assert inputs['status'] == 'AUTHENTICATED_REGULAR_COPIES'
    lengths = [1562275,657800,177100,33649,4845,1540,560,105,153,230230,53130,8855,1140,231]
    assert audit['status'] == previous['status'] == 'CHECKED'
    assert audit['family_lengths'] == lengths and sum(lengths) == 2731613
    scopes = [(f,p,min(8192,n-8192*p)) for f,n in enumerate(lengths) for p in range((n+8191)//8192)]
    assert [(r['family'],r['part'],r['actual_record_count']) for r in audit['selected_scopes']] == scopes
    assert len(scopes) == audit['numerical_part_count'] == selection['count'] == 344
    rows = {r['source']:r for r in audit['checks']}
    old = {r['source']:r for r in previous['checks']}
    assert len(rows) == audit['source_record_count'] == 688 and len(old) == 508
    for source,r in old.items():
        assert (r['source_sha256'],r['olean_sha256']) == (rows[source]['source_sha256'],rows[source]['olean_sha256'])
    selected = {(r['family'],r['part']):r for r in selection['selected']}
    assert set(selected) == {(f,p) for f,p,_ in scopes}
    axioms = set(); blocks = boundaries = 0; all_sources = set(); normalized = {}
    acceptance_sources = set()
    for r in rows.values():
        source = ROOT/r['source']; all_sources.add(source)
        assert sha(source) == r['source_sha256']
        assert r['exitcode'] == 0 and r['source_unchanged_during_check'] is True
        assert not r['stderr'] and not re.search(r'\bsorry\b|Lean\.ofReduceBool|Lean\.trustCompiler',r['stdout'])
        assert r['command'].count('-o') == 1
        for raw in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',r['stdout']):
            a = {x.strip() for x in raw.split(',') if x.strip()}; assert a <= STANDARD; axioms |= a
        c = r['selected_version_commitment']; mod = c['module']
        assert inputs['imports'][mod] == {k:v for k,v in c.items() if k not in ['module','family','part']}
        assert c['source_sha256'] == r['source_sha256'] and c['object_sha256'] == r['olean_sha256']
        for path_key,hash_key in [('copy_source','source_sha256'),('copy_object','object_sha256')]:
            path = ROOT/c[path_key]
            assert path.is_file() and not path.is_symlink() and sha(path) == c[hash_key]
        assert r['authenticated_copy_object'] == c['copy_object']
        normalized[mod] = dict(source=r['source'],source_sha256=r['source_sha256'],olean_sha256=r['olean_sha256'])
    for f,p,count in scopes:
        s = selected[f,p]; source = 'lean/'+s['module'].replace('.','/')+'.lean'
        acceptance_sources.add(source); r = rows[source]
        assert r['selected_version_commitment'] == dict(s,module=s['module'],family=f,part=p)
        text = (ROOT/source).read_text()
        indices = list(range(32*p,min(32*(p+1),(lengths[f]+255)//256)))
        checked = re.findall(r'^theorem rawFrame(\d{2})Block(\d{4})_checked : blockCheck \(getRawFrame (\d+)\) targetLengths\[(\d+)\]! \(getNormalizedTarget (\d+)\) rawFrame(\d{2})Block(\d{4})=true :=',text,re.M)
        assert [(int(a),int(b),int(c),int(d),int(e),int(g),int(h)) for a,b,c,d,e,g,h in checked] == [(f,k,f,f,f,f,k) for k in indices]
        size = re.findall(r'^theorem rawFrame(\d{2})Block(\d{4})_size_checked : \(rawFrame(\d{2})Block(\d{4})\.size==(\d+)\)=true := by decide \+kernel$',text,re.M)
        assert [(int(a),int(b),int(c),int(d),int(n)) for a,b,c,d,n in size] == [(f,k,f,k,min(256,lengths[f]-256*k)) for k in indices]
        for k in indices:
            name=f'rawFrame{f:02d}Block{k:04d}_checked'
            assert name in r['stdout'] and f'#print axioms {name}' in text
            if k:
                expected=f'theorem rawFrame{f:02d}Block{k:04d}_boundary_checked : decide (rawFrame{f:02d}Block{k-1:04d}[rawFrame{f:02d}Block{k-1:04d}.size-1]!.singletonWord < rawFrame{f:02d}Block{k:04d}[0]!.singletonWord)=true := by decide +kernel'
                assert expected in text; boundaries += 1
        blocks += len(indices)
        data_source=f'lean/P_6_2/output_graph_raw_syndrome_cover_verification/Frame{f:02d}Part{p:03d}.lean'
        assert data_source in rows
    assert set(rows) == acceptance_sources | {f'lean/P_6_2/output_graph_raw_syndrome_cover_verification/Frame{f:02d}Part{p:03d}.lean' for f,p,_ in scopes}
    assert blocks == sum((n+255)//256 for n in lengths) and boundaries == blocks-14
    paths = [Path(__file__),HERE/'agent4_complete_numerical_review.md',audit_path,previous_path,selection_path,inputs_path,result_dir/'numerical_verification.md',*all_sources]
    result = dict(status='INDEPENDENT_COMPLETE_ORIGINAL_RAW_NUMERICAL_CENSUS_BINDING_PASSED',artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},actual_raw_records=sum(lengths),complete_families=14,selected_parts=344,accepted_source_object_pairs=688,previous_source_object_pairs_preserved=508,new_source_object_pairs=180,original_record_blocks=blocks,strict_cross_block_boundaries=boundaries,family_lengths=lengths,normalized_public_selected_source_object_commitments=normalized,reported_axioms=sorted(axioms),all_selected_immutable_copy_pairs_rehashed=True,all_checked_endpoints_use_original_blockCheck=True,new_compilations_performed_by_binding=False,new_before_compilation_import_manifest_claimed=False,global_raw_AcceptedFrame_getter_closed=False,all2431_graph_exclusions_closed=False,released_ordinary_rank_conclusion=False,scope='All selected original numerical leaves, exact block sizes and within/cross-block ordering. Global stream/cardinality assembly and every graph exclusion remain separate.')
    output=HERE/'agent4_complete_numerical_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if output.exists(): assert output.read_text()==encoded,'Refusing to alter frozen binding.'
    else: output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k not in ['artifact_sha256','normalized_public_selected_source_object_commitments']},indent=2))


if __name__ == '__main__': main()
