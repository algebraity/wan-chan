# Both full SEM12 point-six remainders have rank exactly five

Let an ordinary at-most-eighteen-term decomposition of the actual `sl3(F2)` tensor have selected family `B` twelve-live on `W=ker(M_x)` for a semisimple input `x`, and selected point weight six at `x`. Use `I` for the outside slots, `J` for the twelve radical-live slots, `K` for the six selected `x`-active slots, and `R=J minus K` for the six remainder slots.

Then **both full opposite remainder column families have rank exactly five**:

`rank(A_R)=rank(C_R)=5`.

This removes the rank-at-most-four remainder branches from the current necessary normal form. The previously reviewed [rank-five full orientation sums](../semisimple_minimal12_six_rank5_remainder_form18/README.md) therefore apply to both remainder families without an additional rank-five hypothesis. This does not exclude the SEM12 point-six branch, provide a tensor algorithm, or change the certified global interval eighteen to nineteen.

The proof uses the reviewed full outside/active spans, actual partial flattening image and formal-polynomial upper bound. It uses no no-FLAG-five theorem, global minimum-six condition, global ordinary lower-eighteen premise, original nonzero/distinct-column ansatz, or old cross-mode regular tight exclusion. In particular its rank-four common-kernel conclusion has a separate proof from that earlier cross-mode cut.

## Three necessary inputs

The [outside/active span theorem](../semisimple_minimal12_outside_active_span18/README.md) gives, for each chosen opposite mode, a full outside span of dimension six. For the mode called `A`, its common physical kernel `H_A` is a two-plane inside `W` and avoids `x`. The active `A_K|W` restrictions lie on a nonzero line `alpha`, which is nonzero on `H_A`. Thus

`H_A intersect ker(alpha)={0,y}`

for a unique nonzero actual input `y`. It lies in `W` and differs from `x`. Every outside `A_i` and every selected-active `A_k` vanishes at `y`. Hence **only the six R terms contribute to the full point contraction at A=y**.

The [full partial-image theorem](../semisimple_minimal12_six_remainder_domains18/README.md) gives the actual three-dimensional full covector space

`D=span{tau(w1,w2,-):w1,w2 in W}`

inside `S_C=span(C_R)`. Its restriction to `W` is the complete three-dimensional space of covectors annihilating `x`. Consequently its common input kernel on `W` is exactly `span(x)`. This is an actual full-output assertion; the finite data supplies full eight-coordinate generators. Since `y in W` and `y notin span(x)`, there is some `d in D` with `d(y)=1`.

Finally, the [formal-polynomial remainder bound](../semisimple_minimal12_six_remainder_ranks18/README.md) gives `dim(S_C)<=5` and the same upper bound for the other full remainder span. These theorems were proved before, without this exact-rank conclusion.

## Full image plus one nonvanishing covector

Because only `R` contributes to the `A=y` contraction, the image of its actual matrix is contained in `S_C`. The symmetric alternating point matrix has image

`im(M_y)=Ann(W_y)`

and this image annihilates `y`. Its matrix rank is at least four for every nonzero actual input. The covector `d` supplied above belongs to `S_C`, but it does not belong to `im(M_y)`, since `d(y)=1` while every covector in the image evaluates to zero there. Therefore

`dim(S_C) >= rank(M_y)+1 >=5`.

Combining this lower bound with the upper five proves `rank(C_R)=5`. It also forces `rank(M_y)<=4`; actual nonzero ranks are four or six, so `rank(M_y)=4`.

Interchanging `A` and `C` repeats the argument at that family's own outside-kernel/active-line point, giving `rank(A_R)=5`. The two outside kernels, lines and points are retained separately. No equality between them is assumed or derived.

The argument is a full-column-space proof. A covector outside the matrix image is explicitly retained as an additional independent direction. No factor lift, projected zero factor, repeated column or full-domain choice is discarded.

## Complete actual calibration and dependency scope

The verifier directly reconstructs the 255 nonzero contraction matrices and their ranks. For every one of the twenty-eight actual semisimple inputs, it reconstructs `D` from the full covectors `tau(w1,w2,-)` and checks its common kernel on `W` is exactly `{0,x}`.

It then checks all 168 eligible outside-plane/active-line pairs per input, as an exact set. Each record gives the unique `y`, one explicit full `d in D` with `d(y)=1`, all eight actual point-image rows, and the augmented rank after adding `d`. All 4,704 pairs are covered. In 3,024 records the actual point rank is four and the augmented rank is five. In 1,680 records the point rank is six and the augmented rank is seven, contradicting the known remainder upper five. Thus the earlier 108-per-input rank-four kernel-point filter is recovered without invoking its cross-mode proof.

No finite tensor search is performed. These actual matrix checks calibrate the generic dimension argument and inherited tensor restrictions; they do not claim Lean composition. The dependency graph consists of the independently reviewed outside/active span theorem, the full image/domain theorem, its earlier upper-rank theorem, and the actual point-matrix data. Neither the new exact-five result nor any stronger downstream domain reduction is used by those inputs.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_six_remainders_exact5_18/verify.py`.

- Data SHA256: `4b63a3009855d8836cdd4efa423e7b43cd9d118633a400f7d6fb135c70568b14`.
- Verifier SHA256: `1cc26d0a2a28a7cc3b3201edd8306ba356fe648e1a5686a87f6d6ee41a9e0c52`.

Local replay and Agent2's [independent mathematical and finite review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate actual-matrix audit reconstructs all 255 point matrices and 4,704 kernel/image cases, including the nonvanishing full `D` covectors and augmented ranks. Lean formalization remains pending. No solver, production packet or admission is involved.
