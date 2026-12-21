# No invertible commuting-diagonal map to a noncommuting centralizer

This full mathematical specification precedes clean code. It is a local
linear-algebra lemma for the actual sl3 trace tensor, not an accepted H10
exclusion or a global tensor-rank bound. The proof below is complete;
clean calibration, separate review, root replay and actual Lean are later
gates. No exploratory output is a mathematical premise.

Work over F2. Let V=sl3(F2), x=diag(1,1,0), W=ker(ad_x), and let Z be any
linear subspace of V that does not contain x. There is no injective linear
map f:W→Z satisfying

`[u,f(u)]=0 for every u in W`.

In particular take Z=radical(y) for any y with [x,y] nonzero. Then x is
not in Z, so such a map cannot be an isomorphism W→radical(y).

## The distinguished center must map into itself

The actual block decomposition V=W⊕N is the direct sum of the block-
diagonal and off-block trace-zero matrices. On W, ad_x is zero, while on
N it is the identity. Consequently image(ad_x)=N and N∩W={0}.
The subspace W is a Lie subalgebra: its matrices are

`z(A)=diag(A,tr A)`, for A in Mat2(F2).

Its center is exactly span(x), because a two-by-two matrix commuting with
every two-by-two matrix is scalar. In characteristic two,
z(lambda I2)=lambda x.

Suppose f has the displayed commuting-diagonal property. Taking u=x gives
f(x) in W. For arbitrary u in W, polarize the diagonal identity at x,u:

`[x,f(u)]+[u,f(x)]=0`.

The first term belongs to N=image(ad_x). The second belongs to W because
u and f(x) belong to the Lie subalgebra W. Directness of W⊕N therefore
forces both to vanish. In particular f(x) centralizes all of W, so

`f(x) in span(x)`.

But f(x) also belongs to Z, which does not contain x. Thus f(x)=0.
Since x is nonzero, f cannot be injective. This proof never enumerates
possible maps and does not assume a generic position for Z.

The same algebraic argument applies over any characteristic-two field
with this displayed x and block decomposition. This observation concerns
only the local map lemma. It supplies no tensor-rank result over a field
extension or an algebraic closure.

## From the actual trace tensor to the commuting-diagonal condition

The bilinear trace form on sl3(F2) is nondegenerate. Indeed the trace-
orthogonal complement of all trace-zero matrices in Mat3 is the scalar
line; a scalar I3 is trace-zero only when it is zero, since3=1 in F2.
Thus

`tau(a,u,f(u))=0 for all a in V`

implies [u,f(u)]=0. A clean calibration must also reconstruct the eight-
coordinate trace Gram matrix and check its full rank directly, rather
than silently replace the coordinate evaluation pairing by this form.

## A conditional same-original H application

Suppose the SAME ten original H slots have full first columns A_h spanning
a six-space S, and their middle and third restrictions are

`b_h=B_h|W_x`, `c_h=C_h|W_y`,

where W_x and W_y are four-dimensional centralizers at noncommuting
semisimple x,y. Assume the two restriction maps have full rank four and
the same original ten columns satisfy both zero products

`sum_H A_h tensor b_h=0`, `sum_H A_h tensor c_h=0`.

The kernel of the actual ten-column A map has dimension four. The two
four-dimensional row images of b and c both equal that SAME kernel.
Hence there is a unique linear isomorphism f:W_x→W_y such that

`c_h(f(u))=b_h(u) for every original h and every u in W_x`.

Assume additionally that the actual tensor on V×W_x×W_y is supplied only
by these same ten H slots. On its diagonal after f,

`tau(a,u,f(u))=sum_H A_h(a)b_h(u)c_h(f(u))`

`                 =sum_H A_h(a)b_h(u)^2`

`                 =sum_H A_h(a)b_h(u)=0`.

The penultimate equality uses F2 specifically. The first zero-product
identity gives the last equality. Trace nondegeneracy gives the commuting-
diagonal condition, contradicting the local no-isomorphism lemma.

No factor family is replaced: f is defined by the two original evaluation
maps with a common original kernel. A future H10 reorientation proof must
derive ALL of the hypotheses above, including the same H set, both zero
products, full restriction ranks, cross-block vanishing of the original I
and G terms, and noncommutation of x,y. Those hypotheses do not follow
from this lemma or from an exploratory list. The squared-to-linear step
in this application is binary and is not claimed over extension fields.

## Required clean finite calibration

Rebuild the actual matrices, commutator, trace and trace Gram matrix from
literal arithmetic. Check the canonical W/N direct sum, action of ad_x,
Lie closure and exact one-dimensional center of W. For every actual
noncommuting semisimple y at canonical x, reconstruct W_y and x not in
W_y. In chosen physical bases, write the sixteen-unknown linear system
for [w_i,f(w_i)]=0 and its six polarized cross identities. Every kernel
map must kill x; it need not be zero. In particular do not generalize a
zero-kernel observation from a selected fifteen-point subset.

All28 simultaneous semisimple normalizations, full input/inverse/covector
maps and tensor coefficients must be checked. The common-kernel argument
is a generic same-column dimension proof; a clean application must match
the actual restriction ranks and original labels, not substitute arbitrary
independent codes. Complete JSON roundtrip, ordinary replay, separate
mathematical/finite review and root replay are further gates. Actual Lean
and production admission remain pending. Global ordinary binary rank is
still18–19, and H10 is still open.
