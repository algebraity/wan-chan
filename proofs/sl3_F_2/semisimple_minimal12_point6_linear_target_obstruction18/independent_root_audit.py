"""Read-only independent original-row, source-closure and artifact audit.

No exporter, primary proof module, Lean compiler, or solver is invoked.
Cited equations are rebuilt from the literal twelve original factor domains.
"""
from pathlib import Path
import ast, hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
BASE = 'semisimple_minimal12_point6_minor_obstruction18'
NAMES = ['semisimple_minimal12_point6_plain_linear_targets18',
         'semisimple_minimal12_point6_extra_linear_targets18', H.name]
RECEIPTS = ['e5a18cb3d2012b2f1541f34aa8a4f9e7e4756cb047fbb85de62c8c890b9dfa9b',
            '9b029d833f417bfb1b9c15fb0144fe68a596942e87fc06effd8cdda147c36c65',
            'cb173ec298a988b9c177e570f10446ebaa200f9131fccb6f83011afc5154fc44']
STD = {'Classical.choice', 'Quot.sound', 'propext'}
PIN_TABLES = ['formal_source_hashes', 'reproducer_source_hashes',
              'byte_checked_generated_export_hashes',
              'authenticated_prior_source_object_log_input_and_engine_hashes',
              'inherited_cached_dependency_olean_hashes']


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def main():
    started = time.monotonic()
    pins, objects, reports = {}, {}, []
    for name, digest in zip(NAMES, RECEIPTS):
        p = ROOT / 'lean/sl3_F_2' / name / 'verification.json'
        assert sha(p) == digest
        d = read(p)
        pins[str(p.relative_to(ROOT))] = digest
        assert d['status'].endswith('LEAN_PASS') and set(d['qualified_axioms']) == STD
        assert d['new_native_premises'] == 0
        assert not d['actual_selected_profile_normalization_proved']
        assert not d['actual_whole_SEM12_point6_exclusion_proved']
        for table in PIN_TABLES:
            for f, v in d.get(table, {}).items():
                assert f not in pins or pins[f] == v
                pins[f] = v
        for source, item in d['rebuilt_objects_and_logs'].items():
            assert source not in objects
            objects[source] = item
            for kind in ('olean', 'log'):
                f, v = item[kind + '_path'], item[kind + '_sha256']
                assert f not in pins or pins[f] == v
                pins[f] = v
        reports.append(d)
    for f, digest in pins.items():
        assert sha(ROOT / f) == digest, f

    # Reconstruct the complete repository-local import closure independently.
    closure, queue = {}, ['lean/sl3_F_2/' + H.name + '/Main.lean']
    while queue:
        f = queue.pop()
        if f in closure:
            continue
        p = ROOT / f
        closure[f] = sha(p)
        for raw in re.findall(r'^import\s+([^\n]+)', p.read_text(), re.M):
            for module in raw.split():
                dep = Path('lean') / (module.replace('.', '/') + '.lean')
                if (ROOT / dep).is_file():
                    queue.append(str(dep))
    assert closure == reports[2]['formal_source_hashes']

    expected = []
    for p in sorted((ROOT / 'proofs/sl3_F_2' / BASE).glob('certificates_shard*.json')):
        assert str(p.relative_to(ROOT)) in pins
        expected += [tuple(c['case']) for c in read(p)['cases'] if c['leaf'] == 'LINEAR_TARGET']
    cases = [tuple(c) for d in reports[:2] for c in d['exact_ordered_literal_cases']]
    assert len(expected) == len(set(expected)) == len(cases) == len(set(cases)) == 1018
    assert set(cases) == set(expected)
    for d, count in zip(reports[:2], (942, 76)):
        assert len(d['exact_ordered_literal_cases']) == count
        source = ROOT / 'lean/sl3_F_2' / NAMES[0 if count == 942 else 1] / 'Main.lean'
        actual = [tuple(map(int, row)) for row in re.findall(r'⟨\((\d+),(\d+),(\d+)\),linearLeaf_', source.read_text())]
        assert actual == [tuple(c) for c in d['exact_ordered_literal_cases']]

    helper = ROOT / 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    assert sha(helper) == '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
    sp = importlib.util.spec_from_file_location('root_linear_actual', helper)
    actual = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(actual)
    target = sum(actual.tr(1 << i, w, 1 << k) << (64 * h + 8 * i + k)
                 for h, w in enumerate((1, 4, 64, 128)) for i in range(8) for k in range(8))
    canonical = ROOT / 'lean/sl3_F_2' / BASE / 'CanonicalTarget.lean'
    assert int(re.search(r'def canonicalTargetCode : ℕ := (\d+)', canonical.read_text())[1]) == target
    cited = 0
    for n, d in zip(NAMES[:2], reports[:2]):
        for rawcase in d['exact_ordered_literal_cases']:
            case = tuple(rawcase)
            label = '_'.join(map(str, case))
            directory = BASE if case == (10, 0, 1) else n
            p = ROOT / 'lean/sl3_F_2' / directory / ('LinearLeaf' + label + '.lean')
            assert str(p.relative_to(ROOT)) in closure
            text = p.read_text()
            body = re.search(r'def linearLeaf_' + label + r' : LinearTargetLeaf :=\s*⟨(.*?)⟩', text, re.S)[1]
            values = ast.literal_eval('[' + body.replace('![', '[').replace('canonicalTargetCode', str(target)) + ']')
            profiles, left, right, tc, rows, rhs, refs = values
            assert tc == target and len(profiles) == len(left) == len(right) == 12
            assert all(len(v) == 5 for v in left + right)
            assert len(rows) == len(rhs) == 256 and refs
            xr = xb = 0
            for j in refs:
                assert 0 <= j < 256
                h, i, k = j // 64, j // 8 % 8, j % 8
                row = sum(1 << (25 * t + 5 * a + c)
                          for t in range(12) if profiles[t] >> h & 1
                          for a in range(5) if left[t][a] >> i & 1
                          for c in range(5) if right[t][c] >> k & 1)
                bit = actual.tr(1 << i, (1, 4, 64, 128)[h], 1 << k)
                assert rows[j] == row and rhs[j] == bit
                xr, xb = xr ^ row, xb ^ bit
                cited += 1
            assert xr == 0 and xb == 1
            assert f'theorem linearLeaf_{label}_good : linearLeaf_{label}.good := by decide +kernel' in text
            assert 'native_decide' not in text and 'sorry' not in text

    gates = 0
    for source, item in objects.items():
        text = (ROOT / item['log_path']).read_text()
        assert 'error:' not in text and 'sorryAx' not in text
        parsed = {n: {x.strip() for x in raw.split(',')}
                  for n, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
        declared = re.findall(r'^#print axioms\s+(\S+)', (ROOT / source).read_text(), re.M)
        assert set(parsed) == set(declared) and parsed
        assert all(a == STD for a in parsed.values())
        if 'exact_public_axiom_gates' in item:
            assert parsed == {n: set(a) for n, a in item['exact_public_axiom_gates'].items()}
        gates += len(parsed)
    assert len(objects) == 1020 and gates == 2040
    out = dict(status='INDEPENDENT_ROOT_ALL1018_LITERAL_ORIGINAL_ROW_LEAN_ARTIFACT_REVIEW_PASS',
               seconds=time.monotonic() - started, source_sha256=sha(Path(__file__)),
               immutable_primary_receipt_sha256=dict(zip(NAMES, RECEIPTS)),
               authenticated_unique_files=len(pins), exact_local_source_import_closure=len(closure),
               original_literal_cases=1018, independently_rebuilt_cited_original_source_rows=cited,
               actual_canonical_target_coefficients=256, new_compiled_objects_and_logs_authenticated=1020,
               exact_STD3_public_gates=2040, all_original_full_lifts_zero_and_repeats_retained=True,
               actual_geometric_profile_normalization_pending=True, whole_SEM12_exclusion_pending=True,
               duplicate_Lean_build=False, solver_calls=0, production_admitted=False, global_rank_claim=None)
    path = H / 'independent_root_audit.json'
    if path.exists():
        old = read(path)
        assert {k: v for k, v in old.items() if k != 'seconds'} == {k: v for k, v in out.items() if k != 'seconds'}
    else:
        path.write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
