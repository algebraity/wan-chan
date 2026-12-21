#!/usr/bin/env python3
"""Independent exact-field replay of the three saved T7 support datasets."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def mul(a, b):
    out = 0
    for i in range(7):
        if (a >> i) & 1:
            out ^= b << i
    return out & 127


def dot(a, b):
    return (a & b).bit_count() & 1


def rank(rows):
    basis = {}
    for row in rows:
        while row:
            p = row.bit_length() - 1
            if p in basis:
                row ^= basis[p]
            else:
                basis[p] = row
                break
    return len(basis)


def actual(mask, slot, residual):
    width = 6 if residual else 7
    if slot == 'inputs':
        return [[(mask >> (k-j)) & 1 if 0 <= k-j < width else 0
                 for j in range(width)] for k in range(7)]
    return [[(mask >> (i+j)) & 1 if i+j < 7 else 0
             for j in range(width)] for i in range(width)]


def minor_dataset(path, residual):
    data = json.loads(path.read_text())
    assert data['schema'] == 'T72_actual_contraction_minors_v1'
    assert data['tensor_dimensions'] == ([6, 6, 7] if residual else [7, 7, 7])
    inverse_entries = 0
    rank_checks = 0
    delta_counts = Counter()
    for slot, stop in [('inputs', 64 if residual else 128), ('outputs', 128)]:
        records = data[slot]
        assert [r['mask'] for r in records] == list(range(1, stop))
        for r in records:
            mask, n = r['mask'], r['bound']
            mat = actual(mask, slot, residual)
            if slot == 'inputs':
                first = next(i for i in range(7) if (mask >> i) & 1)
                assert r['least_index'] == first
                expected = min(6, 7-first) if residual else 7-first
                assert r['rows'] == list(range(first, first+n))
                assert r['columns'] == list(range(n))
            else:
                last = max(i for i in range(7) if (mask >> i) & 1)
                assert r['highest_index'] == last
                if residual and last == 6:
                    b = [(mask >> i) & 1 for i in range(7)]
                    delta = (b[0]+b[3]+b[4]+b[5]+b[4]*b[5]+b[2]*b[5]) % 2
                    assert r['delta'] == delta
                    expected = 5+delta
                    assert r['rows'] == r['columns'] == (list(range(6)) if delta else list(range(1, 6)))
                    delta_counts[delta] += 1
                else:
                    expected = last+1
                    assert r['rows'] == r['columns'] == list(range(n))
            assert n == expected and 1 <= n <= 7
            assert len(r['rows']) == len(r['columns']) == len(r['inverse_columns']) == n
            assert len(set(r['rows'])) == len(set(r['columns'])) == n
            assert all(0 <= i < len(mat) for i in r['rows'])
            assert all(0 <= j < len(mat[0]) for j in r['columns'])
            assert all(0 <= c < 1 << n for c in r['inverse_columns'])
            saved = [[mat[i][j] for j in r['columns']] for i in r['rows']]
            inv = [[(r['inverse_columns'][j] >> i) & 1 for j in range(n)] for i in range(n)]
            for a, b in [(saved, inv), (inv, saved)]:
                for i in range(n):
                    for j in range(n):
                        assert sum(a[i][k]*b[k][j] for k in range(n)) % 2 == int(i == j)
                        inverse_entries += 1
            # Corroboration only. The saved two-sided minor identities are the certificate.
            assert rank([sum(v << j for j, v in enumerate(row)) for row in mat]) == expected
            rank_checks += 1
    assert not residual or delta_counts == {0: 32, 1: 32}
    return {'certificate_sha256': sha(path), 'input_masks': len(data['inputs']),
            'output_masks': len(data['outputs']), 'two_order_inverse_entries': inverse_entries,
            'independent_actual_matrix_rank_checks': rank_checks,
            'input_threshold_distribution': dict(sorted(Counter(r['bound'] for r in data['inputs']).items())),
            'output_threshold_distribution': dict(sorted(Counter(r['bound'] for r in data['outputs']).items())),
            'top_output_delta_distribution': dict(sorted(delta_counts.items()))}


def unit_dataset(path):
    data = json.loads(path.read_text())
    rows = data['rows']
    assert [r['selected_mask'] for r in rows] == list(range(64, 128))
    product = [[mul(a, b) for b in range(128)] for a in range(128)]
    evaluations = pairs = 0
    for r in rows:
        h, z, u = r['selected_mask'], r['unit_mask'], r['inverse_mask']
        assert z == sum(((h >> (6-i)) & 1) << i for i in range(7))
        assert 0 <= u < 128 and z & 1 and u & 1
        assert product[z][u] == product[u][z] == 1
        assert product[z][64] == 64
        for a in range(128):
            ua = product[u][a]
            assert dot(h, ua) == ((a >> 6) & 1)
            assert ua & 1 == a & 1
            assert product[z][ua] == a
            assert product[u][product[z][a]] == a
            evaluations += 1
            for b in range(128):
                assert product[z][product[ua][b]] == product[a][b]
                pairs += 1
    return {'certificate_sha256': sha(path), 'unit_records': 64,
            'two_order_unit_identities': 128, 'actual_covector_and_inverse_vector_checks': evaluations,
            'actual_isotopy_product_pairs': pairs}


def array(text):
    assert re.fullmatch(r'\d+(?:,\s*\d+)*|\s*', text)
    return [] if not text.strip() else [int(x) for x in text.split(',')]


def getter(text, family):
    match = re.search(r'^def get'+family.capitalize()+r'\s*\(m\s*:\s*Nat\)\s*:\s*RawMinorWitness :=\s*(.*?)(?=^def |^end |\Z)', text, re.M | re.S)
    assert match, family
    body = match.group(1).strip()
    tokens = re.findall(r'if|then|else|m|<|=|\d+|input\d{3}|output\d{3}|default', body)
    assert re.sub(r'\s+', '', body) == ''.join(tokens)
    pos = 0
    constants = []
    def parse():
        nonlocal pos
        if tokens[pos] != 'if':
            leaf = tokens[pos]; pos += 1
            assert leaf == 'default' or re.fullmatch(family+r'\d{3}', leaf)
            return leaf
        assert tokens[pos+1] == 'm' and tokens[pos+2] in ['<', '=']
        op, n = tokens[pos+2], int(tokens[pos+3])
        assert tokens[pos+4] == 'then'; pos += 5
        constants.append(n)
        left = parse()
        assert tokens[pos] == 'else'; pos += 1
        return (op, n, left, parse())
    tree = parse(); assert pos == len(tokens)
    def evaluate(t, m):
        if isinstance(t, str):
            return t
        op, n, left, right = t
        return evaluate(left if (m < n if op == '<' else m == n) else right, m)
    return tree, evaluate, max(constants)


def literal_dataset(source, certificate):
    text = source.read_text()
    data = json.loads(certificate.read_text())
    pattern = r'^def ((?:input|output)\d{3}) : RawMinorWitness := ⟨(\d+),(\d+),#\[([\d,\s]*)\],#\[([\d,\s]*)\],#\[([\d,\s]*)\]⟩$'
    raw = re.findall(pattern, text, re.M)
    assert len(raw) == len(data['inputs'])+len(data['outputs'])
    parsed = {name: [int(m), int(n), array(rows), array(cols), array(inv)] for name, m, n, rows, cols, inv in raw}
    assert len(parsed) == len(raw)
    checks = 0
    for family in ['input', 'output']:
        records = data[family+'s']
        tree, evaluate, maximum = getter(text, family)
        for r in records:
            n = r['bound']
            inv = [sum(((r['inverse_columns'][j] >> i) & 1) << j for j in range(n)) for i in range(n)]
            name = family+f"{r['mask']:03}"
            assert parsed[name] == [r['mask'], n, r['rows'], r['columns'], inv]
            checks += 1
        assert set(k for k in parsed if k.startswith(family)) == {family+f"{r['mask']:03}" for r in records}
        stop = len(records)+1
        assert maximum <= stop
        for m in range(maximum+2):
            assert evaluate(tree, m) == (family+f'{m:03}' if 1 <= m < stop else 'default')
        assert evaluate(tree, maximum+1) == 'default'
        # Above the maximum comparator constant, all '<' and '=' branches are false.
    return {'source_sha256': sha(source), 'certificate_sha256': sha(certificate),
            'literal_records': checks, 'inverse_row_transposes_matched': checks,
            'complete_getter_parse': True, 'all_natural_index_defaults_checked': True}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--repo', type=Path, default=Path.cwd())
    parser.add_argument('--full-literals', type=Path)
    parser.add_argument('--residual-literals', type=Path)
    parser.add_argument('--unit-literals', type=Path)
    args = parser.parse_args()
    root = args.repo.resolve()
    full = root/'proofs/T_7_2/contraction_support/certificate.json'
    residual = root/'proofs/T_7_2/normalized_residual_support/certificate.json'
    units = root/'proofs/T_7_2/bilateral_socle_normalization/unit_table.json'
    result = {'status': 'INDEPENDENT_ACTUAL_FIELD_AND_LITERAL_CHECKS_PASSED',
              'full_contractions': minor_dataset(full, False),
              'residual_contractions': minor_dataset(residual, True), 'units': unit_dataset(units),
              'scope': 'Exact saved field identities and literal binding only. No solver packet or rank exclusion is certified by this native checker.'}
    if args.full_literals:
        result['full_literals'] = literal_dataset(args.full_literals, full)
    if args.residual_literals:
        result['residual_literals'] = literal_dataset(args.residual_literals, residual)
    if args.unit_literals:
        text = args.unit_literals.read_text()
        match = re.search(r'def inverseMasks [^\n]*:= [#!]\[([\d,\s]*)\]', text)
        assert match
        assert array(match.group(1)) == [r['inverse_mask'] for r in json.loads(units.read_text())['rows']]
        result['unit_literals'] = {'source_sha256': sha(args.unit_literals), 'literal_inverse_masks': 64}
        paired = re.search(r'def pairedMasks [^\n]*:= !\[([\d,\s]*)\]', text)
        if paired:
            assert array(paired.group(1)) == [r['unit_mask'] for r in json.loads(units.read_text())['rows']]
            result['unit_literals']['literal_paired_masks'] = 64
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
