# Plane-orbit65 live bound10 for decompositions of length18

For every decomposition of the sl3(F2) trace tensor with at most18 elementary tensors, each of its three factor families is live on every plane of pencil orbit65 at least10 times. Its representative is `W={0,46,153,183}`, and the orbit has8 planes. Zero and repeated factors are allowed. The proof uses only previously certified pencil ranks: no rank17/18 minimality premise, elementary slice floors, flag floor6, distinctness premise or3D tensor-rank certificate is needed.

This is a necessary condition for the ongoing rank18 search. It is not by itself a new lower bound for the entire tensor.

## Proof

Pad a shorter decomposition with zero elementary tensors to length18. Fix any mode's covector family. Restricting the decomposition gives `live(P)>=R(T restricted to P)` for every plane `P`.

The plane `W` has certified pencil rank9. Every one of its63 three-dimensional extensions `U` has exactly seven planes: `W` of rank9 and six other planes of rank10. The geometry and ranks are explicit finite consequences of the existing pencil table and are independently checked in `verify.py`.

Every nonzero restriction of a binary covector to a three-dimensional `U` vanishes on exactly one of its seven planes and is live on the other six. A zero restriction is live on none. Hence, for any factor family,

`sum_{P plane in U} live(P)=6 live(U)`.

The seven pencil lower bounds therefore imply `6 live(U)>=9+6*10=69`, and the integer count satisfies `live(U)>=12`.

Suppose `live(W)=9`. Exactly nine factors vanish on `W`. Their evaluation defines a binary code of length9 on the six-dimensional quotient `V/W`, which has64 inputs. Every nonzero quotient vector corresponds to an extension `U`, and its coordinate weight is

`live(U)-live(W)>=12-9=3`.

Therefore this evaluation is injective, the image code has64 words, and each of its nonzero words has weight at least3. Radius1 Hamming balls around distinct words are disjoint, each has10 elements, and all lie in the512-element space `F2^9`. This gives `64*10<=512`, a contradiction. The radius1 Hamming bound is already formally proved as `Sl3Rank.hamming_bound` in `lean/Sl3Rank/Codes.lean`.

Thus `live(W)!=9`; the existing pencil bound9 raises to10. Tensor automorphism transport applies the same argument to all8 orbit planes and every mode. No condition requiring the nine retained coordinates to be nonzero or distinct was used.

## Alternative finite moment certificate

`certificate.json` also gives an exact rational certificate for the full-domain weight histogram of the nine retained coordinates. Its only equality is total64. It assumes zero count at least1, all Krawtchouk moments1..9 nonnegative, and prefixes at weights0,1,2 at most1. The first moment is not set to zero, so zero coordinate factors remain allowed. The full-domain character-sum proof is `../domain_macwilliams/README.md`. This supplies a short formal route if constructing the quotient image code is inconvenient: count all256 inputs directly, scale the right-hand sides by4, and apply Farkas.

## Verification and solver admission

Run `python3 proofs/sl3_F_2/plane65_capacity18/verify.py`. It independently expands the pencil geometry, verifies all63 extension rank profiles, reconstructs the all-moments system, and checks the rational certificate exactly. It invokes no optimizer or SAT solver. `verification.json` records hashes and exact margins. Formalization by Agent3 and its semantic audit are required before Agent1 may admit these clauses to the persistent rank18 search.

The concrete Boolean consequence for each orbit plane `{x,y,x+y}` is

`wt_m(x)+wt_m(y)+wt_m(x+y)>=20`

in each of the three modes, equivalently at least10 terms with `f_t(x)=1` or `f_t(y)=1`. This follows from the binary plane identity. The bound is specific to length at most18; it is not asserted for19-term decompositions.
