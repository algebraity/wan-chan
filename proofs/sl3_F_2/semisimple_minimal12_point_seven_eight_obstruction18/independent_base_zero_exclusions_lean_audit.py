"""Read-only source, artifact and literal audit of the 220 base-zero choices.

No exporter, producer, compiler, solver or existing worker is invoked.
The same original side/slot and shared global near choice are checked.
"""
from pathlib import Path
from collections import Counter
import ast
import hashlib
import json
import re
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT / 'lean/sl3_F_2' / H.name
SUBJECT = 'be82e489009b725002c897d4e0891af6e106642d2dd77c24d20a7510d4d3ea47'
PRE = 'Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
OLD5 = STD | {
    'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
    'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1',
}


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
    return ast.literal_eval(re.sub(r'⟨(\d+),by decide⟩', r'\1', s).replace('!', ''))


def main():
    start = time.monotonic()
    pins = {}

    def pin(p, digest):
        p = str(p)
        if p in pins:
            assert pins[p] == digest
        else:
            assert sha(ROOT / p) == digest, p
            pins[p] = digest

    receipt = L / 'base_zero_exclusions_verification.json'
    pin(receipt.relative_to(ROOT), SUBJECT)
    d = json.loads(receipt.read_text())
    assert d['status'] == 'ACTUAL_ORIGINAL_PROFILE14_ALL220_ZERO_FULL_BASE_DOMAIN_CHOICES_EXCLUDED_LEAN_PASS'
    assert d['new_native_premises'] == 0 and d['fresh_sources_compiled'] == 1
    assert d['reused_successful_source_objects'] == 0
    for k, table in d.items():
        if k.endswith('hashes') and isinstance(table, dict):
            for p, digest in table.items():
                if isinstance(digest, str) and re.fullmatch('[a-f0-9]{64}', digest):
                    pin(p, digest)

    assert len(d['rebuilt_objects_and_logs']) == len(d['byte_checked_generated_export_hashes']) == 1
    source = L / 'BaseZeroExclusions.lean'
    key = str(source.relative_to(ROOT))
    o = d['rebuilt_objects_and_logs'][key]
    pin(key, o['source_sha256'])
    pin(o['olean_path'], o['olean_sha256'])
    pin(o['log_path'], o['log_sha256'])
    text = source.read_text()
    log = (ROOT / o['log_path']).read_text()
    assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', text)
    assert 'error:' not in log and 'sorryAx' not in log
    gates = {
        n: sorted(v.strip() for v in raw.split(',') if v.strip())
        for n, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", log, re.S)
    }
    for n in re.findall(r"'([^']+)' does not depend on any axioms", log):
        assert n not in gates
        gates[n] = []
    names = ['all_base_zero_codes_bounded'] + [f'base_zero_basis_profile{i:02d}' for i in range(14)] + [
        'base_zero_basis', 'original_zero_base_choice_impossible',
        'actual_original_profile14_nonzero_base_domains',
    ]
    assert set(gates) == set(re.findall(r'#print axioms ([\w.]+)', text)) == {PRE + n for n in names}
    assert gates == d['exact_public_axiom_gates'] and len(gates) == 18
    for n, axioms in gates.items():
        assert set(axioms) == OLD5 if n == PRE + names[-1] else set(axioms) <= STD
    assert set(d['qualified_axioms']) == OLD5

    todo = [source]
    seen = set()
    while todo:
        p = todo.pop()
        k = str(p.relative_to(ROOT))
        if k in seen:
            continue
        seen.add(k)
        for name in re.findall(r'^import ([\w.]+)$', p.read_text(), re.M):
            q = ROOT / 'lean' / Path(*name.split('.')).with_suffix('.lean')
            if q.is_file():
                todo.append(q)
    assert seen == set(d['formal_source_hashes']) and len(seen) == 9475
    assert len(d['inherited_dependency_olean_hashes']) == 9474

    # Authenticate the independently completed membership interface. The new
    # finite checks below do not import or run its producer or our old audit.
    prior = H / 'independent_actual_base_domains_lean_audit.json'
    pin(prior.relative_to(ROOT), '0c09a1fc9de137fd127d7c31fbac76f0621a2f3bbed3fce472a427b62f8b3342')
    pd = json.loads(prior.read_text())
    assert pd['all_full_original_factors_embedding_and_outside_annihilation_retained']
    assert pd['complete_shared_global_near_orientations'] == 276

    tables = (L / 'BaseDomainData.lean').read_text()
    bases = array(tables, 'basisRows')
    contexts = array(tables, 'contextTable')
    offsets = array(tables, 'contextOffset')
    near = array((L / 'NearOrientations.lean').read_text(), 'nearPoints14', ' i')
    codes = array(text, 'baseZeroCode')
    analytic = json.loads((H / 'data.json').read_text())
    assert len(bases) == 150 and len(contexts) == len(codes) == 276
    assert len(offsets) == len(near) == len(analytic['cases']) == 14
    assert all(0 <= c <= 24 for c in codes)
    assert 'if side then 0 else 1' in tables
    assert 'def zeroCodeSide (code : ℕ) : Bool := decide (code<12)' in text
    assert 'def zeroCodeSlot (code : ℕ) : Fin 12:=⟨code%12,Nat.mod_lt _ (by decide)⟩' in text
    current = 0
    witnesses = []
    per_profile = Counter()
    for i, (case, ns) in enumerate(zip(analytic['cases'], near)):
        assert offsets[i] == current
        assert len(case['orientations']) == 1 << len(ns)
        for ch, orient in enumerate(case['orientations']):
            code = codes[current]
            assert orient['near_choice'] == ch
            expected = 24
            if orient['kind'] == 'CAPACITY' and orient['certificate']['kind'] == 'ZERO_FACTOR':
                side = orient['mode']
                slot = orient['certificate']['slot']
                assert side in (0, 1) and 0 <= slot < 12
                expected = 12 * side + slot
                assert orient['base_domains'][side][slot] == 1
            assert code == expected
            if code < 24:
                side, slot = divmod(code, 12)
                domain = contexts[current][side][slot]
                b = bases[domain]
                assert len(b) == 7 and b == [0] * 7
                assert orient['base_domains'][side][slot] == 1
                witnesses.append([i, ch, side, slot, domain])
                per_profile[i] += 1
            current += 1
    assert current == 276 and len(witnesses) == 220 and codes.count(24) == 56
    assert len({(i, ch) for i, ch, *_ in witnesses}) == 220
    finite_profiles = re.findall(r'theorem base_zero_basis_profile(\d+) :', text)
    assert finite_profiles == [f'{i:02d}' for i in range(14)]
    assert re.findall(r'  · exact base_zero_basis_profile(\d+) ch h', text) == finite_profiles
    for literal in [
        'baseZeroCode ⟨(contextOffset i+ch.val)%276,by omega⟩',
        'zero_of_mem_zero_full_span',
        '(hn t).2', '(hn t).1',
        'actual_original_profile14_full_base_domains D hD e i hq hout',
        '(original_selected_base_conditions D hD e (representativeProfiles14 i) hq hout).full_nonzero',
        'original_zero_base_choice_impossible i ch _ _ hn hm hz',
        'fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t',
        'baseChoiceZeroCode i ch=24',
    ]:
        assert literal in text, literal
    for k in ['arbitrary_original_decomposition_length', 'same_original_selected_embedding_and_full_factors_retained', 'one_shared_near_choice_retained']:
        assert d[k]
    assert d['zero_factor_choices_excluded'] == 220
    assert d['other32_capacity_choices_and_FLAG_line_cover_and_whole7_8_pending']
    assert not d['production_changed'] and not d['extension_field_tensor_rank_claim']
    assert d['solver_calls'] == 0 and d['global_rank_claim'] is None
    for p, digest in pins.items():
        assert sha(ROOT / p) == digest, p
    out = dict(
        status='INDEPENDENT_ACTUAL_ALL220_SAME_ORIGINAL_ZERO_FULL_BASE_DOMAIN_EXCLUSIONS_LEAN_PASS',
        audit_source_sha256=sha(__file__), subject_receipt_sha256=SUBJECT,
        authenticated_unique_file_pins=len(pins), full_source_closure=9475,
        inherited_accepted_objects=9474, accepted_unchanged_source_object_log_triples=1,
        exact_printed_gates=18, actual_final_exact_old_axioms=5, new_native_premises=0,
        all276_shared_near_choices_checked=True, actual_zero_choice_count=220,
        untouched_remaining_sentinel_choice_count=56, zero_basis_scalar_entries_checked=1540,
        zero_choices_by_profile={str(k): per_profile[k] for k in range(14)},
        exact_analytic_witness_side_slot_and_literal_context_alignment=True,
        bit_one_A_bit_zero_C_and_table_true_A_false_C_preserved=True,
        same_original_full_factors_embedding_and_global_near_choice_retained=True,
        nonzero_original_factors_derived_from_actual_selected_restriction=True,
        no_extra_caller_positive_or_nonzero_or_layout_premise=True,
        remaining_capacity_FLAG_actual395_matching_and_whole7_8_pending=True,
        compiler_exporter_producer_solver_calls=0, all_frozen_subject_bytes_preserved=True,
        production_admitted=False, whole_SEM12_or_global_claim=False,
        seconds=time.monotonic() - start,
    )
    dest = H / 'independent_base_zero_exclusions_lean_audit.json'
    assert not dest.exists()
    dest.write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
