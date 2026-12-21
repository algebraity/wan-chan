"""Independent original-factor Ann(Q) obstruction and positive equation certificates."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = '71a3aaebaedec0a0c101903345ef99f1ff114d9e2313ca91bb280a782d1d6776'
SOURCE = '853926468f03770d10869768947ee2425edfcd6273f053adbbb7f45d6c123093'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def load(name, p):
    spec = importlib.util.spec_from_file_location(name, p)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module
def dot(a, b): return (a & b).bit_count() % 2
def span(vectors):
    result = {0}
    for v in vectors: result |= {v ^ w for w in tuple(result)}
    return result
def basis(vectors):
    result, current = [], {0}
    for v in sorted(vectors):
        if v not in current:
            result.append(v)
            current |= {v ^ w for w in tuple(current)}
    return result
def rank(vectors):
    pivots = {}
    for v in vectors:
        while v:
            p = v & -v
            if p in pivots: v ^= pivots[p]
            else:
                pivots[p] = v
                break
    return len(pivots)
def xor(vectors):
    result = 0
    for v in vectors: result ^= v
    return result
def contradiction(equations):
    """Lowest-bit row elimination; primary uses highest-bit elimination."""
    pivots = {}
    for i, (row, rhs) in enumerate(equations):
        witness = 1 << i
        while row:
            p = row & -row
            if p in pivots:
                previous, bit, mask = pivots[p]
                row ^= previous; rhs ^= bit; witness ^= mask
            else:
                pivots[p] = row, rhs, witness
                break
        else:
            if rhs: return witness
    raise AssertionError('An independently rebuilt system was consistent')
def certificate_check(equations, witness):
    assert 0 < witness < (1 << len(equations))
    assert xor(row for i, (row, rhs) in enumerate(equations) if witness >> i & 1) == 0
    assert sum(rhs for i, (row, rhs) in enumerate(equations) if witness >> i & 1) % 2 == 1

def main():
    start = time.monotonic()
    before = {n: sha(H/n) for n in ('verify.py','data.json','verification.json','dependency_graph.py')}
    assert before['verify.py'] == SOURCE and before['data.json'] == DATA
    d = read(H/'data.json')
    ap = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    assert sha(ap) == 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
    assert sha(gp) == 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
    A, G = load('independent_AnnQ_actual_tensor', ap), load('independent_AnnQ_dependency_BFS', gp)
    pins, dag = G.independent_graph(d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    rdpath = P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_R_lifts18'
    peerpins = {
        'independent_audit.py': 'b34c4775def80aff5f2398741fbb5002121431d0548f81eb8021c61c9576ba6b',
        'independent_audit.json': '57d6c1b7b5ed87bdffb339d0f2febe667aa30fcd684362650ad5e9e90392aaea'}
    for filename, expected in peerpins.items(): assert sha(rdpath/filename) == expected
    rd = read(rdpath/'data.json')
    frames = rd['all972_complete_original_R_full_lift_families']
    assert len(frames) == 972
    cross = read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
    gs = [g for g in cross['all7840_full_original_S_c_physical_geometries']
          if g['reason'] == 'retained_complete_original_pair_space_and_kernel_domain'
          and g['actual_effective_pair_image_rank'] == 5]
    assert len(gs) == 240
    records = d['all972_positive_full_original_coefficient_inconsistency_certificates']
    assert len(records) == 972 and [r['original_R_frame_index'] for r in records] == list(range(972))
    wb = [1,4,64,128]
    W = span(wb)
    counts, alternate = Counter(), []
    literal_cells = 0; primary_pairings = 0
    for ri, (frame, rec) in enumerate(zip(frames, records)):
        geometry = gs[frame['old_geometry_index']]
        S = span(geometry['full_original_AH_S_basis'])
        L = span(geometry['original_C_L_plane_basis'])
        assert len(S) == 8 and len(L) == 4
        ab = geometry['physical_AnnS_mod_x_basis']
        annS = {u for u in range(256) if all(not dot(s,u) for s in S)}
        annL = {u for u in range(256) if all(not dot(s,u) for s in L)}
        assert len(ab) == 4 and span([64]+ab) == annS and len(annS) == 32
        Q = span(A.image(64,u) for u in annL)
        assert len(Q) == 4 and span(A.image(64,u) for u in annS) == Q
        assert rank(A.image(64,u) for u in ab) == 2
        aq = {z for z in range(256) if all(not dot(q,z) for q in Q)}
        tb = rec['physical_third_AnnQ_basis']
        assert len(tb) == 6 and span(tb) == aq and W <= aq
        assert span(rec['full_original_exceptional_third_image_Q_basis']) == Q
        assert rec['physical_AnnS_mod_x_basis'] == ab and rec['physical_middle_W_basis'] == wb
        aa, bb = frame['full_reconstructed_original_A_R'], frame['full_reconstructed_original_B_R']
        cc = frame['unique_original_C_D_parts']
        assert len(aa) == len(bb) == len(cc) == 6
        assert all(not dot(a,64) and not dot(b,64) for a,b in zip(aa,bb))
        generators = [[mask >> (8*i) & 255 for i in range(6)]
                      for mask in frame['complete_full_C_family_generators48']]
        n = len(generators)
        assert n in (4,8) and n == rec['original_total_parameter_count']
        def rows(third_basis):
            equations, actual_bits, base_bits, variable_bits = [], [], [], [[] for _ in generators]
            for u,v,z in product(ab, wb, third_basis):
                weights = [dot(a,u)*dot(b,v) for a,b in zip(aa,bb)]
                actual = A.tau(u,v,z)
                constant = sum(w*dot(c,z) for w,c in zip(weights,cc)) % 2
                coefficients = [sum(w*dot(c,z) for w,c in zip(weights,g)) % 2 for g in generators]
                equations.append((sum(bit << j for j,bit in enumerate(coefficients)), actual ^ constant))
                actual_bits.append(actual); base_bits.append(constant)
                for j,bit in enumerate(coefficients): variable_bits[j].append(bit)
            return equations, actual_bits, base_bits, variable_bits
        equations, actual_bits, base_bits, variable_bits = rows(tb)
        assert len(equations) == 96
        pack = lambda bits: sum(bit << j for j,bit in enumerate(bits))
        assert pack(actual_bits) == rec['actual_full96_tensor_coefficients']
        assert pack(base_bits) == rec['full_original_R_D_part_tensor']
        assert [pack(bits) for bits in variable_bits] == rec['all_full96_original_C_N_variable_columns']
        assert pack([rhs for row,rhs in equations]) == rec['actual_full96_affine_target']
        witness = rec['positive_nonzero_coefficient_equation_XOR_mask']
        certificate_check(equations,witness)
        assert rec['positive_original_equation_indices'] == [i for i in range(96) if witness >> i & 1]
        assert rec['all_variable_columns_have_zero_certificate_pairing'] and rec['actual_target_has_certificate_pairing_one']
        primary_pairings += n+1; literal_cells += 96
        rc = rank(row for row,rhs in equations)
        ra = rank(row | (rhs << n) for row,rhs in equations)
        assert ra == rc+1
        counts['systems'] += 1; counts['inconsistent'] += 1
        counts[f'variables_{n}'] += 1; counts[f'coefficient_rank_{rc}'] += 1
        # Independently chosen increasing-coordinate third basis and independent witness.
        alternate_basis = basis(aq)
        alt,_,_,_ = rows(alternate_basis)
        assert rank(row for row,rhs in alt) == rc
        assert rank(row | (rhs << n) for row,rhs in alt) == ra
        new_witness = contradiction(alt)
        certificate_check(alt,new_witness)
        alternate.append(dict(original_R_frame_index=ri,
            independent_physical_third_basis=alternate_basis,
            coefficient_rank=rc,augmented_rank=ra,
            positive_independent_equation_XOR_mask=str(new_witness)))
    assert dict(counts) == d['complete_linear_system_census']
    assert counts['variables_8'] == 900 and counts['variables_4'] == 72
    assert primary_pairings == d['direct_positive_certificate_pairing_checks'] == 8460
    bg = read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
    cells = 0
    for tr in bg['all28_actual_simultaneous_transports']:
        fw = tr['full_input_forward_images8']
        assert xor(v for i,v in enumerate(fw) if 64 >> i & 1) == tr['SEM_center']
        for i,j,k in product(range(8),repeat=3):
            assert A.tau(fw[i],fw[j],fw[k]) == A.tau(1<<i,1<<j,1<<k)
            cells += 1
    assert cells == d['actual_transport_coefficients'] == 14336
    for field in ('original_K_third_support_Q_eliminated_only_by_actual_AnnQ_restriction',
        'all_full_original_C_N_lifts_retained','invisible_full_original_A_K_S_and_B_K_N_lifts_unrestricted',
        'selected_B6_excluded','selected_B_point_lower7_with_predecessors'): assert d[field]
    assert not d['whole_P3H5_branch_excluded'] and d['global_rank_claim'] is None
    assert before == {name:sha(H/name) for name in before}
    result = dict(status='INDEPENDENT_FULL_ORIGINAL_SELECTED_B6_ANNQ_OBSTRUCTION_PASS',
        subject_source_sha256=SOURCE,subject_data_sha256=DATA,
        audit_source_sha256=sha(H/'independent_audit.py'),
        complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),
        authenticated_file_pins=len(pins),prerequisite_independent_audit_pins=peerpins,
        all_original_full_R_frames=972,independent_system_census=dict(counts),
        original_physical_coefficient_equations=literal_cells,
        positive_primary_certificate_pairings=primary_pairings,
        independently_rebased_and_eliminated_systems=972,
        all_independent_equation_XOR_witnesses=alternate,
        actual_transport_coefficients=cells,
        exact_exceptional_Q_support_checked_from_actual_middle_x_matrix=True,
        complete_full_C_N_affine_families_used_without_any_A_R_liveness_filter=True,
        no_K_factorization_or_middle_bit_filter_or_alpha_equals_c_assumption=True,
        subject_verifier_not_imported=True,primary_bytes_preserved=True,
        selected_B6_excluded=True,selected_B_point_lower7_with_predecessors=True,
        whole_P3H5_branch_excluded=False,formal_pending=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='all_independent_equation_XOR_witnesses'},indent=2))

if __name__ == '__main__': main()
