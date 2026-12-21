# Both full six-slot remainders have rank at most five in SEM12 point six

Let an ordinary at-most-eighteen-term decomposition of the actual sl3(F2) tensor have selected family B twelve-live on the radical W of a semisimple input x, and selected point weight six. Write I for the outside slots, J for the twelve radical-live slots, K for the six selected x-active slots, and R=J minus K for the remaining six.

Then both full opposite six-column families on R have rank at most five:

`rank(A_R)<=5`, `rank(C_R)<=5`.

The columns here are full eight-dimensional covectors. They are not merely restrictions to W. No choice of their full extensions, equality of the two active lines, outside point-support profile, FLAG-five exclusion, minimum-six premise or global lower-eighteen/nonzero-factor assumption is imposed. This is a necessary constraint, not a full point-six obstruction.

## Formal alternation and a nonzero actual subrestriction

The proved SEM12 active-line result gives A_K|W in a nonzero line alpha and C_K|W in a nonzero line gamma. Both lines annihilate x. Consider alpha and put H=ker(alpha) inside W. This is a three-space containing x. The actual restriction of the trace tensor to H x H x W is nonzero. Indeed the actual W cube is the nonzero three-dimensional alternating volume tensor on W/span(x). The image of H in that quotient is a two-plane, and two independent inputs in it pair nontrivially with an appropriate third input. The finite packet gives such an explicit triple for all twenty-eight semisimple inputs and all seven eligible lines.

For a formal vector Z in H, tensor alternation gives

`0=tau(Z,Z,-)=sum_(t in R) B_t(Z) A_t(Z) C_t`.

The I summands disappear because B_I annihilates W, and the K summands disappear because A_K annihilates H. This is a polynomial identity, with **formal square coefficients retained**. It is not obtained merely by evaluating binary vectors and replacing squares by linear monomials.

Suppose the six full C_R columns were independent. Comparing the coefficient of each homogeneous quadratic monomial, their independence forces each individual product of formal linear forms

`(B_t|H)(Z) (A_t|H)(Z)`

to vanish identically. A polynomial ring over a field has no zero divisors, so for each t either B_t|H=0 or A_t|H=0. Therefore every R product vanishes individually on H_B x H_A x W_C. The I products vanish there because B_I|W=0; the K products vanish there because A_K|H=0. This would make the actual restriction zero, contrary to the explicit actual triple. The six full C_R columns are dependent, proving rank at most five.

Interchanging A and C and using gamma proves the full A_R bound. The proof also allows a zero projected R factor; it is covered by the zero-product alternative rather than discarded.

At rank exactly five, this argument gives an additional precise description: all quadratic coefficient rows of the six formal products lie in the one-dimensional kernel of the full C_R column map. Thus the nonzero products are equal to one common formal quadratic, with their marker vector equal to the unique column relation. This is a potential normal form; the packet asserts no enumeration or exclusion of all such rank-five patterns.

## Complete finite replay

The verifier directly constructs the actual tensor by 3x3 matrix multiplication. It checks all twenty-eight radicals and all 196 eligible line kernels, storing one nonzero actual triple in H x H x W per case. For the formal-polynomial step it explicitly multiplies all eight by eight binary three-variable linear forms, retaining six homogeneous quadratic coefficients, and verifies product-zero if and only if one factor is zero. These finite checks calibrate the general coefficient/independence argument; no rank search or tensor decomposition classification is used.

Data and source are frozen independently of the earlier outside-span and kernel-point packets. Independent review and Lean formalization are pending. No solver or production change is involved.

Independent review passes (0.526s; separate direct tensor and ordinary-polynomial replay). Frozen primary data/source and original receipts are unchanged. Lean composition remains pending.
