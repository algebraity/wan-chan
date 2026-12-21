"""Independent literal original-source audit of all 924 single-minor cases.

No primary exporter/proof module, compiler, or solver is invoked. Literal
readout XORs and their determinant polynomial are reconstructed directly.
"""
from pathlib import Path
from collections import Counter
import ast, hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
BASE = 'semisimple_minimal12_point6_minor_obstruction18'
RECEIPT = '280ab7f6ba9e3c6fce228cb23c8839fb00699dfa580aaadf7970a7b9af29a71e'
STD = {'Classical.choice', 'Quot.sound', 'propext'}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def literal(s):
    return ast.literal_eval(s.replace('![', '['))


def poly(form):
    return ({0} if form & 1 else set()) | {1 << (i - 1) for i in range(1, form.bit_length()) if form >> i & 1}


def multiply(a, b):
    out = set()
    for u in a:
        for v in b:
            if (u | v) in out:
                out.remove(u | v)
            else:
                out.add(u | v)
    return out


def main():
    started = time.monotonic()
    rp = ROOT / 'lean/sl3_F_2' / H.name / 'verification.json'
    assert sha(rp) == RECEIPT
    d = read(rp)
    assert d['status'] == 'ALL_924_SINGLE_MINOR_REPRESENTATIVES_CANONICAL_ACTUAL_LEAN_PASS'
    assert set(d['qualified_axioms']) == STD and d['new_native_premises'] == 0
    assert not d['actual_selected_profile_normalization_proved']
    assert not d['actual_whole_SEM12_point6_exclusion_proved']
    pins = {str(rp.relative_to(ROOT)): RECEIPT}
    for table in ['formal_source_hashes', 'reproducer_source_hashes', 'byte_checked_generated_export_hashes',
                  'authenticated_prior_source_object_log_input_and_engine_hashes',
                  'inherited_cached_dependency_olean_hashes']:
        for f, digest in d.get(table, {}).items():
            assert f not in pins or pins[f] == digest
            pins[f] = digest
    for item in d['rebuilt_objects_and_logs'].values():
        for kind in ('olean', 'log'):
            f, digest = item[kind + '_path'], item[kind + '_sha256']
            assert f not in pins or pins[f] == digest
            pins[f] = digest
    for f, digest in pins.items():
        assert sha(ROOT / f) == digest, f

    closure, queue = {}, ['lean/sl3_F_2/' + H.name + '/Main.lean']
    while queue:
        f = queue.pop()
        if f in closure:
            continue
        p = ROOT / f
        closure[f] = sha(p)
        for raw in re.findall(r'^import\s+([^\n]+)', p.read_text(), re.M):
            for name in raw.split():
                dep = Path('lean') / (name.replace('.', '/') + '.lean')
                if (ROOT / dep).is_file():
                    queue.append(str(dep))
    assert closure == d['formal_source_hashes']
    cases = [tuple(c) for c in d['exact_ordered_literal_cases']]
    expected = []
    for p in sorted((ROOT / 'proofs/sl3_F_2' / BASE).glob('certificates_shard*.json')):
        assert str(p.relative_to(ROOT)) in pins
        for c in read(p)['cases']:
            if c['leaf'] != 'MINOR_CONSTANT_ONE' or c['diagonal_all_six'] or len(c['rounds']) != 1:
                continue
            hint = c['rounds'][0]['constant_one_hint']
            length = len(hint) if isinstance(hint, list) else int(hint, 16).bit_count()
            if length == 1:
                expected.append(tuple(c['case']))
    assert len(cases) == len(set(cases)) == len(expected) == len(set(expected)) == 924
    assert set(cases) == set(expected)
    collection = ROOT / 'lean/sl3_F_2' / H.name / 'Main.lean'
    listed = [tuple(map(int, row)) for row in re.findall(
        r'⟨\((\d+),(\d+),(\d+)\),(?:oneRoundMinor_|minorLeaf_)', collection.read_text())]
    assert listed == cases

    helper = ROOT / 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    assert sha(helper) == '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
    sp = importlib.util.spec_from_file_location('root_single_minor_actual', helper)
    actual = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(actual)
    target = sum(actual.tr(1 << i, w, 1 << k) << (64 * h + 8 * i + k)
                 for h, w in enumerate((1, 4, 64, 128)) for i in range(8) for k in range(8))
    canonical = ROOT / 'lean/sl3_F_2' / BASE / 'CanonicalTarget.lean'
    assert int(re.search(r'def canonicalTargetCode : ℕ := (\d+)', canonical.read_text())[1]) == target
    cited, readouts, free_census, slots = 0, 0, Counter(), Counter()
    for case in cases:
        name = '_'.join(map(str, case))
        prefix = 'minorLeaf_' if case == (6, 0, 5) else 'oneRoundMinor_'
        path = ROOT / 'lean/sl3_F_2' / (BASE if case == (6, 0, 5) else H.name) / (
            'MinorLeaf6_0_5.lean' if case == (6, 0, 5) else 'OneRoundMinor' + name + '.lean')
        text = path.read_text()
        assert str(path.relative_to(ROOT)) in closure
        profiles, left, right = [literal(re.search(r'^\s*(?:\{\s*)?' + key + r' := (.+)$', text, re.M)[1])
                                 for key in ('profiles', 'left', 'right')]
        assert len(profiles) == len(left) == len(right) == 12
        assert all(len(a) == 5 for a in left + right)
        free = int(re.search(r'^\s*free := (\d+)', text, re.M)[1])
        ft = re.search(r'^\s*freeAt := (.+)$', text, re.M)[1]
        free_at = [] if ft == 'Fin.elim0' else literal(ft)
        assert len(free_at) == len(set(free_at)) == free and all(0 <= v < 300 for v in free_at)
        assert re.search(r'^\s*count := 1$', text, re.M)
        for key, value in [('targetRow', 0), ('targetRhs', 1), ('targetForm', 1)]:
            assert re.search(r'^\s*' + key + r' := ' + str(value) + r'(?:\s|})', text, re.M)
        labels = re.search(r'labels := !\[⟨([\d,]+)⟩\]', text)[1]
        t, i0, i1, k0, k1 = map(int, labels.split(','))
        assert 0 <= t < 12 and 0 <= i0 < i1 < 5 and 0 <= k0 < k1 < 5
        coords = [25 * t + 5 * i + k for i, k in [(i0, k0), (i0, k1), (i1, k0), (i1, k1)]]
        raw = text.split('readouts := ', 1)[1].split('targetRow := ', 1)[0]
        entries = re.findall(r'⟨(\d+),(\d+),(\[[\d,]*\])⟩', raw)
        assert len(entries) == 4
        forms, cache = [], {}
        for position, form, refs_text in entries:
            position, form, refs = int(position), int(form), literal(refs_text)
            assert position == 1 << coords[len(forms)] and form < 1 << (free + 1)
            row_xor = rhs_xor = 0
            for j in refs:
                assert 0 <= j < 256
                if j not in cache:
                    h, i, k = j // 64, j // 8 % 8, j % 8
                    row = sum(1 << (25 * term + 5 * a + c)
                              for term in range(12) if profiles[term] >> h & 1
                              for a in range(5) if left[term][a] >> i & 1
                              for c in range(5) if right[term][c] >> k & 1)
                    cache[j] = row, target >> j & 1
                row_xor ^= cache[j][0]
                rhs_xor ^= cache[j][1]
                cited += 1
            scatter = sum(1 << at for i, at in enumerate(free_at) if form >> (i + 1) & 1)
            assert row_xor == position ^ scatter and rhs_xor == form & 1
            forms.append(poly(form))
            readouts += 1
        determinant = multiply(forms[0], forms[3]) ^ multiply(forms[1], forms[2])
        assert determinant == {0}
        free_census[free] += 1
        slots[t] += 1
        assert f'theorem {prefix}{name}_good : {prefix}{name}.good := by decide +kernel' in text
        assert 'native_decide' not in text and 'sorry' not in text

    gates = 0
    for source, item in d['rebuilt_objects_and_logs'].items():
        log = (ROOT / item['log_path']).read_text()
        assert 'error:' not in log and 'sorryAx' not in log
        parsed = {n: {a.strip() for a in raw.split(',')}
                  for n, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
        declared = re.findall(r'^#print axioms\s+(\S+)', (ROOT / source).read_text(), re.M)
        assert parsed and set(parsed) == set(declared) and all(ax == STD for ax in parsed.values())
        assert parsed == {n: set(ax) for n, ax in item['exact_public_axiom_gates'].items()}
        gates += len(parsed)
    assert len(d['rebuilt_objects_and_logs']) == 924 and gates == 1848 and readouts == 3696
    out = dict(status='INDEPENDENT_ROOT_ALL924_SINGLE_MINOR_ORIGINAL_SOURCE_LEAN_ARTIFACT_REVIEW_PASS',
               seconds=time.monotonic() - started, source_sha256=sha(Path(__file__)),
               primary_receipt_sha256=RECEIPT, authenticated_unique_files=len(pins),
               exact_local_source_import_closure=len(closure), literal_cases=924,
               independently_rebuilt_cited_original_source_rows=cited,
               independently_recovered_original_slot_entries=readouts,
               independently_checked_constant_one_original_minor_polynomials=924,
               actual_canonical_target_coefficients=256,
               original_free_coordinate_census={str(k): v for k, v in sorted(free_census.items())},
               original_slot_census={str(k): v for k, v in sorted(slots.items())},
               new_compiled_objects_and_logs_authenticated=924, exact_STD3_public_gates=1848,
               original_full_lifts_zero_and_repeated_factors_retained=True,
               actual_geometric_profile_normalization_pending=True, whole_SEM12_exclusion_pending=True,
               duplicate_Lean_build=False, primary_exporter_or_proof_module_imported=False,
               solver_calls=0, production_admitted=False, global_rank_claim=None)
    p = H / 'independent_root_audit.json'
    if p.exists():
        old = read(p)
        assert {k: v for k, v in old.items() if k != 'seconds'} == {k: v for k, v in out.items() if k != 'seconds'}
    else:
        p.write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
