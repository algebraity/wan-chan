# Paired near-five weights eleven/twelve force both frame residuals to vanish

In the [reviewed commuting cross-trigger](../flag_near5_cross_trigger18/README.md), suppose the two switched middle weights k,l lie in `{11,12}`. After restricting to the same four-dimensional space used in the double-ten proof, **both five-frame residual contributions must be zero**. Each of the two middle-frame projections consequently has only three or four live columns on the other FLAG radical. The corresponding eight-slot remainder has at least eight or seven live factors there, respectively.

This is a necessary local coupling reduction. It does not by itself exclude the full paired eleven/twelve branch: the remaining zero-frame residual has a genuine five-term algorithm. All full extensions of the original frames remain covered. No global minimum-six, factor distinctness, solver result, or global rank-nineteen bound is used. Independent analytic review passed; formalization remains pending. The later [hand upper-ten theorem](../flag_minimal_live13_middle_ten18/README.md) excludes the original high branches by a shorter argument. This frozen matrix-space result remains independent corroboration; the global certified interval stays 18–19.

## Two five-frames and the complete eight-slot remainder

Use modes A,B,C and distinct commuting FLAG inputs x,y,z=x+y. The cross-trigger profiles are

`x: (5,k,5), y: (5,5,l), z: (10,k−5,l−5)`.

There are disjoint blocks I_x,I_y of five slots each, leaving eight slots R. On `(x,y)` their exact evaluations are

| Block | A | B | C |
|---|---|---|---|
| I_x | (1,0) | (0,0) | (1,1) |
| I_y | (0,1) | (1,1) | (0,0) |
| R | (0,0) | (b,0) | (0,c) |

Here `sum_R b=k−5` and `sum_R c=l−5`, hence both sums are six or seven. B on I_x is the rank-four, all-ones-kernel frame in `im M_x`, and C on I_y is the analogous frame in `im M_y`. All full factors on R remain free subject to the tensor equations and these evaluations.

In particular, the R contraction in its B mode at x is M_z: I_x contributes zero, I_y's A/C products sum to M_y, and the actual x contraction is M_x. Likewise the R contraction in C at y is M_z. Contracting both gives `sum_{b=c=1} A_t=0`, since the actual commuting contraction vanishes. The upper-rank argument below only needs the two zero slices after restriction.

## Full-extension elimination on six physical inputs

Normalize the ordered pair by an actual tensor automorphism to `x=1`, `y=2`. In the repository's full coordinate convention define common image covectors and branches

`C=(4,16), X=(128,8), Y=(32,192), Z=(160,200)=X+Y`.

The matrices are `M_x=C1 wedge X1+C2 wedge X2`, `M_y=C1 wedge Y1+C2 wedge Y2`, and the analogous M_z expression. The previous [double-ten full-extension proof](../flag_near5_double_ten_residual18/README.md) proves, for each frame, the entire affine preimage formula

`frame tensor = Q + common full lift tensor M + M tensor common full lift`.

The two common lift covectors are arbitrary full covectors. This follows by projecting one nonframe column matrix into `im M`, then using the sole all-ones relation of the five frame columns. Thus the same formula applies to I_x and I_y here, independently of any eight-slot factor choices.

Choose the six-dimensional physical input space

`K6=ker C1 intersect ker C2`, with ordered basis `[1,2,192,8,32,64]`.

Every M_x,M_y,M_z summand has a common C covector, so all three matrices vanish on `K6 x K6`. Every common full-lift contribution therefore vanishes on `K6^3`. This elimination covers all full extension coordinates, rather than just one particular frame gauge.

Write `K4=[192,8,32,64]`, the final four basis inputs. The actual tensor on K6 is zero whenever any input is x or y, and on K4 is the packed tensor

`H=162165399247651392 = X2 wedge Y1 wedge (X1+Y2)`.

Both projected frame tensors are supported on their respective covector planes X or Y and likewise annihilate x,y. By the binary diagonal-zero argument of the cited proof they have two coefficients each. Thus the R tensor on K6 factors through K4 and equals

`F=H+Q_x(u0,u1)+Q_y(u2,u3)`.

The four elementary coefficient tensors are exactly the first four entries of the old six-element list:

`[65538,1048608,288300744895889408,576601489791778816]`.

Data gives explicit K6 input vectors for all eighty-four ordered commuting FLAG pairs. Replay checks all 18,144 actual six-space coefficients, every matrix's vanishing on the six-space, and the literal K4 residual identification. The field/binary scope of the original diagonal-zero reduction remains unchanged.

## Two zero-slice absorptions give ordinary rank at most six

Express this restricted R tensor by its eight restricted terms `sum_t a_t tensor b_t tensor c_t`. Its B-mode slice at x is zero, with six or seven B(x)-active slots. Hence

`sum_{B_t(x)=1} a_t tensor c_t=0`.

Choose one active slot i. Substitute its pair product as the sum of the other active pair products, and delete term i. For each other originally active slot replace only its middle factor by `b_t+b_i`. This is an exact seven-term expression of the same restricted tensor; A and C factors remain unchanged except for deleting i. The identity is valid even if a selected pair product is zero.

