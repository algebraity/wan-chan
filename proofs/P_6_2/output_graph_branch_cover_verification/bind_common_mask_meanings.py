#!/usr/bin/env python3
"""Authenticate finite common masks and their conditional MaskSystem meanings."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('fiber',HERE/'bind_fiber_masks.py')
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)


def main():
    resultdir=ROOT/'results/P_6_2/output_graph_branch_cover_verification'
    shard_path=resultdir/'common_base_shards_formal_verification.json'
    mean_path=resultdir/'common_mask_meanings_formal_verification.json'
    lift_path=resultdir/'color_translation_lift_formal_verification.json'
    audits={};records={};axioms=set()
    def resolve(path,source,wanted=None,stack=()):
        assert path not in stack
        audit=json.loads(path.read_text());assert audit['status']=='CHECKED';audits[path]=audit
        direct=[r for r in audit['checks'] if r['source']==source];assert len(direct)<=1
        if direct:
            row=direct[0];axioms.update(helper.checked_record(row))
        else:
            reuse=[r for r in audit['reused_compilations'] if r['source']==source];assert len(reuse)==1
            link=reuse[0];prior=ROOT/link['audit'];assert helper.sha(prior)==link['audit_sha256']
            row=resolve(prior,source,(link['source_sha256'],link['olean_sha256']),stack+(path,))
        if wanted:assert(row['source_sha256'],row['olean_sha256'])==wanted
        if source in records:assert (records[source]['source_sha256'],records[source]['olean_sha256'])==(row['source_sha256'],row['olean_sha256'])
        records[source]=row;return row
    counts=[]
    for path in [shard_path,mean_path,lift_path]:
        audit=json.loads(path.read_text());members=audit['checks']+audit['reused_compilations'];seen=set()
        for row in members:
            assert row['source'] not in seen;seen.add(row['source'])
            resolve(path,row['source'],(row['source_sha256'],row['olean_sha256']))
        counts.append(len(seen))
    assert counts==[65,208,15]
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)',(ROOT/source).read_text(),re.M):
            assert 'lean/'+module.replace('.','/')+'.lean' in records
    leaf='lean/P_6_2/output_graph_branch_cover_verification/'
    shard=json.loads(shard_path.read_text());indices=[]
    for row in shard['checks']:
        match=re.fullmatch(re.escape(leaf)+r'CommonBaseFinite(\d{2})\.lean',row['source'])
        if match:
            index=int(match.group(1));indices.append(index)
            assert f'CommonMasks.base_block_{index:02d}' in row['stdout']
            source=(ROOT/row['source']).read_text()
            assert re.search(rf'theorem base_block_{index:02d}\s*:\s*baseBlockCheck {index}=true',source)
        else:
            assert row['source']==leaf+'CommonNormalizationCheck.lean'
            assert 'CommonMasks.normalization_check' in row['stdout']
    assert sorted(indices)==list(range(64))
    mean=records[leaf+'CommonMaskMeanings.lean']
    for name in ['checked_lower_bound','checked_color_mem','checked_single_normalization_mem',
                 'checked_fixed_mem','checked_normalization_mem','saturated_colors_meaning',
                 'saturated_translates_meaning','certifiedMaskSystem']:
        assert 'CommonMasks.'+name in mean['stdout']
    source=(ROOT/(leaf+'CommonMaskMeanings.lean')).read_text()
    assert 'def BaseChecked : Prop := ∀ v : Fin 2048,baseRowCheck v.val=true' in source
    assert 'if b<6 then colorMasks[b]! else fullMask' in source
    assert 'if b<6 then translatedBlock b u.val else fullMask' in source
    assert '(hd : ∀ i,dependencies i=fiberMask (spans i))' in source
    native_path=HERE/'agent4_flat_mask_data_binding.json';native=json.loads(native_path.read_text())
    mask_source=leaf+'CommonMaskData.lean'
    assert native['artifact_sha256'][mask_source]==records[mask_source]['source_sha256']
    paths=[Path(__file__),HERE/'bind_fiber_masks.py',*audits,
           *(ROOT/source for source in records),native_path,HERE/'agent4_color_translation_chunks_binding.json']
    result=dict(status='INDEPENDENT_FINITE_COMMON_MASK_SHARDS_AND_GENERIC_SATURATED_MEANINGS_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        finite_common_mask_shard_records=65,actual_word_blocks=64,actual_words_per_block=32,
        all_2048_actual_color_normalization_fixed_word_checks_accepted=True,
        all_2048_lower_values_at_most_six_accepted=True,all_64_stabilizer_intersections_accepted=True,
        generic_common_mask_meaning_dependency_closure=208,color_translation_lift_dependency_closure=15,
        authenticated_unique_source_object_records=len(records),
        all_project_local_imports_and_exact_reuse_commitments_authenticated=True,
        actual_bound_saturation_at_six_and_arbitrary_nat_bound_semantics_reviewed=True,
        fiber_identity_premise_and_base_checked_premise_explicit=True,
        prior_native_mask_literal_binding_preserved=True,reported_axioms=sorted(axioms),
        new_compilations_performed_by_binding=False,
        separate_all_word_shard_assembly_acceptance_claimed=False,
        concrete_dependency_pool_and_descriptor_rows_acceptance_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Authenticate all finite actual common-mask row shards and the conditional saturated MaskSystem meaning theorem. The formal all-word assembly, supplied dependency/fiber identity, accepted concrete row covers and complete rank assembly remain separate.')
    out=HERE/'agent4_common_mask_meanings_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
