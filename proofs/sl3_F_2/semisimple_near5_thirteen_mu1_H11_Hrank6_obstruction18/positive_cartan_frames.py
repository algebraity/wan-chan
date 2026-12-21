"""Complete positive original Cartan/source-frame calibration, count independent.

All actual geometry and same-slot full lifts are rebuilt from arithmetic.
No H10 negative result or old data is read.
"""
from itertools import combinations, permutations, product
from collections import Counter
import hashlib
from arithmetic import *


def compute():
    matrices, primitive, T, gram = actual()
    sems = [a for a in range(1, 256) if mul(matrices[a], matrices[a]) == matrices[a]]
    assert len(sems) == 28
    Nx, Wx, Ji, omega = inverse_form(T, X)
    assert set(span(Nx)) == set(span(NB)) and set(span(Wx)) == set(span(WB))
    mx = sum(T[X][u] << (8*i) for i, u in enumerate(UNITS))

    # All physical planes through the source, then both Cartan point roles.
    seen, planes, roles, census = set(), [], [], Counter()
    for v in range(1, 256):
        if v == X:
            continue
        E = tuple(sorted([X, v, X ^ v]))
        if E in seen:
            continue
        seen.add(E)
        v = min(set(E)-{X})
        z = X ^ v
        j = rank(T[v][w] for w in WB)
        census[j] += 1
        row = dict(actual_E2_nonzero_points=list(E),
                   actual_original_S6_basis=basis(ann([X, v])),
                   actual_small_full_outputs=[T[v][w] for w in WB],
                   actual_small_image_rank=j)
        if v in sems and z in sems and not T[X][v]:
            assert j == 2
            row['Cartan_two_active_G_target'] = True
            for y in [v, z]:
                zz = X ^ y
                Ny, Nz = [basis(T[a][u] for u in UNITS) for a in [y, zz]]
                Ky = basis(set(span(Nx)) & set(span(Ny)))
                Kz = basis(set(span(Nx)) & set(span(Nz)))
                Q = basis(set(span(Ny)) & set(span(Nz)))
                assert [len(Ky), len(Kz), len(Q)] == [2, 2, 2]
                assert set(span(Ky+Kz)) == set(span(Nx))
                assert set(span(Ky+Q)) == set(span(Ny))
                assert set(span(Kz+Q)) == set(span(Nz))
                assert rank(Ky+Kz+Q) == 6
                assert set(span(Q)) == set(span(basis(T[y][w] for w in WB)))
                form = [[dot(b, Ji[c]) for c in span(Ky)] for b in span(Ky)]
                assert rank([sum(dot(b, Ji[c]) << k for k, c in enumerate(Ky)) for b in Ky]) == 2
                orth = [[dot(b, Ji[c]) for c in span(Ky)] for b in span(Kz)]
                assert all(not q for rr in orth for q in rr)
                assert all(dot(c, X) == dot(c, y) == dot(c, zz) == 0 for c in span(Q))
                roles.append(dict(original_source=X, actual_tight_y=y,
                                  actual_new_source_z=zz, full_Ny_basis=Ny, full_Nz_basis=Nz,
                                  full_Ky_basis=Ky, full_Kz_basis=Kz, full_Q_basis=Q,
                                  full_Ky_inverse_form_table=form, full_Kz_Ky_orthogonality=orth,
                                  actual_y_positive_rank4_minor=positive_minor([T[y][u] for u in UNITS],4),
                                  actual_z_positive_rank4_minor=positive_minor([T[zz][u] for u in UNITS],4)))
        planes.append(row)
    roles.sort(key=lambda r:r['actual_tight_y'])
    assert len(planes) == 127 and census == Counter({2:13, 3:36, 4:78})
    assert len(roles) == 6 and [r['actual_tight_y'] for r in roles] == [128,129,132,192,193,196]

    # Same labeled slots Iy=(0,1), Iz=(2,3,4); all 10 physical slot choices
    # are transported explicitly below. Every rank-two three-column circuit,
    # every ordered Ky basis, and every common full C lift is retained.
    odd = [c for c in range(256) if dot(c,X)]
    assert len(odd) == 128
    frames, roots, frame_checks, readout_checks, lift_checks = [], [], 0, 0, 0
    lift_stream = hashlib.sha256()
    for ri, r in enumerate(roles):
        y,z = r['actual_tight_y'],r['actual_new_source_z']
        Ky,Kz,Q,Ny,Nz = [r[k] for k in ['full_Ky_basis','full_Kz_basis','full_Q_basis','full_Ny_basis','full_Nz_basis']]
        ky_bases = [[a,b] for a,b in permutations(span(Ky)[1:],2) if rank([a,b]) == 2]
        kz_bases = [[a,b] for a,b in permutations(span(Kz)[1:],2) if rank([a,b]) == 2]
        q_bases = [[a,b] for a,b in permutations(span(Q)[1:],2) if rank([a,b]) == 2]
        assert len(ky_bases) == len(kz_bases) == len(q_bases) == 6
        for kyi, By in enumerate(ky_bases):
            Cy = [next(c for c in span(Ky) if [dot(b,Ji[c]) for b in By] == [int(j==i) for j in range(2)])
                  for i in range(2)]
            assert rank(Cy) == 2
            residual = [T[y][u] ^ lin(Cy, sum(dot(b,u)<<i for i,b in enumerate(By))) for u in UNITS]
            assert rank(residual) == 2 and set(span(basis(residual))) == set(span(Q))
            for Cg in q_bases:
                duals = [next(t for t in range(256) if [dot(c,t) for c in Cg] == [int(k==i) for k in range(2)])
                         for i in range(2)]
                Bg = [sum(dot(row,t)<<j for j,row in enumerate(residual)) for t in duals]
                assert set(span(Bg)) == set(span(Q))
                assert all(lin(Cg,sum(dot(b,u)<<i for i,b in enumerate(Bg))) == residual[j]
                           for j,u in enumerate(UNITS))
                assert rank(By+Bg) == rank(Cy+Cg) == 4
                roots.append(dict(actual_role_index=ri, ordered_Ky_B_basis_index=kyi,
                                  same_original_BIy=By, same_original_CIy=Cy,
                                  same_original_BGon=Bg, same_original_CGon=Cg,
                                  exact_full_tight_y_residual_rows=residual))
            for P3 in range(1,8):
                pivot3 = (P3 & -P3).bit_length()-1
                remaining3 = [j for j in range(3) if j != pivot3]
                P = P3 << 2
                for Kzb in kz_bases:
                    Bz = [0]*3
                    for j,k in enumerate(remaining3):
                        Bz[k] = Kzb[j]
                    Bz[pivot3] = lin(Bz,P3 ^ (1<<pivot3))
                    B = By+Bz
                    assert rank(B) == 4 and [w for w in range(1,32) if not lin(B,w)] == [P]
                    assert rank([B[i] for i in range(5) if P>>i&1]) == P.bit_count()-1
                    assert rank([B[i] for i in range(5) if P>>i&1]+Ny) == 4+P.bit_count()-1
                    pivot = pivot3+2
                    other = [i for i in range(5) if i != pivot]
                    ds = [next(d for d in range(256) if [dot(B[k],d) for k in other] == [int(k==i) for k in other])
                          for i in other]
                    firstC = None
                    for c0 in odd:
                        C = [0]*5
                        C[pivot] = c0
                        for i,d in zip(other,ds):
                            C[i] = T[X][d] ^ (c0 if P>>i&1 else 0)
                        assert C[:2] == Cy
                        assert sum(dot(c,X)<<i for i,c in enumerate(C)) == P
                        total = 0
                        for b,c in zip(B,C):
                            total ^= outer8(b,c)
                        assert total == mx and rank(C) == 5
                        assert rank(C[2:]) == 3 and rank(C+Q) == 7
                        assert rank(Bz+Q) == 4 and set(span(Bz+Q)) == set(span(Nz))
                        assert all(dot(C[i],z) == 0 for i in range(2))
                        assert [dot(C[i],z) for i in range(2,5)] == [((P3>>j)&1)*dot(c0,z) for j in range(3)]
                        assert [dot(C[i],y) for i in range(2,5)] == [((P3>>j)&1)*(1^dot(c0,z)) for j in range(3)]
                        lift_stream.update(bytes(C))
                        lift_checks += 1
                        if firstC is None:
                            firstC = C
                    for i in range(2):
                        d = next(d for d in range(256) if [dot(b,d) for b in B] == [int(k==i) for k in range(5)])
                        assert T[X][d] == Cy[i]
                        assert [dot(b,Ji[Cy[i]]) for b in B] == [int(k==i) for k in range(5)]
                        readout_checks += 1
                    assert firstC is not None
                    frames.append(dict(actual_role_index=ri, ordered_Ky_B_basis_index=kyi,
                                       full_original_BI_columns=B, original_unique_P_word=P,
                                       original_P_weight=P.bit_count(), full_source_dual_inputs=ds,
                                       original_independent_slots=other, common_C_pivot_slot=pivot,
                                       exact_full_CI_at_first_odd_parameter=firstC,
                                       first_odd_parameter=odd[0],
                                       exact_affine_CI_lift_coefficients=[(P>>i)&1 for i in range(5)],
                                       all128_common_lift_parameters_shared=True,
                                       P_active_B_rank=P.bit_count()-1,
                                       Ny_plus_P_active_B_rank=4+P.bit_count()-1))
                    frame_checks += 1
    assert len(frames) == frame_checks == 1512 and len(roots) == 216
    assert lift_checks == 193536 and readout_checks == 3024

    return dict(matrices=matrices, primitive=primitive, table=T, gram=gram,
        semisimple_points=sems, Nx=Nx, Wx=Wx, inverse_lifts=Ji, inverse_form=omega,
        source_slice_matrix=mx, all127_actual_S6_planes=planes, all6_ordered_Cartan_roles=roles,
        all1512_original_BI_affine_CI_frames=frames, all216_coupled_tight_G_pairs=roots,
        odd_full_common_C_parameters=odd, source_frame_count=frame_checks,
        full_common_C_lifts_checked=lift_checks, essential_readouts_checked=readout_checks,
        full_lift_stream_sha256=lift_stream.hexdigest())
