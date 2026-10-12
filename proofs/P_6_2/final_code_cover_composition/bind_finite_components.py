#!/usr/bin/env python3
"""Authenticate full imports of completed heavy and representative components."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE.parent / 'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    path = ROOT / 'results/P_6_2/final_code_cover_composition/finite_components_formal_verification.json'
    assert helper.sha(path) == '1cae2e47d4e1c7663497222eafa6b38160e4bbc1e3f6f91af97845410eb5da81'
    audits, resolved, checked, axioms = {}, {}, {}, set()

    def load(p):
        if p not in audits:
            a = json.loads(p.read_text())
            assert a['status'] == 'CHECKED'
            audits[p] = a
        return audits[p]

    def check(row):
        key = (row['source'], row['source_sha256'], row['olean_sha256'], tuple(row['command']))
        if key not in checked:
            axioms.update(helper.checked_record(row))
            checked[key] = row
        if 'authenticated_copy_object' in row:
            assert helper.sha(ROOT / row['authenticated_copy_object']) == row['olean_sha256']

    def resolve(p, source, wanted, stack=()):
        assert p not in stack
        key = (p, source, wanted)
        if key in resolved:
            return resolved[key]
        a = load(p)
        direct = [r for r in a.get('checks', []) if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            check(row)
        else:
            links = [r for r in a.get('reused_compilations', []) if r['source'] == source]
            assert len(links) == 1
            row = resolve_link(links[0], stack + (p,))
        assert (row['source_sha256'], row['olean_sha256']) == wanted
        resolved[key] = row
        return row

    def resolve_link(link, stack=()):
        previous = ROOT / link['audit']
        assert helper.sha(previous) == link['audit_sha256']
        return resolve(previous, link['source'], (link['source_sha256'], link['olean_sha256']), stack)

    audit = load(path)
    assert len(audit['checks']) == 651 and len(audit['reused_compilations']) == 626
    records = {}
    for row in audit['checks']:
        assert row['source'] not in records
        records[row['source']] = row
        check(row)
    for link in audit['reused_compilations']:
        historical = resolve_link(link, (path,))
        current = records[link['source']]
        assert (historical['source_sha256'], historical['olean_sha256']) == (
            current['source_sha256'], current['olean_sha256'])
    assert len({r['source'] for r in audit['reused_compilations']}) == 626
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in records
    endpoints = {
        'lean/P_6_2/heavy_syndrome_shape_cover/AcceptedShapes.lean': ['acceptedShapes', 'heavy_record_get_eq'],
        'lean/P_6_2/prefix_refined_output_code_obstruction/RepresentativeAccepted.lean': [
            'representative_check_all', 'representative_address_all', 'no_true_graph_getter'],
        'lean/P_6_2/prefix_refined_output_code_obstruction/CodeAddressGetterAssembly.lean': ['code_address_getter_all'],
        'lean/P_6_2/rank_17_certification/Conditional.lean': ['exact_ordinary_seventeen', 'exact_full_polynomial_seventeen'],
    }
    for source, names in endpoints.items():
        for name in names:
            assert '.' + name in records[source]['stdout']
    rep_source = ROOT / 'lean/P_6_2/prefix_refined_output_code_obstruction/RepresentativeAccepted.lean'
    text = rep_source.read_text()
    assert '(representative_getter_all j hj).1' in text
    assert '(representative_getter_all j hj).2' in text
    assert re.search(r'\(hno : ¬∃ F : Coeff →ₗ\[F2\] Packed,\s*Necessary', text)
    prior = [HERE.parent / 'heavy_syndrome_shape_cover/agent4_accepted_stream_binding.json',
             HERE.parent / 'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json',
             HERE.parent / 'rank_17_certification/agent4_conditional_endpoint_binding.json']
    for p in prior:
        previous = json.loads(p.read_text())
        for source, digest in previous['artifact_sha256'].items():
            if source in records:
                assert records[source]['source_sha256'] == digest
    docs = [HERE / 'agent4_finite_components_review.md', *prior]
    artifacts = [Path(__file__), HELPER, *audits, *docs, *(ROOT / p for p in records)]
    result = dict(
        status='INDEPENDENT_COMPLETE_HEAVY_REPRESENTATIVE_FINITE_COMPONENT_IMPORT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=651,
        audit_fresh_compilations=25, audit_authenticated_reused_compilations=626,
        every_current_copied_object_and_historical_reuse_commitment_authenticated=True,
        every_project_local_import_authenticated=True,
        prior_component_source_commitments_unchanged=True,
        unconditional_complete_heavy_shape_component_authenticated=True,
        unconditional_actual_representative_and_address_wrappers_authenticated=True,
        no_true_graph_getter_preserves_explicit_saved_graph_exclusion_premise=True,
        ordinary_rank_endpoint_preserves_explicit_complete_Certificate_premise=True,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_concrete_Certificate_constructed=False,
        released_ordinary_rank_conclusion=False,
        scope='Complete authenticated imports of heavy-shape and representative/address components, mathematical composition, and conditional rank endpoint. Complete raw coverage, all-case graph exclusions and final rank-certificate assembly remain separate; direct acceptance has its own newer component audit.')
    output = HERE / 'agent4_finite_components_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
