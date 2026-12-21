# A binary code-intersection obstruction across two Cartan centralizers

Let x,z be distinct commuting SEM inputs for the actual trace-bracket tensor over F2. Write W_x,W_z for their four-dimensional centralizers. Suppose a set H of at most eleven original ordinary summands has the following properties:

- The full A_H span has dimension at least six.
- The evaluation maps b↦(B_h(b)) on W_x and c↦(C_h(c)) on W_z both have rank four.
- The full matrix identities `sum_H A_h tensor B_h=M_x` and `sum_H A_h tensor C_h=M_z` hold.
- Every B_h(z) and C_h(x) equals one.
- On `V_A times W_x_B times W_z_C`, the original tensor is represented by these H summands alone.

These conditions are inconsistent. This is a conditional obstruction for full physical factors. It assumes no global rank bound, SEM12 exclusion, FLAG theorem or optimality. Its use of binary codewords is explicit; no algebraic-closure claim is made.

## The actual cross-centralizer map

Because z is central in W_z and x is central in W_x, the cross bracket descends to

`(W_x/span(z)) times (W_z/span(x)) -> V*`.

Both quotient spaces have dimension three. For all168 actual ordered pairs, the verifier supplies bases b1,b2,b3 and c1,c2,c3 such that `[bi,ci]=0` for each i, while the six off-diagonal trace-bracket images `[bi,cj]`, i≠j, are linearly independent. Hence two nonzero quotient vectors commute precisely when each lies on the same one of the three matching coordinate axes.

There is no two-dimensional linear graph of commuting pairs with injective projections to these quotient spaces. For a direct proof, parameterize a putative graph by two binary variables. Let f_i,g_i be its three coordinate linear forms on the two sides. Independence of the six off-diagonal images gives f_i*g_j=0 as functions whenever i≠j. Two nonzero homogeneous linear forms on F2^2 always simultaneously take value one: if equal, choose an input where they are one; if independent, prescribe both values. Thus each off-diagonal pair forces at least one form to vanish. Injectivity on the first side requires at least two nonzero f_i. They force all g_j to vanish, contradicting injectivity on the other side. The verifier supplies the nine elementary common-one witnesses and also checks all294 two-dimensional graphs as a finite calibration.

Consequently a linear graph of commuting pairs in W_x times W_z containing the pair(z,x), and having both projections injective, has dimension at most two. Quotienting by span(z,x) preserves injectivity and would otherwise produce the forbidden two-dimensional graph.

## The forced intersection is too large

Let L:F2^H→V* send a word f to sum_H f_h A_h. Since |H|≤11 and rank(L)≥6, dim ker(L)≤5.

Let U be the four-dimensional evaluation code of B_H on W_x, and V the four-dimensional evaluation code of C_H on W_z. The two full matrix identities imply U,V⊂ker(L), because M_x annihilates W_x and M_z annihilates W_z. Therefore

`dim(U intersect V) >= 4+4-5 = 3`.

Both evaluation maps are injective, so this intersection defines a linear graph of pairs(b,c) in W_x times W_z with equal H codewords. It contains(z,x), since both words are the all-one word.

For any such matching word f, the actual tensor restriction gives

`tau(-,b,c) = sum_H A_h f_h^2 = sum_H A_h f_h = 0`.

The first equality retains the original complete covectors and uses the stated full restriction identity; the second is specifically binary. Thus every pair in the graph commutes. Its dimension is at least three, contradicting the actual bound at most two.

This argument does not replace full columns by their radical projections. Only the two evaluation codes are restricted; their common kernel is computed using the original full A_H columns.

## Verification and application scope

The source independently reconstructs all28 idempotent SEM inputs, all168 ordered commuting pairs, their full radicals and quotient anchors, and the six independent actual cross images for every pair. It does not import the proposed global completion, a solver result or an inherited SEM13 exclusion. The dimension argument and binary square identity above supply the conditional theorem; the finite graph enumeration calibrates the explicitly displayed cross-map structure.

One planned application is the remaining zero-mu weight-eleven rank-two branch when a second SEM near-five orientation would again have opposite weight eleven. That application requires a separate proof of all support and rank premises and is not silently assumed here.

Run `python -B proofs/sl3_F_2/semisimple_Cartan_cross_kernel_obstruction_F2/verify.py` after freezing. Independent audit, Lean formalization and production admission remain separate pending steps. The certified full tensor rank remains18–19.
