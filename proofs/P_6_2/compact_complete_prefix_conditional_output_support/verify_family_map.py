#!/usr/bin/env python3
"""Verify additive scope-family references against the two frozen families."""
import argparse
import hashlib
import json
from pathlib import Path
import re


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--lean', type=Path,
                    help='Also compare a literal RawFamilyReference Lean export.')
args = parser.parse_args()
directory = Path(__file__).resolve().parent
map_path = directory / 'family_map.json'
compact_path = directory / 'certificate.json'
old_path = directory.parent / 'all_prefix_conditional_output_support' / 'certificate.json'
mapping = json.loads(map_path.read_text())
compact = json.loads(compact_path.read_text())
old = json.loads(old_path.read_text())
assert mapping['source_compact_certificate_sha256'] == digest(compact_path)
assert mapping['source_one_bit_certificate_sha256'] == digest(old_path)
scopes = compact['scopes']
new = [record for record in scopes
       if record['prefix_condition_mask'].bit_count() > 1]
old_records = old['conditional_bounds']
refs = mapping['scope_family_map']
assert len(scopes) == len(refs) == 977
assert len(old_records) == 342 and len(new) == 635
seen_old, seen_new = set(), set()
for i, (scope, ref) in enumerate(zip(scopes, refs)):
    assert ref['scope_index'] == i
    assert type(ref['is_new']) is bool and type(ref['family_index']) is int
    index = ref['family_index']
    if ref['is_new']:
        assert 0 <= index < 635 and index not in seen_new
        assert scope == new[index]
        seen_new.add(index)
    else:
        assert 0 <= index < 342 and index not in seen_old
        record = old_records[index]
        mask = 1 << record['prefix_slot']
        value = record['prefix_evaluation'] << record['prefix_slot']
        assert scope['prefix_condition_mask'] == mask
        assert scope['prefix_condition_word'] == value
        assert scope['coordinate_word'] == record['coordinate_word']
        assert scope['lower'] == record['conditional_lower']
        members = [member['prefix_evaluation_word'] for member in record['members']]
        assert scope['compatible_adjustments'] == members
        assert scope['certificate_indices'] == [
            8 * (record['coordinate_word'] - 1) + t for t in members]
        seen_old.add(index)
assert seen_old == set(range(342)) and seen_new == set(range(635))
result = dict(
    status='PASSED_NATIVE_EXACT_SCOPE_FAMILY_REFERENCES',
    family_map_sha256=digest(map_path),
    compact_certificate_sha256=digest(compact_path),
    one_bit_certificate_sha256=digest(old_path),
    scopes=977, old_family_bijection_size=342, new_family_bijection_size=635,
    scope='Exact saved reference and optional literal-source bindings; no Lean theorem claim.')
if args.lean:
    source = args.lean.read_text()
    fields = re.search(r'structure RawFamilyReference where\s+'
                       r'isNew\s*:\s*Bool\s+index\s*:\s*Nat\s+'
                       r'deriving Inhabited, Repr', source)
    assert fields is not None
    literal = re.search(r'def familyArray : Array RawFamilyReference := #\[(.*?)\]\s*'
                        r'theorem familyArray_size', source, re.S)
    assert literal is not None
    body = literal.group(1)
    tokens = re.findall(r'\u27e8\s*(true|false)\s*,\s*([0-9]+)\s*\u27e9', body)
    residue = re.sub(r'\u27e8\s*(true|false)\s*,\s*([0-9]+)\s*\u27e9', '', body)
    assert re.fullmatch(r'[\s,]*', residue)
    actual_refs = [(flag == 'true', int(index)) for flag, index in tokens]
    expected_refs = [(ref['is_new'], ref['family_index']) for ref in refs]
    assert actual_refs == expected_refs
    result.update(lean_literal_sha256=digest(args.lean), literal_records=977)
print(json.dumps(result, indent=2))
