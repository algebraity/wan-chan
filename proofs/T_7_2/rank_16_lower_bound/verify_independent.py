#!/usr/bin/env python3
"""Independent actual finite arithmetic and support geometry for the T7 tree.

This checks certificate identities and numerical induction rules. It does not
replace the separate universal-support and ordinary-semantics Lean endpoint.
"""
from collections import Counter
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
DIRECTORY = Path(__file__).resolve().parent


def gf2_rank(vectors):
    reduced = {}
    for value in vectors:
        while value:
            pivot = value.bit_length()-1
            if pivot not in reduced:
                reduced[pivot] = value
                break
            value ^= reduced[pivot]
    return len(reduced)


def bit_dot(a, b):
    return bool((a & b).bit_count() % 2)


def image(columns, vector):
    result = 0
    for i in range(len(columns)):
        if vector & (1 << i):
            result ^= columns[i]
    return result


def polynomial_product(a, b, n):
    # Build each actual output coefficient by its integer i+j=k condition.
    return sum((sum(((a >> i) & 1) * ((b >> (k-i)) & 1)
                    for i in range(k+1)) % 2) << k for k in range(n))


def kernel_coordinates(h, dimension):
    pivot = (h & -h).bit_length()-1
    return [(1 << j) | ((1 << pivot) if h & (1 << j) else 0)
            for j in range(dimension) if j != pivot]


def multiplication_columns(a, n):
    return [polynomial_product(a, 1 << i, n) for i in range(n)]


def compose_columns(a, b):
    return [image(a, column) for column in b]


