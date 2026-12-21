# Independent release review of the internal ordinary lower bound sixteen

**Accepted scope:** every ordinary bilinear formula for the actual algebra
`F₂[x]/(x⁷)` has at least sixteen summands. The two input functional families
are independent. Output vectors are arbitrary, and zero and repeated summands
are allowed. This is a lower bound, with no SAT/UNSAT or exact-rank conclusion.
The immutable [formal binding](agent4_formal_binding.json) authenticates the
actual accepted compiler records and the independent finite-data checks.

The target is the genuine quotient, not a cyclic product or a symmetric-factor
restriction. [Quotient.lean](../../../lean/T_7_2/encoding_semantics/Quotient.lean)
constructs the power basis of `AdjoinRoot (X^7)`, proves that powers of degree
at least seven vanish, and identifies its product with the tensor
`T(i,j,k)=1` exactly when `i+j=k`. `coefficientExact` quantifies over every
coefficient of that tensor. The arbitrary length parameter and separate
`u,v,w : Fin r → Vec` introduce no nonzero, distinctness, normalization or
fixed-length premise.
[ActualForms.lean](../../../lean/T_7_2/encoding_semantics/ActualForms.lean)
converts each arbitrary quotient-linear functional independently to a
coefficient dot product. Its exact-formula equivalence supplies the actual
functional endpoint, including arbitrary quotient output elements.

The universal support argument has been reviewed independently of the native
certificate verification. In
[Support.lean](../../../lean/T_7_2/rank_16_lower_bound/Support.lean), a coordinate
form acts nontrivially on the kernel of a nonzero coordinate covector `h`
precisely when it is neither zero nor `h`. The annihilator argument is explicit
over `F₂`. Consequently each nonzero coordinate form is active on exactly
`2^n−2` of the `2^n−1` nonzero coordinate kernels.
[Averaging.lean](../../../lean/T_7_2/rank_16_lower_bound/Averaging.lean) proves
the resulting exact double count and its strict integer lower-bound rule.
[Words.lean](../../../lean/T_7_2/rank_16_lower_bound/Words.lean) and
[Covectors.lean](../../../lean/T_7_2/rank_16_lower_bound/Covectors.lean) prove
that words `1,…,2^n−1` enumerate every nonzero coordinate covector bijectively;
the sums in the finite adapters therefore cover the whole required family.

Every child transfer has an actual tensor identity and explicit coordinates.
[Transport.lean](../../../lean/T_7_2/rank_16_lower_bound/Transport.lean) proves
that an identity `H((P a)(Q b))=ab` transports an exact formula to first forms
`Pᵀu`, second forms `Qᵀv`, and outputs `Hw`. The orientation agrees with the
saved column matrices. For each child generator `Cj`, the coordinate witness
`zj` satisfies `h·zj=0` and `P(Cj)=Σ Bi(zj)i`. Thus any active child summand
is active on the parent coordinate kernel. Containment suffices: neither
equality of spans nor an orbit census is a premise. The formal transfer uses
the checked tensor identity; the saved matrix inverses are independently
verified native data and are not additional formal hypotheses.

The three injectivity nodes use the complete rule in
[Injectivity.lean](../../../lean/T_7_2/rank_16_lower_bound/Injectivity.lean).
Multiplication by the algebra unit shows that some first form evaluates
nontrivially at the selected nonzero actual point. Its own coordinate covector
is one of the covered kernels and excludes that summand, so the child lower
bound gains one. The explicit point-nonzero condition, all covectors evaluating
to one there, and strict earlier child indices are retained in the finite
instance. Unsupported covectors are discharged by actual finite contradictions,
not omitted from an unrestricted sum.

All thirty leaves prove universal support bounds. Twenty use actual point
contraction bounds `7−valuation(a)` and the exact binary plane identity: every
active coefficient pair is nonzero on exactly two of `a,b,a+b`. Ten use the
actual reduced slices `I,N`, the identity `N²=0`, and a saved inverse minor to
bound `rank(N)` below. The generic closed
[square-zero pencil theorem](../../../lean/T_6_2/square_zero_pencil_bound/Pencil.lean)
has slice pair `I,I+N`; the basis change `(a,b)→(a,a+b)` preserves the active
pair predicate. [Planes.lean](../../../lean/T_7_2/rank_16_lower_bound/Planes.lean),
[SquareLeaves.lean](../../../lean/T_7_2/rank_16_lower_bound/SquareLeaves.lean),
and all actual [leaf checks](../../../lean/T_7_2/rank_16_lower_bound/LeafChecks.lean)
retain these slice, square-zero and inverse-minor premises.

