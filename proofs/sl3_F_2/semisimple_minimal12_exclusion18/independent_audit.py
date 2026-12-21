"""Independent finite case/physical-instance and dependency audit; no leaf replay."""
from pathlib import Path
from itertools import product, permutations
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
DATA = '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945'
SOURCE = '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'
HELPER = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def module(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    out = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(out)
    return out

def package_dependencies(name):
    """Read only explicit source/data hash edges, never execute a verifier."""
    path = P / name / 'data.json'
    if not path.is_file():
        return {}
    data = json.loads(path.read_text())
    out = {}
    for key in ('dependencies', 'dependency_sha256', 'immutable_dependency_sha256'):
        value = data.get(key, {})
        if isinstance(value, dict):
            for rel, pin in value.items():
                if rel.startswith(('proofs/', 'code/', 'lean/')) and isinstance(pin, str) and len(pin) == 64:
                    out[rel] = pin
    return out

def main():
    started = time.monotonic()
    assert sha(HERE / 'data.json') == DATA
    assert sha(HERE / 'verify.py') == SOURCE
    helper = P / 'sem12_three_FLAG4_obstruction18/independent_audit.py'
    assert sha(helper) == HELPER
    A = module(helper, 'independent_actual_sl3_for_SEM_master')
    d = json.loads((HERE / 'data.json').read_text())
    protected = {str(p): sha(p) for p in (HERE / 'data.json', HERE / 'verify.py', HERE / 'verification.json')}
    for rel, pin in d['immutable_dependency_sha256'].items():
        assert sha(ROOT / rel) == pin, rel
        assert Path(rel).suffix in ('.json', '.py')
        assert Path(rel).name not in ('verification.json', 'independent_audit.json', 'status.json')

    # Rebuild the actual SEM set from packed trace-zero 3x3 matrices rather
    # than trusting the inherited list or this manifest's 84 instances.
    sem = {x for x in range(1, 256) if A.mul(A.mat(x), A.mat(x)) == A.mat(x) and A.rank(A.rows(x)) == 4}
    assert len(sem) == 28
    inherited = json.loads((P / 'minimal_restriction_live18/data.json').read_text())
    inherited_sem = [r for r in inherited['directions'] if r['type'] == 'semisimple_rank_four']
    assert len(inherited_sem) == 28 and {r['x'] for r in inherited_sem} == sem
    inherited_map = {r['x']: r for r in inherited_sem}
    for x, r in inherited_map.items():
        assert r['slice_rank'] == 4 and r['restriction_rank_lower'] == 12
        assert len(r['radical_basis']) == A.rank(r['radical_basis']) == 4
        assert A.span(r['radical_basis']) == A.radical(x)
        assert x in A.radical(x)
    expected = {(x, m) for x in sem for m in range(3)}
    records = d['all84_ownSEM_live13_instances']
    assert len(records) == 84 and {(r['SEM_input'], r['selected_mode']) for r in records} == expected
    for r in records:
        assert r['necessary_live_lower'] == 13
        assert r['radical_basis'] == inherited_map[r['SEM_input']]['radical_basis']

    # Actual mode symmetry: no extra term normalizations or factor premises
    # are needed to transport the same selected-mode argument three ways.
    symmetry_checks = 0
    for t in product((1 << i for i in range(8)), repeat=3):
        value = A.tr(*t)
        for pi in permutations(range(3)):
            assert A.tr(*(t[i] for i in pi)) == value
            symmetry_checks += 1

    packages = {
        4: 'semisimple_minimal12_tight4_obstruction18',
        5: 'semisimple_minimal12_point5_obstruction18',
        6: 'semisimple_minimal12_point6_minor_obstruction18',
        7: 'semisimple_minimal12_point_seven_eight_obstruction18',
        8: 'semisimple_minimal12_point_seven_eight_obstruction18',
    }
    cases = d['all5_excluded_point_weight_cases']
    assert len(cases) == 5 and {r['selected_point_weight'] for r in cases} == set(range(4, 9))
    for r in cases:
        k = r['selected_point_weight']
        assert r == {'selected_point_weight': k, 'package': packages[k], 'ordinary_term_limit': 18,
                     'selected_radical_live_count': 12, 'excluded': True}
    assert d['selected_point_weight_interval_if_live12'] == [4, 8]
    upper = json.loads((P / 'semisimple_minimal12_point_upper8_18/data.json').read_text())
    assert len(upper['all7555_count_tuples']) == 7555
    six = json.loads((P / packages[6] / 'data.json').read_text())
    assert six['raw_case_count'] == 29160 and six['certificate_case_count'] == 8964
    assert sum(six['raw_transported_leaf_counts'].values()) == 29160
    assert sum(six['certificate_leaf_counts'].values()) == 8964
    assert six['uses_boolean_square_reduction'] and not six['extension_field_claim'] and six['solver_calls'] == 0
    for filename, pin in six['frozen_files'].items():
        assert sha(P / packages[6] / filename) == pin

    # Inspect the *earlier FLAG ancestor graph*, not just the master's
    # declared semantic graph. The FLAG closure has no new SEM antecedent.
    todo = ['flag_near5_exclusion18']
    flag_ancestors, ancestor_pins = set(), {}
    while todo:
        name = todo.pop()
        if name in flag_ancestors:
            continue
        flag_ancestors.add(name)
        assert not name.startswith(('semisimple_minimal12_', 'semisimple_near5_thirteen_'))
        for rel, pin in package_dependencies(name).items():
            assert sha(ROOT / rel) == pin, rel
            ancestor_pins[rel] = pin
            parts = Path(rel).parts
            if parts[:2] == ('proofs', 'sl3_F_2') and len(parts) >= 4:
                todo.append(parts[2])
        # Check live executable primary files too. Historical independent
        # receipts and README chronology are not mathematical prerequisites.
        folder = P / name
        for filename in ('verify.py', 'proof.py', 'query.py', 'algebra.py'):
            source = folder / filename
            if source.is_file():
                assert 'semisimple_minimal12_exclusion18' not in source.read_text()
    edges = {tuple(e) for e in d['semantic_dependency_DAG']}
    assert len(edges) == len(d['semantic_dependency_DAG'])
    assert all((f'point{k}_exclusion', 'selected_live12_impossible') in edges for k in range(4, 9))
    assert ('analytic_FLAG_no5_master', 'selected_SEM12_point_upper8') in edges
    assert ('selected_SEM12_point_upper8', 'exhaustive_point_weights4_to8') in edges
    assert ('selected_live12_impossible', 'all_modes_SEM_live_at_least13') in edges
    nodes = {v for edge in edges for v in edge}
    order = []
    while len(order) < len(nodes):
        ready = sorted(v for v in nodes - set(order) if all(a in order for a, b in edges if b == v))
        assert ready
        order.extend(ready)
    assert d['sharp_ordinary_SEM_rank12_control_preserved'] and not d['ordinary_SEM_restriction_rank13_claim']
    assert d['uses_analytic_FLAG_no5'] and not d['FLAG_master_depends_on_this_closure']
    assert not d['uses_global_minimum_six'] and not d['solver_result_used_as_premise']
    assert d['new_solver_calls'] == 0 and d['formal_composition_pending']
    assert not d['global_rank19_claim'] and d['global_certified_interval'] == [18, 19]

    # Ordinary JSON round trip without invoking main() or rewriting any
    # primary receipt. This is supplemental to the independent checks above.
    V = module(HERE / 'verify.py', 'primary_SEM_master_roundtrip_only')
    assert V.compute() == d
    for path, pin in protected.items():
        assert sha(Path(path)) == pin
    out = {
        'status': 'INDEPENDENT_SEM12_COMPOSITION_CASE_SET_ACTUAL_INSTANCES_AND_DEPENDENCY_PASS',
        'scope': 'Composition audit of separately reviewed analytic leaves; not a new leaf replay or Lean composition',
        'data_sha256': DATA, 'primary_source_sha256': SOURCE,
        'independent_source_sha256': sha(Path(__file__)),
        'actual_helper_sha256': HELPER,
        'immutable_master_pins_checked': len(d['immutable_dependency_sha256']),
        'actual_SEM_inputs': 28, 'actual_radical_sets_checked': 28,
        'input_mode_instances': 84, 'actual_mode_symmetry_coefficients': symmetry_checks,
        'exact_disjoint_point_cases': [4, 5, 6, 7, 8],
        'point6_raw_cases': 29160, 'point6_static_representatives': 8964,
        'FLAG_ancestor_packages': sorted(flag_ancestors),
        'FLAG_ancestor_pins_checked': len(ancestor_pins),
        'declared_semantic_topological_order': order,
        'analytic_FLAG_no5_premise_explicit': True,
        'sharp_local_SEM_rank12_preserved': True,
        'solver_premise': False, 'formal_composition_pending': True,
        'global_certified_interval': [18, 19],
        'primary_files_and_receipt_unchanged': True,
        'seconds': time.monotonic() - started,
    }
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
