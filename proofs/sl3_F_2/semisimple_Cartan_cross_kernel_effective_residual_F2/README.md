# Cartan codes only need the effective residual image to be small

Fix distinct commuting SEM inputs x,z of the binary trace-bracket tensor and
put E=span(x,z). Use ten original terms H with full first rank six. Suppose
their full slices are sum A_H tensor B_H=M_x and sum A_H tensor C_H=M_z,
their evaluation codes B_H(W_x) and C_H(W_z) both have rank four, and every
B_H(z)=C_H(x)=1. Suppose the full cross restriction on V_A times W_x times
W_z is the sum of these ten original terms and a residual whose first image
lies in a full covector subspace Z.

These conditions are inconsistent whenever dim(Z intersect Ann(E)) is at
most two. In particular they are inconsistent when Z is spanned by at most
three full covectors all restricting to the same nonzero functional on E.
No intrinsic restriction rank, global tensor-rank bound or extension-field
conclusion is assumed or proved.

## The actual cross image lies in Ann(E)

For b in W_x and c in W_z, invariance of the trace pairing gives
tau(x,b,c)=tau([x,b],c)=0 and tau(z,b,c)=tau(b,[c,z])=0.
Thus tau(-,b,c) belongs to Ann(E). The six independent cross images in the
[actual Cartan geometry](../semisimple_Cartan_cross_kernel_obstruction_F2/README.md)
span this entire six-space, for each of the168 actual ordered pairs.

## Matching original codes give a four-dimensional graph

Let L:F2^10 to V* be the full A_H column map. Its kernel has dimension four.
Both rank-four radical evaluation codes lie in that same kernel by the two
full slice identities. Hence the codes coincide. Their injective evaluation
maps give a four-dimensional graph of matching pairs (b,c), containing(z,x)
because both anchor codewords are the all-one word. Quotienting the graph
by this anchor gives an invertible graph between the two three-dimensional
Cartan quotient spaces.

For a matching original word f the H contribution is sum A_h f_h^2, equal
over F2 to L(f)=0. Consequently every actual cross output on the graph is
a residual output and lies in Z. It also lies in Ann(E) by the preceding
paragraph, so its span has dimension at most two.

The [complete invertible-graph calculation](../semisimple_Cartan_cross_kernel_weighted_obstruction_F2/README.md)
shows that every such graph has cross-output span dimension at least three.
Its coordinates are v_i(Lv)_j for i distinct from j, in six independent
physical image directions. The168 invertible quotient maps have image ranks
3,4,5,6 with counts1,18,87,62. This contradicts the effective residual bound.

This uses no assertion that Z itself has dimension at most two. If Z is
spanned by three full covectors with the same nonzero restriction to E,
its restriction map to E has rank one, so rank-nullity gives
dim(Z intersect Ann(E))=dim(Z)-1 at most two. Repeated or dependent original
first covectors are included. No change of original factors is made.

## Calibration and scope

The verifier pins both reviewed Cartan ancestors. It directly rebuilds all
168 physical cross images in a separately pinned trace model, verifies their
full image equals Ann(E), and re-enumerates every invertible quotient graph.
For each physical pair it also gives a literal three-dimensional Z whose
effective image has dimension two, illustrating the added scope beyond the
earlier dim(Z) at most two theorem. These Z are linear-space controls, not
decompositions or tensor witnesses.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze, ordinary replay,
independent semantic review, root replay and actual Lean composition remain
separate gates. No solver or retained proof history is used. The certified
ordinary tensor-rank interval remains18–19.

Independent semantic and finite review: PASS. See [the complete independent review](INDEPENDENT_REVIEW.md) and `independent_audit.py` / `independent_audit.json`. Frozen source, data and original verification receipt were preserved.
