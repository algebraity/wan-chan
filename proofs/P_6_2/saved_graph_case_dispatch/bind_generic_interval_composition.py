#!/usr/bin/env python3
"""Bind the generic 38-interval implication without asserting its premises."""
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
helper=importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    audit_path=ROOT/'results/P_6_2/saved_graph_case_dispatch/generic_interval_composition_verification.json'
    assert helper.sha(audit_path)=='8e1fd8daae69737315469d9438bb15e697564381c5dbb944f11fb407b4afe4bf'
    audit=json.loads(audit_path.read_text())
    assert audit['status']=='CHECKED' and len(audit['checks'])==1
    assert len(audit['frozen_imports'])==len(audit['exact_import_provenance'])==audit['loaded_project_module_count']==2727
    anchor_bindings={
      'results/P_6_2/output_graph_branch_cover_verification/case_joins_formal_000240_000128.json':HERE.parent/'output_graph_branch_cover_verification/agent4_case_joins_000240_000128_binding.json',
      'results/P_6_2/prefix_refined_output_code_obstruction/representative_formal_verification.json':HERE.parent/'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json',
      'results/P_6_2/saved_graph_case_dispatch/formal_verification_000320.json':HERE/'agent4_dispatch_000320_binding.json',
      'results/P_6_2/final_code_cover_composition/concrete_finite_integration_formal_verification.json':HERE.parent/'final_code_cover_composition/agent4_concrete_finite_integration_binding.json'}
    anchors={};digests={};binding_paths=[];axioms=set()
    for name,binding_path in anchor_bindings.items():
        p=ROOT/name;binding=json.loads(binding_path.read_text())
        assert binding['artifact_sha256'][name]==helper.sha(p)
        anchors[name]={r['source']:(r['source_sha256'],r['olean_sha256']) for r in json.loads(p.read_text())['checks']+json.loads(p.read_text())['reused_compilations']}
        digests[name]=helper.sha(p);binding_paths.append(binding_path)
        axioms.update(binding['reported_axioms'])
    provenance={r['module']:r for r in audit['exact_import_provenance']}
    assert len(provenance)==2727 and set(provenance)==set(audit['frozen_imports'])
    counts={name:0 for name in anchors}
    for mod,item in audit['frozen_imports'].items():
        src='lean/'+mod.replace('.','/')+'.lean'
        assert item['source']==src and helper.sha(ROOT/src)==item['source_sha256']
        p=provenance[mod];assert p['audit'] in anchors and p['audit_sha256']==digests[p['audit']]
        assert anchors[p['audit']][src]==(item['source_sha256'],item['olean_sha256'])
        assert all(dep in audit['frozen_imports'] for dep in item['imports'])
        counts[p['audit']]+=1
    record=audit['checks'][0]
    assert record['source']=='lean/P_6_2/saved_graph_case_dispatch/Complete.lean'
    axioms.update(helper.checked_record(record))
    assert record['public_source_byte_identical_to_checked_source'] is True
    assert helper.sha(ROOT/record['checked_source'])==record['source_sha256']
    text=(ROOT/record['source']).read_text()
    assert '(groups : ∀ g : Nat, g < 38 →' in text
    assert 'SavedGraphsExcludedOn (64*g) (min (64*(g+1)) 2431))' in text
    assert 'FinalCodeCover.SavedGraphsExcluded := by' in text
    assert 'exact groups (j/64) (by omega) j (by omega) (by omega)' in text
    intervals=[[64*g,min(64*(g+1),2431)] for g in range(38)]
    indices=[i for lo,hi in intervals for i in range(lo,hi)]
    assert indices==list(range(2431)) and intervals[-1]==[2368,2431]
    for j in indices:
        g=j//64
        assert g<38 and 64*g<=j<min(64*(g+1),2431)
    paths=[Path(__file__),HELPER,audit_path,ROOT/record['source'],HERE/'agent4_generic_interval_review.md',
      ROOT/'lean/P_6_2/saved_graph_case_dispatch/generic_interval_semantics.md',HERE/'proof.md',
      *binding_paths,*(ROOT/p for p in anchors),*(ROOT/item['source'] for item in audit['frozen_imports'].values())]
    output=dict(status='INDEPENDENT_GENERIC_38_INTERVAL_IMPLICATION_BINDING_PASSED',
      artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
      authenticated_new_compiler_records=1,exact_previously_authenticated_loaded_import_pairs=2727,
      provenance_anchor_counts=counts,all_project_local_imports_preserved=True,
      all_38_interval_premises_explicit=True,intervals=intervals,
      exact_arithmetic_union=list(range(2431)),last_interval_has_63_indices=True,
      fixed_coefficient_labels_and_actual_representative_getter_preserved=True,
      reported_axioms=sorted(axioms),repeated_bulk_rehash_of_prior_import_objects=False,
      new_compilations_performed_by_binding=False,all_interval_premises_instantiated=False,
      concrete_full_Certificate_constructed=False,released_ordinary_rank_conclusion=False,
      scope='Authenticate the conditional implication from all 38 interval exclusions to all 2431 actual representative exclusions. Acceptance of those premises and exhaustive raw coverage remain separate.')
    p=HERE/'agent4_generic_interval_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if p.exists(): assert p.read_text()==encoded,'Refusing to change frozen binding.'
    else:p.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','intervals','exact_arithmetic_union']},indent=2))


if __name__=='__main__':main()
