# Outside full bases and active-line transversality in the remaining SEM12 branch

For an ordinary actual `sl3(F2)` decomposition with at most eighteen
terms, fix a SEM input x. Let selected B have twelve radical-live slots
J on W=ker M_x, with point-active K and complement R=J\K. Let I be the
at most six slots outside J.

If the selected point weight k is at least five, then each of the two
full covector families on `I union K` spans dimension at least seven:

`rank(A_(I union K))>=7`, `rank(C_(I union K))>=7`.

At **selected point weight six**, this forces both outside full families
to be independent six-column bases of six-dimensional subspaces. Their
active K restrictions to W are the two previously proved nonzero lines,
and each line is nonzero on its own outside common kernel H. The two
physical kernels H_A,H_C have dimension two, lie in W, and avoid x; they
are retained separately and may coincide. The full active and outside spans intersect exactly
in Ann(W) and together span dimension seven.

No no-FLAG-five, global minimum-six, global lower bound eighteen, or
original nonzero-factor assumption is used. In particular no zero full B
column is removed by this statement. It is a necessary normal form for
the remaining branch, not its exclusion or a rank-nineteen claim.

## A generic common-kernel tradeoff

Minimality of the selected twelve-term restriction gives A_J(x)=C_J(x)=0.
The opposite x contractions show that both outside full spans contain
Ann(W), dimension four. For either chosen opposite family A, let
`S=span(A_I)` and `H=Ann(S)`. Since |I|<=6, dimH>=2; H is contained in W
and does not contain x because some outside A_i(x) must supply the actual
nonzero x slice.

Let `G=H intersect ker(A_K|W)`. If dimG>=2, choose a binary two-plane U
in G. It is contained in W and avoids x. Every I and K factor in this
opposite mode vanishes on U, leaving at most 12-k<=7 terms. But the
[complete avoiding-center pencil bound](../semisimple_minimal12_point5_obstruction18/README.md)
gives rank at least eight. Therefore dimG<=1. Since G is exactly the
common full input kernel of A_(I union K), its full column span has rank
at least seven. The C argument is identical.

Writing s=rank(A_I) and p=rank(A_K|W), the dimension estimate also gives
`s+p>=7`. The intersection statement is stronger than this scalar bound
and retains its exact physical subspaces.

## Selected point six

The independently reviewed [SEM12 active-line theorem](../semisimple_minimal12_active_lines18/README.md)
gives both active radical ranks p=q=1. Each full active K span contains
Ann(W) and has dimension five. If an outside span had dimension at most
five, the sum of it and the active span would have dimension at most six,
because their intersection contains Ann(W), contradicting the new lower
bound seven. Thus both outside full spans have dimension exactly six.
All six slots are required; the full A_I and C_I columns are independent
and nonzero as consequences, not as premises.

The active line alpha cannot belong to the two-dimensional quotient
outside span S/Ann(W), since that would make the active full span a
subspace of S and leave the union rank six. Equivalently alpha is
nonzero on H=Ann(S). Thus H is a two-plane avoiding x and the active line
has one nonzero kernel point in H. The outside and active full spans
have dimensions six and five, intersect in Ann(W) dimension four, and
their sum has dimension seven.

For every SEM x there are 28 possible H, and precisely six of the seven
nonzero W covectors annihilating x are nonzero on each H. The packet
stores all **168 ordered plane/line choices per x**, with no simultaneous
normalization of the two opposite modes. The pairs for A and C remain
independent except for the original tensor equations and earlier marker
parity. In particular H_A and H_C need not coincide.

If both opposite x weights equal six, the two *evaluation row spaces*
A_I|W,C_I|W inside F2^6 equal the two-dimensional kernel of the four-rank
B_I column map and contain the all-ones vector. Those row spaces should
not be confused with the two separately retained physical input kernels H_A,H_C in
W. The old binary Hadamard-closure conclusion for the outside double-W
block remains valid, with all unit-kernel/zero-B possibilities retained
unless a separate proved optimality argument is explicitly invoked.

## Finite replay and status

The verifier reconstructs all 28 actual SEM radicals, all 784 possible
outside kernel planes and every one of the 4704 ordered plane/line
choices, their unique zero points and actual contraction ranks. The
inherited avoiding-center pencil record for each H is pinned. It also
checks the elementary rank/line dimension cases used in the proof.
Agent4 independent review passes (0.359s; exact full 4704-choice replay). Lean composition remains pending. No solver or
production change is involved.
