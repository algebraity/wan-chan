# Opposite pencil counts in the SEM12 rank-seven kernel case

Let an ordinary decomposition of actual `sl3(F2)` have at most eighteen terms. Fix a rank-four SEM input `x`, let `W=ker(M_x)`, and suppose a selected family `B` is twelve-live on `W`. Write `J` for its twelve live slots, `I` for the at most six others, and `k=wt_B(x)`.

If the full selected columns `B_J` have rank seven and `k>=5`, both other families are at least **nine-live** on the two-dimensional space

`U=W intersect ker(M_v)`,

where `v` generates the common input kernel of `B_J`. Since all outside opposite columns annihilate `U`, these are counts on `J` alone. If `K={j in J:B_j(x)=1}`, each opposite family has at least `k-3` slots on `K` live on `U`.

Consequently **SEM12 with selected point weight five forces full selected inside rank eight**. In the hypothetical rank-seven case at selected point weight six, both active opposite radical lines restrict nontrivially to `U`, and both marker supports have size at least three. At selected weight seven, whichever opposite active radical line has rank one restricts nontrivially to `U` and has support at least four. The same conditional line statement at any `k>=5` has support at least `k-3`.

These are necessary full-completion consequences. They use neither a no-FLAG-five/all-FLAG-live-fourteen theorem nor the new tight SEM-four exclusion, a global minimum-six premise, factor distinctness or a nonzero-factor ansatz. They do not exclude the remaining full selected rank-eight branch, or rank-seven cases at other point weights.

## The existing rank-seven geometry

The [inside full-rank theorem](../semisimple_minimal12_inside_full_rank18/README.md) proves `rank(B_J)>=7`. If equality holds, its nonzero common kernel generator `v` satisfies:

- `v` is actual rank four outside `W`, and `wt_B(v)=4`;
- `U=W intersect ker(M_v)` has dimension two;
- both full outside opposite spans equal `Ann(U)`, of dimension six.

There are twelve necessary candidates per SEM `x`, six FLAG and six SEM. The literal geometry in the [tight-four full-span package](../semisimple_minimal12_tight4_fullspan18/README.md) checks all 336 ordered pairs. The actual pencil on `U` has rank floor eight. For `P=span(x,v)`, its common input radical is exactly `P`; in particular `tau(U,x,V)=0` in every mode. The present verifier reconstructs those facts and their inherited pencil witnesses directly. No simultaneous coordinate normalization or classification of a preferred local algorithm is assumed.

Every outside opposite column annihilates `U`. Thus restricting either opposite mode to `U` uses only slots in `J`, and actual ordinary rank at least eight implies each opposite `U`-live count is at least eight. All full opposite and selected factors on `J` remain otherwise free.

## A generic strict count from a zero contraction

Here is the elementary argument supplying the extra one. Suppose a displayed tensor restriction to a subspace `U` uses at most `N` slots, has ordinary rank at least `rho`, and has a zero contraction at a vector `x` in a different mode. Let `k` of the `N` singleton factors in that different mode evaluate nontrivially at `x`.

If the restricted-mode live count were exactly `rho`, its displayed ordinary decomposition would be minimal. Each relevant pair-product family is then independent: a relation would absorb one term and give at most `rho-1` terms. Contracting at `x` forces every singleton evaluation on these live slots to vanish. Hence all `rho` live slots lie among at most `N-k` zero-evaluation slots. When `N-k<rho`, this is impossible. The restricted-mode live count is therefore at least `rho+1`.

This generic proof uses ordinary minimality and dimensions only and is valid over any field with the stated hypotheses. It does not assume independence of the whole, potentially longer displayed restriction. Zero terms and repeated factors outside its minimal live support remain allowed.

Apply it to either opposite `U` restriction with `N=12`, `rho=8`, and the selected-mode zero contraction at `x`. If `k>=5`, then `12-k<=7<8`. Both opposite `U`-live counts are consequently at least nine. Since `J minus K` has only `12-k` slots, at least

`9-(12-k)=k-3`

of the selected-point-active slots `K` are live on `U` in either opposite mode.

## Selected point weight five

Suppose `k=5` and the selected inside full rank were seven. The rank-four five-term slice at `x` has active opposite radical ranks `p,q` with `p+q<=1`. At least one opposite family therefore annihilates all of `W` on these five active slots, hence also `U`. Its outside `I` slots annihilate `U` as well. Only the other seven slots `J minus K` could supply the actual rank-eight pencil restriction, a contradiction.

The previously established lower bound seven on `rank(B_J)` leaves rank eight as the only possibility. This conclusion needs no selected-weight upper-eight result and no original opposite weight-five trigger.

## Refinement of the active line choices

For `k>=6`, the independently reviewed [active-lines composition](../semisimple_minimal12_active_lines18/README.md) gives positive active opposite radical ranks, and at `k=6` both are one. At `k=7` at least one is one.

If an active opposite restriction has the form `A_i|W=P_i alpha` on `K`, with `alpha!=0` and binary indicator `P`, its nonzero restrictions on `U` are either all absent, when `alpha|U=0`, or are exactly the support of `P`. The strict count just proved forces `alpha|U!=0` and `weight(P)>=k-3`.

All active opposite factors annihilate `x` by minimality on the selected twelve-live restriction. There are seven nonzero possible line values in `W*` annihilating `x`. Since `x notin U`, `span(U,x)` has dimension three, so precisely one of those seven lines annihilates `U`. The remaining six are the complete allowed line-value cover in this rank-seven case. The verifier lists them literally for all 336 geometries.

At weight six the old marker parity condition `P dot Q=0` is retained. Exhausting all binary six-slot markers with both support sizes at least three and even intersection gives 906 candidate pairs. This is a necessary marker cover, not a realizability claim. At weight seven a chosen rank-one marker has support at least four; the other opposite restriction need not have rank one.

## Verification and scope

The verifier checks all 336 actual `U,P` pairs, all 24,192 cross coefficients, their joint radicals and inherited rank-eight witnesses. It checks all seven annihilating line values for each pair, with exactly one rejected by `U`, and the complete small support-count tables. It does not classify global decompositions or run a solver. The proof above supplies the generic rank/minimality steps; the finite data supplies complete actual geometries and line choices.

The resulting weight-five full-span theorem and conditional line cuts await independent review and Lean formalization. No production formula or global tensor-rank interval is changed.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_rank7_Ulive18/verify.py`.

- Data SHA256: `b3a89ee2088cc5652370fe6153e2b4be753a78e037eb500c18bf48982486dfca`.
- Verifier SHA256: `157ba47366e197ec0c71263091d1d0d36a88f7af113fe8ea6f3f62cba2c3e5ce`.

Local replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate packed-matrix replay checks all 336 geometries, 2,352 line values, 104 live-count cases and 906 marker pairs without importing this verifier. Lean formalization is pending. The later [ten-live supplement](../semisimple_minimal12_rank7_Ulive10_18/README.md) strengthens the count and marker conclusions; this package's frozen data and verifier remain unchanged.
