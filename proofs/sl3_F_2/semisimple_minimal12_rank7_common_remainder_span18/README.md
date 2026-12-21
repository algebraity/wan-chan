# One common full rank-five remainder span in the SEM12 rank-seven case

Consider an ordinary at-most-eighteen-term decomposition of actual `sl3(F2)`, selected family `B` twelve-live on the radical `W=W_x` of a semisimple input `x`, and selected point weight six. Let `I6` be outside, `J12` inside, `K6` selected `x`-active, and `R6=J minus K`. Suppose the full selected inside span has rank seven, with common input kernel `span(v)`.

Then **all three full remainder spans have rank five and are the same actual five-space**:

`span(A_R)=span(B_R)=span(C_R)=S_y=D+Ann(W_y)`.

Here `D=span(tau(W,W,-))` is the fixed actual three-dimensional covector space. The common nonzero point `y` is the same for both outside-kernel/active-line constructions. If `alpha` and `gamma` are the active `A_K` and `C_K` radical lines and `U=W_x intersect W_v`, their restrictions to `U` are equal and nonzero. Equivalently

`alpha+gamma in {0,theta}`,

where `theta` is the unique nonzero covector on `W` annihilating both `U` and `x`. This reduces 36 ordered active-line pairs to twelve per actual rank-seven geometry. Both `alpha=gamma` and `alpha=gamma+theta` remain allowed.

This result is scoped to selected full inside rank seven. It does not apply to the full rank-eight selected branch, exclude the rank-seven branch, or provide a tensor realization. It uses no no-FLAG-five theorem, global minimum-six premise, global ordinary lower-eighteen premise, or original nonzero/distinct-column assumption. Full factor extensions and zero projections are retained.

## Inherited actual rank-seven geometry

The [inside full-rank theorem](../semisimple_minimal12_inside_full_rank18/README.md) gives `B(v)=4`, a two-plane `U=W_x intersect W_v` avoiding `x`, and

`span(A_I)=span(C_I)=Ann(U)` of dimension six.

Thus the two physical outside kernels are both exactly `U`. This equality is specific to the rank-seven case. Both active lines `alpha,gamma` annihilate `x` and are nonzero on `U`, by the [outside/active span theorem](../semisimple_minimal12_outside_active_span18/README.md).

The opposite full remainder ranks are five by the [exact-five theorem](../semisimple_minimal12_six_remainders_exact5_18/README.md). The [nine-domain theorem](../semisimple_minimal12_six_nine_remainder_domains18/README.md) identifies their spans as `S_(y_A)` and `S_(y_C)`, respectively, where

`{0,y_A}=U intersect ker(alpha)`, `span(C_R)=S_(y_A)`,

`{0,y_C}=U intersect ker(gamma)`, `span(A_R)=S_(y_C)`.

Each point is actual rank four. All nine actual `S_y` for a fixed semisimple `x` are distinct. The new step below bounds and identifies the full **selected** remainder span.

## Every outside full extension appears through one square block

Restrict the outside tensor to `W_A x V_B x W_C`, writing it as `Phi`. Since all outside `A,C` columns annihilate `U`, both outer supports lie in the two-dimensional covector space

`T=Ann_W(U)`.

Evaluation at `x` is nonzero on `T`, because `x notin U`. Its one-dimensional kernel is `span(theta)`. Minimality of the twelve-term SEM restriction gives `A_J(x)=C_J(x)=0`. The actual zero contractions `tau(x,V,W)=0` and `tau(W,V,x)=0` therefore show that `Phi` itself vanishes when either outer input is `x`.

Consequently, for one arbitrary full covector `b` in the selected mode,

`Phi=theta tensor b tensor theta` on `W x V x W`.

This includes `b=0`. It is a full eight-coordinate identity in the middle factor. For example, choose a basis of `T` consisting of a covector evaluating to one at `x` and `theta`; the two zero slices force three of the four outer coefficient covectors to zero. No outside column, frame extension or point-support profile is fixed.

## The outside coefficient is already in the selected remainder span

Put `H=ker(alpha)` inside `W`. Since `alpha` is nonzero on `U` while `theta` annihilates `U`, the two lines are different. Thus `theta|H` is nonzero. Choose `h in H` with `theta(h)=1`.

