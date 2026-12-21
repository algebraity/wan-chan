# Field-extension audit for the later algebraic-closure phase

This audit does not change the present priority: first establish the exact rank over F2, then transfer the completed result to WAN-CHAN. It records which parts of the new lower-bound argument can and cannot be carried into a subsequent study over the algebraic closure of F2.

## The universally valid comparison

If `K` is an extension of F2 and `T` has a decomposition over F2, the same elementary tensors and coefficients form a decomposition of the scalar-extended tensor over `K`. Therefore

`rank_K(T extended to K) <= rank_F2(T)`.

In particular, the existing 19-term binary decomposition supplies an upper bound19 over every field of characteristic2, including the algebraic closure. A lower bound proved only over F2 does not follow in the reverse direction from this comparison.

Matrix ranks of the binary contraction matrices are unchanged under field extension. Indeed, a nonzero binary determinant minor remains nonzero in an extension, while all larger minors that vanish over F2 are literally zero elements and continue to vanish. The elementary lower bounds coming solely from these matrix ranks are therefore stable. Generic multilinear restriction, substitution, minimality, tensor-automorphism and rank-one-summand arguments also remain valid when stated over an arbitrary field, provided their separate tensor-rank premises have been proved over that field.

## Finite-field dependencies in the new chain

The new128-step contradiction is specifically a binary-field argument:

* The direction classes and pencil/subspace lists enumerate the255 nonzero binary vectors and finite binary subspaces. The336 automorphisms remain genuine symmetries over extensions, but their finite orbits do not cover all extension-field directions or subspaces.
* The plane identity `2 live(W)=wt(x)+wt(y)+wt(x+y)` relies on a nonzero binary functional taking value1 at exactly two of the three nonzero binary points of the plane. An extension-valued functional can be nonzero at all three points, so the identity cannot simply be reused with nonzero-support counts.
* The U rule groups nonzero restrictions to a binary3-space into exactly seven masks. Extension-valued restrictions are not exhausted by these seven binary functionals.
* The multiset P rule enumerates63 nonzero binary covectors in a binary6-dimensional annihilator. Extension-field annihilators contain additional covectors and elementary tensors.
* The Q/D moment identities are identities for binary-valued linear functionals on a finite binary input domain. In particular, the first-moment balance and the Krawtchouk character expansion do not apply unchanged to arbitrary extension-valued factors.
* Every Boolean SAT/LRAT refutation excludes binary assignments only. Its polynomial tensor equations having binary coefficients does not make the Boolean refutation an algebraic-closure certificate. A general extension-field refutation would need an appropriate field-independent argument or a polynomial ideal certificate that excludes all extension-valued solutions.
* The certified centralizer, pencil and3D tensor ranks must each be re-audited over the intended field. Ordinary matrix rank is extension stable; tensor rank need not be, so a finite enumeration or Boolean certificate for a tensor-rank lower bound supplies no automatic extension-field lower bound.

Thus the new floor8 theorem and rank18 candidate should be catalogued with base field exactlyF2. Their strongest reusable content for the later phase consists of the generic restriction/counting architecture, the binary19-term upper-bound witness and the elementary contraction ranks. A universal algebraic-closure lower-bound lift remains a separate mathematical requirement.
