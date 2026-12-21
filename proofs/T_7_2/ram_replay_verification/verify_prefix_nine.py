#!/usr/bin/env python3
"""Read-only additive authentication of the exact T7 epoch-nine replay input.

Uses the frozen independent closed-index baseline and all nine public literal
certificates in insertion order. Native protocol tests, compilers, solvers and
production replay are not run. Original DIMACS and proof events are not saved.
"""
import argparse
import copy
from datetime import datetime
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = 'results/T_7_2/rank17/'
PRIOR = 'proofs/T_7_2/ram_replay_verification/agent4_prefix_extension_binding.json'
PRIOR_SHA256 = 'a8a1f05e8a8f5fe8f9bce327f3fd1b6017919337a1daaf78ba98b42d98ccccce'
RECEIPT = BASE + 'input_union_injection.json'
RECEIPT_SHA256 = 'a455526669a5ab20ebdec1a65599e31c8e36997ab585d34e8a89e9b0eac87502'
BINDING = 'proofs/T_7_2/residual_input_flag_unions/agent4_packet_binding.json'
BINDING_SHA256 = 'faaf53f57656cbbcdf1e41675446ffc4ef2114eac0059038102484599902f6d5'
LITERAL_CHECKER = 'proofs/T_7_2/residual_input_flag_unions/verify_input_union_literals.py'
LITERAL_CHECKER_SHA256 = '70f935334af6f7e90061e8a9fb5c6a95bcb0caabe92862f3edd122da47850782'
DIMACS_SHA256 = '5799c377c8e358c23b656cc1fe2f72a216f3bf575570d3a1184f41df0e23c050'
FIELDS = {'name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses'}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name, value):
    spec = importlib.util.spec_from_file_location(name, path(value))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(manifest_path=BASE + 'status.json', packets=None):
    assert sha(PRIOR) == PRIOR_SHA256
    prior = json.loads(path(PRIOR).read_text())
    artifacts = dict(prior['artifact_sha256']) | {
        PRIOR: PRIOR_SHA256, RECEIPT: RECEIPT_SHA256,
        BINDING: BINDING_SHA256, LITERAL_CHECKER: LITERAL_CHECKER_SHA256}
    for source, expected in artifacts.items():
        assert sha(source) == expected, source
    old = json.loads(path('proofs/T_7_2/ram_replay_verification/agent4_preparation_binding.json').read_text())
    former = load('prefix_nine_independent_baseline_only',
                  'proofs/T_7_2/ram_replay_verification/verify_preparation.py')
    extension = load('prefix_nine_frozen_receipt_constants_only',
                     'proofs/T_7_2/ram_replay_verification/verify_prefix_extension.py')
    # Only the pure baseline and DIMACS routines and frozen receipt constants
    # are used; neither prior verifier's protocol/calibration routine is called.
    rows = former.independent_baseline()
    variables = 12166
    assert hashlib.sha256(former.dimacs(variables, rows)).hexdigest() == \
        'd67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734'
    build = old['independent_actual_preparation_checks']['build_authentication']
    assert sha(build['actual_build_receipt']) == build['actual_build_receipt_sha256']
    for source, expected in build['all_original_input_sha256'].items():
        assert sha(source) == expected, source
    for name, expected in build['actual_binary_sha256'].items():
        assert sha(path(build['actual_build_receipt']).parent / name) == expected, name
    manifest_bytes = path(manifest_path).read_bytes()
    manifest = json.loads(manifest_bytes)
    assert manifest['algebra'] == 'T_7_2' and manifest['primary_variables'] == 357
    assert (manifest['tensor'], manifest['field'], manifest['dimension'],
            manifest['output_dimension'], manifest['rank']) == ('truncated', 2, 7, 7, 17)
    assert manifest['tensor_dimensions'] == [7, 7, 7]
    assert len(manifest['constraint_packets']) >= 9
    for table in ('baseline_artifact_sha256', 'implementation_sha256'):
        assert manifest[table]
        for source, expected in manifest[table].items():
            assert sha(source) == expected, source
            assert source not in artifacts or artifacts[source] == expected
            artifacts[source] = expected
    specs = {i: (BASE + name, old['artifact_sha256'][BASE + name], binding, expected)
             for i, (name, binding, expected) in enumerate(former.SPECS, 1)}
    specs.update({i: (BASE + row[0], *row[1:4]) for i, row in extension.NEW.items()})
    specs[9] = (RECEIPT, RECEIPT_SHA256, BINDING, BINDING_SHA256)
    reports = []
    eighth_bytes = None
    literal_checker = load('prefix_nine_input_union_literal_checks', LITERAL_CHECKER)
    literal_report = literal_checker.verify()
    for epoch in range(1, 10):
        receipt_name, receipt_sha, binding_name, binding_sha = specs[epoch]
        assert sha(receipt_name) == receipt_sha
        receipt = json.loads(path(receipt_name).read_text())
        assert receipt['epoch'] == epoch
        assert (receipt['tensor'], receipt['field'], receipt['dimension'],
                receipt['output_dimension'], receipt['rank']) == ('truncated', 2, 7, 7, 17)
        assert datetime.fromisoformat(receipt['search_started_utc']) <= \
            datetime.fromisoformat(receipt['added_utc']) <= datetime.fromisoformat(receipt['acknowledged_utc'])
        assert receipt['independent_binding'] == binding_name
        assert receipt['independent_binding_sha256'] == binding_sha == sha(binding_name)
        binding = json.loads(path(binding_name).read_text())
        assert binding['status'].startswith('INDEPENDENT_T7_') and binding['status'].endswith('_PASSED')
        for source, expected in binding['artifact_sha256'].items():
            assert sha(source) == expected, source
            assert source not in artifacts or artifacts[source] == expected
            artifacts[source] = expected
        certificate = receipt['literal_certificate']
        assert sha(certificate) == receipt['literal_certificate_sha256']
        packet = json.loads(path(certificate).read_text())
        assert set(packet) == FIELDS
        assert (packet['tensor'], packet['field'], packet['dimension'],
                packet['output_dimension'], packet['rank']) == ('truncated', 2, 7, 7, 17)
        mathematical = hashlib.sha256(json.dumps(packet, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
        assert mathematical == receipt['mathematical_packet_sha256'] == binding['mathematical_packet_sha256']
        assert packet['input_variables'] == variables and packet['variables'] >= variables
        if epoch >= 6:
            assert (receipt['previous_variables'], receipt['previous_clauses']) == (variables, len(rows))
            assert receipt['added_variables'] == 0 and packet['variables'] == 12352
            assert receipt['literal_count'] == sum(map(len, packet['clauses']))
        formal = receipt['formal_audit']
        assert sha(formal) == receipt['formal_audit_sha256']
        assert json.loads(path(formal).read_text())['status'] == 'CHECKED'
        generator = receipt['constraint_generator']
        assert sha(generator) == receipt['constraint_generator_sha256']
        entry = manifest['constraint_packets'][epoch-1]
        assert entry['epoch'] == epoch and Path(entry['file']).name == entry['file']
        assert entry['sha256'] == receipt['applied_packet_sha256']
        assert entry['clauses'] == receipt['added_clauses'] == len(packet['clauses'])
        assert entry['added_utc'] == receipt['added_utc']
        assert all(isinstance(row, list) and all(type(v) is int and v != 0 and abs(v) <= packet['variables']
                                                for v in row) for row in packet['clauses'])
        if packets is not None:
            approved_path = path(packets) / entry['file']
            assert sha(approved_path) == entry['sha256']
            approved = json.loads(approved_path.read_text())
            assert approved['lean_verified'] is True
            assert {key: approved[key] for key in FIELDS} == packet
        variables = packet['variables']
        rows.extend(packet['clauses'])
        assert (variables, len(rows)) == (receipt['variables'], receipt['clauses'])
        encoded = former.dimacs(variables, rows)
        prefix_sha = hashlib.sha256(encoded).hexdigest()
        assert [v for k, v in receipt.items() if k.endswith('_dimacs_sha256')] == [prefix_sha]
        if epoch == 5:
            assert prefix_sha == old['epoch_five_dimacs_sha256']
        if epoch in extension.NEW:
            assert (len(rows), prefix_sha) == extension.NEW[epoch][4:]
        if epoch == 8:
            eighth_bytes = encoded
        if epoch == 9:
            assert (variables, len(rows), prefix_sha) == (12352, 161469, DIMACS_SHA256)
            assert mathematical == literal_report['mathematical_nine_field_sha256']
            assert (receipt['added_clauses'], receipt['literal_count']) == (18876, 270270)
            assert receipt['same_final_formula_equivalence'] == \
                'TanukiT72.ResidualInputUnion.ordinary_bound_iff_input_union_packet'
            assert receipt['primary_variables_only'] is True
            assert receipt['new_parity_flags'] == 0 and receipt['previous_auxiliary_assignments_preserved'] is True
        for source, expected in ((receipt_name, receipt_sha), (binding_name, binding_sha),
                                 (certificate, receipt['literal_certificate_sha256']),
                                 (formal, receipt['formal_audit_sha256']),
                                 (generator, receipt['constraint_generator_sha256'])):
            assert source not in artifacts or artifacts[source] == expected
            artifacts[source] = expected
        reports.append({'epoch': epoch, 'receipt': receipt_name, 'receipt_sha256': receipt_sha,
                        'binding': binding_name, 'binding_sha256': binding_sha,
                        'literal_certificate': certificate, 'mathematical_packet_sha256': mathematical,
                        'approved_packet_sha256': entry['sha256'], 'variables': variables,
                        'clauses': len(rows), 'cnf_sha256': prefix_sha})
    sys.path.insert(0, str(ROOT / 'code/T_7_2'))
    reconstruction = load('prefix_nine_actual_reconstruct', 'code/T_7_2/reconstruct.py')
    actual, report = reconstruction.reconstruct(manifest, epoch=9)
    assert (actual.variables, actual.clauses) == (12352, rows)
    assert actual.dimacs().encode() == encoded
    if packets is not None:
        retained, _ = reconstruction.reconstruct(manifest, epoch=9, packet_directory=path(packets))
        assert retained.dimacs().encode() == encoded
    memory = copy.deepcopy(manifest)
    memory.update(decisive_epoch=8, decisive_variables=12352, decisive_clauses=142593)
    earlier, earlier_report = reconstruction.reconstruct(memory)
    assert earlier_report['epoch'] == 8 and earlier.dimacs().encode() == eighth_bytes
    for source, expected in artifacts.items():
        assert sha(source) == expected, source
    return {
        'status': 'INDEPENDENT_T7_RAM_REPLAY_PREFIX_NINE_CHECKS_PASSED',
        'frozen_preparation_and_six_to_eight_extension_unchanged': True,
        'previous_extension_binding': PRIOR, 'previous_extension_binding_sha256': PRIOR_SHA256,
        'all_nine_public_receipt_certificate_and_bound_artifact_checks': reports,
        'exact_public_only_epoch_nine_reconstruction':
            {key: report[key] for key in ('epoch', 'variables', 'clauses', 'cnf_sha256')},
        'all_nine_retained_approved_mathematical_fields_and_exact_bytes_also_checked': packets is not None,
        'actual_ninth_packet_independent_literal_checker_result': literal_report,
        'independent_closed_index_baseline_without_importing_emitter': True,
        'all_ordered_clause_literal_header_spacing_terminator_and_newline_bytes_compared': True,
        'older_decisive_epoch_eight_default_selection_memory_only_case_passed': True,
        'memory_only_decisive_fields_are_not_actual_solver_results': True,
        'observed_search_manifest_sha256': hashlib.sha256(manifest_bytes).hexdigest(),
        'observed_search_status': manifest['status'],
        'previously_reviewed_native_build_receipt_inputs_and_binaries_rehashed': True,
        'native_build_receipt_sha256': build['actual_build_receipt_sha256'],
        'native_protocol_tests_repeated': False,
        'new_native_compiler_solver_checker_or_production_replay_execution': False,
        'new_rank_witness_terminal_or_replay_claim': False,
        'proof_clauses_saved_to_disk': False,
        'artifact_sha256': artifacts | {
            str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve())}}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', default=BASE + 'status.json')
    parser.add_argument('--packets', help='Optional retained approved packet directory.')
    args = parser.parse_args()
    print(json.dumps(verify(args.manifest, args.packets), indent=2))
