"""Independent RAM-only Python emitter preparation review; no admission."""
from pathlib import Path
from itertools import product
import hashlib, importlib.util, json, sys, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
sys.path.insert(0, str(ROOT/'code/sl3_F_2'))
import sem12_point5_live12_fresh_capacity18 as M
from flag_six_common_lines_capacity18 import Encoder

SOURCE = '5c9062b195c3eb3cfc06116ddc500238dae2ca372a4a77c935c7abb2189cce00'
BODY = '9c0777b0b98e4df320656519e01b519bda99d260005181966278bb4c02a324c4'
HELP = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def dot(a, b):
    return (a & b).bit_count() % 2

def span(vs):
    out = {0}
    for v in vs:
        out |= {v ^ w for w in tuple(out)}
    return out

def main():
    st = time.monotonic()
    assert sha(M.__file__) == SOURCE
    prep = ROOT/'.work/agent3/sem12_point5_bridge_develop/python_preparation_frozen.json'
    prep_pin = sha(prep)
    primary = json.loads(prep.read_text())
    manifest = ROOT/'.work/sl3_F_2/admitted_tau18.json'
    manifest_pin = sha(manifest)
    helper = H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(helper) == HELP
    spec = importlib.util.spec_from_file_location('sem_guard_independent_actual', helper)
    A = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(A)
    rows = M.sem_rows()
    centers = {x for x in range(1, 256) if A.mm(A.M[x], A.M[x]) == A.M[x]}
    assert len(centers) == 28 and {r['x'] for r in rows} == centers
    for r in rows:
        W = {v for v in range(256) if not A.image(r['x'], v)}
        assert len(W) == 16 and span(r['radical_basis']) == W
        assert A.rank(A.rows(r['x'])) == 4 and r['x'] in W
    enc, counts, origins = M.build()
    assert counts == primary['counts'] == dict(start_var=1179031, variables=1235953,
        new_variables=56922, circuit_clauses=130584, guard_clauses=84,
        appended_clauses=130668, new_mathematical_witness_variables=0,
        raw_inputs_and_fresh_variables_only=True)
    assert origins == primary['origins']
    assert enc.clauses[counts['circuit_clauses']:] == [r['guard'] for r in origins]
    assert len({(r['mode'], r['SEM']) for r in origins}) == 84
    assert {(r['mode'], r['SEM']) for r in origins} == set(product(range(3), centers))
    assert all(1 <= abs(z) <= 432 or M.START < abs(z) <= enc.n for c in enc.clauses for z in c)
    assert {abs(z) for c in enc.clauses for z in c if abs(z) > 432} == set(range(M.START+1, enc.n+1))
    cursor = M.START
    def gates(cap):
        return sum(min(i, cap) for i in range(1, 19))
    for r in origins:
        cursor += 18*(r['SEM'].bit_count()-1)
        cursor += gates(6)
        high = cursor
        cursor += gates(14)
        low = cursor
        cursor += 18*sum(w.bit_count()-1 for w in r['radical_basis']) + 18*3
        cursor += gates(13)
        live_high = cursor
        cursor += gates(7)
        live_low = cursor
        assert r['guard'] == [low, high, live_low, live_high]
        assert [r[k] for k in ('point_low4', 'point_high6', 'live_low11', 'live_high13')] == r['guard']
    assert cursor == enc.n
    body = hashlib.sha256()
    for clause in enc.clauses:
        body.update((' '.join(map(str, clause))+' 0\n').encode())
    assert body.hexdigest() == primary['suffix_dimacs_body_sha256'] == BODY
    del enc
    # Exact signed primitive semantics, independently reading all clauses.
    primitive_cases = 0
    for op in ('AND', 'XOR'):
        for sx, sy in product((-1, 1), repeat=2):
            e = Encoder(432, None)
            z = getattr(e, op)(sx, 2*sy)
            for x, y, out in product((False, True), repeat=3):
                a = {1: x, 2: y, z: out}
                satisfies = all(any(a[abs(v)] == (v > 0) for v in c) for c in e.clauses)
                vx, vy = (x if sx > 0 else not x), (y if sy > 0 else not y)
                truth = vx and vy if op == 'AND' else vx != vy
                assert satisfies == (out == truth)
                primitive_cases += 1
    # One-direction counter outputs are only used positively. Prove local
    # soundness under all permitted underestimated previous literals and
    # prove the exact prefix-count assignment is a satisfying extension.
    recurrence_cases = 0
    for i in range(1, 19):
        for j in range(1, min(i, 14)+1):
            for previous_count, bit, keep, lower in product(range(i), range(2), range(2), range(2)):
                if keep and previous_count < j or lower and previous_count < j-1:
                    continue
                allowed = (keep or bit) and (j == 1 or keep or lower)
                if allowed:
                    assert previous_count+bit >= j
                if previous_count+bit >= j:
                    assert (previous_count >= j or bit) and (j == 1 or previous_count >= j or previous_count >= j-1)
                recurrence_cases += 1
    assert all((w <= 4 or w >= 6 or l <= 11 or l >= 13) == (w != 5 or l != 12)
               for w, l in product(range(19), repeat=2))
    # Independently inspect each constructed intended extension at every
    # actual guard, avoiding the emitter's semantic/check_extension helpers.
    evaluations = 0
    def check(columns, selected_mode):
        nonlocal evaluations
        raw = [[int(m == selected_mode and columns[t] >> b & 1)
                for m in range(3) for b in range(8)] for t in range(18)]
        e, c, records = M.build(raw)
        assert all(any(e.value(v) for v in clause) for clause in e.clauses[:c['circuit_clauses']])
        for r in records:
            cols = columns if r['mode'] == selected_mode else [0]*18
            w = sum(dot(v, r['SEM']) for v in cols)
            live = sum(any(dot(v, q) for q in r['radical_basis']) for v in cols)
            expected = (w <= 4, w >= 6, live <= 11, live >= 13)
            assert tuple(e.value(v) for v in r['guard']) == expected
            assert any(expected) == (w != 5 or live != 12)
            evaluations += 4
        return e, records
    boundary_controls = 0
    rec = next(r for r in rows if r['x'] == 64)
    one = next(v for v in range(256) if dot(v, rec['x']))
    zero_live = next(v for v in range(256) if not dot(v, rec['x']) and any(dot(v, q) for q in rec['radical_basis']))
    for mode, weight, live in product(range(3), (4, 5, 6), (11, 12, 13)):
        cols = [one]*weight + [zero_live]*(live-weight) + [0]*(18-live)
        e, records = check(cols, mode)
        target = next(r for r in records if r['mode'] == mode and r['SEM'] == 64)
        assert any(e.value(v) for v in target['guard']) == (weight != 5 or live != 12)
        boundary_controls += 1
    target_controls = 0
    for mode, r in product(range(3), rows):
        one = next(v for v in range(256) if dot(v, r['x']))
        zero_live = next(v for v in range(256) if not dot(v, r['x']) and any(dot(v, q) for q in r['radical_basis']))
        cols = [one]*5 + [zero_live]*7 + [0]*6
        e, records = check(cols, mode)
        target = next(o for o in records if o['mode'] == mode and o['SEM'] == r['x'])
        assert not any(e.value(v) for v in target['guard'])
        target_controls += 1
    e, records = check([0]*18, 0)
    assert all(any(e.value(v) for v in clause) for clause in e.clauses)
    assert len(primary['synthetic_controls']) == 28
    d19 = M.actual_D19_control()
    assert d19 == primary['D19_control'] and d19['separate_19_slot_gate_allocation'] is True
    assert d19['rank18_theorem_applied_to_rank19'] is False
    terms = json.loads((ROOT/'data/D19_F2.json').read_text())['terms']
    raw19 = [t['a'] + t['b'] + [sum(M.circuits.GRAM[k][j]*t['c'][j] for j in range(8)) % 2
                                 for k in range(8)] for t in terms]
    assert len(raw19) == 19
    for i, j, k in product(range(8), repeat=3):
        assert sum(t[i]*t[8+j]*t[16+k] for t in raw19) % 2 == A.tau(1 << i, 1 << j, 1 << k)
    for r in d19['truth_table']:
        cols = [sum(t[8*r['mode']+b] << b for b in range(8)) for t in raw19]
        W = next(o['radical_basis'] for o in rows if o['x'] == r['SEM'])
        w, live = sum(dot(v, r['SEM']) for v in cols), sum(any(dot(v, q) for q in W) for v in cols)
        assert (w, live, w != 5 or live != 12) == (r['point'], r['live'], r['guard'])
    assert sha(manifest) == manifest_pin and sha(prep) == prep_pin and sha(M.__file__) == SOURCE
    out = dict(status='INDEPENDENT_RAW_ONLY_SCOPED_SEM_POINT5_LIVE12_PYTHON_EMITTER_PREPARATION_PASS',
        audit_source_sha256=sha(H/'independent_audit.py'), subject_source_sha256=SOURCE,
        frozen_primary_preparation_receipt_sha256=prep_pin, counts=counts, suffix_dimacs_body_sha256=BODY,
        actual_SEM_centers_and_full_radical_bases=28, all84_fresh_guard_addresses_reconstructed=True,
        only_raw432_or_new_variables=True, exact_signed_primitive_truth_cases=primitive_cases,
        one_direction_counter_soundness_and_exact_extension_cases=recurrence_cases,
        targeted_count_boundary_controls=boundary_controls, forbidden_target_controls_all84_mode_centers=target_controls,
        independent_direct_threshold_truth_checks=evaluations, all84_positive_zero_input_extension=True,
        actual_D19_tensor_coefficients_checked=512, separate_D19_guard_failures=d19['false_guards'],
        rank18_theorem_not_applied_to_rank19=True, production_manifest_unchanged=True,
        Python_emitter_only_actual_Lean_CNF_byte_gate_not_claimed=True,
        no_CNF_or_proof_history_written=True, production_admitted=False,
        whole_SEM12_and_global_rank_not_claimed=True, seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
