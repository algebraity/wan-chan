#!/usr/bin/env python3
"""Authenticate the complete 231-record raw frame without a whole-rank claim."""
import importlib.util
import json
import math
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
HELPER=HERE.parent/'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec=importlib.util.spec_from_file_location('helper',HELPER)
helper=importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    result_dir=ROOT/'results/P_6_2/output_graph_raw_syndrome_cover_verification'
    audit_path=result_dir/'family13_formal_verification.json'
    numeric_path=result_dir/'numerical_verification_000152.json'
    producer_path=result_dir/'raw_stream_join_normalized_002.json'
    integration_path=ROOT/'results/P_6_2/final_code_cover_composition/concrete_finite_integration_formal_verification.json'
    integration_binding_path=HERE.parent/'final_code_cover_composition/agent4_concrete_finite_integration_binding.json'
    expected={audit_path:'42ad76a9bdd3a4dc697ce91f59a0c94b03bce0ed25721c136e738e842ea501bf',
      numeric_path:'137d0682b7137fdc1483c8ca2e5ac4c7d19532fd4d8274bea518ab09ef9d23ee',
      producer_path:'fbfbd93335b1656fc3055a269c95846ebc991c95ec627161ff14ec87371c1581',
      integration_binding_path:'a57d10ed881b5565d9af17e0fd55401274bbd98513f38f5d40484e7f61e3bd8b'}
    for p,h in expected.items():assert helper.sha(p)==h
    audit,numeric,producer,integration,binding=[json.loads(p.read_text()) for p in [audit_path,numeric_path,producer_path,integration_path,integration_binding_path]]
    assert binding['artifact_sha256'][str(integration_path.relative_to(ROOT))]==helper.sha(integration_path)
    assert all(d['status']=='CHECKED' for d in [audit,numeric,producer,integration])
    assert audit['source_record_count']==len(audit['checks'])==176 and len(audit['reused_compilations'])==169
    assert audit['raw_record_count']==231 and audit['complete_raw_families']==[13]
    rows={r['source']:r for r in audit['checks']};reuses={r['source']:r for r in audit['reused_compilations']}
    integration_rows={r['source']:r for r in integration['checks']+integration['reused_compilations']}
    numeric_rows={r['source']:r for r in numeric['checks']}
    producer_rows={r['source']:r for r in producer['checks']}
    assert len(rows)==176 and len(reuses)==169
    leaf='lean/P_6_2/output_graph_raw_syndrome_cover_verification/'
    fresh_names=['RawLengthTransfer','RawPart13000Lookup','RawFamily13Parts','RawPart13000Accepted','RawFamily13AcceptedV2','RawExpectedLengthFacts','RawFamily13ExpectedGetterV2']
    fresh_sources={leaf+n+'.lean' for n in fresh_names}
    assert set(rows)-set(reuses)==fresh_sources
    axioms=set(binding['reported_axioms']);versions=[];producer_anchors=set()
    for source,row in rows.items():
        assert helper.sha(ROOT/source)==row['source_sha256']
        assert helper.sha(ROOT/row['authenticated_copy_object'])==row['olean_sha256']
        if source in fresh_sources:
            axioms.update(helper.checked_record(row))
            old=producer_rows[source]
            assert old['source_sha256']==row['source_sha256'] and old['exitcode']==0 and old['source_unchanged_during_check'] is True
            versions.append(dict(source=source,source_sha256=row['source_sha256'],fresh_object_sha256=row['olean_sha256'],original_producer_object_sha256=old['olean_sha256'],objects_byte_identical=row['olean_sha256']==old['olean_sha256']))
        else:
            r=reuses[source];p=ROOT/r['audit'];producer_anchors.add(p)
            assert helper.sha(p)==r['audit_sha256']
            prior=(numeric_rows if p==numeric_path else integration_rows)[source]
            assert p in [numeric_path,integration_path]
            pair=(row['source_sha256'],row['olean_sha256'])
            assert pair==(r['source_sha256'],r['olean_sha256'])==(prior['source_sha256'],prior['olean_sha256'])
            if p==numeric_path:
                axioms.update(helper.checked_record(prior))
                assert helper.sha(ROOT/prior['original_producer_source'])==row['source_sha256']
        for mod in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
            assert 'lean/'+mod.replace('.','/')+'.lean' in rows
    assert len([r for r in reuses.values() if r['audit']==str(numeric_path.relative_to(ROOT))])==2
    lookup=(ROOT/(leaf+'RawPart13000Lookup.lean')).read_text()
    assert 'if b<1 then rawFrame13Block0000 else #[]' in lookup
    assert 'def rawPart13000Previous : Array RawChoiceRecord := #[]' in lookup
    parts=(ROOT/(leaf+'RawFamily13Parts.lean')).read_text()
    assert 'if p<1 then rawPart13000Lookup b else #[]' in parts
    assert 'if p<1 then rawPart13000Previous else #[]' in parts
    accepted=(ROOT/(leaf+'RawPart13000Accepted.lean')).read_text()
    assert 'exact rawFrame13Block0000_checked' in accepted
    assert 'exact beq_iff_eq.mp rawFrame13Block0000_size_checked' in accepted
    assert '.size=min 256 (231-256*(0+b))' in accepted
    finite=(ROOT/(leaf+'Frame13Part000Acceptance.lean')).read_text()
    assert 'blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) rawFrame13Block0000=true' in finite
    assert '(rawFrame13Block0000.size==231)=true := by decide +kernel' in finite
    assert 'adjacent_block_sound 13 (by decide)' in finite
    family=(ROOT/(leaf+'RawFamily13AcceptedV2.lean')).read_text()
    assert 'CheckedParts (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) 231' in family
    assert 'CheckedStream 231 (joinedBlocks rawFamily13Parts)' in family
    assert 'checked_stream_of_parts' in family and 'accepted_frame_of_stream' in family
    adapter=(ROOT/(leaf+'RawFamily13ExpectedGetterV2.lean')).read_text()
    assert 'def rawFamily13ExpectedGet (i : Fin (getRawFrame 13).expectedLength)' in adapter
    assert 'FiniteCertificateBlocks.get (joinedBlocks rawFamily13Parts) i.val' in adapter
    assert 'accepted_frame_length_transfer' in adapter and 'hN.symm h' in adapter
    transfer=(ROOT/(leaf+'RawLengthTransfer.lean')).read_text()
    assert '(getNat : Nat → RawChoiceRecord) (hNM : N=M)' in transfer
    assert 'cases hNM\n  exact h' in transfer
    assert math.comb(22,2)==231
    paths=[Path(__file__),HELPER,HERE/'agent4_family13_review.md',audit_path,numeric_path,producer_path,integration_path,integration_binding_path,
      result_dir/'family13_formal_verification.md',ROOT/(leaf+'raw_stream_join_verification_001.json'),ROOT/(leaf+'raw_stream_join_verification_002.json'),
      ROOT/(leaf+'raw_stream_join_semantics_002.md'),ROOT/(leaf+'raw_stream_join_provenance_scope.md'),
      HERE/'hierarchical_stream_assembly.md',HERE/'expected_frame_getter.md',*(ROOT/source for source in rows)]
    output=dict(status='INDEPENDENT_COMPLETE_RAW_FAMILY13_KERNEL_AND_SEMANTIC_BINDING_PASSED',
      artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
      complete_source_object_records=176,newly_authenticated_fresh_structural_compilations=7,
      previously_authenticated_generic_pairs=167,newly_authenticated_original_numeric_pairs=2,
      exact_regular_closure_objects_rehashed=176,actual_record_count=231,complete_families=[13],
      original_and_fresh_structural_object_versions=versions,
      original_record_predicate_exact_partial_size_and_strict_order_preserved=True,
      natural_record_address_preserved_under_expected_length_equality=True,
      actual_frame_cardinality_and_complete_AcceptedFrame_scope_reviewed=True,
      all_project_local_imports_preserved=True,reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
      all14_raw_families_accepted=False,complete_Certificate_constructed=False,released_ordinary_rank_conclusion=False,
      scope='Complete acceptance of actual raw frame 13 at expected length 231, with the original record predicate and exact source/object versions. The other thirteen frames and all representative graph exclusions remain separate.')
    p=HERE/'agent4_family13_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if p.exists():assert p.read_text()==encoded,'Refusing to change frozen binding.'
    else:p.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','original_and_fresh_structural_object_versions']},indent=2))


if __name__=='__main__':main()
