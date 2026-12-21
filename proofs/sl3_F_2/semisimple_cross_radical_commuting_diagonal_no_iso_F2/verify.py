"""Clean literal calibration of the full written local commuting-diagonal lemma.

The mathematical proof precedes this source. No exploratory, negative or
accepted-lemma module is imported. Some positive bit arithmetic and the
full normalization routine were copied literally from the authenticated
H9/AH6 verifier (0788eeb60ea9a6405d43ea0aea760e4713cae137a697cdbbbb01580cada0e424).
This provenance is not a runtime dependency or a tensor-rank premise.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]
X = 64
BM = [2, 4, 8, 32, 64, 128, 17, 272]
SPEC_SHA256 = '5e303b044a614997766372a6c8eacad41d3d14cdeda1505439cbacc04c721673'
MATH_REVIEW_SHA256 = 'ef504617d97e9fad15348a35a33d835fd38f18a08f5650126f7495572e36ee9c'

def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    r = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            r ^= b
    return r


def span(bs):
    r = {0}
    for b in bs:
        r |= {x ^ b for x in tuple(r)}
    return r


def reduced(vs):
    p = {}
    for v in vs:
        for j in sorted(p, reverse=True):
            if v >> j & 1:
                v ^= p[j]
        if v:
            j = v.bit_length()-1
            for k in p:
                if p[k] >> j & 1:
                    p[k] ^= v
            p[j] = v
    return tuple(p[j] for j in sorted(p, reverse=True))


def rank(vs):
    return len(reduced(vs))


def rem(v, bs):
    for b in bs:
        if v >> (b.bit_length()-1) & 1:
            v ^= b
    return v


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def subspaces(axes, k):
    for piv in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for word in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for bit, (i, j) in enumerate(free):
                if word >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def mul(a, b):
    r = 0
    for i, j, k in product(range(3), repeat=3):
        r ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return r


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(bm)) for b in bm] for a in bm]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    return table


def full_transports(T):
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    mats = [lin(bm, word) for word in range(256)]
    coord = {m: i for i, m in enumerate(mats)}
    assert len(coord) == 256
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = sum(((cols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        invcols = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = sum(((invcols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        assert mul(g, gi) == mul(gi, g) == 273
        gl.append((g, gi))
    assert len(gl) == 168
    out, trace_cells, dual_cells = [], 0, 0
    for x in range(1, 256):
        if mul(mats[x], mats[x]) != mats[x] or rank(T[x][a] for a in UNITS) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl if mul(mul(g, mats[x]), gi) == mats[X])
        images = [coord[mul(mul(g, mats[a]), gi)] for a in UNITS]
        back = [coord[mul(mul(gi, mats[a]), g)] for a in UNITS]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[a] for a in UNITS]
        assert lin(images, x) == X and all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(T[x][a] for a in UNITS)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[UNITS[i]][UNITS[j]], UNITS[k])
            trace_cells += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dual_cells += 1
        out.append(dict(actual_semisimple_center=x, full_input_images=images,
                        full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(out) == 28 and (trace_cells, dual_cells) == (14336, 57344)
    return out, trace_cells, dual_cells



def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def kernel_of_columns(columns):
    # Tagged elimination preserves a literal relation among original columns.
    pivots, relations = {}, []
    for i, column in enumerate(columns):
        tag = 1 << i
        while column:
            p = column.bit_length()-1
            if p in pivots:
                column ^= pivots[p][0]
                tag ^= pivots[p][1]
            else:
                pivots[p] = (column, tag)
                break
        if not column:
            assert tag and not lin(columns, tag)
            relations.append(tag)
    assert rank(relations) == len(relations) == len(columns)-len(pivots)
    return relations


def row_consequence_certificate(rows, target):
    # A positive coefficient vector, checked against the literal full rows.
    pivots = {}
    for i, row in enumerate(rows):
        tag = 1 << i
        for p in sorted(pivots, reverse=True):
            if row >> p & 1:
                row ^= pivots[p][0]
                tag ^= pivots[p][1]
        if row:
            pivots[row.bit_length()-1] = (row, tag)
    remaining, tag = target, 0
    for p in sorted(pivots, reverse=True):
        if remaining >> p & 1:
            remaining ^= pivots[p][0]
            tag ^= pivots[p][1]
    assert not remaining and lin(rows, tag) == target
    return dict(target_equation_row=target,
                original_constraint_row_combination=tag,
                literal_combination_equals_target=True)


def literal_map_system(brackets, target_basis):
    width = len(target_basis)
    assert rank(target_basis) == width
    pairs = list(combinations(range(4), 2))
    def constraints(word):
        images = [lin(target_basis, (word >> (width*i)) & ((1 << width)-1))
                  for i in range(4)]
        coefficients = [brackets[WB[i]][images[i]] for i in range(4)]
        coefficients += [brackets[WB[i]][images[j]] ^ brackets[WB[j]][images[i]]
                         for i, j in pairs]
        return sum(c << (8*i) for i, c in enumerate(coefficients))
    columns = [constraints(1 << i) for i in range(4*width)]
    rows = [sum(((column >> bit) & 1) << j for j, column in enumerate(columns))
            for bit in range(80)]
    kernel = kernel_of_columns(columns)
    assert all(not constraints(k) for k in kernel)
    # Ten bilinear identities, not just four isolated diagonal evaluations.
    # They imply the diagonal identity at every binary point of W.
    for k in kernel:
        images = [lin(target_basis, (k >> (width*i)) & ((1 << width)-1))
                  for i in range(4)]
        assert all(not brackets[lin(WB, word)][lin(images, word)] for word in range(16))
    return dict(source_physical_basis=WB, target_physical_basis=list(target_basis),
                variable_count=4*width,
                diagonal_source_basis_indices=list(range(4)),
                polarized_source_basis_pairs=[list(p) for p in pairs],
                exact_full80_equation_columns=columns,
                exact_full80_equation_rows=rows,
                exact_kernel_basis_in_original_variables=kernel,
                exact_constraint_rank=4*width-len(kernel),
                exact_kernel_dimension=len(kernel))


def compute():
    assert sha(HERE/'README.md') == SPEC_SHA256
    assert sha(HERE/'SECOND_MATHEMATICAL_REVIEW.md') == MATH_REVIEW_SHA256
    T = actual()
    mats = [lin(BM, v) for v in range(256)]
    coords = {m: v for v, m in enumerate(mats)}
    assert len(coords) == 256 and all(not trace(m) for m in mats)
    gram = [sum(trace(mul(a, b)) << j for j, b in enumerate(BM)) for a in BM]
    assert rank(gram) == 8
    assert all(dot(gram[i], UNITS[j]) == dot(gram[j], UNITS[i])
               for i, j in product(range(8), repeat=2))
    # Distinguish actual vector commutators from coordinate covector outputs.
    brackets = [[coords[mul(mats[a], mats[b]) ^ mul(mats[b], mats[a])]
                 for b in range(256)] for a in range(256)]
    assert all(lin(gram, brackets[a][b]) == T[a][b]
               for a, b in product(range(256), repeat=2))
    W, N = span(WB), span(NB)
    assert len(W) == len(N) == 16 and W & N == {0}
    assert {w ^ n for w, n in product(W, N)} == set(range(256))
    assert {v for v in range(256) if not brackets[X][v]} == W
    assert {brackets[X][v] for v in range(256)} == N
    assert all(brackets[X][n] == n for n in N)
    assert all(brackets[u][v] in W for u, v in product(W, W))
    center = [w for w in sorted(W) if all(not brackets[w][u] for u in W)]
    assert center == [0, X]
    blocks = []
    for a in range(16):
        z = sum(((a >> (2*i+j)) & 1) << (3*i+j)
                for i, j in product(range(2), repeat=2))
        tr2 = (a ^ (a >> 3)) & 1
        z ^= tr2 << 8
        assert z in coords and coords[z] in W
        blocks.append(dict(Mat2_word=a, full_trace_zero_3x3_matrix=z,
                           actual_sl3_coordinate=coords[z]))
    assert {r['actual_sl3_coordinate'] for r in blocks} == W
    # Stronger unrestricted-target calibration: every diagonal-commuting
    # f:W->V maps the central x into the line spanned by x.
    universal = literal_map_system(brackets, UNITS)
    certificates = []
    for bit in range(8):
        if bit == 6:
            continue
        certificate = row_consequence_certificate(
            universal['exact_full80_equation_rows'], 1 << (8*2+bit))
        certificate['actual_f_x_coordinate_index'] = bit
        certificates.append(certificate)
    for k in universal['exact_kernel_basis_in_original_variables']:
        fx = (k >> 16) & 255
        assert fx in {0, X}
    universal['positive_row_certificates_for_all7_coordinates_outside_span_x'] = certificates
    universal['every_kernel_map_sends_x_into_span_x'] = True
    sem = [v for v in range(1, 256)
           if mul(mats[v], mats[v]) == mats[v] and rank(T[v][u] for u in UNITS) == 4]
    assert len(sem) == 28
    commuting, records, histogram = [], [], Counter()
    for y in sem:
        Wy = reduced(v for v in range(256) if not brackets[y][v])
        assert len(Wy) == 4 and span(Wy) == ann(T[y][u] for u in UNITS)
        if not brackets[X][y]:
            assert X in span(Wy)
            commuting.append(y)
            continue
        assert X not in span(Wy)
        system = literal_map_system(brackets, Wy)
        kill_certificates = []
        # x is the third physical source basis vector. Each of its four
        # independent target coordinates must vanish as a row consequence.
        for bit in range(4):
            c = row_consequence_certificate(system['exact_full80_equation_rows'],
                                            1 << (4*2+bit))
            c['actual_f_x_target_basis_index'] = bit
            kill_certificates.append(c)
        max_rank = 0
        kernel_hist = Counter()
        for word in sorted(span(system['exact_kernel_basis_in_original_variables'])):
            images = [lin(Wy, (word >> (4*i)) & 15) for i in range(4)]
            assert not images[2]
            assert all(not brackets[lin(WB, code)][lin(images, code)] for code in range(16))
            r = rank(images)
            assert r <= 3
            max_rank = max(max_rank, r)
            kernel_hist[str(r)] += 1
        record = dict(actual_noncommuting_semisimple_y=y,
                      positive_actual_commutator_x_y=brackets[X][y],
                      actual_Wy_basis=list(Wy), x_not_in_Wy=True,
                      literal_same_source_target_map_system=system,
                      all4_positive_row_certificates_for_f_x_zero=kill_certificates,
                      complete_kernel_map_count=sum(kernel_hist.values()),
                      complete_kernel_map_rank_histogram=dict(kernel_hist),
                      maximal_kernel_map_rank=max_rank,
                      every_kernel_map_kills_x=True, injective_map_exists=False)
        records.append(record)
        histogram[str(system['exact_kernel_dimension'])] += 1
    assert len(commuting) == 7 and len(records) == 21
    transport, tc, dc = full_transports(T)
    # Explicitly carry the local center, off-block action and every target
    # back through the full input map; covariance acts on the dual separately.
    transported_pairs = 0
    for t in transport:
        image, back = t['full_input_images'], t['full_inverse_input_images']
        xx = t['actual_semisimple_center']
        ww, nn = [lin(back, w) for w in WB], [lin(back, n) for n in NB]
        assert all(brackets[xx][w] == 0 for w in ww)
        assert all(brackets[xx][n] == n for n in nn)
        assert rank(ww+nn) == 8
        assert all(lin(image, brackets[lin(back, a)][lin(back, b)]) == brackets[a][b]
                   for a, b in product(UNITS, repeat=2))
        targets = []
        for record in records:
            y = record['actual_noncommuting_semisimple_y']
            yy = lin(back, y)
            wy = [lin(back, w) for w in record['actual_Wy_basis']]
            assert brackets[xx][yy] and xx not in span(wy)
            assert all(not brackets[yy][w] for w in wy)
            targets.append(dict(original_noncommuting_semisimple_y=yy,
                                canonical_noncommuting_semisimple_y=y,
                                full_inverse_transported_Wy_basis=wy))
            transported_pairs += 1
        t['full_inverse_transported_Wx_basis'] = ww
        t['full_inverse_transported_Nx_basis'] = nn
        t['all21_original_noncommuting_semisimple_targets'] = targets
    assert transported_pairs == 588
    mode_checks = 0
    for perm in permutations(range(3)):
        for a, b, c in product(UNITS, repeat=3):
            args = [a, b, c]
            assert dot(T[a][b], c) == dot(T[args[perm[0]]][args[perm[1]]], args[perm[2]])
            mode_checks += 1
    assert mode_checks == 3072
    out = dict(schema_version=1,
        scope='local diagonal-commuting maps from canonical semisimple centralizer; no tensor-rank conclusion',
        literal_matrix_basis=BM, actual_trace_Gram_rows=gram,
        actual_trace_Gram_rank=8, actual_all65536_commutators_trace_calibrated=True,
        actual_Wx_basis=WB, actual_Nx_basis=NB,
        actual_Wx_Nx_direct_sum=True, actual_ad_x_image_basis=NB,
        actual_ad_x_identity_on_Nx=True, actual_Wx_Lie_closed=True,
        actual_Wx_center=center, all16_Mat2_trace_zero_block_identifications=blocks,
        unrestricted32_variable_Wx_to_V_map_system=universal,
        actual_all28_semisimple_points=sem, all7_commuting_semisimple_points=commuting,
        all21_noncommuting_semisimple_target_map_systems=records,
        target_kernel_dimension_histogram=dict(histogram),
        all28_actual_input_inverse_covector_transports=transport,
        actual_trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
        full_original_semisimple_noncommuting_pairs=transported_pairs,
        all6_whole_original_mode_permutations=[list(p) for p in permutations(range(3))],
        actual_whole_mode_symmetry_coefficients=mode_checks,
        arbitrary_target_subspace_not_containing_x_covered_by_unrestricted_system=True,
        conditional_same_ten_column_application_has_full_written_dimension_proof=True,
        conditional_binary_square_to_linear_step_not_extended=True,
        negative_mathematical_predecessors=[], immutable_dependencies={},
        local_no_injective_diagonal_commuting_map_to_target_without_x=True,
        mathematical_local_char2_field_proof_in_specification=True,
        finite_calibration_field='F2', actual_Lean_pending=True,
        H10_or_whole_mu1_exclusion_claimed=False, formal_pending=True,
        production_admitted=False, solver_calls=0,
        global_rank_claim=None, extension_field_rank_claim=None,
        global_certified_interval=[18,19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--preflight', action='store_true')
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    assert not (args.preflight and args.freeze)
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == json.loads((HERE/'data.json').read_text())
    result = dict(
        status='EXPLORATORY_PREFLIGHT_ONLY' if args.preflight else 'LOCAL_COMMUTING_DIAGONAL_NO_INJECTIVE_MAP_CALIBRATION_PASS',
        source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=SPEC_SHA256,
        separate_mathematical_review_sha256=MATH_REVIEW_SHA256,
        data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
        universal_map_variables=32, universal_constraint_rank=data['unrestricted32_variable_Wx_to_V_map_system']['exact_constraint_rank'],
        universal_kernel_dimension=data['unrestricted32_variable_Wx_to_V_map_system']['exact_kernel_dimension'],
        positive_universal_row_certificates=7,
        canonical_noncommuting_semisimple_targets=21,
        target_kernel_dimension_histogram=data['target_kernel_dimension_histogram'],
        full_original_semisimple_noncommuting_pairs=588,
        actual_trace_Gram_rank=8, actual_full_transports=28,
        formal_pending=True, production_admitted=False,
        H10_or_global_rank_claim=False, seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
