# The P5 offset forces sharp ranks at the original I/H common point

Every remaining precise P3/H4 expression has one original full I/H common kernel point t of actual rank four. Let m be its nonzero P5 offset. If m(t)=1, the active full B_G columns at A=t are independent and the active full C_G span is exactly im(M_t), of dimension four. Consequently A(t) is four or five when t is SEM, and exactly four when t is FLAG. If m(t)=0, A(t) cannot be four: it is at least five for SEM and at least six for FLAG. These are necessary rank conditions and transfers, not a P3/H4 exclusion. The certified global interval remains 18–19.

Use the [complete unique original I/H kernel-line theorem](../semisimple_near5_thirteen_mu1_P3H4_zero_P_kernel_line18/README.md) and the [full P5 group/code form](../semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/README.md). Every original G first/third factor annihilates the original SEM center x. The physical point t commutes with x, and all original I/H first factors vanish at t, so the complete actual A=t slice is supplied by G9. All factors are the original full covectors; no projected equality is substituted for a full one.

## Offset one: no relation fits inside the active set

Write K for the original G slots with A_j(t)=1. The entire full B_G relation space is the two-dimensional ordinary formal diagonal code of P5. It is zero at every projected-zero-product slot and constant in each repeated nonzero projected group. The six possible groups are `(a,a+m)` with a neither zero nor m. At least five are occupied. Their three transpose classes each consist of `(a,a+m)` and `(a+m,a)`.

If m(t)=1, exactly one point in each transpose class has first value one at t; its transposed partner has first value zero. Each nonzero diagonal-code word selects two complete transpose classes. At most one of the six groups is missing, so at least one selected class has both groups occupied. In particular the code word has a nonzero coordinate outside K. Hence **no nonzero full B relation is supported inside K**. Zero-product slots cannot change this because every full B relation vanishes in them, even when their other projected factor is nonzero.

The original full B_K columns are therefore independent. The full actual matrix M_t is the product of this injective column map with the active full C_K map. Its row image is consequently the complete span of C_K. Since M_t is symmetric of rank four, that span is exactly N_t=Ann(rad(M_t)), of dimension four. In particular each active C_K annihilates rad(M_t) and v. The latter also follows from the actual zero M_v(t), but no nonzero-factor guess is needed.

The actual point floor gives |K|>=4. Each C_K is zero on rad(M_t), so the universal SEM-live-thirteen theorem bounds |K|<=5 when t is SEM, and the earlier actual FLAG-live-fourteen theorem bounds |K|<=4 for FLAG. In the SEM |K|=5 case, these five zero slots force selected C radical-live count exactly thirteen at t. This is a complete near-five orientation with the original K slots, retaining every full factor. It is a transfer to subsequent cases, not a negative result here.

## Offset zero: a positive relation excludes tight four

If m(t)=0, the ordinary diagonal word q_j=A_j(t)C_j(t) is a full B_G relation supported inside K. It is nonzero: four of the six possible P5 groups have a(t)=1, and at most one group is missing. Repeated groups and original projected-zero slots preserve this nonzero relation.

If |K| were four, the actual rank-four A=t contraction would be tight and its full B_K columns independent. The nonzero supported relation q is a contradiction. Thus A(t)>=5, strengthened to at least six for a FLAG t by the earlier actual no-FLAG-five theorem. No global minimum-six assertion is used at SEM points.

## Fixed original outside-factor cuts

At offset one and A(t)=4, tightness puts both full B_K and C_K inside N_t. There are already four zero radical restrictions in each family. At a FLAG t, the live-fourteen floor permits exactly these four zeros, so no original B_I or original C_L may also lie in N_t. At a SEM t the live-thirteen floor permits at most one such additional zero in either family. These outside original slots are disjoint from K.

At offset one and SEM A(t)=5, selected C already has five zero restrictions from K, so neither original C_L can lie in N_t. The three C_P and four C_H cannot be in N_t because they evaluate one at x while x belongs to rad(M_t). The cuts concern exact full original columns and never identify their arbitrary lifts.

## Complete binary calibration and scope

The finite checker covers all seven offsets, every five- or six-occupied-point support, and all seven nonzero quotient input directions: 343 cases. For each offset-one case it gives a positive occupied group outside the active support for each of the three nonzero relation words. Every original positive multiplicity at that group supplies a literal nonzero coordinate, so all 5,880 multiplicity cases, repetitions and projected-zero-product slots are covered. Offset-zero cases record their nonzero diagonal group relation and positive active-group witness.

All 252 actual center/common-point pairs are rebuilt through the twenty-eight full tensor-preserving maps in the pinned domain theorem: eighty-four FLAG pairs and 168 SEM pairs. Their actual rank-four images and commutation with x are checked directly. The remaining point-weight lists are written explicitly. The original binary source supports also give A(t+x)=A(t)+5.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. The proof uses the exact full relation code, actual point matrices, established SEM/FLAG live floors and no-FLAG-five theorem. It uses no solver result, retained RAM history, unproved full-C_G rank assumption or guessed minimal local algorithm. Frozen ancestors are unchanged. Ordinary replay, independent review, root replay and actual Lean formalization are separate gates. No global exact-rank or extension-field result is asserted.

Independent semantic and finite review: PASS. See [the complete independent review](INDEPENDENT_REVIEW.md) and the separately generated `independent_audit.py` / `independent_audit.json`. Frozen mathematical files and the original verification receipt were preserved.
