# The double-ten commuting FLAG near-five branch is impossible

In an ordinary decomposition of the actual binary `sl3` tensor with at most eighteen terms, a single factor family cannot have weight five at two distinct commuting FLAG inputs if both switched middle weights are ten. Equivalently, in the [reviewed cross-trigger profile](../flag_near5_cross_trigger18/README.md), the pair `(k,l)=(10,10)` is impossible. The alternatives `k,l in {11,12}` remain open here. This result does not exclude every single middle-weight-ten completion.

The proof covers every full factor extension of each of the three five-slot frames. It reduces their restrictions to six binary coefficients; all sixty-four resulting residual tensors have ordinary rank at least four, while only three terms remain. No global minimum-six, factor distinctness, frame enumeration, solver result, or classification of rank-thirteen restriction algorithms is used. Independent analytic review and root replay passed; formalization remains pending. The certified global rank interval stays 18–19.

## Exact three-frame hypotheses

Write the factor families as A,B,C. The cited cross-trigger theorem gives commuting FLAG inputs `x,y`, with `z=x+y`, and profiles

`x: (5,10,5), y: (5,5,10), z: (10,5,5)`.

It also gives disjoint blocks `I_x,I_y,I_z`, each containing five slots, and a remaining block R of three slots. The evaluations on the ordered plane basis `(x,y)` are

| Block | A | B | C |
|---|---|---|---|
| I_x | (1,0) | (0,0) | (1,1) |
| I_y | (0,1) | (1,1) | (0,0) |
| I_z | (0,0) | (1,0) | (0,1) |
| R | (0,0) | (0,0) | (0,0) |

The B columns on `I_x` are a five-column frame of rank four, spanning `im M_x=Ann(W_x)`, with sole relation their sum zero. The C columns on `I_y` and A columns on `I_z` have the respective analogous properties. All other full factor coordinates initially remain free. These statements follow from the full tensor identities and the shared-active five-slot normal form in [flag_near5_live_profile18](../flag_near5_live_profile18/README.md).

## Actual four-dimensional restriction

The coordinate convention is the repository's six off-diagonal matrix entries followed by diagonal matrices `diag(1,1,0)` and `diag(0,1,1)`. Covectors and inputs are represented as binary masks using the coordinate pairing. Normalize the ordered commuting pair to `x=1=E12`, `y=2=E13`, `z=3` by an actual tensor automorphism. Define covectors

`C=(4,16), X=(128,8), Y=(32,192), Z=X+Y=(160,200)`.

Here C denotes two common image covectors, not a factor-family matrix. Direct actual tensor checks give

`M_x=C1 wedge X1 + C2 wedge X2`,

`M_y=C1 wedge Y1 + C2 wedge Y2`,

`M_z=C1 wedge Z1 + C2 wedge Z2`.

Restrict all modes to the space K with ordered physical input basis

`(k0,k1,k2,k3)=(192,8,32,64)`.

The two C covectors vanish on K; `X1,X2,Y1,Y2` restrict to its dual basis. Thus each displayed M vanishes on `K x K`. The actual tensor restriction, packed with bit index `16*i+4*j+k`, is `162165399247651392`. In dual notation it is `X2 wedge Y1 wedge (X1+Y2)`.

`data.json` gives an actual automorphism, four explicit transported K inputs, common image covectors, branch covectors, and full projection maps for each of the eighty-four ordered commuting FLAG pairs. The verifier independently checks all 43,008 transported actual tensor coefficients, every transported contraction factorization, and every projection on all 256 full covectors. The canonical reduction therefore covers the actual ordered pair; it does not assume a larger ambient GL8 symmetry.

## Elimination of every full extension

Consider `I_x`, and let P be its full `8 x 5` B-column matrix. Both nonframe full column matrices A and C satisfy

`A P^T = C P^T = M_x`.

The first equality uses that every C(x) in the block is one, the second that every A(x) is one, together with symmetry of the actual contraction. Choose any linear projection pi onto `im M_x` which fixes that image, and put `A0=pi A`. Then `A0 P^T=M_x`. Since P has rank four with kernel spanned by the all-ones vector, every row of `A-A0` and of `C-A0` is constant across the five slots. Hence, for arbitrary full covectors alpha and gamma,

`a_i=A0_i+alpha, c_i=A0_i+gamma`.

This describes the entire affine preimage for this fixed frame. No full coordinate of alpha or gamma has been fixed. The block tensor expands exactly as

`Q_x + alpha tensor M_x + M_x tensor gamma`,

where `Q_x=sum_i A0_i tensor P_i tensor A0_i`, with the matrix factors placed in their corresponding modes. The fourth expansion term vanishes because `sum_i P_i=0`. Every term in either M summand has a C covector in at least one of its two slots; that covector annihilates K. Both lift contributions consequently vanish on `K^3`, even when alpha and gamma do not annihilate K.

