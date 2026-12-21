#!/usr/bin/env python3
"""Read-only replay-input extension review for exact T7 epochs six to eight.

Checks immutable public receipts and mathematical artifacts, independently
ordered original DIMACS bytes, the existing new-packet literal checkers,
and unchanged previously reviewed protocol/build bytes. No compiler,
native checker, solver, or production replay process is started.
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
OLD = 'proofs/T_7_2/ram_replay_verification/agent4_preparation_binding.json'
OLD_SHA = '8f7d63cf6398ad56134d05e9397bcbc15291c306b81c81d3501edcbe18e0e5d6'
BASE = 'results/T_7_2/rank17/'
FIELDS = {'name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank',
          'input_variables', 'variables', 'clauses'}
NEW = {
    6: ('tail_hyperplane_injection.json', 'db57603fddc06a931e3151d971f6a2202379665cb9b36d00fb111a9804648912',
        'proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json',
        'ee973ade8d50f110fa53ebee124ff5a6fb2e15f27f43e185d80ebf17563e5020',
        131400, '5d9538f20e314ee67837c623807c9257c573ff5e1bd79c3556a4e370434e8645'),
    7: ('output_union_injection.json', 'cf588c5b5927a387fc34a07e6ed5a5406d5fed94a5c88e0bf4731d9dae48d077',
        'proofs/T_7_2/residual_output_contractions/agent4_packet_binding.json',
        '385925316849e8ca5f57ae1fd323a6d033ae5db75757adf65f07520499c133aa',
        134403, '00e32f62ca2691ef81429edde662ae34d4f47b21bd6ca6cb12560a6c5552e25b'),
    8: ('low_input_injection.json', '845333af0340891e8d0d0964c72d804da3d9503e4535c63dfeefb9b0809be6b1',
        'proofs/T_7_2/residual_low_input_caps/agent4_packet_binding.json',
        '1758cc5baa26076ffb0db4f35b9dfc12d8009032c810ea5e28809c54d3bf1e74',
        142593, 'aef38e675ce5f3bc2436901f5c944c08d635ac6cb64ad878ae06ef7ea9846d12')
}
CHECKERS = {
    'proofs/T_7_2/residual_hyperplane_tail_caps/verify_tail_literals.py':
        'ed44d7565beb4336cd5ba8ae099460b07d86c38965c4aa903b1caa1ed1d3bdd4',
    'proofs/T_7_2/residual_output_contractions/verify_union_literals.py':
        'baaf490aae116aab0e74405b0463c623816d4ebef5fc15f6130d3b0de3787684',
    'proofs/T_7_2/residual_low_input_caps/verify_low_literals.py':
        '76d957c6096f22a863e38be1b42e6aaf157867a26435e618eb3c0939db7e40c6'
}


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


def verify(manifest_path, union_candidate, packets=None):
    assert sha(OLD) == OLD_SHA
    old = json.loads(path(OLD).read_text())
    assert old['status'].endswith('_PASSED') and old['reviewed_packet_prefix_last_epoch'] == 5
    artifacts = dict(old['artifact_sha256']) | {OLD: OLD_SHA} | CHECKERS
    for source, expected in artifacts.items():
        assert sha(source) == expected, source
    former = load('prior_preparation_baseline_only',
                  'proofs/T_7_2/ram_replay_verification/verify_preparation.py')
    # Only these two pure routines are used. No previous native calibration
    # or subprocess-using function is executed.
    rows = former.independent_baseline()
    variables = 12166
    assert hashlib.sha256(former.dimacs(variables, rows)).hexdigest() == 'd67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734'
    build = old['independent_actual_preparation_checks']['build_authentication']
    assert sha(build['actual_build_receipt']) == build['actual_build_receipt_sha256']
    for source, expected in build['all_original_input_sha256'].items():
        assert sha(source) == expected, source
    build_dir = path(build['actual_build_receipt']).parent
    for name, expected in build['actual_binary_sha256'].items():
        assert sha(build_dir / name) == expected, name
    literal_reports = {}
    high = load('extension_high_literal_checks', next(iter(CHECKERS)))
    literal_reports['6'] = high.verify('proofs/T_7_2/residual_hyperplane_tail_caps/packet_literal_certificate.json')
    union = load('extension_union_literal_checks', list(CHECKERS)[1])
    literal_reports['7'] = union.verify(
        'proofs/T_7_2/residual_output_contractions/packet_literal_certificate.json', union_candidate)
    low = load('extension_low_literal_checks', list(CHECKERS)[2])
    literal_reports['8'] = low.verify()
    manifest_bytes = path(manifest_path).read_bytes()
    manifest = json.loads(manifest_bytes)
    assert manifest['algebra'] == 'T_7_2' and manifest['primary_variables'] == 357
    assert (manifest['tensor'], manifest['field'], manifest['dimension'],
            manifest['output_dimension'], manifest['rank']) == ('truncated', 2, 7, 7, 17)
    assert manifest['tensor_dimensions'] == [7, 7, 7]
    assert len(manifest['constraint_packets']) >= 8
    for table in ('baseline_artifact_sha256', 'implementation_sha256'):
        assert manifest[table]
        for source, expected in manifest[table].items():
            assert sha(source) == expected, source
            assert source not in artifacts or artifacts[source] == expected
            artifacts[source] = expected
    specs = {i: (name, old['artifact_sha256'][BASE + name], binding, expected)
             for i, (name, binding, expected) in enumerate(former.SPECS, 1)}
    specs.update({i: row[:4] for i, row in NEW.items()})
    reports, expected_prefixes = [], {}
    for epoch in range(1, 9):
        receipt_name, receipt_sha, binding_name, binding_sha = specs[epoch]
        receipt_path = BASE + receipt_name
        assert sha(receipt_path) == receipt_sha
        receipt = json.loads(path(receipt_path).read_text())
        assert receipt['epoch'] == epoch
        assert (receipt['tensor'], receipt['field'], receipt['dimension'],
                receipt['output_dimension'], receipt['rank']) == ('truncated', 2, 7, 7, 17)
        assert datetime.fromisoformat(receipt['search_started_utc']) <= datetime.fromisoformat(receipt['added_utc']) <= datetime.fromisoformat(receipt['acknowledged_utc'])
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
            assert mathematical == literal_reports[str(epoch)]['mathematical_nine_field_sha256']
            assert (receipt['added_variables'], packet['variables']) == (0, 12352)
            assert receipt['literal_count'] == sum(map(len, packet['clauses']))
        formal = receipt['formal_audit']
        assert sha(formal) == receipt['formal_audit_sha256']
        assert json.loads(path(formal).read_text())['status'] == 'CHECKED'
        generator = receipt['constraint_generator']
        assert sha(generator) == receipt['constraint_generator_sha256']
        entry = manifest['constraint_packets'][epoch - 1]
        assert entry['epoch'] == epoch and Path(entry['file']).name == entry['file']
        assert entry['sha256'] == receipt['applied_packet_sha256']
        assert entry['clauses'] == receipt['added_clauses'] == len(packet['clauses'])
        assert all(isinstance(row, list) and all(type(v) is int and v != 0 and abs(v) <= packet['variables']
                                                for v in row) for row in packet['clauses'])
        if packets is not None:
            applied_path = path(packets) / entry['file']
            assert sha(applied_path) == entry['sha256']
            applied = json.loads(applied_path.read_text())
            assert applied['lean_verified'] is True
            assert {k: applied[k] for k in FIELDS} == packet
        variables = packet['variables']
        rows.extend(packet['clauses'])
        assert (variables, len(rows)) == (receipt['variables'], receipt['clauses'])
        encoded = former.dimacs(variables, rows)
        prefix_sha = hashlib.sha256(encoded).hexdigest()
        assert [v for k, v in receipt.items() if k.endswith('_dimacs_sha256')] == [prefix_sha]
        if epoch == 5:
            assert prefix_sha == old['epoch_five_dimacs_sha256']
        if epoch >= 6:
            assert (len(rows), prefix_sha) == NEW[epoch][4:]
            expected_prefixes[epoch] = (variables, list(rows), encoded)
        for source, expected in ((receipt_path, receipt_sha), (binding_name, binding_sha),
                                 (certificate, receipt['literal_certificate_sha256']),
                                 (formal, receipt['formal_audit_sha256']),
                                 (generator, receipt['constraint_generator_sha256'])):
            assert source not in artifacts or artifacts[source] == expected
            artifacts[source] = expected
        reports.append({'epoch': epoch, 'receipt': receipt_path, 'receipt_sha256': receipt_sha,
                        'binding': binding_name, 'binding_sha256': binding_sha,
                        'mathematical_packet_sha256': mathematical,
                        'approved_packet_sha256': entry['sha256'],
                        'variables': variables, 'clauses': len(rows), 'cnf_sha256': prefix_sha})
    sys.path.insert(0, str(ROOT / 'code/T_7_2'))
    reconstruction = load('extension_actual_reconstruct', 'code/T_7_2/reconstruct.py')
    prefix_results = []
    for epoch, (count, clauses, encoded) in expected_prefixes.items():
        actual, report = reconstruction.reconstruct(manifest, epoch=epoch)
        assert actual.variables == count and actual.clauses == clauses
        assert actual.dimacs().encode() == encoded
        if packets is not None:
            retained, _ = reconstruction.reconstruct(manifest, epoch=epoch, packet_directory=path(packets))
            assert retained.dimacs().encode() == encoded
        prefix_results.append({k: report[k] for k in ('epoch', 'variables', 'clauses', 'cnf_sha256')})
    earlier = []
    for epoch in (6, 7):
        memory = copy.deepcopy(manifest)
        memory.update(decisive_epoch=epoch, decisive_variables=12352, decisive_clauses=NEW[epoch][4])
        actual, report = reconstruction.reconstruct(memory)
        assert report['epoch'] == epoch and actual.dimacs().encode() == expected_prefixes[epoch][2]
        earlier.append(epoch)
    for source, expected in artifacts.items():
        assert sha(source) == expected, source
    return {
        'status': 'INDEPENDENT_T7_RAM_REPLAY_PREFIX_EXTENSION_CHECKS_PASSED',
        'previous_five_packet_preparation_binding': OLD,
        'previous_five_packet_preparation_binding_sha256': OLD_SHA,
        'new_reviewed_epochs': [6, 7, 8], 'public_receipt_and_packet_checks': reports,
        'exact_public_only_reconstruct_prefixes': prefix_results,
        'exact_retained_approved_packet_prefixes_also_checked': packets is not None,
        'actual_existing_new_packet_literal_checks': literal_reports,
        'baseline_closed_index_builder_reused_without_importing_emitter': True,
        'all_ordered_originals_and_exact_dimacs_bytes_independently_compared': True,
        'earlier_decisive_epoch_default_selection_memory_only_cases': earlier,
        'memory_only_decisive_fields_are_not_actual_solver_results': True,
        'observed_search_manifest_sha256': hashlib.sha256(manifest_bytes).hexdigest(),
        'observed_search_status': manifest['status'],
        'native_build_receipt_sha256': build['actual_build_receipt_sha256'],
        'native_source_inputs_and_original_binary_hashes_still_match_reviewed_build': True,
        'native_protocol_calibration_repeated': False,
        'native_process_or_Lean_or_production_replay_started': False,
        'SAT_UNSAT_or_tensor_rank_conclusion_claimed': False,
        'proof_clauses_saved_to_disk': False,
        'artifact_sha256': artifacts | {
            'proofs/T_7_2/ram_replay_verification/verify_prefix_extension.py': sha(Path(__file__).resolve())}}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', default=BASE + 'status.json')
    parser.add_argument('--union-candidate', required=True,
                        help='Original or deterministically regenerated unapproved union candidate under .work.')
    parser.add_argument('--packets', help='Optional retained approved packet directory.')
    args = parser.parse_args()
    print(json.dumps(verify(args.manifest, args.union_candidate, args.packets), indent=2))
