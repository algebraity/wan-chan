# Complete unrestricted ordinary rank-sixteen encoding for P_6(2)

The target is genuine multiplication of two degree-below-six polynomials over
F2. Output degrees zero through ten are retained. There are six coordinates
in each independently arbitrary input family and eleven output coordinates.
An ordinary formula of length r has arbitrary rows u_s,v_s in F2^6 and w_s in
F2^11 and computes sum_s u_s(a)v_s(b)w_s. Zero and repeated terms are permitted.

The tensor coefficient at (i,j,k) is one precisely when the natural integer
equality i+j=k holds. Expanding an ordinary formula on arbitrary coordinates
proves that the 396 coefficient equalities

    sum_s u_s(i)v_s(j)w_s(k) = [i+j=k]

imply equality with full polynomial multiplication on every pair of inputs.
Conversely, testing the monomial input basis vectors recovers every coefficient
equality. The genuine degreeLT coordinate equivalences preserve every actual
input polynomial and all eleven output coefficients. Every linear input
functional is its coordinate dot product, by evaluating it on that basis.

F2 has exactly two scalar values. Encode zero by false and one by true. Boolean
AND becomes multiplication and XOR becomes addition in actual ZMod2. This
encoding is a bijection, so unrestricted Boolean primaries represent every
ordinary field-vector formula independently in each coordinate.

For sixteen positions, introduce one shared pair gate p_sij=u_si AND v_sj and
one term gate t_sijk=p_sij AND w_sk. The exact AND clauses are

    (!z OR a), (!z OR b), (z OR !a OR !b).

Their conjunction is equivalent to z=a AND b for every Boolean assignment.
The exact four XOR clauses for z=a XOR b are

    (a OR b OR !z), (a OR !b OR z),
    (!a OR b OR z), (!a OR !b OR !z).

For each coefficient, start the parity accumulator at t_0ijk. Consume terms
t_1ijk through t_14ijk through fourteen such XOR states. Compare the last
state XOR t_15ijk against [i+j=k] using two final clauses: for target one,
(a OR b) AND (!a OR !b); for target zero, (a OR !b) AND (!a OR b).
Induction over the chain shows its last state equals the XOR of the first
fifteen terms. Thus those final clauses hold exactly when the sum of all
sixteen actual field products equals the genuine tensor coefficient.

Every circuit model decodes to an exact ordinary sixteen-term formula. Given
any exact formula, encode its primaries, assign each pair and term its actual
Boolean product, and assign the parity states their successive XOR values.
This constructs every auxiliary while preserving the supplied primaries.
All chains have exactly fourteen auxiliary states. These are both directions
of the full circuit theorem, with no selected-factor or symmetry hypothesis.

Every formula of length r≤16 extends to sixteen terms by appending zero rows;
the coefficient sums are unchanged. This includes r=0. Consequently circuit
satisfiability is equivalent to existence of an ordinary formula of length at
most sixteen, both in coordinate coefficient form and for genuine polynomial
multiplication on every input pair.

The matching [Lean modules](../../../lean/P_6_2/encoding_semantics) instantiate
this argument in actual ZMod2 and actual bounded-degree polynomial spaces.
The complete endpoint is
[Complete.lean](../../../lean/P_6_2/encoding_semantics/Complete.lean), with
successful source/object checks in
[verification.json](../../../lean/P_6_2/encoding_semantics/verification.json).
The abstract indexed circuit has 368 primary bits, 576 pair auxiliaries,
6,336 term auxiliaries and 5,544 parity auxiliaries: 12,824 variables and
43,704 clauses. Agent 1's ordered-literal emitter audit separately binds the
Python numbering and emitted clauses to this circuit. Mathematical Lean
checking supplies no terminal SAT/UNSAT event or external checker claim.
