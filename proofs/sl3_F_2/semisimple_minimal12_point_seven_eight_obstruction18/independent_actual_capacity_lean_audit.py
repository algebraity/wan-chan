"""Read-only original-family eleven-floor and 32-capacity Lean audit.
No exporter, producer, compiler, solver or existing worker is invoked.
"""
from pathlib import Path
from collections import Counter
from itertools import product
import ast
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT / 'lean/sl3_F_2' / H.name
SUBJECTS = {
    'actual_capacity_floors_verification.json': '504a0eab0fcf1446399cad060fe858eaf7fa1663bf30e4a6322c2f3c36e31f19',
    'base_live_capacity_verification.json': '284529e60cb994f27eb460d7d8c9135b6a6b2aa8e3c0cede273b6b8fff615f7e',
}
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD5 = STD | {
    'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
    'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1',
}
PF = 'Sl3Rank.Sl3.Sem12SevenEightCapacityFloors.'
PB = 'Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'


def sha(p):
    h = hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def array(text, name, trailing=''):
    s = re.search(r'^def ' + name + r'[^\n]*:= (.+)$', text, re.M)[1]
    if trailing:
        assert s.endswith(trailing)
        s = s[:-len(trailing)]
    s = re.sub(r'⟨(\d+),by decide⟩', r'\1', s)
    return ast.literal_eval(s.replace('!', '').replace('false', 'False').replace('true', 'True'))


def dot(a, b):
    return (a & b).bit_count() % 2


def span(bs):
    s = {0}
    for b in bs:
        s |= {v ^ b for v in tuple(s)}
    return s


def mat(v):
    b = [v >> i & 1 for i in range(8)]
    return (b[6], b[0], b[1], b[2], b[6] ^ b[7], b[3], b[4], b[5], b[7])


def mm(a, b):
    return tuple(sum(a[3*i+k] * b[3*k+j] for k in range(3)) % 2 for i in range(3) for j in range(3))


def tau(a, b, c):
    ab, ba = mm(mat(a), mat(b)), mm(mat(b), mat(a))
    t = mm(tuple(x ^ y for x, y in zip(ab, ba)), mat(c))
    return t[0] ^ t[4] ^ t[8]


