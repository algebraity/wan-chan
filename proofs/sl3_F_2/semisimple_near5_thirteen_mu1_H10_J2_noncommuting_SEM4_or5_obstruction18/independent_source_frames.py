"""Direct full original five-column cover and separate physical source readouts."""
from itertools import product, combinations
from collections import Counter
import hashlib


def relation(columns):
    pivots, relations = {}, []
    for i, value in enumerate(columns):
        word = 1 << i
        while value:
            pivot = value.bit_length()-1
            if pivot not in pivots:
                pivots[pivot] = value, word
                break
            row, earlier = pivots[pivot]
            value ^= row
            word ^= earlier
        if not value:
            relations.append(word)
    return relations[0] if len(pivots) == 4 and len(relations) == 1 else None


def audit(G, T, Nx, Wx, section, actual_targets, published):
    census = Counter()
    for B in product(sorted(Nx, reverse=True), repeat=5):
        word = relation(B)
        if word is not None:
            assert word and G.combo(B, word) == 0
            census[word] += 1
    assert census == Counter({word: 20160 for word in range(1, 32)})
    bases, sections = set(), {}
    for B in product(sorted(Nx-{0}, reverse=True), repeat=4):
        if G.rank(B) != 4:
            continue
        bases.add(B)
        fibers = {}
        for d in range(256):
            evaluation = sum(G.dot(b, d) << j for j, b in enumerate(B))
            fibers.setdefault(evaluation, []).append(d)
        assert len(fibers) == 16 and all(len(v) == 16 for v in fibers.values())
        dual_inputs = [max(fibers[1 << j]) for j in range(4)]
        C = tuple(T[64][d] for d in dual_inputs)
        assert G.rank(C) == 4 and G.span(C) == Nx
        sections[B] = C
    records = published['all20160_ordered_physical_Nx_bases_and_full_duals']
    assert len(records) == len(bases) == 20160
    assert {tuple(r['ordered_full_Nx_basis']) for r in records} == bases
    for record in records:
        B = tuple(record['ordered_full_Nx_basis'])
        assert record['constant_original_C_dual_columns'] == list(sections[B])
        for j, d in enumerate(record['full_physical_dual_inputs']):
            assert [G.dot(b, d) for b in B] == [int(i == j) for i in range(4)]
            assert T[64][d] == sections[B][j]
    mx = sum(T[64][u] << (8*i) for i, u in enumerate(G.U))
    outer = {(b, c): sum(c << (8*i) for i in range(8) if b >> i & 1)
             for b in Nx for c in range(256)}

    def constant_C(B, P):
        # Use the LAST supported slot and the largest full-input section,
        # then change gauge to the producer's first-supported zero slot.
        last = max(i for i in range(5) if P >> i & 1)
        others = [i for i in range(5) if i != last]
        base = [0]*5
        base[last] = 255
        for i, c in zip(others, sections[tuple(B[i] for i in others)]):
            base[i] = c ^ (255 if P >> i & 1 else 0)
        first = (P & -P).bit_length()-1
        common = base[first]
        result = [c ^ (common if P >> i & 1 else 0) for i, c in enumerate(base)]
        assert result[first] == 0 and all(G.dot(c, 64) == 0 for c in result)
        return result

    counts = [0]*6
    qcounts = [0]*6
    qstreams = [hashlib.sha256() for _ in range(6)]
    streams = published['all6_complete_same_original_isotropic_pair_readout_streams']
    assert len(streams) == 6
    # Published order is retained only for byte-stream comparison; the
    # complete physical domains above were generated independently.
    targets = []
    for record in actual_targets:
        f, s, Q, n, q_basis = record
        targets.append((f, s, Q-{0}, n, [G.combo(q_basis, word) for word in range(1, 4)]))
    source_stream = hashlib.sha256()
    frame_count = 0
    for record in records:
        ordered = record['ordered_full_Nx_basis']
        for P in range(1, 32):
            first = (P & -P).bit_length()-1
            others = [i for i in range(5) if i != first]
            B = [0]*5
            for i, b in zip(others, ordered):
                B[i] = b
            B[first] = G.combo(B, P ^ (1 << first))
            assert relation(B) == P
            C0 = constant_C(B, P)
            total = 0
            for b, c in zip(B, C0):
                total ^= outer[b, c]
            assert total == mx and G.rank(C0) == 4
            source_stream.update(bytes([P]+B+C0))
            frame_count += 1
            for t, (f, s, Q, n, qs) in enumerate(targets):
                for i, j in combinations(range(5), 2):
                    if B[i] not in Q or B[j] not in Q or B[i] == B[j]:
                        continue
                    current_n = (B[i] if P >> i & 1 else 0) ^ (B[j] if P >> j & 1 else 0)
                    if current_n != n:
                        continue
                    pair_mask = (1 << i) | (1 << j)
                    assert P & pair_mask and P & ~pair_mask
                    words = []
                    for q in qs:
                        d = section[q]
                        word = sum(G.dot(b, d) << h for h, b in enumerate(B))
                        assert word & pair_mask == 0 and G.dot(P, word) == 0
                        assert G.combo(C0, word) == q and T[64][d] == q
                        words.append(word)
                        qcounts[t] += 1
                    qstreams[t].update(bytes([P, i, j]+B+words))
                    counts[t] += 1
    assert frame_count == 624960
    assert source_stream.hexdigest() == published['complete624960_full_original_BI_C0_stream_sha256']
    assert counts == [40320]*6 and qcounts == [120960]*6
    for t, record in enumerate(streams):
        f, s, _, _, _ = targets[t]
        assert record['actual_SEM_s'] == s and record['actual_FLAG_f'] == f
        assert record['all_same_original_source_frame_pair_joins'] == counts[t]
        assert record['all_original_q_readouts'] == qcounts[t]
        assert record['complete_original_frame_pair_word_stream_sha256'] == qstreams[t].hexdigest()
        assert record['shared_common_C_parameter_cancels_by_original_P_word']
    templates = published['all31_full_original_circuit_templates_and_canonical_lifts']
    assert len(templates) == 31 and {r['original_circuit_word'] for r in templates} == set(range(1, 32))
    lift_count = 0
    for record in templates:
        P = record['original_circuit_word']
        B = record['canonical_full_BI_columns']
        first = (P & -P).bit_length()-1
        assert relation(B) == P and record['original_pivot_slot'] == first
        assert record['other_original_slots'] == [i for i in range(5) if i != first]
        assert [B[i] for i in record['other_original_slots']] == [2, 8, 16, 32]
        C0 = constant_C(B, P)
        assert C0 == record['constant_full_CI_columns']
        assert record['arbitrary_full_common_C_parameter_x_value'] == 1
        families = []
        for common in range(256):
            if G.dot(common, 64) == 0:
                continue
            C = [c ^ (common if P >> i & 1 else 0) for i, c in enumerate(C0)]
            total = 0
            for b, c in zip(B, C):
                total ^= outer[b, c]
            assert total == mx and G.rank(C) == 5
            assert sum(G.dot(c, 64) << i for i, c in enumerate(C)) == P
            families.append(C)
        assert families == record['all128_actual_canonical_full_CI_families'] and len(families) == 128
        lift_count += len(families)
    assert lift_count == 3968
    assert published['generic_full_common_C_affine_parameter_is_shared_not_resampled']
    assert published['symbolic_full_C_families'] == 624960*128
    return dict(direct_full_physical_five_tuples=16**5, actual_rank4_original_frames=frame_count,
        all20160_physical_basis_duals_checked=True, last_relation_pivot_and_maximal_full_input_sections=True,
        complete_original_source_matrix_checks=frame_count, original_matrix_scalar_coordinates_per_check=64,
        full_same_C_affine_families_retained_symbolically=79994880,
        explicit_canonical_full_C_lift_families=lift_count, same_original_Is_Q_joins=sum(counts),
        same_original_full_Q_readouts=sum(qcounts), all_source_and_Q_streams_matched=True,
        zero_and_repeated_outside_B_columns_retained=True, arbitrary_GL4_tensor_symmetry_claim=False)
