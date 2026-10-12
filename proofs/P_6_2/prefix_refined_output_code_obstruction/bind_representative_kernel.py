#!/usr/bin/env python3
"""Authenticate exact representative/address kernel acceptance and provenance."""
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
    directory = ROOT / 'results/P_6_2/prefix_refined_output_code_obstruction'
    expected = {
        'representative_formal_verification.json': '6d94bc6cacecb8b073f25164b8eb741b2382ca942d0e5480db3cd314297dc298',
        'representative_finite_verification.json': '0783119ea5a505ff21d7a1f9d7a5111d911fae5df17564672dec565347fa5bac',
        'code_address_finite_verification.json': '7f4029704f6c1c2aeb728e55e9ccb36e6dbcd2c1ea36c11f4b32a51ff929e769',
    }
    audits, resolved, checked = {}, {}, {}
    axioms = set()

    def load(path):
        if path not in audits:
            audit = json.loads(path.read_text())
            assert audit['status'] == 'CHECKED'
            audits[path] = audit
        return audits[path]

    def check(row):
        key = (row['source'], row['source_sha256'], row['olean_sha256'], tuple(row['command']))
        if key not in checked:
            axioms.update(helper.checked_record(row))
            checked[key] = row
        if 'authenticated_copy_object' in row:
            assert helper.sha(ROOT / row['authenticated_copy_object']) == row['olean_sha256']

    def resolve(path, source, wanted, stack=()):
        assert path not in stack, 'Cyclic historical audit provenance'
        key = (path, source, wanted)
        if key in resolved:
            return resolved[key]
        audit = load(path)
        direct = [r for r in audit.get('checks', []) if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            check(row)
        else:
            links = [r for r in audit.get('reused_compilations', []) if r['source'] == source]
            assert len(links) == 1
            row = resolve_link(links[0], stack + (path,))
        assert (row['source_sha256'], row['olean_sha256']) == wanted
        resolved[key] = row
        return row

    def resolve_link(link, stack=()):
        previous = ROOT / link['audit']
        assert helper.sha(previous) == link['audit_sha256']
        return resolve(previous, link['source'],
                       (link['source_sha256'], link['olean_sha256']), stack)

    for name, digest in expected.items():
        assert helper.sha(directory / name) == digest
    path = directory / 'representative_formal_verification.json'
    audit = load(path)
    assert len(audit['checks']) == 504
    assert len(audit['reused_compilations']) == 494
    records = {}
    for row in audit['checks']:
        assert row['source'] not in records
        records[row['source']] = row
        check(row)
    for link in audit['reused_compilations']:
        row = resolve_link(link, (path,))
        current = records[link['source']]
        assert (row['source_sha256'], row['olean_sha256']) == (
            current['source_sha256'], current['olean_sha256'])
    assert len({r['source'] for r in audit['reused_compilations']}) == 494
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in records
    for name, count in [('representative_finite_verification.json', 114),
                        ('code_address_finite_verification.json', 43)]:
        finite = load(directory / name)
        assert finite['record_count'] == 2431 and len(finite['checks']) == count
        assert len({r['source'] for r in finite['checks']}) == count
        for row in finite['checks']:
            check(row)
            current = records[row['source']]
            assert (row['source_sha256'], row['olean_sha256']) == (
                current['source_sha256'], current['olean_sha256'])
    prefix = 'lean/P_6_2/prefix_refined_output_code_obstruction/'
    for file, decl in [('RepresentativeGetterAssembly.lean', 'representative_getter_all'),
                       ('CodeAddressGetterAssembly.lean', 'code_address_getter_all')]:
        assert '.' + decl in records[prefix + file]['stdout']
    rep = (ROOT / (prefix + 'RepresentativeGetterAssembly.lean')).read_text()
    addr = (ROOT / (prefix + 'CodeAddressGetterAssembly.lean')).read_text()
    for literal in ['(hb : b < 152)', '(hj : j < 2431)', 'representativeBlock0151.size=15',
                    'domainInverseBlock0151.size=15', 'representativeCheck (getRepresentative j)',
                    'representativeAddressCheck j', 'representative_block_fields']:
        assert literal in rep
    for literal in ['(hb : b < 38)', 'min 64 (2431-64*b)', 'j/64 < 38',
                    '(getCodeAddress j).familyIndex=(getRepresentative j).familyIndex',
                    '(getCodeAddress j).normalizedIndex=(getRepresentative j).normalizedIndex',
                    '(getCodeAddress j).singletonWord=(getRepresentative j).singletonWord']:
        assert literal in addr
    docs = [HERE / 'agent4_representative_kernel_review.md',
            HERE / 'representative_getter_acceptance.md', HERE / 'representative_address_getter.md',
            HERE / 'representative_code_transport.md', HERE / 'representative_domain_inverse.md']
    artifacts = [Path(__file__), HELPER, *audits, *docs, *(ROOT / p for p in records)]
    result = dict(
        status='INDEPENDENT_COMPLETE_REPRESENTATIVE_AND_ADDRESS_KERNEL_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=504,
        complete_audit_fresh_compilations=10,
        complete_audit_authenticated_reused_compilations=494,
        representative_finite_collection_records=114,
        compact_address_finite_collection_records=43,
        actual_representatives_and_compact_addresses=2431,
        representative_blocks=152, representative_final_block_size=15,
        compact_address_scopes=38, compact_address_final_scope_size=63,
        every_current_immutable_copied_object_authenticated=True,
        every_project_local_import_and_historical_reuse_commitment_authenticated=True,
        exact_global_case_and_family_local_target_distinction_reviewed=True,
        actual_thirteen_syndrome_columns_and_all_256_true_weights_checked=True,
        unconditional_bounded_getters_authenticated=True,
        representative_accepted_wrapper_in_this_audit=False,
        reported_axioms=sorted(axioms),
        new_compilations_performed_by_binding=False,
        complete_concrete_Certificate_constructed=False,
        released_ordinary_rank_conclusion=False,
        scope='Complete accepted representative and compact/full-address component. Raw exhaustive coverage, direct transports and every actual graph exclusion remain separate components.')
    output = HERE / 'agent4_representative_kernel_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
