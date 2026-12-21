"""Authenticate completed SEM13/FLAG14 semantics; never run a predecessor."""
from pathlib import Path
import hashlib
import importlib.util
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BINDINGS = 'e30c9fd0c6c4042bf237e18545473cd97faa5bf729536ae01f1f2dfc5c907934'
GRAPH = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
SEM = 'semisimple_minimal12_exclusion18'
FLAG = 'lean/sl3_F_2/flag_near5_exclusion18/'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def authenticate(local_pins):
    assert sha(HERE/'completed_inputs.json') == BINDINGS
    manifest = read(HERE/'completed_inputs.json')
    assert manifest['negative_predecessors'] == ['completed_analytic_SEM13', 'compiled_actual_FLAG14']
    assert manifest['formal_inventory_is_historical'] and not manifest['new_Lean_compilation_or_fresh_full_closure_claim']
    pins = dict(manifest['immutable_dependencies'])
    pins[str((HERE/'completed_inputs.json').relative_to(ROOT))] = BINDINGS
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    for path, expected in local_pins.items():
        assert sha(HERE/path) == expected, path
        pins[str((HERE/path).relative_to(ROOT))] = expected
    assert local_pins['dependency_graph.py'] == GRAPH
    assert set(manifest['packages']) == {SEM}
    home = ROOT/'proofs/sl3_F_2'/SEM
    data, primary, peer = [read(home/f) for f in ('data.json', 'verification.json', 'independent_audit.json')]
    parent = read(ROOT/'results/sl3_F_2'/SEM/'parent_audit.json')
    anchors = manifest['packages'][SEM]
    assert sha(home/'verify.py') == anchors['source_sha256']
    assert sha(home/'data.json') == primary['data_sha256'] == anchors['data_sha256']
    assert primary.get('source_sha256', primary.get('verifier_sha256')) == anchors['source_sha256']
    assert peer.get('subject_data_sha256', peer.get('data_sha256')) == anchors['data_sha256']
    assert peer.get('subject_source_sha256', peer.get('primary_source_sha256')) == anchors['source_sha256']
    assert peer.get('audit_source_sha256', peer.get('independent_source_sha256')) == anchors['peer_source_sha256']
    assert primary['status'].endswith('PASS') and peer['status'].endswith('PASS')
    assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert parent['mathematical_argument_read_and_reviewed'] and parent['frozen_receipts_preserved']
    assert parent['semantic_receipts_unchanged']
    semantic = lambda receipt: {k: v for k, v in receipt.items() if k != 'seconds'}
    assert semantic(parent['primary']) == semantic(primary)
    assert semantic(parent['independent']) == semantic(peer)
    for name, expected in parent['pins'].items():
        assert pins[str((home/name).relative_to(ROOT))] == expected
    assert len(data['all84_ownSEM_live13_instances']) == 84
    assert not data['ordinary_SEM_restriction_rank13_claim'] and not data['solver_result_used_as_premise']
    formal = read(ROOT/(FLAG+'actual_verification.json'))
    fp = read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    theorem = 'Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen'
    assert formal['status'] == 'ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert theorem in formal['theorems'] and manifest['actual_FLAG_live14_theorem'] == theorem
    assert formal['formal_source_hashes'][FLAG+'Main.lean'] == pins[FLAG+'Main.lean']
    assert formal['axiom_count'] == len(fp['qualified_axioms']) == 74
    assert set(formal['qualified_axioms']) == set(fp['qualified_axioms'])
    assert formal['new_native_premises'] == fp['new_native_premises'] == 0
    assert fp['actual_no_FLAG_five_complete'] and fp['original_frozen_composition_receipt_preserved']
    main = (ROOT/(FLAG+'Main.lean')).read_text()
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    assert 'theorem all_radical_lives_ge_fourteen' in main
    graph = load('present_positive_dependency_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'] and graph['all_transitive_shortcuts_redundant'], graph['errors']
    instances = {(r['SEM_input'], r['selected_mode']): r for r in data['all84_ownSEM_live13_instances']}
    history = dict(inventory_is_historical=True,
                   inherited_actual_FLAG_source_inventory_entries=len(formal['formal_source_hashes']),
                   inherited_axioms=74, new_native_premises=0,
                   new_actual_Lean_or_fresh_full_inventory_replay=False,
                   consumed_actual_FLAG_theorem=theorem,
                   analytic_SEM13_is_full_decomposition_capacity_not_intrinsic_rank=True)
    return pins, instances, graph, history
