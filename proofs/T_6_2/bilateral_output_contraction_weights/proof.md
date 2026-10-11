# Sixteen stronger output weights after bilateral socle normalization

**Status:** Complete analytical proof and read-only exact minor checks;
pending Agent3 kernel and Boolean-semantic approval. This result is
conditional on the now approved bilateral existence normalization; see
its [formal semantics](../../../lean/T_6_2/bilateral_socle_normalization/semantics.md).
It is not a bound on all labeled full formulas.

Use the exact formula shape in
[bilateral_socle_normalization](../bilateral_socle_normalization/proof.md):
term0=(32,1,32), term1=(1,32,32), and the eleven remaining terms have
alpha5=beta5=0. Those eleven terms compute the actual restricted tensor
R:H5 x H5 -> T6 with entries R(i,j,k)=[i+j=k], where i,j range0,...,4 and
k ranges0,...,5. Input scalar forms are arbitrary and independent.

Let m be an output covector with coefficient5 equal to1. Its actual
5x5 contraction matrix on R is the symmetric Hankel matrix

H_m(i,j)=m_(i+j) if i+j<=5, and0 otherwise.

In an exact residual formula, this matrix equals

H_m=sum_(s=2)^12 m(c_s) alpha_s|H5 (beta_s|H5)^T.

Every summand with m(c_s)=0 vanishes. Factoring the matrix through the
space with one coordinate per active residual index shows that
rank(H_m)<=#{s=2,...,12:m(c_s)=1}. This is the usual actual contraction
support argument, with both domain spaces explicitly restricted to H5.
It uses no equality of alpha and beta.

## Explicit determinant and rank

Write a_i=m_i for i=0,...,4 and m5=1. Partition H_m as

H_m = [[a0, v^T], [v, C]], v=(a1,a2,a3,a4)^T,

where

C = [[a2,a3,a4,1],
     [a3,a4,1,0],
     [a4,1,0,0],
     [1,0,0,0]].

The four anti-diagonal entries of C are1, with all entries below that
anti-diagonal zero. Reversing its row order gives a lower triangular
matrix with diagonal1, so C is invertible and det(C)=1 over F2. Explicitly

C^-1 = [[0,0,0,1],
        [0,0,1,a4],
        [0,1,a4,a4+a3],
        [1,a4,a4+a3,a4+a2]].

Multiplication verifies this identity using a_i²=a_i. The Schur complement
gives det(H_m)=a0+v^T C^-1 v. Off-diagonal pairs cancel over F2 because
C^-1 is symmetric, leaving

det(H_m)=a0+a4(1+a2+a3).

Therefore H_m has rank5 when this bit is1, and rank4 when it is0: C
already has rank4, and elementary block elimination leaves C and the
single Schur-complement bit. Notice that a1 is unrestricted.

The determinant-one masks are exactly

[33,35,37,39,41,43,45,47,48,50,53,55,57,59,60,62].

The accompanying [certificate.json](certificate.json) records each actual
Hankel matrix and an explicit inverse. The read-only [verify.py](verify.py)
reconstructs the actual entries from integer i+j and checks every inverse,
all32 top-active determinant values, and the stated block inverse.

## Stronger normalized full-formula count

For each of these sixteen masks the residual support count is at least5.
Both canonical outputs equal32, and m5=1, so both canonical terms have
evaluation m(c)=1. Consequently the full thirteen-term formula in this
normalized shape obeys

#{s=0,...,12:m(c_s)=1}>=7.

The previously proved arbitrary-full-formula contraction bound supplies
only6 for a top-active output covector. The extra unit comes from the
explicit residual minor after deleting both independently normalized
socle slices. Every hypothesis here is essential to its scope; no
unconditional weight7 claim is made.

## Future packet boundary

Once the exact all63 evaluation-bit bridge is also approved, these sixteen predicates can reuse those evaluation
bits. For residual indices2,...,12, at least5 true values means every
seven-position subset has a true value. This yields C(11,7)=330 positive
clauses per mask, or5280 clauses, with no new evaluation variables. The
symbolic cardinality proof and the allocation compatibility still need
Agent3 and root review. This document does not approve any solver packet.
