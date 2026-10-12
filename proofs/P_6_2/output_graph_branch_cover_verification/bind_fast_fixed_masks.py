#!/usr/bin/env python3
"""Independently bind fast fixed-mask literal data and accepted exact endpoints."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('flat', HERE/'bind_flat_mask_data.py')
flat = importlib.util.module_from_spec(spec)
spec.loader.exec_module(flat)
spec = importlib.util.spec_from_file_location('helper', HERE/'bind_fiber_masks.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    leaf = ROOT/'lean/P_6_2/output_graph_branch_cover_verification'
    original = leaf/'CommonMaskData.lean'
    data_path = leaf/'FixedMaskFastData.lean'
    original_values = flat.array(flat.definitions(original)['fixedMasks'])
    data = flat.definitions(data_path)
    assert len(original_values) == 2048
    for b in range(32):
        values = flat.array(data[f'fixedMaskFastBlock{b:02d}'])
        assert len(values) == 64 and values == original_values[64*b:64*b+64]
    expected_names = [f'fixedMaskFastBlock{b:02d}' for b in range(32)]+[
        'fixedMaskFastBlock', 'getFixedMaskFast', 'fixedGetterBlockCheck']
    assert list(data) == expected_names
    # Validate the whole natural-index conditional grammar by interval induction.
    body = data['fixedMaskFastBlock']
    tokens = re.findall(r'#\[\]|[A-Za-z_]\w*|\d+|[()<]', body)
    assert re.sub(r'\s+', '', body) == ''.join(tokens)
    pos = 0
    def parse():
        nonlocal pos
        token = tokens[pos]
        pos += 1
        if token == '(':
            tree = parse()
            assert tokens[pos] == ')'
            pos += 1
            return tree
        if token == 'if':
            assert tokens[pos:pos+2] == ['i', '<']
            pos += 2
            cut = int(tokens[pos])
            pos += 1
            assert tokens[pos] == 'then'
            pos += 1
            left = parse()
            assert tokens[pos] == 'else'
            pos += 1
            return cut, left, parse()
        assert token == '#[]' or re.fullmatch(r'fixedMaskFastBlock\d{2}', token)
        return token
    tree = parse()
    assert pos == len(tokens)
    seen = []
    def validate(tree, lo, hi):
        if hi is not None and lo >= hi:
            return
        if isinstance(tree, str):
            if tree == '#[]':
                assert lo == 32 and hi is None
            else:
                b = int(tree[-2:])
                assert lo == b and hi == b+1 and b < 32
            seen.append((lo, hi))
            return
        cut, left, right = tree
        validate(left, lo, cut if hi is None else min(hi, cut))
        validate(right, max(lo, cut), hi)
    validate(tree, 0, None)
    assert seen == [(b, b+1) for b in range(32)]+[(32, None)]
    assert re.sub(r'\s+', '', data['getFixedMaskFast']) == '(fixedMaskFastBlock(v/64)).getD(v%64)0'
    assert re.sub(r'\s+', '', data['fixedGetterBlockCheck']) == (
        '(List.range32).all(funr=>getFixedMaskFast(32*b+r)==fixedMasks[32*b+r]!)')
    audit_path = leaf/'fast_fixed_mask_verification.json'
    audit = json.loads(audit_path.read_text())
    assert audit['status'] == 'CHECKED' and len(audit['checks']) == 11
    records = {}
    axioms = set()
    for row in audit['checks']:
        assert row['source'] not in records
        records[row['source']] = row
        axioms |= helper.checked_record(row)
        assert row['published_source_byte_identical_to_checked_source'] is True
        assert helper.sha(ROOT/row['checked_source']) == row['source_sha256']
    scope_indices = []
    for group in range(8):
        source = leaf/f'FixedMaskFastCheck{group:02d}.lean'
        text = source.read_text()
        scope = re.findall(r'theorem fixed_getter_check_(\d{2})\s*:\s*fixedGetterBlockCheck (\d+)=true := by decide \+kernel', text)
        assert scope == [(f'{b:02d}', str(b)) for b in range(8*group, 8*group+8)]
        scope_indices += [int(a) for a, _ in scope]
    assert scope_indices == list(range(64))
    assembly = leaf/'FixedMaskFastAssembly.lean'
    for decl in ['all_fixed_getter_blocks', 'fixed_mask_fast_eq', 'fixed_mask_fast_mem']:
        assert 'CommonMasks.'+decl in records[str(assembly.relative_to(ROOT))]['stdout']
    source = assembly.read_text()
    assert 'fixed_mask_fast_eq (v : Fin 2048)' in source
    assert 'checked_fixed_mem base_checked g v' in source
    assert 'v.val/32' in source and 'v.val%32' in source
    pilot = leaf/'FastFixedPilotLookup.lean'
    text = pilot.read_text()
    assert 'def fastPilotLookup : BranchLookup := { pilotLookup with fixedMask := getFixedMaskFast }' in text
    assert 'all_fast_pilot_rows_check' in records[str(pilot.relative_to(ROOT))]['stdout']
    old_audit = ROOT/audit['prior_pilot_audit']
    assert helper.sha(old_audit) == audit['prior_pilot_audit_sha256']
    old = json.loads(old_audit.read_text())
    assert old['status'] == 'CHECKED' and old['row_count'] == audit['pilot_row_count'] == 175
    prior = HERE/'agent4_flat_mask_data_binding.json'
    assert json.loads(prior.read_text())['artifact_sha256'][str(original.relative_to(ROOT))] == helper.sha(original)
    paths = [Path(__file__), HERE/'bind_flat_mask_data.py', HERE/'bind_fiber_masks.py',
             original, prior, HERE/'fixed_mask_chunks.md', audit_path, old_audit,
             *(ROOT/source for source in records), leaf/'fast_fixed_mask_semantics.md']
    result = dict(
        status='INDEPENDENT_FAST_FIXED_MASK_LITERAL_EQUALITY_AND_ACTUAL_MEANING_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in paths},
        literal_blocks=32, entries_per_block=64, exact_old_entries=2048,
        exact_bounded_kernel_equality_scopes=64, equality_words_per_scope=32,
        all_natural_dispatch_intervals_and_empty_default_checked=True,
        bounded_actual_fixed_map_membership_endpoint_authenticated=True,
        original_175_rows_rechecked_with_only_fixed_getter_substituted=True,
        authenticated_isolated_compilations=11, reported_axioms=sorted(axioms),
        original_pilot_compile_seconds=audit['original_pilot_compile_seconds'],
        fast_pilot_compile_seconds=audit['fast_pilot_compile_seconds'],
        observed_timing_is_not_a_mathematical_premise=True,
        separate_imported_dependency_authentication_required=True,
        new_compilations_performed_by_binding=False,
        released_ordinary_rank_conclusion=False,
        scope='Exact literal and isolated proof binding for the verified fast fixed-mask getter. The formal endpoint is equality at bounded packed words and actual fixed-map membership by substitution. Only the first175row case is rechecked here; complete obstruction and rank assembly remain separate.')
    out = HERE/'agent4_fast_fixed_masks_binding.json'
    encoded = json.dumps(result, indent=2)+'\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
