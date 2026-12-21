"""Count-independent |G|<=5 implies full original AH rank at least five.

The full README and separate mathematical review precede this source. Only
unconditional S4 geometry/proper-span witnesses are taken from the H7/b3
calibration. Its H7 tensor-negative conclusion is not an input theorem.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from functools import cache
import argparse
import hashlib
import importlib.util
import json
import re
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
GEOMETRY = 'semisimple_near5_thirteen_mu1_H7_Hrank4_middle_rank3_obstruction18'
FILES = ['data.json', 'verify.py', 'README.md', 'independent_audit.py', 'independent_audit.json']
GEOMETRY_PINS = ['61c55d6b7539eccdc15ab48911aae8213294d31a7ff0de71730962deac6b8a93',
                 '8e7006b688d589ff5ca425873b35e92eabe774894dcc2a1111a0b059746abcbe',
                 '7ab2d126991d49576c7775145324129830000ab5ef505f33f0dfe65c91bd56a4',
                 'c03ce3823a2ddae1bf53fb56af2a571331bd8602348bb1f9ea713693cea4dbce',
                 'e8adaf07c085ddeedce78d4284304f87ecb07d3bf4da566fd5a1f7e2ee1174ce']
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
PINS = {
    ACTUAL: '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef',
    'lean/Sl3Rank/LowerBound.lean': '80af29320779668965f925c229bc98d43b38b4e766aa8b2dcf809074e01b19fd',
    'lean/Sl3Rank/Finite.lean': 'fe496f0efdf4c35c212177b5b989641114c1bc5f490ab478e6b6eb7cc5ae9c90',
    'lean/Sl3Rank/FiniteData.lean': 'd4418151d7aa7ed4058b8bd20aad5824a0617ecf4613173d641295d7562870a7',
    'lean/Sl3Rank/Sat/CentralizerSound.lean': '1bfc2a220b67c026eaa41a46b8e8038b19a107af7ee908f003b2f654bb9080a4',
    'lean/Sl3Rank/Sat/CentralizerCert.lean': '2be697e6ac1f5455c30ea4c8fff55b62eee363f771eaef5b72b58e32eb3ccd58',
    'lean/Sl3Rank/Sat/CentralizerGlue.lean': '0392fa44bbe0fc834a2bdd23ded9cce0630cffa3f9484a311f1e733314d57a83',
    'lean/Sl3Rank/Sat/Centralizer.lean': '77f3c9245c7b9916a565579d753f4a819c662ce5b3fa51cd9d3787d05cdf155e',
    'lean/certs/H1.lrat': '394b327567fa01ce63aae4b6b61f9a5e9fb892c11b5d717a3f6e691f690b3cb7',
}
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(n, p):
    s = importlib.util.spec_from_file_location(n, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, w):
    a = 0
    for i, b in enumerate(bs):
        if w >> i & 1:
            a ^= b
    return a


def span(bs):
    s = {0}
    for v in bs:
        s |= {w ^ v for w in tuple(s)}
    return s


def pivots(vs):
    p = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in p:
                v ^= p[k]
            else:
                p[k] = v
                break
    return p


def rank(vs):
    return len(pivots(vs))


def rem(v, p):
    for k in sorted(p, reverse=True):
        if v >> k & 1:
            v ^= p[k]
    return v


def physical(space, start=()):
    bs = list(start)
    old = span(bs)
    for v in sorted(space):
        if v not in old:
            bs.append(v)
            old = span(bs)
    assert old == set(space)
    return bs


def subspaces(axes, d):
    for ps in combinations(range(len(axes)), d):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, len(axes)) if j not in ps]
        for z in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for bit, (i, j) in enumerate(free):
                if z >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, r) for r in rows]


def positive_six_minor(rows):
    chosen, inds = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            chosen.append(row)
            inds.append(i)
        if len(chosen) == 6:
            break
    assert len(chosen) == 6
    cs = sorted(pivots(chosen))
    literal = [sum(((r >> c) & 1) << j for j, c in enumerate(cs)) for r in chosen]
    assert len(cs) == rank(literal) == 6
    return dict(actual_slice_indices=inds, actual_matrix_coordinate_indices=cs,
                literal_six_by_six_rows=literal, determinant_F2=1)


def compute():
    pins = dict(PINS)
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for f, h in zip(FILES, GEOMETRY_PINS):
        pins[f'proofs/sl3_F_2/{GEOMETRY}/{f}'] = h
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    geo = read(HERE.parent/GEOMETRY/'data.json')
    receipt = read(HERE.parent/GEOMETRY/'independent_audit.json')
    assert receipt['status'].endswith('PASS')
    assert receipt['subject_source_sha256'] == GEOMETRY_PINS[1]
    assert receipt['subject_data_sha256'] == GEOMETRY_PINS[0]
    assert receipt['audit_source_sha256'] == GEOMETRY_PINS[3]
    assert geo['negative_mathematical_predecessors'] == []
    for path, h in geo['immutable_unconditional_geometry_sources'].items():
        assert sha(ROOT/path) == h
        assert path not in pins or pins[path] == h
        pins[path] = h
    A = load('G_at_most5_actual_trace_only', ROOT/ACTUAL)
    W, N = span(WB), span(NB)
    assert A.radical(X) == W and rank(A.rows(X)) == 4
    primitive = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
                  for j in range(8)] for i in range(8)]
    @cache
    def T(a, b):
        return lin([lin(row, b) for row in primitive], a)
    # The exact existing intrinsic lower bound is a FIRST-W theorem. Its
    # reduced H1 table is matched literally, independent of completion13.
    text = (ROOT/'lean/Sl3Rank/FiniteData.lean').read_text()
    def lean_list(name):
        m = re.search(r'def '+name+r'\s*:[^\n]*? := (\[[^\n]+\])', text)
        assert m, name
        return json.loads(m.group(1))
    w = lean_list('wBasisH1')
    u = lean_list('uIdxH1')
    old = lean_list('sTabH1')
    actual_reduced = [[sum(dot(T(a, 1 << j), 1 << k) << t for t, k in enumerate(u))
                       for j in u] for a in w]
    assert w == WB and u == [0, 1, 2, 3, 4, 5, 7] and actual_reduced == old
    assert span(w) == W
    firstW = [[T(a, 1 << j) for j in range(8)] for a in WB]
    lower = (ROOT/'lean/Sl3Rank/LowerBound.lean').read_text()
    assert 'theorem rrank_radical_H1 : 12 ≤ tau.rrank (radical tau (Bits.vec 8 64)) ⊤ ⊤' in lower
    assert '(twelve_le_rank_of_unsat sTabH1 symOK_H1 radOK_H1 unsat_H1).trans rank_S_H1_le' in lower
    intrinsic = dict(canonical_actual_center=X, actual_first_radical_basis=WB,
                     existing_intrinsic_theorem='Sl3Rank.Sl3.rrank_radical_H1',
                     existing_all_rank4_transport_theorem='Sl3Rank.Sl3.rrank_radical_ge_12',
                     existing_reduced_tensor_lower_theorem='Sl3Rank.Sat.twelve_le_rank_of_unsat',
                     existing_actual_restriction_map_theorem='Sl3Rank.Sl3.rank_S_H1_le',
                     exact_intrinsic_ordinary_lower_bound=12,
                     full_actual_firstW_tensor_slices=firstW,
                     exact_existing_H1_reduced_middle_third_indices=u,
                     all196_actual_H1_reduced_tensor_coefficients=actual_reduced,
                     H1_LRAT_and_accepted_native_checker_source_authenticated=True,
                     existing_intrinsic_bound_inherited_not_reproved=True,
                     completion_live13_theorem_used=False, intrinsic_rank13_claim=False)

    source_domain = {tuple(sorted(span(r['full_original_AH_S_basis']))): r
                     for r in geo['all11811_actual_original_S4_domains']}
    assert len(source_domain) == 11811
    R1 = sorted(sum(b << (4*i) for i in range(3) if a >> i & 1)
                for a in range(1, 8) for b in range(1, 16))
    cases, census, cells, lines, positive_pairings = [], Counter(), 0, 0, 0
    for S in subspaces([1, 2, 4, 8, 16, 32, 128], 4):
        key = tuple(sorted(span(S)))
        assert key in source_domain
        old = source_domain.pop(key)
        annS = {v for v in range(256) if all(not dot(a, v) for a in S)}
        ab = physical(annS, [X])[1:]
        assert ab == old['physical_AnnS_mod_x_basis'] and len(ab) == 3
        cols = [sum(dot(T(a, w), 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        assert cols == old['all8_actual_full_third_slice_matrices']
        j = rank(cols)
        assert j == old['actual_J_dimension']
        cells += 96
        rec = dict(full_original_S4_basis=S, physical_AnnS_mod_x_basis=ab,
                   all8_actual_full_third_slice_matrices=cols, actual_image_dimension=j,
                   unconditional_geometric_source_index=old['actual_S4_index'])
        if j >= 6:
            rec['unconditional_at_most5_product_route'] = 'ACTUAL_IMAGE_DIMENSION_AT_LEAST6'
            rec['positive_actual_six_minor'] = positive_six_minor(cols)
            census['ACTUAL_DIMENSION_GE6'] += 1
        elif j in (4, 5):
            jp = pivots(cols)
            inside = [p for p in R1 if not rem(p, jp)]
            assert inside == old['all_rankone_points_in_actual_J'] and rank(inside) < j
            f, target = old['positive_J_not_generated']
            assert target in span(cols) and dot(f, target) and all(not dot(f, p) for p in inside)
            rec['all_actual_rankone_points_inside_image'] = inside
            rec['positive_actual_image_not_generated'] = [f, target]
            positive_pairings += len(inside)+1
            if j == 5:
                rec['unconditional_at_most5_product_route'] = 'ACTUAL_J5_NOT_RANKONE_GENERATED'
                census['J5_NOT_GENERATED'] += 1
            else:
                groups = defaultdict(list)
                for p in R1:
                    q = rem(p, jp)
                    if q:
                        groups[q].append(p)
                expected = {tuple(sorted(span(cols+[q]))): inside+ps for q, ps in groups.items()}
                controls = []
                for line in old['all_occupied_quotient_line_tests']:
                    q = line['quotient_direction']
                    keyE = tuple(sorted(span(cols+[q])))
                    assert keyE in expected
                    points = expected.pop(keyE)
                    assert sorted(points) == sorted(line['all_actual_rankone_points'])
                    assert len(keyE) == 32 and rank(points) < 5 and not line['rankone_generated']
                    f, target = line['positive_functional_and_target']
                    assert target in keyE and dot(f, target) and all(not dot(f, p) for p in points)
                    controls.append(dict(provided_five_space_basis=cols+[q],
                                         all_actual_rankone_points=sorted(points),
                                         positive_actual_proper_span_functional=f, actual_target=target))
                    positive_pairings += len(points)+1
                assert not expected and len(controls) == len(groups)
                rec['all_occupied_quotient_extensions_and_positive_witnesses'] = controls
                rec['empty_quotient_directions_have_no_rankone_generator'] = (1 << (12-j))-1-len(groups)
                rec['unconditional_at_most5_product_route'] = 'ACTUAL_J4_HAS_NO_GENERATED_FIVE_EXTENSION'
                lines += len(controls)
                census['J4_MINIMUM_AT_LEAST6'] += 1
        else:
            assert j == 3 and span(S) == N
            rec['unconditional_at_most5_product_route'] = 'UNIQUE_PHYSICAL_S4_IS_N'
            census['UNIQUE_S4_N'] += 1
        cases.append(rec)
    assert not source_domain and len(cases) == 11811 and cells == 1133856
    assert census == {'ACTUAL_DIMENSION_GE6': 11469, 'J5_NOT_GENERATED': 312,
                      'J4_MINIMUM_AT_LEAST6': 29, 'UNIQUE_S4_N': 1}
    assert lines == 2166
    # Every H first covector in a subspace of N kills first W. This is the
    # actual original-H implication, not a replacement of the decomposition.
    insideN = []
    for dim in range(5):
        for S0 in subspaces(NB, dim):
            assert all(not dot(a, w) for a in S0 for w in W)
            insideN.append(dict(possible_original_AH_basis_inside_N=S0,
                                full_original_AH_rank=dim, original_H_first_W_zero=True))
    assert len(insideN) == 67
    supports = []
    for g in range(6):
        for gg in combinations(range(5, 18), g):
            hh = sorted(set(range(5, 18))-set(gg))
            assert len(hh) == 13-g and 5+g <= 10 < 12
            supports.append(dict(original_G=list(gg), original_H=hh, original_I=list(range(5)),
                                 firstW_remaining_original_slots=list(range(5))+list(gg),
                                 firstW_original_term_upper=5+g, inherited_firstW_rank_lower=12))
    assert len(supports) == 2380
    circuits = []
    digest = hashlib.sha256()
    joins = 0
    for pp in range(1, 32):
        last = pp.bit_length()-1
        bs = [0]*5
        for i, n in zip([i for i in range(5) if i != last], NB):
            bs[i] = n
        bs[last] = lin(bs, pp ^ (1 << last))
        assert rank(bs) == 4 and [z for z in range(32) if not lin(bs, z)] == [0, pp]
        circuits.append(dict(original_P_word=pp, full_original_B_I=bs))
        for rec in supports:
            assert set(rec['original_G']) | set(rec['original_H']) == set(range(5, 18))
            assert not set(rec['original_G']) & set(rec['original_H'])
            digest.update(bytes([pp]+rec['original_G']+[255]+rec['original_H']))
            joins += 1
    assert joins == 73780
    transports = geo['all28_actual_full_input_inverse_and_covector_transports']
    trace_cells = dual_cells = 0
    for r in transports:
        x, images, inverse, dual = (r[k] for k in ['actual_semisimple_center', 'full_input_images',
                                                   'full_inverse_input_images', 'full_original_covector_images'])
        assert A.mul(A.mat(x), A.mat(x)) == A.mat(x) and rank(A.rows(x)) == 4
        assert rank(images) == rank(inverse) == 8 and lin(images, x) == X
        assert {lin(images, w) for w in A.radical(x)} == W
        assert all(lin(inverse, lin(images, v)) == v for v in range(256))
        for a in range(256):
            for i in range(8):
                assert dot(lin(dual, a), images[i]) == dot(a, 1 << i)
                dual_cells += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(images[i], images[j], images[k]) == A.tr(1 << i, 1 << j, 1 << k)
            trace_cells += 1
    assert len(transports) == 28 and trace_cells == 14336 and dual_cells == 57344
    modes = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == A.tr(*abc)
            modes += 1
    assert modes == 3072
    conditional_h8 = [[s, b] for s, b in product(range(5, 9), range(3, 5)) if s+b <= 8]
    assert conditional_h8 == [[5, 3]]
    graph = load('G_le5_AH_lower_full_provenance', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Count-independent precise ordinary binary mu1 original G<=5 implies full original AH rank>=5, every H count and P.',
               source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, unconditional_calibration_package=GEOMETRY,
               negative_mathematical_predecessors=[],
               only_unconditional_actual_domain_and_positive_prefix_witnesses_used=True,
               H7_tensor_negative_conclusion_or_H7_count_premise_used=False,
               precise_existing_intrinsic12_interface=intrinsic,
               all11811_actual_S4_restrictions_and_unconditional_generated_space_controls=cases,
               exact_count_independent_S4_prefix_census=dict(census),
               literal_actual_S4_interface_coefficients=cells,
               all2166_occupied_J4_five_space_positive_tests=lines,
               direct_positive_proper_span_pairings=positive_pairings,
               all67_possible_original_AH_subspaces_inside_N_and_firstW_annihilation=insideN,
               all2380_original_G_at_most5_H_complement_and_intrinsic_rank12_count_maps=supports,
               all31_original_outside_P_circuit_calibrations=circuits,
               all73780_exact_original_P_support_role_joins=joins,
               exact_original_P_support_role_stream_sha256=digest.hexdigest(),
               all28_actual_full_input_inverse_and_covector_transports=transports,
               actual_trace_transport_coefficients=trace_cells, full_dual_covector_pairings=dual_cells,
               all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
               actual_whole_mode_symmetry_coefficients=modes,
               all_original_zero_repeated_products_and_full_hidden_third_lifts_retained=True,
               original_G_at_most5_forces_full_original_AH_rank_lower=5,
               count_specific_H_negative_theorem_used=False,
               conditional_H8_rank_pair_if_same_original_middle_rank_at_least3=conditional_h8,
               actual_H8_or_general_mu1_excluded=False,
               selected_own_B_point_lower_bound=None, other_C_lower10_claim=False,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               intrinsic_rank12_inherited_actual_theorem_not_newly_reproved=True,
               intrinsic_SEM_restriction_rank13_claim=False,
               global_rank_claim=None, extension_field_rank_claim=None, global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    ap.add_argument('--preflight', action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='COUNT_INDEPENDENT_PRECISE_MU1_G_AT_MOST5_FULL_AH_RANK_GE5_PASS',
                  source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  actual_S4_domains=11811, literal_actual_S4_coefficients=1133856,
                  actual_dimension6_positive_minors=11469, J5_proper_span_witnesses=312,
                  J4_domains=29, complete_J4_occupied_line_witnesses=2166,
                  unique_allowed_S4_is_N=True, actual_H1_reduced_coefficients=196,
                  intrinsic_firstW_lower12_inherited=True, completion13_used=False,
                  original_support_count_controls=2380, original_P_support_joins=73780,
                  full_original_AH_rank_lower_for_G_le5=5,
                  any_H7_count_negative_used=False, H8_or_global_excluded=False,
                  formal_pending=True, production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
