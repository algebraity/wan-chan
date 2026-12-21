# Equal active planes at own-eight force a Cartan tight pair

In the precise P4/H3 mu-one form with selected `B(x)=8`, suppose the active opposite quotient planes coincide in P. Then the common active kernel pencil `E=span(x,y)` is a Cartan SEM/SEM pencil, and the original selected weights at its two noncentral points satisfy

`B(y)=B(x+y)=4`.

There is also the full original-coordinate identity

`beta_D + B_R1 + B_R2 = 0`,

where R is the two inactive G slots. All three nonzero quotient covectors `beta, B_R1|W, B_R2|W` lie in P and are distinct. These are necessary conditions. Neither own-eight nor the Cartan alternative is excluded.

## Exact full D coefficients in the retained outer lists

The [equal-plane middle form](../semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/README.md) supplies the complete seven-extension classification. Every retained rank-seven outer list has eight columns: first H, second H, four K basis products and two original R products. Its unique relation has first coordinate one. Deleting the first H column therefore leaves a basis of the seven-dimensional outer space.

The first full middle coefficient is the original `dv in N`, so its D component is zero. The other seven full D components are uniquely determined by the actual volume tensor in that basis. The present verifier solves these three seven-column linear systems for every one of the 1,344 retained lists, then checks all 36,288 volume coefficients. This is an exact full coefficient calculation; no original factor is replaced by a sampled restriction or a normalized full lift.

In each list the second H coefficient has D part beta_D and the two R coefficients already belong to D by the predecessor theorem. The exact calculation gives three distinct nonzero P covectors summing to zero. Since restriction from actual D to the common quotient is an isomorphism, this is the stated full eight-coordinate identity, not merely an equality of their W restrictions.

There is also a direct matrix-space explanation. In each retained seven-space, the three essential outer products from the second H slot and the two R slots all have the same nonzero ordinary symmetric coefficient class modulo `Sym^2(P)`. The four K basis products have zero such class, as does actual Alt3. Hence the three full D coefficients sum to zero. At the unique quotient input u annihilating P, all three first and third outer factors evaluate to one and have full rank three. The actual volume contraction has middle image P, forcing all three middle covectors into P. The finite data independently checks these properties for every retained list.

## Selected supports partition eight slots

Let u be the unique nonzero quotient input annihilating P and choose its physical representative y in W. Put `z=x+y`. All selected I factors vanish on W. All selected H restrictions equal beta, which lies in P, so they vanish on both y and z. The two R selected restrictions likewise lie in P and vanish on both. Thus only the original K8 slots can support selected B at y or z.

Every K selected factor evaluates to one at x. Therefore its binary evaluations at y and z are complementary. The two selected supports partition K8, giving the exact equality

`weight(B(y))+weight(B(z))=8`.

Both inputs are nonzero. Every actual nonzero contraction has matrix rank at least four, and a point's selected support must contain at least that many terms. Hence both weights equal four and both actual matrices have rank four. No distinctness, global minimum-six, or active product independence is assumed here.

## Literal physical kernel cover

The verifier checks every actual SEM center and every one of its seven quotient kernel directions. There are 196 literal kernel pencils. Of these, 84 have actual ranks `(4,4)` at y,z and both inputs are SEM; 112 have rank sums ten or twelve and are impossible under the selected weight sum eight. Each center retains exactly three Cartan kernel pencils. All identities `M_y+M_z=M_x` are checked directly from the actual tensor.

The kernels, quotient bases and physical full D representatives are inherited at exact immutable pins and reconstructed using the separately pinned flat-array 3-by-3 actual tensor helper. This uses no arbitrary physical GL8 normalization and preserves every full original factor lift, including the unconstrained individual active B columns.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze and ordinary JSON round-trip replays pass. Data SHA256: `0e434145a09e253f6626bfc9d4f12b579c6c14fda1ed50139ca5170963dae555`; verifier SHA256: `d83f977cce511b1136ac671ba774212f6544866980c32d09246540bf759393c0`.

Independent review and Lean composition remain separate obligations. The theorem adds no live-floor, global optimality, minimum-six or solver premise after the precise predecessor form. It does not assert a whole selected-weight or global rank exclusion.
