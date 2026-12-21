"""Separate actual-tensor and immutable-composition audit; imports no master code."""
from pathlib import Path
from itertools import permutations, product
import hashlib, importlib.util, json, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
DATA = '3c6f76e41d3461e96e0b30ddc7dcec8def2022ec7b2e389d1b61b1a7df908fbc'
SOURCE = '007a89b255b022bbce59e0d8d9751e9d74fa858b68e77f04b7560ce0ab35cfe5'
HELPER = P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())

def main():
    start = time.monotonic()
    assert sha(HERE/'data.json') == DATA
    assert sha(HERE/'verify.py') == SOURCE
    assert sha(HELPER) == HELPER_SHA
    spec = importlib.util.spec_from_file_location('independent_array_actual', HELPER)
    A = importlib.util.module_from_spec(spec); spec.loader.exec_module(A)
    d = read(HERE/'data.json')
    assert d['source_sha256'] == SOURCE
    assert len(d['immutable_dependencies']) == 18
    receipt_names={'verification.json','independent_audit.json','analytic_independent_audit.json'}
    for path, pin in d['immutable_dependencies'].items():
        assert sha(ROOT/path) == pin
        assert Path(path).name not in receipt_names
    sem = {x for x in range(1,256) if A.rank(A.rows(x)) == 4 and A.mul(A.mat(x),A.mat(x)) == A.mat(x)}
    flag = {x for x in range(1,256) if A.rank(A.rows(x)) == 4 and not any(A.mul(A.mat(x),A.mat(x)))}
    assert len(sem) == 28 and len(flag) == 21 and not sem & flag
    expected = {(x,y) for x in sem for y in A.radical(x)-{0,x} if A.rank(A.rows(y)) == 4}
    assert len(expected) == 252
    f = read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_FLAG_kernel_obstruction18/data.json')
    s = read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_SEM_kernel_obstruction18/data.json')
    F = {(r['SEM_x'],r['FLAG_y']) for r in f['all84_actual_pairs_and_transports']}
    S = {(r['SEM_center_x'],r['distinct_commuting_SEM_kernel_y']) for r in s['all168_actual_ordered_SEM_pair_transports']}
    assert len(F) == 84 and len(S) == 168 and not F & S and F | S == expected
    assert F == {(x,y) for x,y in expected if y in flag}
    assert S == {(x,y) for x,y in expected if y in sem}
    records = d['all28_exact_common_kernel_partitions']
    assert len(records) == 28 and {r['SEM_input'] for r in records} == sem
    for r in records:
        x = r['SEM_input']; ys = {y for xx,y in expected if xx == x}
        assert r['all9_possible_common_kernel_points'] == sorted(ys)
        assert r['FLAG3_excluded_by_full_FLAG_cover'] == sorted(ys & flag) and len(ys & flag) == 3
        assert r['SEM6_excluded_by_full_SEM_cover'] == sorted(ys & sem) and len(ys & sem) == 6
    assert len(f['all1536_full_R_product_frames_and_negative_witnesses']) == 1536
    assert len(s['all1536_full_R_models_and_negative_certificates']) == 1536
    roles = list(permutations(range(3)))
    assert d['all6_actual_ordered_role_permutations'] == list(map(list,roles))
    checked = 0
    for i,j,k in product(range(8),repeat=3):
        v = [1<<i,1<<j,1<<k]
        for role in roles:
            assert A.tr(*(v[q] for q in role)) == A.tr(*v); checked += 1
    assert checked == d['mode_symmetry_cells'] == 3072
    # Reconstruct the immutable-file graph recursively, rather than relying on
    # the master's coarse asserted proof DAG. Mutable prose/receipts are absent.
    visiting = set(); done = set(); edges = 0; named_aliases = set(); legacy_receipts=set()
    def walk(path):
        nonlocal edges
        assert path not in visiting, ('dependency cycle',path)
        if path in done: return
        visiting.add(path)
        if path.suffix == '.json':
            x = read(path)
            if isinstance(x,dict):
                for key, pins in x.items():
                    if 'depend' not in key.lower() or not isinstance(pins,dict): continue
                    for rel,pin in pins.items():
                        if not isinstance(pin,str) or len(pin) != 64: continue
                        if '/' not in rel and '.' not in rel:
                            named_aliases.add((str(path.relative_to(ROOT)),rel,pin)); continue
                        dest = next((q for q in (ROOT/rel,P/rel,path.parent/rel) if q.is_file()), ROOT/rel)
                        assert dest.is_file(), (path,rel)
                        assert sha(dest) == pin, (path,rel)
                        if dest.name in receipt_names: legacy_receipts.add(str(dest.relative_to(ROOT)))
                        edges += 1; walk(dest.resolve())
        visiting.remove(path); done.add(path)
    walk((HERE/'data.json').resolve())
    graph = d['new_composition_dependency_DAG']; seen=set(); active=set()
    def dfs(v):
        assert v not in active
        if v in seen: return
        active.add(v)
        for u in graph[v]: dfs(u)
        active.remove(v); seen.add(v)
    for v in graph: dfs(v)
    profiles = read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')['canonical_profile_classes3']
    caps = [r['center_weight_upper'] for r in profiles]
    assert caps == [8,4,6]
    assert [r['remaining_selected_point_weights'] for r in d['remaining_central_class_point_weights']] == [list(range(6,c+1)) for c in caps]
    assert d['remaining_selected_point_weights_in_precise_P4H3'] == [6,7,8]
    assert d['no_global_optimality_or_minimum6_premise'] is True
    assert d['no_solver_or_RAM_proof_premise'] is True
    assert d['formal_pending'] is True and d['global_rank_claim'] is None
    out = dict(status='INDEPENDENT_PRECISE_P4H3_OWN4_COMPOSITION_PASS',
        primary_data_sha256=DATA, primary_source_sha256=SOURCE,
        independent_source_sha256=sha(Path(__file__)), actual_helper_sha256=HELPER_SHA,
        actual_SEM_centers=28, disjoint_FLAG_pairs=84, disjoint_SEM_pairs=168,
        exact_pair_union=252, full_model_leaves=3072, actual_mode_symmetry_cells=checked,
        immutable_recursive_files=len(done), immutable_dependency_edges=edges,
        separately_named_ancestor_hash_aliases=len(named_aliases),
        new_master_timing_receipt_pins=0, already_frozen_ancestor_receipt_paths=sorted(legacy_receipts),
        immutable_file_DAG_acyclic=True, source_and_full_factor_scope_reviewed=True,
        conditional_scope='precise mu1 point7 P4H3 selected own4 only',
        full_leaf_replays_reused_from_prior_independent_PASS=True,
        primary_bytes_unchanged=True, solver_calls=0, formal_pending=True,
        global_rank19_claim=False, seconds=time.monotonic()-start)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__ == '__main__': main()
