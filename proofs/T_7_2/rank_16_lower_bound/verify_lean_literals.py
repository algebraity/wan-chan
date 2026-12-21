#!/usr/bin/env python3
"""Read-only independent binding of the actual lower16 Lean finite instance.

This parses every saved constructor and bounded getter, compares the values to
the original certificate, and checks every explicit additive edge coordinate.
It also checks finite theorem coverage and assembly references. It does not
compile Lean or replace the separately authenticated universal kernel proof.
"""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
PUBLIC = ROOT / 'lean/T_7_2/rank_16_lower_bound'
PROOF = Path(__file__).resolve().parent
CERT_SHA = '33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c'
EDGE_SHA = '62a2aa062bf6b81850e717df524e514df027ce0b0e918c8fc6c1a3faf10a90cb'
KINDS = {'point_average': 0, 'square_zero_pencil': 1,
         'hyperplane_average': 2, 'injectivity': 3}


def sha(path):
    assert path.is_file() and not path.is_symlink(), str(path)
    return hashlib.sha256(path.read_bytes()).hexdigest()


def tokens(text):
    pattern = r'\s*(#\[|==|[A-Za-z_]\w*|\d+|[(),\[\]⟨⟩<])'
    result, pos = [], 0
    while pos < len(text.rstrip()):
        match = re.match(pattern, text[pos:])
        assert match, text[pos:pos + 100]
        result.append(match[1])
        pos += match.end()
    return result


class Expression:
    """A deliberately small parser; unsupported source syntax is rejected."""
    def __init__(self, source):
        self.words, self.pos = tokens(source), 0

    def take(self, value=None):
        word = self.words[self.pos]
        self.pos += 1
        assert value is None or word == value, (word, value)
        return word

    def expression(self):
        word = self.take()
        if word == '(':
            result = self.expression()
            self.take(')')
            return result
        if word == 'if':
            variable, relation, number = self.take(), self.take(), int(self.take())
            assert variable in {'i', 'parent', 'edge'} and relation in {'<', '=='}
            self.take('then')
            yes = self.expression()
            self.take('else')
            return ('if', variable, relation, number, yes, self.expression())
        if word in {'#[', '⟨'}:
            close, values = (']' if word == '#[' else '⟩'), []
            if self.words[self.pos] != close:
                while True:
                    values.append(self.expression())
                    if self.words[self.pos] != ',':
                        break
                    self.take(',')
            self.take(close)
            return ('array', values)
        if word.isdecimal():
            return ('nat', int(word))
        assert re.fullmatch(r'[A-Za-z_]\w*', word), word
        arguments = []
        while self.pos < len(self.words) and self.words[self.pos] in {'i', 'parent', 'edge'}:
            arguments.append(self.take())
        return ('ref', word, arguments)

    def parse(self):
        value = self.expression()
        assert self.pos == len(self.words), self.words[self.pos:]
        return value


def definitions(paths):
    result = {}
    for path in paths:
        source = path.read_text()
        for match in re.finditer(r'^def (\w+)([^\n]*?) :=\s*(.*?)(?=\n\n|\nend |\Z)', source, re.M | re.S):
            name, signature, body = match.groups()
            assert name not in result, name
            params = re.findall(r'\(([^:()]+) : Nat\)', signature)
            params = [p for group in params for p in group.split()]
            result[name] = (params, Expression(body).parse())
    return result


def evaluate(tree, env, defs):
    kind = tree[0]
    if kind == 'nat':
        return tree[1]
    if kind == 'array':
        return [evaluate(v, env, defs) for v in tree[1]]
    if kind == 'if':
        _, variable, relation, number, yes, no = tree
        condition = env[variable] < number if relation == '<' else env[variable] == number
        return evaluate(yes if condition else no, env, defs)
    _, name, arguments = tree
    if name == 'default':
        assert not arguments
        return 'DEFAULT'
    params, body = defs[name]
    assert len(params) == len(arguments), (name, params, arguments)
    return evaluate(body, {p: env[a] for p, a in zip(params, arguments)}, defs)


def call(name, values, defs):
    params, tree = defs[name]
    assert len(values) == len(params)
    return evaluate(tree, dict(zip(params, values)), defs)


def breakpoints(tree):
    if tree[0] == 'if':
        return {tree[3]} | breakpoints(tree[4]) | breakpoints(tree[5])
    if tree[0] == 'array':
        return set().union(*(breakpoints(t) for t in tree[1]))
    return set()