Alternation gives `tau(h,V,h)=0`. On that restriction the selected-active `K` block vanishes in the first mode, and the outside block is exactly `b`. Hence

`b=sum_(j in R) A_j(h) C_j(h) B_j`.

In particular **the full `b` belongs to `span(B_R)`**. This step requires neither independence of `B_R` nor any projected-span inference.

## The selected six-column remainder cannot be independent

Suppose the six full `B_R` columns were independent. The preceding membership gives unique coefficients `m_j` with `b=sum_R m_j B_j`. On a formal vector `Z in H`, alternation and the square outside block give the ordinary homogeneous polynomial identity

`sum_R (A_j|H)(Z) (C_j|H)(Z) B_j = theta(Z)^2 b`.

The `K` block vanishes because `A_K|H=0`. Comparing raw quadratic coefficients and using full column independence forces

`(A_j|H)(Z) (C_j|H)(Z)=m_j theta(Z)^2`

for each remainder slot. All these forms annihilate `x`, so they may be written on `H/span(x)`, dimension two. If `m_j=0`, one factor is zero. If `m_j=1`, unique factorization over `F2` makes both forms equal `theta|H`. No Boolean square reduction is used.

It follows that the entire `R` tensor on `H_A x V_B x H_C` equals

`theta|H tensor b tensor theta|H`.

This is precisely the outside block there, so the two cancel in characteristic two; `K` is zero there as well. The actual tensor would vanish on this restriction. But the actual `W` cube is the alternating volume tensor on `W/span(x)` and `H/span(x)` is a two-plane, so `tau(H,H,W)` is nonzero. The finite data supplies a literal nonzero triple for every actual case. This contradiction proves `rank(B_R)<=5`.

## Full image gives equality and one common point

On `H_A x V_B x W_C`, the full selected-mode flattening image of the actual tensor is exactly `D`. The outside contribution has output in `span(b)`, already contained in `span(B_R)`; `K` vanishes in the first mode, and `R` has output in `span(B_R)`. Thus

`D subset span(B_R)`.

At `A=y_A`, only `R` contributes to the actual point matrix, so `Ann(W_(y_A))` also lies in `span(B_R)`. As before, some `d in D` evaluates nontrivially at `y_A` while the matrix image annihilates that point. These two spaces generate the five-space `S_(y_A)`. The new upper bound five therefore gives

`span(B_R)=S_(y_A)`.

Repeating in the opposite mode gives `span(B_R)=S_(y_C)`. Distinctness of the actual nine-spaces forces `y_A=y_C=y`. Their existing opposite span identifications now imply

`span(A_R)=span(B_R)=span(C_R)=S_y`.

Since the nonzero restrictions `alpha|U` and `gamma|U` have the same kernel point, they are equal over `F2`. Their difference annihilates `U` and `x`, so it is zero or `theta`. Moreover all three remainder families now annihilate both `x` and `v`: this is already true for selected `B_R`, and equality of full spans transfers it to the two other modes. This is a consequence, not an input ansatz.

## Complete calibration and scope

The data covers all 336 actual rank-seven `(x,v,U)` geometries. For each geometry it lists all six eligible active first-opposite lines, giving 2,016 cases. Each includes a point `h` with `theta(h)=1`, the actual full twelve-covector partial image, a nonzero `H x H x W` triple, the rank-five actual `S_y`, and a full `D` covector nonzero at `y`. The twelve compatible ordered active-line pairs are checked exactly, for 4,032 records total. The sixteen outer-support truth cases and all 48 ordinary two-variable zero/square factor products are also checked, keeping squares explicit and retaining zero factors.

The full matrix-space proof is stated above. No count-only profile assumption, selected/opposite U-live-ten bound, universal FLAG-five exclusion, solver, partial tensor control or outside-source classification is used. The full rank-eight selected branch remains separate.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_rank7_common_remainder_span18/verify.py`.

- Data SHA256: `243fc889578984cf62568831fb6bf9118f10efd981c8c3bf7452d60d6d61e77e`.
- Verifier SHA256: `0526acb15ca53c447b7a7a6cc653b6269d05a5d5b247607f00bcd01253b1151c`.

Local replay, the [independent Agent2 review](ANALYTIC_INDEPENDENT_REVIEW.md), and the root replay pass. Lean composition remains pending. The certified ordinary global interval remains eighteen to nineteen.