def main():
    start = time.monotonic()
    pins, subjects, gates = {}, {}, {}

    def pin(p, digest):
        p = str(p)
        if p in pins:
            assert pins[p] == digest
        else:
            assert sha(ROOT / p) == digest, p
            pins[p] = digest

    for name, digest in SUBJECTS.items():
        p = L / name
        pin(p.relative_to(ROOT), digest)
        d = json.loads(p.read_text())
        subjects[name] = d
        assert d['status'].endswith('LEAN_PASS') and d['new_native_premises'] == 0
        assert d['fresh_sources_compiled'] == 1
        for k, table in d.items():
            if k.endswith('hashes') and isinstance(table, dict):
                for q, h in table.items():
                    if isinstance(h, str) and re.fullmatch('[a-f0-9]{64}', h):
                        pin(q, h)
        assert len(d['rebuilt_objects_and_logs']) == 1
        for q, o in d['rebuilt_objects_and_logs'].items():
            pin(q, o['source_sha256'])
            pin(o['olean_path'], o['olean_sha256'])
            pin(o['log_path'], o['log_sha256'])
            text = (ROOT / q).read_text()
            log = (ROOT / o['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', text)
            assert 'error:' not in log and 'sorryAx' not in log
            found = {n: sorted(v.strip() for v in a.split(',') if v.strip()) for n, a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)}
            for n in re.findall(r"'([^']+)' does not depend on any axioms", log):
                assert n not in found
                found[n] = []
            assert found == d['exact_public_axiom_gates']
            assert set(found) == set(re.findall(r'#print axioms ([\w.]+)', text))
            assert not set(found) & set(gates)
            gates.update(found)
            todo, seen = [ROOT / q], set()
            while todo:
                p = todo.pop()
                k = str(p.relative_to(ROOT))
                if k in seen:
                    continue
                seen.add(k)
                for module in re.findall(r'^import ([\w.]+)$', p.read_text(), re.M):
                    pp = ROOT / 'lean' / Path(*module.split('.')).with_suffix('.lean')
                    if pp.is_file():
                        todo.append(pp)
            assert seen == set(d['formal_source_hashes'])
        assert not d['production_changed'] and not d['extension_field_tensor_rank_claim']
        assert d['solver_calls'] == 0 and d['global_rank_claim'] is None

    floor, cap = (subjects[n] for n in SUBJECTS)
    assert len(floor['formal_source_hashes']) == 9918 and len(floor['inherited_dependency_olean_hashes']) == 9917
    assert len(cap['formal_source_hashes']) == 9966 and len(cap['inherited_dependency_olean_hashes']) == 9965
    assert len(gates) == 22
    entry = json.loads((L / 'actual_profile14_entry_verification.json').read_text())
    old76 = set(entry['qualified_axioms']) | OLD5
    assert len(old76) == 76 and set(floor['qualified_axioms']) == set(cap['qualified_axioms']) == old76
    for name, a in gates.items():
        expected = old76 if name in {
            PF + 'all11_capacity_cut_outer_lives',
            PB + 'actual_original_base_live_choice_impossible',
            PB + 'actual_original_profile14_base_capacity_survivor',
        } else OLD5 if name == PF + 'selected_sem_outer_lives_ge_thirteen' else None
        assert set(a) == expected if expected is not None else set(a) <= STD
    assert [len(gates[PF + n]) for n in ['outer_live_lower_of_intrinsic', 'selected_sem_outer_lives_ge_thirteen', 'all11_capacity_cut_outer_lives', 'actual_radical_span_of_kernel_checks']] == [3, 5, 76, 3]
    floor_text = (L / 'ActualCapacityFloors.lean').read_text()
    cap_text = (L / 'BaseLiveCapacity.lean').read_text()
    cuts = array(floor_text, 'capacityRows')
    lower = array(floor_text, 'capacityLower')
    assert cuts == [[1,64],[5,10],[5,64],[5,65],[64,133],[1,4,64,128],[5,10,48,64],[10,32,64,129],[8,48,64,132],[2,48,64,129],[10,16,64,132]]
    assert lower == [8,10,8,10,8,13,14,12,12,12,12]
    # Actual physical radicals are independently computed from tuple matrices.
    units = [1 << i for i in range(8)]
    centers = [64,69,129,132,193,196]
    cells = 0
    for x, bs in zip(centers, cuts[5:]):
        kernel = {v for v in range(256) if all(not tau(x, v, w) for w in units)}
        assert kernel == span(bs) and len(kernel) == 16
        cells += 256 * 8
    assert all(len(span(bs)) == 4 for bs in cuts[:5])
    pencil_uses = re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩ : PencilRec', floor_text)
    assert [tuple(map(int, r[:4])) for r in pencil_uses] == [(a,b,a^b,k) for (a,b),k in zip(cuts[:5],lower[:5])]
    assert [int(r[4]) for r in pencil_uses] == [5394,3552,5466,21194,19739]
    for s in ['radical_live_all_pairs_strict (ρ:=12) (d:=4)', 'FlagNoFive.all_radical_lives_ge_fourteen hr D hD 69', 'outer_live_lower_of_intrinsic D hD', 'selected_sem_outer_lives_ge_thirteen hr D hD hl']:
        assert s in floor_text
    assert floor['selected_SEM_floor13_is_completion_only'] and floor['eleven_actual_cut_spaces']

    data = json.loads((H / 'data.json').read_text())
    t = (L / 'BaseDomainData.lean').read_text()
    bases, contexts, offsets = (array(t,n) for n in ['basisRows','contextTable','contextOffset'])
    codes, sides, dead = (array(cap_text,n) for n in ['baseLiveCode','baseLiveSide','baseDeadMask'])
    zero_codes = array((L / 'BaseZeroExclusions.lean').read_text(), 'baseZeroCode')
    assert len(codes) == len(sides) == len(dead) == len(contexts) == len(zero_codes) == 276
    assert all(0 <= k <= 11 for k in codes)
    cut_ids = [31,505,531,532,6698,10780,10782,10793,10796,10805,10806]
    for ix, rows, lo in zip(cut_ids, cuts, lower):
        assert data['cut_sources'][ix]['basis'] == rows and data['cut_sources'][ix]['lower'] == lo
    checked, all_span_pairings, basis_pairings, census, current = [], 0, 0, Counter(), 0
    for i, case in enumerate(data['cases']):
        assert offsets[i] == current
        for ch, o in enumerate(case['orientations']):
            assert o['near_choice'] == ch
            k = codes[current]
            if o['kind'] == 'CAPACITY' and o['certificate']['kind'] == 'GLOBAL_LIVE':
                cert = o['certificate']
                assert k == cut_ids.index(cert['cut_index']) and k < 11
                mode = o['mode']
                assert sides[current] == (mode == 0)
                ds = []
                for slot, domain in enumerate(o['base_domains'][mode]):
                    b = bases[contexts[current][mode][slot]]
                    members = span(b)
                    assert sum(1 << v for v in members) == domain
                    if all(not dot(v,w) for v in members for w in cuts[k]):
                        ds.append(slot)
                mask = sum(1 << slot for slot in ds)
                assert mask == dead[current] and 12-len(ds) == cert['maximum_inside']
                assert lower[k]+len(ds) > 18 and zero_codes[current] == 24
                for slot in ds:
                    b = bases[contexts[current][mode][slot]]
                    for v,w in product(b,cuts[k]):
                        assert not dot(v,w)
                        basis_pairings += 1
                    for v,w in product(span(b),span(cuts[k])):
                        assert not dot(v,w)
                        all_span_pairings += 1
                checked.append([i,ch,mode,k,mask,len(ds),lower[k]])
                census[k] += 1
            else:
                assert k == 11 and sides[current] is False and dead[current] == 0
            current += 1
    assert current == 276 and len(checked) == 32
    remaining = [k for k in range(276) if zero_codes[k] == 24 and codes[k] == 11]
    assert len(remaining) == 24
    assert sum(k < 24 for k in zero_codes) == 220
    assert re.findall(r'  · exact base_live_checks_profile(\d+) ch', cap_text) == [f'{i:02d}' for i in range(14)]
    for s in ['all11_capacity_cut_outer_lives hr D hD hl', 'pairing_zero_of_mem_full_span', 'impossible_of_many_dead_selected f e Z W hZ hlo hroom', 'actual_original_profile14_nonzero_base_domains D hD e i hq hout', 'canonical_profiles_live12 D e (representativeProfiles14 i) hq hout', 'baseChoiceZeroCode i ch=24 ∧ baseLiveCode (baseLiveAddress i ch)=11']:
        assert s in cap_text
    assert cap['additional_full_family_live_capacity_choices_excluded'] == 32
    assert cap['same_original_selected_embedding_and_full_factors_retained'] and cap['one_shared_near_choice_retained']
    assert cap['remaining_nine_linear_and_fifteen_FLAG_line_cases_and_whole7_8_pending']
    for p,digest in pins.items():
        assert sha(ROOT/p) == digest,p
    out = dict(status='INDEPENDENT_ACTUAL_ELEVEN_ORIGINAL_LIVE_FLOORS_AND_ALL32_BASE_CAPACITY_EXCLUSIONS_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_hashes=SUBJECTS,
        authenticated_unique_file_pins=len(pins), source_closures=[9918,9966], inherited_object_counts=[9917,9965],
        accepted_unchanged_source_object_log_triples=2, exact_printed_gates=22, floor_axiom_counts=[3,5,76,3],
        actual_capacity_axiom_count=76, new_native_premises=0,
        physical_radical_kernel_scalar_checks=cells, actual_radical_span_equalities=6,
        five_actual_pencil_literal_interfaces_checked=True,
        selected_SEM13_and_FLAG14_completion_scope_retained=True,
        all276_shared_near_choices_checked=True, additional_exact_capacity_choices=32,
        actual_dead_full_basis_pairings=basis_pairings, complete_dead_full_span_pairings=all_span_pairings,
        cut_choice_census={str(k):census[k] for k in range(11)},
        disjoint_zero_and_capacity_choices=252, remaining_upper_cover_choices=24,
        same_original_full_families_embedding_outside_and_near_choice_retained=True,
        no_extra_caller_live_floor_or_cut_validity_assumption=True,
        intrinsic_SEM13_claim=False, remaining_nine_linear_fifteen_FLAG_and_actual395_and_whole7_8_pending=True,
        compiler_exporter_producer_solver_calls=0, all_frozen_subject_bytes_preserved=True,
        production_admitted=False, whole_SEM12_or_global_claim=False, seconds=time.monotonic()-start)
    dest = H/'independent_actual_capacity_lean_audit.json'
    assert not dest.exists()
    dest.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__ == '__main__':
    main()
