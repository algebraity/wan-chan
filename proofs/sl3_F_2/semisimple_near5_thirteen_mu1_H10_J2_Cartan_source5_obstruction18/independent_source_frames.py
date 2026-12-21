"""Direct full five-column physical cover and independent affine sections."""
from itertools import product
from collections import Counter
import hashlib


def relation(columns):
    pivots, relations = {}, []
    for i, v in enumerate(columns):
        word = 1 << i
        while v:
            k = (v & -v).bit_length()-1
            if k in pivots:
                row, mask = pivots[k]
                v ^= row
                word ^= mask
            else:
                pivots[k] = (v, word)
                break
        if not v:
            relations.append(word)
    return relations[0] if len(pivots)==4 and len(relations)==1 else None


def audit(G, T, Nx, W, section, published):
    # This enumerates every physical five-tuple, rather than assuming that a
    # basis parametrization covers all original zero/repeated-column cases.
    census = Counter()
    for B in product(sorted(Nx,reverse=True),repeat=5):
        p = relation(B)
        if p is not None:
            assert p and not G.combo(B,p)
            census[p] += 1
    assert sum(census.values())==624960 and census==Counter({p:20160 for p in range(1,32)})
    bases, sections = set(), {}
    for bs in product(sorted(Nx-{0},reverse=True),repeat=4):
        if G.rank(bs)!=4:
            continue
        bases.add(bs)
        dual = {sum(G.dot(b,d)<<i for i,b in enumerate(bs)):d for d in Nx}
        assert len(dual)==16
        # Every full-input fiber is its original physical d+W. Use the
        # maximum such input, differing from the subject's minimum section.
        ds = [max(d ^ w for w in W) for d in [dual[1<<i] for i in range(4)]]
        cs = tuple(T[64][v] for v in ds)
        assert all([G.dot(b,v) for b in bs]==[int(j==i) for j in range(4)] for i,v in enumerate(ds))
        sections[bs] = cs
    assert len(bases)==20160
    rows=published['all20160_actual_ordered_Nx_bases_with_physical_duals']
    assert len(rows)==len({tuple(r['ordered_full_Nx_B_basis']) for r in rows})==20160
    assert {tuple(r['ordered_full_Nx_B_basis']) for r in rows}==bases
    for r in rows:
        b=tuple(r['ordered_full_Nx_B_basis'])
        assert tuple(r['actual_source_dual_output_columns'])==sections[b]
        for i,d in enumerate(r['physical_source_dual_inputs']):
            assert [G.dot(v,d) for v in b]==[int(j==i) for j in range(4)]
            assert T[64][d]==sections[b][i]
    odd=[c for c in range(256) if G.dot(c,64)]
    assert published['all128_full_common_C_parameters']==odd and len(odd)==128
    assert published['canonical_full_lift_parameter']==64
    mx=sum(T[64][u]<<(8*i) for i,u in enumerate(G.U))
    outer={(b,c):sum(c<<(8*i) for i in range(8) if b>>i&1) for b in Nx for c in range(256)}
    stream=hashlib.sha256()
    frame_count=essential=0
    # The retained published order is used only for its byte-stream codec.
    # The mathematical domain above is direct, descending and independent.
    for r in rows:
        bs=r['ordered_full_Nx_B_basis']
        for p in range(1,32):
            cp=(p&-p).bit_length()-1
            others=[i for i in range(5) if i!=cp]
            B=[0]*5
            for i,b in zip(others,bs):B[i]=b
            B[cp]=G.combo(B,p^(1<<cp))
            assert relation(B)==p
            # Derive a different section from the last supported coordinate.
            lp=max(i for i in range(5) if p>>i&1)
            lo=[i for i in range(5) if i!=lp]
            cs=sections[tuple(B[i] for i in lo)]
            base=[0]*5;base[lp]=255
            for i,c in zip(lo,cs):base[i]=c^(255 if p>>i&1 else 0)
            delta=base[cp]^64
            C=[c^(delta if p>>i&1 else 0) for i,c in enumerate(base)]
            assert C[cp]==64 and sum(G.dot(c,64)<<i for i,c in enumerate(C))==p
            total=0
            for b,c in zip(B,C):total ^= outer[b,c]
            assert total==mx and G.rank(C)==5
            for i in range(5):
                if p>>i&1:
                    continue
                c=C[i]
                assert [G.dot(b,section[c]) for b in B]==[int(j==i) for j in range(5)]
                assert T[64][section[c]]==c
                essential += 1
            # The full homogeneous output kernel is exactly <p> in every
            # original coordinate; C -> C+p*lambda is complete. Its matrix
            # coefficient is B(p)=0, and lambda(x)=0 keeps the original word.
            assert not G.combo(B,p) and G.rank(B)==4
            stream.update(bytes(B+C));frame_count += 1
    assert frame_count==624960 and essential==1512000
    assert stream.hexdigest()==published['all624960_actual_original_BI_full_CI_base_stream_sha256']
    controls=published['all31_original_circuit_affine_controls']
    assert len(controls)==31
    for r in controls:
        p=r['original_P'];cp=(p&-p).bit_length()-1
        assert r['original_P_weight']==p.bit_count() and r['original_pivot']==cp
        assert r['original_other_slots']==[i for i in range(5) if i!=cp]
        assert r['all_physical_ordered_basis_count']==census[p] and r['full_common_C_parameters']==128
        assert all(r[k] for k in ['affine_lift_coefficient_is_same_original_P','matrix_lift_coefficient_B_P_is_zero','all_full_C_point_words_equal_P','all_full_C_rank5_by_matrix_image_and_nonzero_point_word'])
    assert {r['original_P'] for r in controls}==set(range(1,32))
    assert published['all_full_C_freedom_is_affine_not_tensor_normalization']
    assert published['counts']==dict(physical_ordered_Nx_bases=20160,original_BI_frames=624960,
        common_C_parameters_per_frame=128,symbolic_full_CI_families=79994880,
        original_essential_column_readouts=1512000)
    return dict(direct_physical_five_tuples=16**5,rank4_original_B_frames=frame_count,
        all31_relation_counts=dict(census),all20160_physical_basis_readouts=True,
        original_essential_full_readouts=essential,published_full_source_stream_checked=True,
        last_relation_pivot_and_maximum_full_input_section=True,
        complete_CI_families_retained_symbolically=79994880,
        full_eight_coordinate_parameter_with_one_point_equation=True,free_binary_parameter_coordinates=7,
        zero_repeated_columns_retained=True,arbitrary_GL4_tensor_symmetry_claim=False)
