# The beta-zero selected-weight-ten case is impossible

In the precise SEM13 near-five setup, assume `mu=1`, `C(x)=6`, support split `P3/H3`, common selected `H` radical covector `beta(x)=0`, and selected point weight `B(x)=10`. This branch is impossible. The new obstruction is a local count theorem using only actual point and pencil rank bounds; it does not use FLAG-no-five, global optimality or the analytic SEM12 closure after these hypotheses are assumed.

## A local merge with no full-expression rewrite

The original point-six defect gives a common active `A_P` radical line evaluating one at `x`, and `A_H|W=0`. The selected `B_H` restrictions all equal `beta`. Their restricted relation gives `sum_H A_h=0`. Since there are three `H` slots, their full `A` span has dimension at most two.

On the selected `W` restriction, the three `H` terms are

`beta tensor Z`, where `Z=sum_H A_h tensor C_h`.

This full opposite matrix has rank at most two. Replace it **only on this one-mode restriction** by at most two ordinary products with the same selected first covector `beta`. Pad with a zero product if its rank is less than two. All ten other inside terms remain. Every one of their selected covectors evaluates to one at `x`, because the selected own weight is ten and both `I` and `H` are point-inactive. Thus the actual `T(W,V,V)` would have a twelve-term expression whose selected first list consists of two copies of a nonzero even covector `beta` and ten odd covectors.

The full outside and inside factor coordinates remain arbitrary. This merge is not asserted to rewrite the entire original tensor into eighteen terms; only the exact restriction is used in the following necessary count bound. Zero products and repeated first covectors remain allowed.

## Seven pencil bounds leave23 odd-count patterns

Use the canonical actual input and radical basis

`x=64`, `W=[1,4,64,128]`.

Here `x` has radical coordinate mask four. The odd covectors, evaluating one at `x`, are `[4,5,6,7,12,13,14,15]`; the nonzero even possibilities for `beta` are `[1,2,3,8,9,10,11]`. Write `n_q` for the ten odd multiplicities.

The seven actual rank-ten pencils give these odd covector edges: a central edge `{7,15}`, three outer edges from center seven to `[4,13,14]`, and three from center fifteen to `[5,6,12]`. For each pencil the only vanishing odd forms are the two endpoints of its edge. A twelve-term expression of a rank-ten restriction can have at most two vanishing terms, so every edge implies `n_u+n_v<=2`. If `beta` also vanishes, the two extra beta terms only strengthen this inequality.

Every odd vertex meets an edge, hence all `n_q<=2`. Put `a=n_7`, `b=n_15`. Adding just the six outer inequalities gives

`10+2(a+b)<=12`,

so `a+b<=1`. This leaves exactly23 possibilities:

- If both centers are zero, the six leaf counts are at most two and sum to ten. Their total deficit from six twos is exactly two: one leaf is zero (six choices), or two leaves are one (fifteen choices).
- If one center is one, all six leaf bounds must be saturated: the three leaves at that center are one, and the other three are two. This gives two more choices.

The verifier checks this bounded completeness directly against every vector in `{0,1,2}^8`. It is also the elementary integer argument above, not a search or rank-classification premise.

For each of23 patterns and each of seven `beta` choices, the data gives a specific actual rank contradiction. Of these161 cases,123 violate a full actual point rank and38 violate an inherited ordinary pencil rank. Every point record includes its complete physical contraction matrix; every pencil record includes its certified witness. The contradiction allows full arbitrary opposite products, so it covers every local merged expression without product assumptions.

## Actual coverage and composition scope

Twenty-eight explicit inner physical input maps carry the canonical SEM input and its radical to every actual SEM input. All512 tensor coefficients and both inverse input identities are checked for each map. The seven even and eight odd covectors cover all covectors in each mapped radical basis, so no hidden factor normalization or covector orbit assumption is used.

The [earlier beta-zero reduction](../semisimple_near5_thirteen_mu1_six_rank2_beta_zero18/README.md) leaves only selected point ten after excluding the smaller weights; this packet closes that remaining case. That earlier reduction inherits the analytic SEM12 closure for positive active ranks. The current final count negative itself does not. Together with the separate beta-one and `P2/H4` obstructions, the precise mu-one point-six branch has no remaining support split once those proofs are composed. This package alone makes no statement about other opposite point weights or the entire SEM13 branch.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/verify.py`.

Data SHA256: `24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96`.
Verifier SHA256: `8643bf996e7c890da2cee555fb6b89dc2043dacc7da0f917188c9b0d5c37c2be`.

Primary freezing passes. Independent review and final Lean composition are pending at initial freeze. The certified global interval remains18–19.
