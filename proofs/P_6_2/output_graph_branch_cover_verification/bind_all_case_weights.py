#!/usr/bin/env python3
"""Authenticate every fixed-label case-weight binding and saved array."""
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
helper=importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    prefix='lean/P_6_2/output_graph_branch_cover_verification/'
    rep_prefix='lean/P_6_2/prefix_refined_output_code_obstruction/'
    audit_path=ROOT/'results/P_6_2/output_graph_branch_cover_verification/case_weight_bindings_kernel_verification.json'
    old_path=ROOT/'results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000320.json'
    old_binding_path=HERE/'agent4_grouped_rows_000320_binding.json'
    rep_binding_path=HERE.parent/'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json'
    classification_path=HERE.parent/'prefix_refined_output_code_obstruction/classification.json'
    assert helper.sha(audit_path)=='dcc9ab4d43685171a68ba0ce821121a9ce875ba513ce0ba2c3b67ff22e6065f7'
    assert helper.sha(old_binding_path)=='f9fae861c7479b002bca5fba9a31238d2fd32fb91c278e9e65ad3dd79e9f257d'
    assert helper.sha(rep_binding_path)=='fb0ab202a4cd16e1c89debb335bd751931a3b0ded1da8088a30bdd759e168d10'
    assert helper.sha(classification_path)=='47cb3defc92c56dc5d4b37b2dc8a3f49b0119d028d865b370776c8aa0d26250a'
    audit,old,old_binding,rep_binding=[json.loads(p.read_text()) for p in [audit_path,old_path,old_binding_path,rep_binding_path]]
    assert old_binding['artifact_sha256'][str(old_path.relative_to(ROOT))]==helper.sha(old_path)
    assert audit['status']=='CHECKED' and len(audit['checks'])==2431
    assert audit['accepted_case_count']==2431 and audit['coefficient_indices_per_case']==256
    assert audit['full_import_closure_claimed'] is False
    assert audit['before_compilation_import_manifest_claimed'] is False
    prior={r['source']:r for r in old['reused_compilations']}
    reps=json.loads(classification_path.read_text())['representative_codes']
    assert len(reps)==2431
    axioms=set();seen=set();reused=fresh=entries=0;source_paths=[];rep_parts=set()
    for row in audit['checks']:
        j=row['case_index'];assert j not in seen and 0<=j<2431;seen.add(j)
        source=prefix+f'Case{j:04d}WeightBinding.lean'
        assert row['source']==source and row['exitcode']==0
        assert row['source_unchanged_during_check'] is True
        assert row['public_source_byte_identical_to_checked_source'] is True
        assert helper.sha(ROOT/source)==helper.sha(ROOT/row['checked_source'])==row['source_sha256']
        pair=(row['source_sha256'],row['olean_sha256'])
        if source in prior:
            assert pair==(prior[source]['source_sha256'],prior[source]['olean_sha256'])
            assert old_binding['artifact_sha256'][source]==row['source_sha256']
            reused+=1
        else:
            axioms.update(helper.checked_record(row));fresh+=1
        assert not row['stderr']
        for a in re.findall(r'depends on axioms: \[([^\]]*)\]',row['stdout']):
            values={v.strip() for v in a.split(',') if v.strip()}
            assert values<={'propext','Quot.sound'};axioms.update(values)
        for name in ['weight_array_eq','weight_binding']:
            assert f'AcceptedCase{j:04d}.{name}' in row['stdout']
        text=(ROOT/source).read_text()
        part=rep_prefix+f'RepresentativeSmallPart{j//64:03d}.lean';rep_parts.add(part)
        imports=re.findall(r'^import (\S+)',text,re.M)
        assert imports==['P_6_2.output_graph_branch_cover_verification.CaseWeightBindings',
            f'P_6_2.output_graph_branch_cover_verification.Case{j:04d}',
            f'P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart{j//64:03d}']
        assert f'namespace TanukiP62.OutputGraphBranchCover.AcceptedCase{j:04d}' in text
        assert f'def representative : RawRepresentativeCode := CertificateData.representativeBlock{j//16:04d}[{j%16}]!' in text
        assert f'theorem weight_array_eq : Case{j:04d}.weights=representative.orderedWeights := by decide +kernel' in text
        assert f'theorem weight_binding (q : Fin 256) : Case{j:04d}.getWeight q.val=representative.orderedWeights[q.val]!' in text
        assert f'weight_table_binding Case{j:04d}.weights representative weight_array_eq q' in text
        case=ROOT/(prefix+f'Case{j:04d}.lean');case_text=case.read_text()
        literal=re.search(r'def weights : Array Nat := #\[([0-9,]+)\]',case_text)
        assert literal
        weights=list(map(int,literal.group(1).split(',')))
        assert len(weights)==256 and reps[j]['case_index']==j
        assert weights==reps[j]['ordered_weights']
        assert 'def getWeight (i : Nat) : Nat := weights.getD i 0' in case_text
        entries+=len(weights);source_paths.extend([ROOT/source,case])
    assert seen==set(range(2431)) and reused==320 and fresh==2111 and entries==622336
    assert len(rep_parts)==38
    for source in rep_parts:
        assert helper.sha(ROOT/source)==rep_binding['artifact_sha256'][source]
    generic=ROOT/(prefix+'CaseWeightBindings.lean')
    assert helper.sha(generic)==old_binding['artifact_sha256'][str(generic.relative_to(ROOT))]
    assert 'weights.getD q.val 0=r.orderedWeights[q.val]!' in generic.read_text()
    assert 'rw [h]\n  rfl' in generic.read_text()
    paths=[Path(__file__),HELPER,audit_path,old_path,old_binding_path,rep_binding_path,
        classification_path,generic,HERE/'agent4_all_case_weights_review.md',
        ROOT/(prefix+'case_weight_bindings_semantics.md'),*source_paths,*(ROOT/s for s in sorted(rep_parts))]
    result=dict(status='INDEPENDENT_ALL_CASE_SAVED_WEIGHT_CENSUS_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        accepted_case_weight_source_records=2431, independently_rehashed_new_output_objects=2111,
        reused_previously_authenticated_exact_source_object_pairs=320,
        fixed_coefficient_labels_per_case=256, independently_matched_saved_entries=622336,
        literal_representative_parts=38,
        exact_case_part_block_and_slot_addresses_checked=True,
        full_array_and_bounded_getter_equalities_preserve_coefficient_labels=True,
        public_sources_identical_to_successful_checked_copies=True,
        reported_theorem_axioms=sorted(axioms),
        new_before_compilation_import_manifest_claimed=False,
        complete_recursive_import_closure_for_all_cases_claimed=False,
        new_compilations_performed_by_binding=False,
        complete_branch_case_census_accepted=False,released_ordinary_rank_conclusion=False,
        scope='Successful compilation census and exact fixed-label saved-weight getter equality for every case. Actual natural weights, exhaustive row acceptance and final code-cover closure are separate.')
    output=HERE/'agent4_all_case_weights_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if output.exists():
        assert output.read_text()==encoded,'Refusing to change a frozen binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':
    main()
