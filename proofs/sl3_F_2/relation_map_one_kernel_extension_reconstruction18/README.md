# Recover an original eleven-column frame from a ten-column relation map

This proof-first statement is over F2. It supplies a necessary parameter cover for the lower-image H11/AH7 case, where minimalization alone does not recover original first factors. It asserts no finite, H11, Lean, production or rank result.

Let beta':F2^10 -> B be surjective, dim B=four, with ten nonzero original middle columns b'_i and arbitrary third columns c'_i. Let Psi'(d)=sum_i d_i b'_i tensor c'_i. Suppose Psi' maps D'=ker beta' isomorphically onto an actual matrix space L of dimension six. These are exact image and injectivity hypotheses.

Choose one additional nonzero middle column b and any coefficient word q with beta'(q)=b. An additional third column c extends the SAME ten pairs to an eleven-column relation map with exact kernel image L if and only if

ell=Psi'(q)+b tensor c belongs to L.

Indeed (q,one) is a relation of the extended middle map beta. Every relation (d,t) is the sum (d+tq,zero)+t(q,one), with d+tq in D'. Its Psi image is therefore Psi'(d+tq)+t ell. Since the old relation images already equal L, the complete new image equals L exactly when ell belongs to L. Changing q by a word of D' changes ell by an element of L, so the criterion does not depend on the chosen section q modulo D'.

When the criterion holds, let u=(Psi'|D')^(-1)(ell). The word

delta=(q+u,one)

belongs to ker beta and has Psi(delta)=zero. The new relation kernel has dimension seven and its Psi image has dimension six, so its Psi kernel is exactly <delta>. The retained ten columns and the added column are original labeled columns; no third factor has been replaced or merged.

Let the actual first-input space V have dimension eight. Suppose its actual cross-matrix map M:V -> L has rank six and kernel E of dimension two, containing the original source x. Choose y in E outside <x>. Define the canonical first-value row

eta(a)=((Psi'|D')^(-1)(M(a)),zero).

Every linear map F:V -> ker beta satisfying Psi F=M is uniquely of the form

F(a)=eta(a)+lambda(a) delta

for a covector lambda on V. This follows because F-eta has image in the line ker(Psi|ker beta). Since eta has rank six and kernel E, the kernel of F is E intersect ker lambda. Thus F has rank seven and kills x if and only if lambda(x)=zero and lambda(y)=one. There are exactly64 such full binary covectors. These are full covectors of the actual input space; quotient-only choices would omit original first-factor lifts.

Consequently the original eleven full first columns are

A_i=eta_i+delta_i lambda for the ten retained slots, and A_added=lambda.

This recovers the actual original factors, unlike identifying eta alone with their eleven-column list. Different allowed lambda can give different original lists even though the same restricted matrix space and the same ten-column minimal relation map are unchanged.

Conversely, consider any original eleven-column H11/AH7/BH4 form with exact Psi(ker beta)=L of dimension six and full first row map F of rank seven killing x. Its Psi kernel is a line. Choose a supported coordinate of its nonzero generator and permute the WHOLE labeled H columns to put that coordinate last. The unchanged-column deletion lemma produces a ten-column beta' still surjective onto B, with exact Psi' kernel image L and kernel dimension six. Its Psi' restriction is an isomorphism. The removed original b,c satisfy the criterion above. Since delta has last coordinate one, the original full last A covector is exactly lambda; the formula reconstructs all the retained original first factors as well. This proves completeness of the parameter cover.

A common third gauge c'_i -> c'_i+c0 for every retained slot, together with c -> c+c0, leaves both relation operators pointwise unchanged. It therefore leaves ell, delta and the reconstructed first columns unchanged. A future finite implementation may quotient out this common gauge. It must not assume every zero-induced-operator gauge is common without proving that additional statement on its complete minimal-map solution space. Preserving only an image subspace is insufficient.

In the intended actual Cartan cross the extra kernel plane E and its two non-source physical points must be reconstructed literally, as must L and all full third restrictions. The additional middle column ranges over all fifteen nonzero actual directions, the added c must satisfy the complete linear quotient criterion, and all64 lambda must remain until the resulting original factors are tested. Zero and repeated retained middle columns permitted by the minimal-map interface must not be silently removed; in this stated application all retained middle columns are nonzero, while repetitions are allowed.

Further tests may use the same original H first/middle products, original G quotient residual and already completed full-decomposition liveness bounds. None is supplied or asserted by this abstract reconstruction statement. The source-active five outside slots, their one shared full C parameter and the complete complementary-middle tensor block remain necessary for any full decomposition claim. H12/H13 have a different coefficient-kernel interface and are not covered. The certified ordinary binary interval remains18–19.
