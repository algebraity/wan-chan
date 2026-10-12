#!/usr/bin/env python3
"""Reproduce the frozen conditional CNF under an extended shared generator."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from fixed_output_profile import reconstruct_fixed_profile


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    directory = ROOT / 'results/P_6_2/fixed_output_profile'
    parent_path = directory / 'parent_manifest.json'
    original_path = directory / 'reconstruction.json'
    replay_path = directory / 'independent_ram_verification.json'
    profile_path = ROOT / 'results/P_6_2/output_profile/profile_columns.json'
    parent = json.loads(parent_path.read_text())
    original = json.loads(original_path.read_text())
    replay = json.loads(replay_path.read_text())
    columns = json.loads(profile_path.read_text())['columns']
    assert len(parent['constraint_packets']) == 11
    assert replay['status'] == 'CONDITIONAL_CNF_UNSAT_INDEPENDENT_RAM_CHECKED'
    cnf, current = reconstruct_fixed_profile(parent, columns)
    assert current['cnf_sha256'] == original['cnf_sha256'] == replay['reconstruction']['cnf_sha256']
    assert current['cnf_sha256'] == '5a1b5e04b612ee4926d4702318f76624265b0f1ef3b850b26f82c7296655364e'
    assert (cnf.variables, len(cnf.clauses)) == (21268, 326025)
    for name in ['profile_columns', 'kernel_basis_words', 'selected_indices',
                 'fixed_systematic_syndromes', 'omitted_input_sorting_clause_interval',
                 'reserved_sorting_variables', 'fixed_units']:
        assert current[name] == original[name] == replay['reconstruction'][name]
    historical = {name: digest for name, digest in replay['artifact_sha256'].items()
                  if not name.startswith('.work/')}
    actual = {name: sha(ROOT / name) for name in historical}
    changed = [name for name in historical if historical[name] != actual[name]]
    assert set(changed) <= {'code/P_6_2/reconstruct.py'}
    names = [parent_path, original_path, replay_path, profile_path,
             ROOT / 'code/P_6_2/fixed_output_profile.py', Path(__file__).resolve()]
    result = {'status': 'CURRENT_CONDITIONAL_FIXED_PROFILE_CNF_REPRODUCTION_PASSED',
              'historical_reconstruction': str(original_path.relative_to(ROOT)),
              'historical_RAM_verification': str(replay_path.relative_to(ROOT)),
              'historical_public_source_sha256': historical, 'current_public_source_sha256': actual,
              'changed_shared_generator_sources': changed,
              'original_epoch': 11, 'variables': cnf.variables, 'clauses': len(cnf.clauses),
              'conditional_cnf_sha256': current['cnf_sha256'],
              'profile_columns_kernel_selected_indices_and_fixed_units_unchanged': True,
              'historical_records_rewritten': False,
              'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in names},
              'new_compiler_solver_or_proof_replay_launched': False,
              'scope': 'Reproduce the same explicitly restricted conditional CNF after a shared generator extension. Historical RAM proof acceptance remains its unchanged record. This does not exclude every formula with the profile and gives no ordinary rank lower bound.'}
    version = sha(ROOT / 'code/P_6_2/reconstruct.py')[:8]
    out = directory / ('reproduction_' + version + '.json')
    contents = json.dumps(result, indent=2) + '\n'
    assert not out.exists() or out.read_text() == contents, 'Refuse to rewrite an existing reproduction record.'
    out.write_text(contents)
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
