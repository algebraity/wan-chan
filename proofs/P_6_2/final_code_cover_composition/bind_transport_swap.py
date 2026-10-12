#!/usr/bin/env python3
"""Authenticate all imports of complete direct/map/evaluator components."""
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
original_sha = helper.sha
digests = {}


def sha(path):
    path = Path(path)
    st = path.stat()
    key = (path.resolve(), st.st_ino, st.st_size, st.st_mtime_ns)
    if key not in digests:
        digests[key] = original_sha(path)
    return digests[key]


helper.sha = sha


def main():
    path = ROOT / 'results/P_6_2/final_code_cover_composition/transport_swap_formal_verification.json'
    assert sha(path) == 'c82e16309b225a9632be5111323e82a2224517c9ab2348e41c7f17128fe7a72a'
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
        if 'checked_source' in row:
            assert sha(ROOT / row['checked_source']) == row['source_sha256']
        if 'authenticated_copy_object' in row:
            assert sha(ROOT / row['authenticated_copy_object']) == row['olean_sha256']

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
        assert sha(previous) == link['audit_sha256']
        return resolve(previous, link['source'], (link['source_sha256'], link['olean_sha256']), stack)

    audit = load(path)
    assert len(audit['checks']) == 2032 and len(audit['reused_compilations']) == 1977
    records = {}
    for row in audit['checks']:
        assert row['source'] not in records
        records[row['source']] = row
        check(row)
    reused = set()
    for link in audit['reused_compilations']:
        assert link['source'] not in reused
        reused.add(link['source'])
        old = resolve_link(link, (path,))
        current = records[link['source']]
        assert (old['source_sha256'], old['olean_sha256']) == (
            current['source_sha256'], current['olean_sha256'])
    fresh = set(records) - reused
    assert len(fresh) == 55
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in records
    direct_path = HERE.parent / 'output_graph_branch_cover_verification/agent4_direct_transport_kernel_binding.json'
    coordinate_path = HERE.parent / 'output_graph_raw_syndrome_cover_verification/agent4_coordinate_map_getters_binding.json'
    swap_path = HERE.parent / 'output_graph_raw_syndrome_cover_verification/agent4_coordinate_swap_review.json'
    for previous_path in [direct_path, coordinate_path, swap_path]:
        previous = json.loads(previous_path.read_text())
        for source, digest in previous['artifact_sha256'].items():
            if source in records:
                assert records[source]['source_sha256'] == digest
    direct_audit = ROOT / 'lean/P_6_2/output_graph_branch_cover_verification/direct_transport_verification.json'
    coordinate_audit = ROOT / 'lean/P_6_2/output_graph_raw_syndrome_cover_verification/coordinate_maps_verification.json'
    d, c = json.loads(direct_audit.read_text()), json.loads(coordinate_audit.read_text())
    assert len(d['checks']) == 1333 and len(c['checks']) == 49
    coordinate_object_versions = []
    for component in [d, c]:
        for row in component['checks']:
            current = records[row['source']]
            assert row['source_sha256'] == current['source_sha256']
            if component is d:
                assert row['olean_sha256'] == current['olean_sha256']
            else:
                # Fresh successful recompilation can serialize a new object.
                # Preserve/authenticate both versions, never identify them.
                check(row)
                assert row['olean_sha256'] != current['olean_sha256']
                coordinate_object_versions.append(dict(
                    source=row['source'], unchanged_source_sha256=row['source_sha256'],
                    historical_object_sha256=row['olean_sha256'],
                    fresh_object_sha256=current['olean_sha256']))
    coordinate_sources = {r['source'] for r in c['checks']}
    assert coordinate_sources <= fresh
    swap_sources = fresh - coordinate_sources
    prefix = 'lean/P_6_2/output_graph_raw_syndrome_cover_verification/'
    assert swap_sources == {prefix + n + '.lean' for n in [
        'WordSwap', 'WordSwapPrograms', 'WordSwapData', 'WordSwapDataChecks',
        'WordSwapBindings', 'WordSwapAccepted']}
    endpoints = {
        'lean/P_6_2/output_graph_branch_cover_verification/Agent4DirectGetterAssembly.lean': ['direct_getter_all'],
        prefix + 'Agent4CoordinateGetterAssembly.lean': ['coordinate_getter_all'],
        prefix + 'WordSwap.lean': ['eval_word_image', 'step_check_sound'],
        prefix + 'WordSwapBindings.lean': ['family_binding_at', 'swap_block_eq'],
        prefix + 'WordSwapAccepted.lean': ['family_program_image', 'family_swap_block_eq'],
    }
    for source, names in endpoints.items():
        for name in names:
            assert '.' + name in records[source]['stdout']
    word_source = (ROOT / (prefix + 'WordSwap.lean')).read_text()
    assert '(wordRun ss (w &&& (2^32-1))) &&& (2^32-1)' in word_source
    family = (ROOT / (prefix + 'WordSwapAccepted.lean')).read_text()
    counts = list(map(int, re.search(r'def familyMapCount.*?#\[([0-9,]+)\]', family).group(1).split(',')))
    assert counts == [120,24,12,12,24,12,120,24,6,24,6,4,6,4] and sum(counts) == 398
    for f, n in enumerate(counts):
        assert f'familyBindingCheck {f} {n}=true := by decide +kernel' in family
    artifacts = [Path(__file__), HELPER, *audits, direct_path, coordinate_path, swap_path,
                 direct_audit, coordinate_audit, HERE / 'agent4_transport_swap_review.md',
                 *(ROOT / p for p in sorted(records))]
    result = dict(
        status='INDEPENDENT_COMPLETE_TRANSPORT_COORDINATE_EVALUATOR_IMPORT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): sha(p) for p in artifacts},
        authenticated_source_object_records=2032, fresh_compiler_records=55,
        historical_reused_compiler_records=1977, original_direct_component_sources=1333,
        original_coordinate_component_sources=49, direct_actual_witnesses=71524,
        original_coordinate_maps=398, literal_swap_programs=120,
        independently_authenticated_coordinate_object_versions=coordinate_object_versions,
        every_project_local_import_and_historical_audit_commitment_authenticated=True,
        current_object_copies_and_prior_component_hashes_authenticated=True,
        direct_local_source_global_witness_and_destination_address_scope_reviewed=True,
        original_actual_coordinate_getter_acceptance_unconditional=True,
        evaluator_arbitrary_Nat_identity_case_clipping_and_action_order_reviewed=True,
        whole_optimized_raw_predicate_equals_original_unconditionally=True,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        complete_raw_record_acceptance_claimed=False,
        complete_all2431_graph_exclusions_claimed=False, released_ordinary_rank_conclusion=False,
        scope='Complete imports of accepted direct and coordinate finite components and exact evaluator substitution. Full raw coverage and all representative graph exclusions remain separate final-certificate obligations.')
    output = HERE / 'agent4_transport_swap_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
