#!/usr/bin/env python3
"""Bind all pooled span/fiber literals and their all-natural getters."""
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


def dispatcher_intervals(text, prefix):
    # Parse only the emitted finite conditional grammar. Prove every reachable
    # leaf interval, including the unbounded natural-index fallback.
    tokens = re.findall(r'#\[\]|[A-Za-z_]\w*|\d+|[()<]', text)
    assert re.sub(r'\s+', '', text) == ''.join(tokens)
    pos = 0

    def parse():
        nonlocal pos
        token = tokens[pos]
        pos += 1
        if token == '(':
            result = parse()
            assert tokens[pos] == ')'
            pos += 1
            return result
        if token == 'if':
            assert tokens[pos:pos+2] == ['i', '<']
            pos += 2
            k = int(tokens[pos])
            pos += 1
            assert tokens[pos] == 'then'
            pos += 1
            left = parse()
            assert tokens[pos] == 'else'
            pos += 1
            return (k, left, parse())
        assert token == '#[]' or re.fullmatch(prefix+r'\d{4}', token)
        return token

    tree = parse()
    assert pos == len(tokens)
    intervals = []

    def walk(node, lo, hi):
        if hi is not None and lo >= hi:
            return
        if isinstance(node, str):
            if node == '#[]':
                assert lo >= 14 and hi is None
            else:
                index = int(node[-4:])
                assert lo == index and hi == index+1 and index < 14
            intervals.append((lo, hi, node))
            return
        k, left, right = node
        walk(left, lo, k if hi is None else min(hi, k))
        walk(right, max(lo, k), hi)

    walk(tree, 0, None)
    assert [(lo, hi) for lo, hi, _ in intervals] == [(i, i+1) for i in range(14)]+[(14, None)]
    return intervals


def main():
    leaf = ROOT/'lean/P_6_2/output_graph_branch_cover_verification'
    original = leaf/'SpanPoolData.lean'
    chunks = leaf/'SpanPoolChunks.lean'
    old = flat.definitions(original)
    new = flat.definitions(chunks)
    projected = flat.array(old['projectedSpanPool'])
    dependency = flat.array(old['dependencyMaskPool'])
    assert len(projected) == len(dependency) == 3406
    names = []
    for prefix, values, dispatch, getter in [
        ('projectedSpanBlock', projected, 'projectedSpanBlock', 'getProjectedSpan'),
        ('dependencyMaskBlock', dependency, 'dependencyMaskBlock', 'getDependencyMask'),
    ]:
        for b in range(14):
            name = prefix+f'{b:04d}'
            names.append(name)
            actual = flat.array(new[name])
            assert actual == values[b*256:(b+1)*256]
            assert len(actual) == (256 if b < 13 else 78)
        names += [dispatch, getter]
        dispatcher_intervals(new[dispatch], prefix)
        expected = f'({dispatch} (i / 256)).getD (i % 256) default'
        assert re.sub(r'\s+', '', new[getter]) == re.sub(r'\s+', '', expected)
    assert list(new) == names
    for p, d in zip(projected, dependency, strict=True):
        assert 0 <= p < 1 << 256
        expected = sum(255 << (8*q) for q in range(256) if (p >> q) & 1)
        assert d == expected
    assert projected[0] == 1 and dependency[0] == 255
    prior = HERE/'agent4_flat_mask_data_binding.json'
    assert json.loads(prior.read_text())['artifact_sha256'][str(original.relative_to(ROOT))] == flat.sha(original)
    audit_path = leaf/'fiber_verification.json'
    audit = json.loads(audit_path.read_text())
    assert audit['status'] == 'CHECKED' and audit['pair_count'] == 3406
    assert audit['literal_block_count'] == 14 and len(audit['checks']) == 17
    axioms = set()
    for record in audit['checks']:
        public = ROOT/record['source']
        checked = ROOT/record['checked_source']
        assert record['exitcode'] == 0 and record['checked_source_unchanged'] is True
        assert flat.sha(public) == flat.sha(checked) == record['source_sha256']
        assert flat.sha(ROOT/record['olean']) == record['olean_sha256']
        output = record['proof_axiom_output']
        assert not re.search(r'\bsorryAx\b|\bLean\.ofReduceBool\b|\btrust', output)
        for line in output.splitlines():
            match = re.search(r'depends on axioms: \[(.*?)\]', line)
            if match:
                found = set(x.strip() for x in match.group(1).split(',') if x.strip())
                assert found <= {'propext', 'Classical.choice', 'Quot.sound'}
                axioms |= found
    assembly = leaf/'FiberGetterAssembly.lean'
    text = assembly.read_text()
    assert 'theorem fiber_getter_all (i : Nat)' in text
    assert 'getDependencyMask i=FiberMasks.fiberMask (getProjectedSpan i)' in text
    assert 'fiber_block_dispatch_getters (i/256) (i%256)' in text
    assert 'zero_fiber_checked' in text and 'getD_fallback_checked' in text
    paths = [Path(__file__), HERE/'bind_flat_mask_data.py', original, chunks, prior,
             audit_path, leaf/'fiber_semantics.md', HERE/'agent4_fiber_masks_binding.json',
             *(ROOT/r['source'] for r in audit['checks'])]
    result = dict(
        status='INDEPENDENT_POOLED_SPAN_FIBER_LITERAL_AND_ALL_NAT_GETTER_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): flat.sha(p) for p in paths},
        exact_projected_and_dependency_pairs=3406, blocks_per_array=14,
        full_block_size=256, last_block_size=78,
        native_eight_fiber_expansions_checked=3406,
        exact_dispatch_intervals_and_unbounded_empty_fallback_checked=True,
        all_natural_getter_semantics_reviewed=True,
        authenticated_isolated_compilations=17,
        reported_axioms=sorted(axioms),
        separate_imported_dependency_authentication_required=True,
        new_compilations_performed_by_binding=False,
        complete_all_case_branch_acceptance_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Exact public pooled literals and all-natural fiber getter endpoint, including the partial final block and all zero-default lookups. The published isolated proof records are authenticated; their imported dependency closure is a separate audit. This establishes no complete obstruction or rank theorem.')
    encoded = json.dumps(result, indent=2)+'\n'
    out = HERE/'agent4_span_fiber_chunks_binding.json'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
