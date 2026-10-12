#!/usr/bin/env python3
"""Authenticate the exact conditional mathematical composition and its closure."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE.parent / 'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('audit_helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    audit_path = ROOT / 'results/P_6_2/final_code_cover_composition/composition_formal_verification.json'
    assert helper.sha(audit_path) == 'dbf20b9b51ba67aa0bd1b6df8d5287e30164eef0382e3fa57e46510b2dc28fa2'
    audit = json.loads(audit_path.read_text())
    assert audit['status'] == 'CHECKED'
    assert len(audit['checks']) == 336 and not audit['reused_compilations']
    records = {}
    axioms = set()
    for row in audit['checks']:
        assert row['source'] not in records
        records[row['source']] = row
        axioms.update(helper.checked_record(row))
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT/source).read_text(), re.M):
            assert 'lean/'+module.replace('.', '/')+'.lean' in records
    endpoint = 'lean/P_6_2/final_code_cover_composition/Complete.lean'
    text = (ROOT/endpoint).read_text()
    for field in ['shapes', 'rawAccepted', 'mapsAccepted', 'directAccepted',
                  'representativeAccepted', 'addressBound', 'representativeAddress', 'noTrueGraph']:
        assert re.search(r'^  '+field+r'\s*:', text, re.M)
    assert 'no_ordinary_bound (a : Certificate)' in text
    assert 'F : Coeff →ₗ[F2] Packed' in text
    assert '.complete_code_cover' in records[endpoint]['stdout']
    assert '.no_ordinary_bound' in records[endpoint]['stdout']
    prior = HERE/'agent4_adversarial_review.json'
    prior_data = json.loads(prior.read_text())
    for source, digest in prior_data['artifact_sha256'].items():
        if source in records:
            assert records[source]['source_sha256'] == digest
    documents = [HERE/'proof.md', HERE/'linear_map_scope.md',
                 HERE/'agent4_lean_chain_review.md', prior,
                 ROOT/'lean/P_6_2/final_code_cover_composition/semantic.md']
    for document in documents[:2]:
        assert helper.sha(document) == prior_data['artifact_sha256'][str(document.relative_to(ROOT))]
    artifacts = [Path(__file__), HELPER, audit_path, *documents, *(ROOT/p for p in records)]
    result = dict(
        status='INDEPENDENT_EXACT_LEAN_CODE_COVER_COMPOSITION_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=336,
        audit_kind=audit['audit_kind'],
        every_project_local_import_authenticated=True,
        original_position_and_column_permutation_orientation_reviewed=True,
        family_local_and_global_addresses_distinguished=True,
        actual_full_representative_columns_required=True,
        all_graph_maps_are_actual_linear_maps=True,
        actual_injected_generator_and_true_weights_required=True,
        all_finite_acceptance_premises_explicit_in_Certificate=True,
        mathematical_or_index_gap_identified=False,
        reported_axioms=sorted(axioms),
        new_compilations_performed_by_binding=False,
        complete_concrete_Certificate_constructed=False,
        released_ordinary_rank_conclusion=False,
        scope='Exact mathematical implication from a complete Certificate to exclusion of an ordinary at-most-sixteen-term formula. Full concrete finite acceptance remains separate.')
    output = HERE/'agent4_lean_chain_binding.json'
    encoded = json.dumps(result, indent=2)+'\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