[Induction.lean](../../../lean/T_7_2/rank_16_lower_bound/Induction.lean) proves
every node by strong induction on its index. `Proven` means a bound for every
length and every exact ordinary formula. Each averaging rule supplies a cover
for every nonzero coordinate covector, a strictly earlier child, and the
strict averaging inequality. Each injectivity rule retains its selected point
and every required cover. The actual 200-node assembly supplies these rules
internally. At root 199, all 127 covectors occur: 120 child bounds are 15,
six are 14, and one is 13. Their sum is `1897>126·15=1890`. The root support
is therefore at least sixteen. Support is a subset of the original summand
indices and is at most `r`, yielding `16≤r`.

The separate read-only [literal checker](verify_lean_literals.py) parses every
actual Lean constructor and the bounded getter expressions, rather than
trusting the exporter. It compares all 441 map records, all 200 node records,
and all 2,941 edge-coordinate arrays to the frozen original certificate and
additive coordinate certificate. It checks all getter branch regions and
unbounded defaults, 8,263 map/node getter cases and 6,690 coordinate getter
cases. The 10,563 coordinate vectors satisfy their actual kernel equation and
seven transported-vector scalar equations, totaling 84,504 scalar checks.
It also checks all finite map and edge theorem subjects, all 200 rule subjects
and cover references, all thirty leaf parameters, all required covector lists,
and the full 441-map and 200-node final case assemblies. These checks bind the
literals to the mathematical input; they are not premises of the Lean proof.
The earlier [native review](agent4_native_review.md) and
[native binding](agent4_native_binding.json) remain unchanged and separately
corroborate every actual invertible isotopy and the complete mathematical
certificate.

The accepted universal endpoint and its four direct `@` type guards are:

| Guard in `EndpointTypes` | Unconditional statement |
| --- | --- |
| `coefficient_lower` | Every exact ordinary coordinate formula satisfies `16≤r`. |
| `genuine_quotient_lower` | Every formula computing the genuine quotient product satisfies `16≤r`. |
| `actual_functional_lower` | Every actual quotient-linear bilinear formula satisfies `16≤r`. |
| `excluded_fifteen` | No exact ordinary formula has length at most fifteen. |

The [Complete source](../../../lean/T_7_2/rank_16_lower_bound/Complete.lean)
and [exact type guards](../../../lean/T_7_2/rank_16_lower_bound/EndpointTypes.lean)
contain no certificate-acceptance, search-result, outside rank-bound,
classification, or `NoThirteen` premise. The direct aliases check their entire
types with explicit references. Only `propext`, `Classical.choice`, and
`Quot.sound` occur in their actual successful axiom reports. The finite
identities use kernel-checked `decide` and the proved interpretation bridges,
with no `native_decide` or new axiom.

The decisive physical scope is Root's immutable
[109-source release audit](../../../results/T_7_2/rank_16_lower_bound/formal_verification.json),
SHA-256 `cbcddabdf4c007a7b8171f0603a226c8bbf58e78765d69f8a7520b2887d595c3`.
It records 105 exact original accepted object reuses and four fresh successful
commands: T6 quotient, T6 pencil, T7 `Complete`, and T7 `EndpointTypes`.
[The independent compiler binding checker](verify_formal_bindings.py)
physically rehashes every source, the original accepted object bytes, every
copied reuse object, every original before-command manifest, and each actual
imported source/object tuple. It checks the recursive import graph and the
complete closure. All 109 unique original manifests and 1,956 imported tuples
pass; 4,159 axiom reports are standard. It checks the exact source types and
the actual object bytes, without inferring object equality from source hashes.
The final `Complete` object is
`8595a4bf7ad568fb13b0b8515c2aa8ead00038269616a12cc543e7976b1c4c15`;
the final guard object is
`53189f6d6d10f11edaf925a02da38d75b232fb4240fa2248841632ce80e426fd`.

The original Agent 3 audits are also authenticated separately: its 108-source
complete scope and 109-source type scope retain their actual accepted object
versions. Exactly two historical producers, T6 quotient and T6 pencil, lack
before-command import manifests. Their accepted object bytes and exact copies
still pass, but that provenance limit remains explicit. Root freshly compiled
both in its clean release scope; later records are not retroattributed to
those historical commands. The two new T6 object versions differ from the
historical versions, while the other 107 release objects match their actual
Agent 3 counterparts byte for byte. Both versions have been physically checked.

Lean is 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`; mathlib is
`d13f23b723b8a846827a245b89c10fc7d3f11612`.
[Fresh-source reproduction](../../../lean/T_7_2/rank_16_lower_bound/reproduce.md)
checks the whole public closure without retained private objects. The
independent release checker itself is read-only and runs neither Lean nor a
solver. This release authenticates the internal lower bound sixteen. It does
not certify an UNSAT event in the live length-seventeen search or determine
the exact ordinary rank.
