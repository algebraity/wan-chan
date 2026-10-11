# First-input contraction and invertible-minor rank certificates

**Status:** Verified in Lean. See [semantic verification](../../../lean/C_6_2/contraction_rank_constraints/semantics.md) and `Contraction.lean`. This document states exactly the formalized result.

## Object and statement

Let A=F_2[x]/(x^6−1), in the monomial basis (1,x,x^2,x^3,x^4,x^5). Its multiplication coefficients are T[i,j,k]=1 if k=i+j modulo six, and zero otherwise. The proved basis equivalence and coefficient semantics are in [encoding semantics](../../../lean/C_6_2/encoding_semantics/semantics.md).

An ordinary formula consists of arbitrary independent first covectors u_s, second covectors v_s, and output vectors w_s, with

T[i,j,k] = sum_s u_s[i] v_s[j] w_s[k].

Zero vectors and repeated summands are allowed. For an input a, let E_s=sum_i u_s[i] a[i], and let S_a be the indices with E_s=1. Let M_a be the six-by-six matrix whose row/output index is k and column/second-input index is j:

M_a[k,j] = sum_i a[i] T[i,j,k].

Then rank(M_a) <= |S_a|. Furthermore, if an n-by-n submatrix of any six-by-six matrix M has an explicitly supplied right inverse, then n <= rank(M). These two facts turn checked finite minor certificates into necessary first-form weight inequalities.

## Proof of the contraction inequality

Substitute the formula into the definition of M_a and interchange the finite sums. Its (k,j) entry becomes

M_a[k,j] = sum_s E_s v_s[j] w_s[k].

Every F_2 scalar is zero or one, so terms outside S_a vanish. Form the matrix C with columns w_s for s in S_a, and the matrix B with rows v_s for those same indices. Entry by entry M_a=CB. Therefore

rank(M_a)=rank(CB) <= rank(C) <= number of columns of C = |S_a|.

`contraction_entries` proves the sum expansion; `contraction_rank_bound` proves the exact active-column factorization and invokes the proved matrix-rank inequalities. There is no assumption that the u_s and v_s agree.

## Why this is actual quotient multiplication

For every second input b, matrix multiplication gives

(M_a b)[k] = sum_i sum_j a[i] b[j] T[i,j,k],

which is exactly cyclic convolution. `mulVec_is_convolution` proves equality for all coefficient vectors a and b. The verified quotient basis theorem identifies this convolution with multiplication in the genuine polynomial quotient. Thus the matrix ranks concern the requested algebra, rather than an unrelated table.

## Proof of the minor lower bound

Let P=M.submatrix(rows,cols) have size n-by-n and let PN=I_n. Then

n=rank(I_n)=rank(PN) <= rank(P) <= rank(M).

`minor_rank_lower` proves this statement using identity-matrix rank, product rank, and submatrix rank. It needs no separate injectivity premise on the row and column selections: the verified inverse equation is sufficient.

All of these proofs use actual `ZMod 2` arithmetic and report only standard Lean/mathlib axioms, with no custom axiom, `sorry`, or `native_decide`.