def verify():
    certificate = json.loads((DIRECTORY / 'certificate.json').read_text())
    assert certificate['format'] == 'T72_SUPPORT_CERTIFICATE_V1'
    assert certificate['algebra'] == 'F2[x]/(x^7)'
    maps, nodes = certificate['maps'], certificate['nodes']
    assert (len(maps), len(nodes), certificate['root'], certificate['bound']) == (441, 200, 199, 16)
    inverse_scalars = tensor_scalars = 0
    for index, record in enumerate(maps):
        assert record['index'] == index
        for name in ['P', 'Q', 'H']:
            columns, inverse = record[name], record[name+'_inverse']
            assert len(columns) == len(inverse) == 7
            assert all(type(x) is int and 0 <= x < 128 for x in columns+inverse)
            assert gf2_rank(columns) == gf2_rank(inverse) == 7
            for a, b in [(columns, inverse), (inverse, columns)]:
                for i in range(7):
                    for k in range(7):
                        coefficient = sum(((a[j] >> k) & 1) * ((b[i] >> j) & 1)
                                          for j in range(7)) % 2
                        assert coefficient == int(i == k)
                        inverse_scalars += 1
        # Full scalar coefficient transport, independently of packed products.
        P, Q, H = record['P'], record['Q'], record['H']
        for i in range(7):
            for j in range(7):
                for k in range(7):
                    coefficient = sum(((P[i] >> p) & 1) * ((Q[j] >> q) & 1)
                                      * ((H[p+q] >> k) & 1)
                                      for p in range(7) for q in range(7-p)) % 2
                    assert coefficient == int(i+j == k)
                    tensor_scalars += 1

    methods, dimensions = Counter(), Counter()
    edges = support_transport_cases = hyperplane_counting_cases = 0
    actual_leaf_ranks = reduced_slice_scalars = pencil_pair_cases = 0
    parent_points = []
    for index, node in enumerate(nodes):
        assert node['index'] == index
        dimension, basis, bound = node['dimension'], node['basis'], node['bound']
        assert type(dimension) is int and 2 <= dimension <= 7
        assert len(basis) == gf2_rank(basis) == dimension
        assert all(type(x) is int and 0 < x < 128 for x in basis)
        assert type(bound) is int and bound > 0
        points = [image(basis, z) for z in range(1 << dimension)]
        assert len(set(points)) == 1 << dimension
        parent_points.append(points)
        methods[node['method']] += 1
        dimensions[dimension] += 1
        children = node['children']
        if dimension == 2:
            assert not children and node['method'] in ['point_average', 'square_zero_pencil']
            nonzero = [point for point in points if point]
            values = sorted((point & -point).bit_length()-1 for point in nonzero)
            d, equal_d, e = values
            assert d == equal_d < e
            plane = node['plane']
            assert (plane['d'], plane['e'], plane['reduced_dimension'], plane['difference_rank']) == (d, e, 7-d, 7-e)
            ranks = [gf2_rank(multiplication_columns(point, 7)) for point in nonzero]
            actual_leaf_ranks += 3
            assert sorted(ranks) == sorted([7-d, 7-d, 7-e])
            # Every actual nonzero two-coordinate functional is one on exactly
            # two nonzero plane points; this gives the factor two in averaging.
            for functional in range(4):
                assert sum(bit_dot(functional, point) for point in range(1, 4)) == (2 if functional else 0)
            if node['method'] == 'point_average':
                assert 2*(bound-1) < sum(ranks)
                continue
            n, t = 7-d, 7-e
            assert 2*(e-d) >= n and bound <= n+t
            assert (basis[0] & -basis[0]).bit_length()-1 == d
            assert (basis[1] & -basis[1]).bit_length()-1 == e
            unit, inverse, nilpotent = plane['unit_mask'], plane['unit_inverse'], plane['nilpotent_mask']
            assert unit == basis[0] >> d and unit & 1 and 0 < unit < (1 << n)
            assert 0 < inverse < (1 << n)
            assert polynomial_product(unit, inverse, n) == polynomial_product(inverse, unit, n) == 1
            first = multiplication_columns(unit, n)
            output_map = multiplication_columns(inverse, n)
            second = multiplication_columns(basis[1] >> d, n)
            assert compose_columns(output_map, first) == [1 << j for j in range(n)]
            N = compose_columns(output_map, second)
            assert nilpotent == polynomial_product(basis[1] >> d, inverse, n)
            assert N == multiplication_columns(nilpotent, n)
            assert compose_columns(N, N) == [0]*n and gf2_rank(N) == t
            actual_leaf_ranks += 1
            reduced_slice_scalars += 3*n*n
            minor = [(N[j] >> (e-d)) & ((1 << t)-1) for j in range(t)]
            minor_inverse = plane['minor_inverse_columns']
            assert len(minor_inverse) == t and all(type(x) is int and 0 <= x < 1 << t for x in minor_inverse)
            assert compose_columns(minor, minor_inverse) == compose_columns(minor_inverse, minor) == [1 << j for j in range(t)]
            for pair in range(4):
                alpha, beta = pair & 1, (pair >> 1) & 1
                assert bool(alpha or beta) == bool(alpha or (alpha ^ beta))
                pencil_pair_cases += 1
            continue

        assert node['method'] in ['hyperplane_average', 'injectivity']
        coordinate_point = node.get('coordinate_point', 0)
        expected_labels = list(range(1, 1 << dimension))
        if node['method'] == 'injectivity':
            assert type(coordinate_point) is int and 0 < coordinate_point < 1 << dimension
            actual_point = points[coordinate_point]
            assert actual_point and polynomial_product(actual_point, 1, 7) == actual_point
            expected_labels = [h for h in expected_labels if bit_dot(h, coordinate_point)]
        assert [edge['covector'] for edge in children] == expected_labels
        assert len(children) == len(set(expected_labels))
        point_coordinates = {point: z for z, point in enumerate(points)}
        lower = []
        for edge in children:
            child_index, map_index, h = edge['node'], edge['map'], edge['covector']
            assert type(child_index) is int and 0 <= child_index < index
            assert type(map_index) is int and 0 <= map_index < len(maps)
            child, transport = nodes[child_index], maps[map_index]
            assert child['dimension'] == dimension-1
            image_basis = [image(transport['P'], vector) for vector in child['basis']]
            assert gf2_rank(image_basis) == dimension-1
            assert all(vector in point_coordinates and not bit_dot(point_coordinates[vector], h)
                       for vector in image_basis)
            # Containment plus exact dimension independently proves image=kernel.
            kernel_basis = [image(basis, z) for z in kernel_coordinates(h, dimension)]
            assert gf2_rank(kernel_basis) == dimension-1
            for functional in range(128):
                pulled_back = sum(bit_dot(functional, column) << i
                                  for i, column in enumerate(transport['P']))
                transformed_active = any(bit_dot(pulled_back, vector) for vector in child['basis'])
                original_active = any(bit_dot(functional, vector) for vector in kernel_basis)
                assert transformed_active == original_active
                support_transport_cases += 1
            lower.append(child['bound'])
            edges += 1
        if node['method'] == 'hyperplane_average':
            denominator = (1 << dimension)-2
            assert (bound-1)*denominator < sum(lower)
            for functional in range(1 << dimension):
                count = sum(any(bit_dot(functional, z) for z in kernel_coordinates(h, dimension))
                            for h in expected_labels)
                assert count == (denominator if functional else 0)
                hyperplane_counting_cases += 1
        else:
            assert lower and all(value >= bound-1 for value in lower)

    assert methods == {'point_average': 20, 'square_zero_pencil': 10, 'hyperplane_average': 167, 'injectivity': 3}
    assert edges == 2941 and support_transport_cases == 2941*128
    root = nodes[199]
    assert root['basis'] == [1,2,4,8,16,32,64] and root['dimension'] == 7 and root['bound'] == 16
    endpoint = Counter(nodes[edge['node']]['bound'] for edge in root['children'])
    assert endpoint == {15: 120, 14: 6, 13: 1}
    endpoint_sum = sum(value*count for value, count in endpoint.items())
    assert endpoint_sum == 1897 and endpoint_sum > 126*15
    return {'status': 'INDEPENDENT_ACTUAL_T7_SUPPORT_CERTIFICATE_CHECKS_PASSED',
            'nodes': 200, 'actual_invertible_isotopies': 441, 'child_kernel_transports': edges,
            'methods': dict(methods), 'dimensions': dict(dimensions),
            'both_matrix_inverse_orders_scalar_entries': inverse_scalars,
            'actual_isotopy_tensor_scalar_entries': tensor_scalars,
            'actual_leaf_contraction_rank_checks': actual_leaf_ranks,
            'square_zero_reduced_slice_scalar_entries': reduced_slice_scalars,
            'pencil_interface_active_pair_cases': pencil_pair_cases,
            'complete_actual_covector_support_transport_cases': support_transport_cases,
            'complete_coordinate_hyperplane_double_count_cases': hyperplane_counting_cases,
            'root_child_bound_distribution': dict(endpoint), 'root_weighted_sum': endpoint_sum,
            'universal_mathematical_induction_separately_required': True,
            'closed_lean_rank_endpoint_checked_by_this_program': False,
            'ordinary_rank_lower_bound_or_search_restriction_claimed': False,
            'artifact_sha256': {name: hashlib.sha256((DIRECTORY/name).read_bytes()).hexdigest()
                               for name in ['certificate.json', 'proof.md', 'certificate_semantics.md', 'verify_independent.py']}}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