The C-mode slice at y is still zero. Originally it had six or seven active C(y) values, and deleting one term leaves at least five. Its new AB pair relation is therefore nontrivial. Absorb that relation into the C factors and delete a second term. The result is an ordinary six-term expression of F. These are auxiliary local expressions; they require no preserved B support after the first compression and no global factor assumptions. Consequently

`ordinary_rank(F)<=6`.

## All fifteen nonzero coefficient choices have rank at least seven

For each nonzero four-bit mask, F has a four-dimensional slice space S of `4 x 4` matrices. An explicit `4 x 4` flattening minor certifies this dimension. If F had ordinary rank at most six, its pair-product span E would be generated by at most six rank-one matrices, contain S, and have dimension at most six. Therefore `dim(E/S)<=2`.

Choose at most two rank-one generating matrices whose images form a basis of E/S. It follows that E equals `S+span(a,b)` for some a,b which are zero or nonzero binary rank-one `4 x 4` matrices. There are exactly 225 nonzero such matrices, the outer products of fifteen nonzero column vectors and fifteen nonzero row vectors. The complete cover consists of `(0,0)` and every unordered pair of distinct elements in the set containing zero and those 225 matrices: exactly 25,426 candidates per residual. This also covers quotient dimensions zero and one; repeated choices are unnecessary.

For every such candidate, the data records a sixteen-bit linear functional which annihilates **every** rank-one matrix lying in `S+span(a,b)`, and is nonzero on S. Thus that candidate cannot be generated by its rank-one matrices, and cannot equal the assumed E. This is a static separating certificate, not a Gaussian-completeness assertion or restricted search for a particular algorithm.

The verifier explicitly enumerates the full candidate preimage space (at most 64 matrices), intersects it with the complete 225-point rank-one list, and checks each recorded functional on every resulting rank-one point and the four slice rows. It checks all 381,390 certificates across the fifteen residuals. No rank computation is needed in these negative leaves; a determinant certifies S and a linear separator certifies each exclusion.

Hence every nonzero mask has ordinary rank at least seven, contradicting the two-absorption upper bound six. We must have `u0=u1=u2=u3=0` and `F=H`. The data includes a verified five-term H control. It shows that this residual step alone leaves an open case, not an eight-slot factor lift or full eighteen-term witness.

## Exact five-frame projection consequence

Within `im M_x`, use covector coordinates `[C1,C2,X1,X2]`. Every five-frame is a five-element subset of the fifteen nonzero four-bit covectors, spans four dimensions, and sums to zero. There are 168 unordered frames, all enumerated directly; any four frame columns are independent. Reordering a whole frame changes none of the sums below.

For each frame P, data records one full nonframe A0 solving `A0 P^T=M_x`, represented in these same four coordinates. Any other solution differs by an arbitrary common column. That difference changes Q only by the two M lift terms and hence changes no restricted Q. Therefore computing Q from this particular preimage covers its entire affine preimage.

The projection to the other radical W_y removes precisely the two common C coordinates, since `im M_x intersect im M_y=span(C1,C2)`. The complete frame check gives:

| Restricted Q | Other-radical live columns | Frames |
|---|---:|---:|
| zero | 3 | 48 |
| zero | 4 | 72 |
| first nonzero value | 5 | 16 |
| second nonzero value | 5 | 16 |
| third nonzero value | 5 | 16 |

The y-frame is identical after replacing X by Y. Thus the forced Q_x=Q_y=0 makes both projected frame live counts three or four. At the y trigger B has weight five, so its reviewed [own strict-live theorem](../flag_near5_commuting_strict_live16_18/README.md) gives at least sixteen live factors on W_y. Its I_y five common columns are all live there. If its I_x frame supplies d=3 or4 live columns, the R8 factors must supply at least `16−5−d=8 or7`. The symmetric statement applies to C on W_x. In particular each of these two R8 families has at most one zero restriction on the opposite radical.

No full paired eleven/twelve exclusion follows yet. These sharper frame and remainder conditions are candidates for further tensor coupling.

## Replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_paired_high_residual18/verify.py`.

Data SHA256: `4791c18a38876f8f0a0d4638cf629d648765f98fef400a3b7f990d610163db3f`.

Verifier SHA256: `2e2495321ec24dc54165be2372741f49e4188ff4745eb02cd6ba6e5d8d458cf4`.

Own replay passed in 3.93 seconds with 381,390 separator checks, 1,121,421 rank-one annihilation checks, eighty-four physical six-space transports, and all 168 full frame preimages. Independent analytic replay passed in 4.08 seconds; its [review](ANALYTIC_INDEPENDENT_REVIEW.md) and `analytic_independent_audit.py/json` retain the exact checks and semantic audit. Data and primary source pins are unchanged.

The package invokes no solver, stores no proof history, and changes no frozen dependency. Formal composition remains pending. The binary frame and finite rank-one classifications do not supply an extension-field or algebraic-closure theorem. The result is a necessary paired-branch reduction, not a global rank bound.
