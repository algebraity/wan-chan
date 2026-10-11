# Pure CRT output support by a cyclic tensor slot symmetry

**Status:** Approved in Lean for arbitrary ordinary output vectors, using the checked cyclic slot involution and approved first-input theorem. See [semantic verification](../../../lean/C_6_2/pure_crt_output_constraints/semantics.md).

Let T[i,j,k] be 1 when i+j=k modulo 6 and 0 otherwise. Use independent
ordinary factors alpha,beta,c in the monomial basis, where alpha and beta are
linear-form coefficient vectors and c is an output vector. Define the
coordinate reversal P by (Pv)_i=v_{-i mod 6}; it is an invertible linear map
and P^2 is the identity.

## Tensor symmetry

Suppose a list of r triples satisfies the 216 coefficient equations

sum_s alpha_s[i] beta_s[j] c_s[k] = T[i,j,k].

Replace every whole triple by

(alpha'_s,beta'_s,c'_s)=(P c_s,beta_s,P alpha_s).

For arbitrary i,j,k its coefficient sum is

sum_s c_s[-i] beta_s[j] alpha_s[-k]
 = sum_s alpha_s[-k] beta_s[j] c_s[-i]
 = T[-k,j,-i].

The equality -k+j=-i modulo 6 is equivalent to i+j=k modulo 6, so
T[-k,j,-i]=T[i,j,k]. Thus the transformed triples are another ordinary
rank-r decomposition of exactly the same multiplication tensor. The
transformation is an involution. It does not impose alpha=beta or any
symmetry on individual rank-one summands.

## Application at length 11

The pure CRT first-input theorem says every first mask in a length-11 formula
belongs to the set

S=[5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63].

Apply it to the transformed formula: for every original output c_s, its
reversal P c_s is in S. Coordinate reversal carries S to itself, as shown
by the following exact table:

| m | P(m) |
|---|------|
| 5 | 17 |
| 10 | 40 |
| 15 | 57 |
| 17 | 5 |
| 20 | 20 |
| 21 | 21 |
| 27 | 45 |
| 30 | 60 |
| 34 | 34 |
| 39 | 51 |
| 40 | 10 |
| 42 | 42 |
| 45 | 27 |
| 51 | 39 |
| 54 | 54 |
| 57 | 15 |
| 60 | 30 |
| 63 | 63 |

Therefore c_s is itself in S. In particular every original output vector
is nonzero and belongs to one CRT factor. This output-support conclusion
uses neither the separate local rank-8 lower bound nor the exact 3/8 split.
The separate reduction theorem shows all three factors in each term belong
to the same factor, but that stronger matching assertion is not needed for
this individual output-mask exclusion. QED.

## Finite verification and formal interface

`verify.py` checks all 216 index equalities for the tensor symmetry, all 64
reversal-involution identities, and the eighteen allowed-set reversals.
In Lean the coefficient-sum equality follows from scalar commutativity;
the cyclic-index and set-membership identities may be proved by kernel
`decide` on Fin 6 and Fin 64. The coordinate operation must reverse both
swapped slots, as in the displayed triple transformation.
