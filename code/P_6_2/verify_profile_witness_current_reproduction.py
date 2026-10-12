#!/usr/bin/env python3
"""Bind the explicit necessary-profile model to native and formal evidence."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from profile_reconstruct import reconstruct_profile

spec = importlib.util.spec_from_file_location('column_binding', ROOT / 'code/P_6_2/verify_hankel_column_binding.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)
EXPECTED = [2, 35, 53, 73, 107, 112, 131, 168, 184, 187, 205, 223, 247]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    directory = ROOT / 'results/P_6_2/output_profile'
    columns_path = directory / 'profile_columns.json'
    assignment_path = directory / 'satisfying_assignment.json'
    native_path = directory / 'satisfying_witness_verification.json'
    manifest = json.loads((directory / 'status.json').read_text())
    columns = json.loads(columns_path.read_text())
    assignment = json.loads(assignment_path.read_text())
    native = json.loads(native_path.read_text())
    assert columns['columns'] == assignment['columns'] == native['columns'] == EXPECTED
    assert columns['field'] == assignment['field'] == 2
    assert columns['profile_dimension'] == assignment['profile_dimension'] == 8
    assert assignment['column_count'] == 13 and assignment['variables'] == 3471
    assert native['status'] == 'PROFILE_SAT_VERIFIED'
    assert sha(columns_path) == native['witness_sha256']
    assert sha(assignment_path) == native['assignment_sha256']
    historical_sources = native['artifact_sha256']
    current_sources = {path: sha(ROOT / path) for path in historical_sources}
    changed_sources = [path for path in historical_sources if historical_sources[path] != current_sources[path]]
    assert set(changed_sources) <= {'code/P_6_2/reconstruct.py'}
    historical_binding = ROOT / 'results/P_6_2/output_profile_witness/agent4_binding.json'
    historical = json.loads(historical_binding.read_text())
    assert historical['status'] == 'INDEPENDENT_EXPLICIT_OUTPUT_PROFILE_WITNESS_BINDING_PASSED'
    assert historical['actual_profile_rows'] == EXPECTED
    assert historical['cnf_sha256'] == native['cnf_sha256']
    cnf, originals, _ = reconstruct_profile(manifest)
    assert (cnf.variables, len(cnf.clauses)) == (3471, 183584)
    assert originals['cnf_sha256'] == assignment['cnf_sha256'] == native['cnf_sha256']
    assert native['constraint_packet_sha256'] == {p['file']: p['sha256'] for p in originals['constraint_packets']}
    model = assignment['model']
    assert len(model) == 3471
    assert [abs(v) for v in model] == list(range(1, 3472))
    values = {abs(v): v > 0 for v in model}
    assert all(any(values[abs(l)] == (l > 0) for l in clause) for clause in cnf.clauses)
    decoded = [sum(int(values[1 + 8 * s + j]) << j for j in range(8)) for s in range(13)]
    assert decoded == EXPECTED
    parity_states = 0
    for s, word in enumerate(EXPECTED):
        for mask in range(1, 256):
            if mask & (mask - 1):
                var = 105 + 247 * s + mask - 1 - mask.bit_length()
                assert values[var] == bool((word & mask).bit_count() & 1)
                parity_states += 1
    comparison_states = 0
    for s, (x, y) in enumerate(zip(EXPECTED, EXPECTED[1:])):
        assert values[3316 + 13 * s] == bool((x >> 7 & 1) ^ (y >> 7 & 1))
        comparison_states += 1
        for bit in range(6, 0, -1):
            var = 3317 + 13 * s + 2 * (6 - bit)
            assert values[var] == bool((x >> bit & 1) ^ (y >> bit & 1))
            assert values[var + 1] == ((x >> bit) == (y >> bit))
            comparison_states += 2
    assert (parity_states, comparison_states) == (3211, 156)
    cert_path = ROOT / 'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    records = json.loads(cert_path.read_text())['all_nonzero_quotient_words']
    weights = {q: sum((q & row).bit_count() & 1 for row in EXPECTED) for q in range(1, 256)}
    assert len(records) == 255
    assert all(weights[r['coordinate_word']] >= r['lower'] for r in records)
    assert native['weights'] == {str(q): weights[q] for q in weights}
    lean_path = ROOT / 'lean/P_6_2/output_profile_witness/Witness.lean'
    match = re.search(r'def rowWords\s*:\s*Array Nat\s*:=\s*#\[([^\]]*)\]', lean_path.read_text())
    assert match and [int(x.strip()) for x in match.group(1).split(',')] == EXPECTED
    closure = helper.binding.closure(str(lean_path.relative_to(ROOT)))
    assert len(closure) == 84
    audits = []
    axioms = set()
    for name in ['lean/P_6_2/output_profile_witness/verification.json',
                 'results/P_6_2/output_profile_witness/formal_verification.json']:
        digest, authenticated, reported, repeated = helper.authenticate_repeated_provenance(name)
        assert set(authenticated) == closure
        audits.append({'path': name, 'sha256': digest, 'source_object_records': authenticated,
                       'identical_redundant_provenance_rows': repeated})
        axioms |= reported
    for path in closure:
        assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b', (ROOT / path).read_text(), re.M), path
    paths = [columns_path, assignment_path, native_path, cert_path, lean_path,
             ROOT / 'lean/P_6_2/output_profile_witness/semantics.md',
             ROOT / 'code/P_6_2/verify_profile_witness.py', Path(__file__).resolve(),
             ROOT / 'code/P_6_2/verify_hankel_column_binding.py']
    result = {'status': 'CURRENT_EXPLICIT_OUTPUT_PROFILE_REPRODUCTION_PASSED',
              'historical_binding': str(historical_binding.relative_to(ROOT)),
              'historical_binding_sha256': sha(historical_binding),
              'historical_native_artifact_sha256': historical_sources,
              'current_native_artifact_sha256': current_sources,
              'changed_shared_generator_sources': changed_sources,
              'historical_records_rewritten': False,
              'profile_cnf_assignment_rows_and_weights_unchanged': True,
              'actual_profile_rows': EXPECTED, 'variables': 3471, 'clauses_checked': 183584,
              'cnf_sha256': originals['cnf_sha256'], 'actual_lower_inequalities_checked': 255,
              'actual_parity_states_checked': parity_states,
              'actual_comparison_states_checked': comparison_states,
              'formal_transitive_modules': 84, 'formal_audits': audits,
              'reported_axioms': sorted(axioms),
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in paths},
              'new_compiler_or_solver_launched': False,
              'tensor_input_factors_or_rank_claimed': False,
              'scope': 'The displayed actual eight-bit rows satisfy all necessary output-profile bounds and the concrete reconstructed sorted/parity CNF. Authenticate two successful84-module formal closures and explicitly separate historical native source commitments from the current shared generator version. The profile CNF, assignment, rows and255weights are unchanged. No tensor decomposition follows.'}
    version = sha(ROOT / 'code/P_6_2/reconstruct.py')[:8]
    out = ROOT / ('results/P_6_2/output_profile_witness/reproduction_' + version + '.json')
    contents = json.dumps(result, indent=2) + '\n'
    assert not out.exists() or out.read_text() == contents, 'Refuse to rewrite an existing reproduction record.'
    out.write_text(contents)
    print(json.dumps({k: v for k, v in result.items() if k != 'formal_audits'}, indent=2))


if __name__ == '__main__':
    main()
