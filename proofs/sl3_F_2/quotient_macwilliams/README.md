# Quotient-code MacWilliams inference for live subspace bounds

This result replaces the point-subset SAT step in the candidate rank17 floor chain with an exact rational certificate whenever the associated weight-enumerator relaxation is infeasible. The lemma is valid for any subspace, not only a direction or plane. A complete contradiction chain and its premise audit are still being computed; this file establishes the inference itself.

## Definitions and hypotheses

Let `V = F2^N` and let `f_1,...,f_L` be nonzero, pairwise distinct elements of `V*`. For a subspace `S <= V`, define `live(S)` as the number of indices for which the restriction of `f_t` to `S` is nonzero. Fix a subspace `W <= V` of dimension `s`, and put `d = N-s`. Every one-dimensional subspace of `V/W` corresponds to a unique `(s+1)`-dimensional subspace `U` containing `W`.

Suppose valid bounds `b_U <= live(U)` are known for these extensions. To exclude a proposed value `live(W)=ell`, put `n=L-ell` and `k_U=max(0,b_U-ell)`. For each `k` in `{0,...,n}`, let `H_k` be the number of extensions `U` for which `k_U<=k`.

For each integer `r` with `0<=r<=min(d,n)`, consider nonnegative real variables `A_0,...,A_n` and the system:

1. `A_0=1` and `sum_i A_i=2^r`.
2. `sum_i A_i K_j(i)=0` for `j=1,2` (when `j<=n`).
3. `sum_i A_i K_j(i)>=0` for every `3<=j<=n`.
4. `(2^(d-r)-1) + 2^(d-r) sum_{i=1}^k A_i <= H_k` for every `0<=k<=n`.

Here `K_j(i)=sum_h (-1)^h binom(i,h) binom(n-i,j-h)` is the binary Krawtchouk polynomial of length `n`.

**Claim.** If all these systems are infeasible over the nonnegative reals, then `live(W) != ell`.

## Proof

Assume `live(W)=ell`. There are exactly `n` factors vanishing on `W`. They are nonzero and pairwise distinct, remain nonzero and pairwise distinct as covectors on the quotient `V/W`, and define an evaluation map `V/W -> F2^n`. Its image `D` is a binary linear code of some dimension `r<=min(d,n)`.

Let `A_i` be the number of words of `D` having Hamming weight `i`. The unique zero word gives `A_0=1`; the code has `2^r` words; every `A_i` is nonnegative. Since the coordinate covectors are nonzero, the dual code has no weight1 word. Since they are pairwise distinct over F2, the dual code has no weight2 word. The binary MacWilliams identity therefore gives constraints2 and3: `sum_i A_i K_j(i) = 2^r B_j`, where `B_j` is the nonnegative number of dual words of weight `j`.

The evaluation map has a kernel of cardinality `m=2^(d-r)`. Every nonzero codeword has exactly `m` preimages in `V/W`, and the zero word has `m-1` nonzero preimages. If a nonzero quotient vector corresponds to an extension `U`, its codeword weight is the number of factors that vanish on `W` but are live on `U`, namely `live(U)-ell`. This is at least `k_U`. Thus any nonzero quotient vector with codeword weight at most `k` belongs to one of the `H_k` extensions with `k_U<=k`. Counting these quotient vectors gives constraint4. Hence the actual weight distribution satisfies one of the displayed systems, contrary to their assumed infeasibility.

## Exact certificate checking

Write a system as `Aub*x<=bub`, `Aeq*x=beq`, `x>=0`. It is infeasible if rational multipliers `lambda>=0` and arbitrary rational `mu` satisfy

`lambda*Aub + mu*Aeq >= 0` coordinatewise, and `lambda*bub + mu*beq < 0`.

Indeed, if a feasible nonnegative `x` existed, multiplying the constraints would imply that a nonnegative scalar is at most a strictly negative scalar. Every comparison can be checked with exact integer or rational arithmetic. Numerical linear programming is used solely to discover such multipliers.

## Specializations and weaker premises

For `N=8,s=2`, this is a plane inference with quotient dimension6 and 63 extensions. For `N=8,s=1`, it is the existing direction inference with quotient dimension7 and 127 extensions. The proof also works for nondistinct nonzero factors if constraint2 is imposed only for `j=1` and constraint3 starts at `j=2`; and it works without nonzero or distinctness hypotheses if all dual moments are only constrained to be nonnegative. These weaker relaxations are being tested separately.

## Sources of valid extension bounds

Each `b_U` may be any certified tensor-restriction rank lower bound because `rank(T restricted to U)<=live(U)`. Alternatively, for a three-dimensional `U`, group the factors by their seven possible nonzero restrictions `u` to `U`, with multiplicities `m_u`. Direction weights and live plane counts are exact sums of the corresponding multiplicities. Any exact lower bound on `sum_u m_u` under previously established direction and plane bounds therefore gives a valid `b_U`. The explicit initial 3D rank certificates are dependencies only when they improve these elementary multiplicity bounds.

## Current implementation evidence

Scratch generator: `.work/analytic/quotient_chain.py`. It constructs the `s=2` systems from the existing geometric data, rationalizes discovered dual solutions, and calls the exact Farkas checker before recording every step. On the initial length17 state (flags floor6, semisimple floor4, remaining floor6), it already replaces the first historical point SAT obstruction, plane orbit2 live9, with compact exact rational certificates. Scratch evidence is preliminary until copied with an independent verifier and complete dependency audit into this result directory.