The same construction on `I_y` uses its C frame and a projected A0 shared by its A and B columns. On `I_z` it uses its A frame and a projected B0 shared by B and C. The data records explicit image projections for all three frames and every ordered actual pair. In canonical covector basis `[1,2,C1,C2,X1,X2,Y1,Y2]`, these projections send respectively to

`[0,0,C1,C2,X1,X2,0,0]`,

`[0,0,C1,C2,0,0,Y1,Y2]`,

`[0,0,C1,C2,Z1,Z2,0,0]`.

All remaining extension directions are precisely the arbitrary common lifts just eliminated. The three full R factors are unrestricted; their restriction has ordinary rank at most three.

## The six coefficients come from the frames

On K, all columns contributing to Q_x lie in the two-dimensional covector plane X. Q_x is symmetric in modes A,C. For all `v,w in K`, its repeated-coordinate entry is

`sum_i A0_i(v)^2 P_i(w) = sum_i A0_i(v) P_i(w) = M_x(v,w) = 0`.

The first equality is specifically binary. Therefore Q_x lies in the two-dimensional space `Alt(X)_(A,C) tensor X_B`. Cyclically, Q_y lies in `Alt(Y)_(A,B) tensor Y_C`, and Q_z in `Z_A tensor Alt(Z)_(B,C)`. No converse assertion that every six-coefficient choice lifts is required; the resulting sixty-four tensors are a complete relaxation of all actual frames and extensions.

More explicitly the six coefficients are the following actual frame sums (all k inputs are the physical vectors above):

* `u0=Q_x(k0,k0,k1)`, `u1=Q_x(k0,k1,k1)`, where `Q_x(v,w,t)=sum_i A0_i(v) P_i(w) A0_i(t)`.
* `u2=Q_y(k2,k3,k2)`, `u3=Q_y(k2,k3,k3)`, where `Q_y(v,w,t)=sum_i A0_i(v) A0_i(w) P_i(t)` for the y frame.
* `u4=Q_z(k0,k0,k1)`, `u5=Q_z(k1,k0,k1)`, where `Q_z(v,w,t)=sum_i P_i(v) B0_i(w) B0_i(t)` for the z frame.

Writing `X=(1,2), Y=(4,8), Z=(5,10)` in the K dual coordinates, the six elementary tensors are

`X1 tensor X1 tensor X2 + X2 tensor X1 tensor X1`,

`X1 tensor X2 tensor X2 + X2 tensor X2 tensor X1`,

`Y1 tensor Y2 tensor Y1 + Y2 tensor Y1 tensor Y1`,

`Y1 tensor Y2 tensor Y2 + Y2 tensor Y1 tensor Y2`,

`Z1 tensor Z1 tensor Z2 + Z1 tensor Z2 tensor Z1`,

`Z2 tensor Z1 tensor Z2 + Z2 tensor Z2 tensor Z1`.

The verifier checks these coefficient-extraction formulas and the entire symmetric diagonal-zero coefficient space in each two-dimensional plane. Each frame contributes two coefficients, so the residual from R must be the actual restriction plus one of sixty-four sums of these six tensors.

## Static rank certificates for all residuals

For each nonzero six-bit coefficient mask, data gives a mode and four flattening columns whose `4 x 4` determinant is one. Thus all sixty-three residuals have ordinary tensor rank at least four. This is a rank certificate, not a test restricted to symmetric decompositions.

For mask zero, a nonzero `3 x 3` flattening minor and the exact row span show that the slice space has dimension three. The data gives a nonzero `2 x 2` minor for each of its seven nonzero matrices; all `3 x 3` minors vanish. In particular that space contains no nonzero rank-one matrix. A three-term tensor decomposition would have a pair-product span of dimension at most three containing this three-dimensional slice space. They would coincide, and one of its nonzero generating pair products would be a rank-one matrix, a contradiction. The zero residual therefore also has ordinary rank at least four.

Every residual contradicts the three-slot remainder. This closes precisely the double-ten branch stated at the start.

## Frozen replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_double_ten_residual18/verify.py`. The replay uses no solver and writes `verification.json`.

Data SHA256: `baf71943c0eba81b3018d3b7eeb87e8e1993a0ff7902fe22e03b155c6cf4ff31`.

Verifier SHA256: `a644d3882e4b8737d97bbf44bd42f0629054c5e3b9eb782c9d5d5ac1d6401a0f`.

Independent analytic replay is saved in [ANALYTIC_INDEPENDENT_REVIEW.md](ANALYTIC_INDEPENDENT_REVIEW.md) and `analytic_independent_audit.py/json`; it independently checks the actual matrices, all eighty-four transports, the projection identities, and the sixty-four residual certificates. Root separately read the full affine-lift argument and replayed the primary verifier. Both passed. Data and primary source pins remain unchanged.

The restriction geometry and minor identities are literal binary identities. The six-coefficient frame reduction uses the binary square identity; no extension-field theorem or algebraic-closure exclusion is claimed. The proof also does not supply or refute a general rank-thirteen centralizer algorithm, exclude every isolated middle ten, or complete the global rank-eighteen contradiction. All frozen dependencies remain unchanged.