def partition_samples(tree):
    # All comparisons are against literal integer cutoffs. These samples hit
    # every possible branch region, including the unbounded final region.
    cutoffs = breakpoints(tree)
    return {0, 10 ** 30} | {k for n in cutoffs for k in (n - 1, n, n + 1) if k >= 0}


def matvec(columns, value):
    out = 0
    for i, column in enumerate(columns):
        if (value >> i) & 1:
            out ^= column
    return out


def verify():
    assert sha(PROOF / 'certificate.json') == CERT_SHA
    assert sha(PROOF / 'edge_coordinates.json') == EDGE_SHA
    assert sha(PUBLIC / 'DataTypes.lean') == 'cde76c81ed0eae30c0adfaf04a299952121746a9f53894a4561e754cb1f55161'
    cert = json.loads((PROOF / 'certificate.json').read_text())
    edge = json.loads((PROOF / 'edge_coordinates.json').read_text())
    assert edge['source_certificate_sha256'] == CERT_SHA
    maps, nodes = cert['maps'], cert['nodes']
    assert (len(maps), len(nodes), cert['root'], cert['bound']) == (441, 200, 199, 16)
    paths = sorted(PUBLIC.glob('MapsPart*.lean')) + sorted(PUBLIC.glob('NodesPart*.lean'))
    paths += sorted(PUBLIC.glob('EdgeCoordinatesPart*.lean'))
    paths += [PUBLIC / 'Data.lean', PUBLIC / 'EdgeCoordinatesData.lean']
    defs = definitions(paths)
    assert len(defs) == 441 + 200 + 2941 + 200 + 14 + 7 + 9
    for name, value in {'mapCount': 441, 'nodeCount': 200, 'rootIndex': 199,
                        'edgeCoordinateParentCount': 200, 'edgeCoordinateEdgeCount': 2941,
                        'edgeCoordinateEntryCount': 10563}.items():
        assert call(name, [], defs) == value
    for i, item in enumerate(maps):
        assert item['index'] == i
        expected = [item[k] for k in ('P', 'Q', 'H', 'P_inverse', 'Q_inverse', 'H_inverse')]
        assert call(f'map{i:03}', [], defs) == expected
        assert call('getMap', [i], defs) == expected
    for i, node in enumerate(nodes):
        assert node['index'] == i
        plane = node.get('plane', {})
        expected = [node['dimension'], node['basis'], node['bound'], KINDS[node['method']],
                    plane.get('d', 0), plane.get('e', 0), plane.get('unit_mask', 0),
                    plane.get('unit_inverse', 0), plane.get('nilpotent_mask', 0),
                    plane.get('minor_inverse_columns', []), node.get('coordinate_point', 0),
                    [[c['covector'], c['node'], c['map']] for c in node['children']]]
        assert call(f'node{i:03}', [], defs) == expected, i
        assert call('getNode', [i], defs) == expected, i
        if node['method'] == 'hyperplane_average':
            assert [c['covector'] for c in node['children']] == list(range(1, 2 ** node['dimension']))
        if node['method'] == 'injectivity':
            point = node['coordinate_point']
            assert matvec(node['basis'], point) != 0
            assert [c['covector'] for c in node['children']] == [
                h for h in range(1, 2 ** node['dimension']) if (h & point).bit_count() % 2]
        assert all(c['node'] < i and 0 <= c['map'] < 441 for c in node['children'])
    getter_cases = 0
    for name in defs:
        if re.fullmatch(r'get(Map|Node)(Part\d+)?', name):
            is_map = name.startswith('getMap')
            count, record = (441, 'map') if is_map else (200, 'node')
            if 'Part' in name:
                part = int(name[-3:])
                lo, hi = part * 32, min((part + 1) * 32, count)
            else:
                lo, hi = 0, count
            for i in set(range(count + 1)) | partition_samples(defs[name][1]):
                expected = call(f'{record}{i:03}', [], defs) if lo <= i < hi else 'DEFAULT'
                assert call(name, [i], defs) == expected, (name, i)
                getter_cases += 1
    coordinate_entries, coordinate_equations, edge_getter_cases = 0, 0, 0
    assert len(edge['parents']) == 200
    for i, parent in enumerate(edge['parents']):
        assert parent['parent'] == i
        children = nodes[i]['children']
        assert len(parent['edges']) == len(children)
        for j, (saved, child) in enumerate(zip(parent['edges'], children)):
            assert saved['position'] == j
            assert (saved['covector'], saved['child'], saved['map']) == (
                child['covector'], child['node'], child['map'])
            words = saved['coordinates']
            assert len(words) == nodes[child['node']]['dimension']
            assert call(f'edgeCoordinates{i:03}_{j:03}', [], defs) == words
            assert call('getEdgeCoordinates', [i, j], defs) == words
            for c, z in zip(nodes[child['node']]['basis'], words):
                assert 0 <= z < 2 ** nodes[i]['dimension']
                assert (z & saved['covector']).bit_count() % 2 == 0
                assert matvec(nodes[i]['basis'], z) == matvec(maps[child['map']]['P'], c)
                coordinate_entries += 1
                coordinate_equations += 8  # One kernel scalar and seven vector scalars.
        name = f'getParentEdgeCoordinates{i:03}'
        for j in set(range(len(children) + 1)) | partition_samples(defs[name][1]):
            expected = parent['edges'][j]['coordinates'] if j < len(children) else []
            assert call(name, [j], defs) == expected
            assert call('getEdgeCoordinates', [i, j], defs) == expected
            edge_getter_cases += 2
    for i in partition_samples(defs['getEdgeCoordinates'][1]) - set(range(200)):
        for j in (0, 1, 126, 10 ** 30):
            assert call('getEdgeCoordinates', [i, j], defs) == []
            edge_getter_cases += 1
    assert coordinate_entries == 10563

    # Inspect every finite assertion's concrete subjects, not only its name.
    mapchecks = '\n'.join(p.read_text() for p in sorted(PUBLIC.glob('MapChecks*.lean')))
    numeric = re.findall(r'theorem map(\d+)_numeric : isotopyCheck map(\d+) = true := by decide', mapchecks)
    preserved = re.findall(r'theorem map(\d+)_preserved : IsotopyPreserved map(\d+) := isotopy_check_sound _ map(\d+)_numeric', mapchecks)
    assert numeric == [(f'{i:03}', f'{i:03}') for i in range(441)]
    assert preserved == [(f'{i:03}',) * 3 for i in range(441)]
    edgechecks = '\n'.join(p.read_text() for p in sorted(PUBLIC.glob('EdgeChecks*.lean')))
    matches = re.findall(r'theorem edge(\d+)_(\d+)_valid : EdgeEquations \(decodedNode node(\d+)\) \(decodedNode node(\d+)\) map(\d+) ⟨(\d+), by decide⟩ edgeCoordinates(\d+)_(\d+) := by\s+unfold EdgeEquations; decide', edgechecks)
    expected = [(str(i).zfill(3), str(j).zfill(3), str(i).zfill(3), str(c['node']).zfill(3),
                 str(c['map']).zfill(3), str(c['covector'] - 1), str(i).zfill(3), str(j).zfill(3))
                for i, node in enumerate(nodes) for j, c in enumerate(node['children'])]
    assert matches == expected
    ruletext = '\n'.join(p.read_text() for p in sorted(PUBLIC.glob('NodeRules*.lean')))
    rules = re.findall(r'theorem node(\d+)_rule \(hMaps : ∀ j : Fin 441, IsotopyPreserved \(getMap j.val\)\) :\s+NodeRule actualNodes ⟨(\d+), by decide⟩ := by\s+(.*?)(?=\n#print axioms)', ruletext, re.S)
    assert len(rules) == 200
    for i, (name, number, body) in enumerate(rules):
        assert int(name) == int(number) == i
        node = nodes[i]
        if node['method'] in {'point_average', 'square_zero_pencil'}:
            assert body.strip() == f'exact NodeRule.leaf leaf{i:03}_proven'
            continue
        covcount = 2 ** node['dimension'] - 1
        selected = node['method'] == 'injectivity'
        rule = 'injectivity' if selected else 'average'
        assert f'apply numeric_{rule}_rule_of_nonempty actualNodes ⟨{i}, by decide⟩' in body
        if selected:
            assert f'(clippedCoordinates {node["dimension"]} {node["coordinate_point"]})' in body
            offset = min(c['covector'] for c in node['children']) - 1
            assert f'(fun m : Fin {covcount} => actualChild node{i:03} (m.val - {offset}))' in body
        else:
            assert f'(fun m : Fin {covcount} => actualChild node{i:03} m.val)' in body
        covers = re.findall(r'coverOfEquations \(decodedNode node(\d+)\) \(decodedNode node(\d+)\) map(\d+)\s+⟨(\d+), by decide⟩ edgeCoordinates(\d+)_(\d+)\s+\(hMaps ⟨(\d+), by decide⟩\) edge(\d+)_(\d+)_valid', body)
        assert covers == [(f'{i:03}', f'{c["node"]:03}', f'{c["map"]:03}', str(c['covector'] - 1),
                           f'{i:03}', f'{j:03}', str(c['map']), f'{i:03}', f'{j:03}')
                          for j, c in enumerate(node['children'])]
    leaves = (PUBLIC / 'LeafChecks.lean').read_text()
    ids = re.findall(r'theorem leaf(\d+)_proven : Proven \(decodedNode node(\d+)\)', leaves)
    leafids = [f'{i:03}' for i, n in enumerate(nodes) if n['dimension'] == 2]
    assert ids == [(i, i) for i in leafids]
    assert len(leafids) == 30
    leafbodies = re.findall(r'theorem leaf(\d+)_proven .*? := by\s+(.*?)(?=\n#print axioms)', leaves, re.S)
    for name, body in leafbodies:
        i, node = int(name), nodes[int(name)]
        a, b = node['basis']
        assert f'![Contraction.mask {a}, Contraction.mask {b}]' in body
        assert f'change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node{i:03}.basis.getD j.val 0)), {node["bound"]}⟩' in body
        if node['method'] == 'point_average':
            assert f'exact point_plane_proven ⟨{a}, by decide⟩ ⟨{b}, by decide⟩ {node["bound"]} (by decide)' in body
        else:
            p = node['plane']
            n, t, shift = p['reduced_dimension'], p['difference_rank'], p['e'] - p['d']
            assert f'exact square_leaf_proven (Contraction.mask {a}) (Contraction.mask {b}) {node["bound"]} {n} {t}' in body
            assert f'(outputReduction {n} {p["d"]} {p["unit_inverse"]})' in body
            assert f'(inputInclusion {n}) (reducedToeplitz {n} {p["nilpotent_mask"]})' in body
            assert f'(fun j : Fin {t} => ⟨{shift} + j.val, by omega⟩)' in body
            assert f'(fun j : Fin {t} => ⟨j.val, by omega⟩)' in body
            columns = re.search(r'\(minorColumns (\d+) (#\[[\d,]*\])\)', body)
            assert columns and int(columns[1]) == t
            assert evaluate(Expression(columns[2]).parse(), {}, {}) == p['minor_inverse_columns']
            assert body.count('(by decide)') == 5
    for filename, pattern, count in (
        ('AcceptedMaps.lean', r'· exact map(\d+)_preserved', 441),
        ('AcceptedNodes.lean', r'· exact node(\d+)_rule actual_maps_preserved', 200)):
        assert re.findall(pattern, (PUBLIC / filename).read_text()) == [f'{i:03}' for i in range(count)]
    allchecked = paths + [PUBLIC / 'DataTypes.lean']
    allchecked += sorted(PUBLIC.glob('MapChecks*.lean')) + sorted(PUBLIC.glob('EdgeChecks*.lean'))
    allchecked += sorted(PUBLIC.glob('NodeRules*.lean'))
    allchecked += [PUBLIC / n for n in ('LeafChecks.lean', 'AcceptedMaps.lean', 'AcceptedNodes.lean')]
    for p in allchecked:
        assert not re.search(r'\b(sorry|axiom|native_decide|unsafe)\b', p.read_text()), p
    return {
        'status': 'INDEPENDENT_LOWER16_ACTUAL_LEAN_LITERAL_AND_COVERAGE_BINDING_PASSED',
        'maps': 441, 'nodes': 200, 'edges': 2941, 'leaves': 30,
        'coordinate_entries': coordinate_entries, 'coordinate_scalar_equations': coordinate_equations,
        'map_and_node_getter_branch_partition_cases': getter_cases,
        'coordinate_getter_branch_partition_cases': edge_getter_cases,
        'every_literal_constructor_compared_to_frozen_certificate': True,
        'all_bounded_getter_regions_and_unbounded_defaults_checked': True,
        'all_actual_finite_assertion_subjects_and_cover_references_checked': True,
        'all_30_actual_leaf_basis_bounds_and_reduced_slice_minor_parameters_checked': True,
        'all_required_covectors_and_strict_child_indices_checked': True,
        'actual_full_441_map_and_200_node_assembly_case_lists_checked': True,
        'kernel_execution_by_this_program': False,
        'closed_unconditional_endpoint_authenticated_by_this_program': False,
        'artifact_sha256': {str(p.relative_to(ROOT)): sha(p) for p in sorted(set(allchecked))},
        'certificate_sha256': CERT_SHA, 'edge_coordinates_sha256': EDGE_SHA,
        'checker_sha256': sha(Path(__file__).resolve())
    }


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
