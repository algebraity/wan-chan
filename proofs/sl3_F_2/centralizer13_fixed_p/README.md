# Complete fixed-P flag-centralizer completion queries

This query covers one of the thirty complementary first-factor frames in
the [flag-near5 finite cover](../flag_near5_frames18/README.md). The thirteen-term
centralizer algorithm remains entirely variable. Its negative result excludes
only that branch until every frame has been refuted and the full coverage and
encoder semantics have passed Lean. The certified global interval remains18–19.

The [encoder](../../../code/sl3_F_2/centralizer13_fixed_p.py) starts from the
existing [compatible C13 query](../centralizer_diagonal_compatibility18/README.md)
and the universal reduction specified in
[centralizer_residual18](../centralizer_residual18/README.md). In the actual
E12 basis, the free first-family coordinates are2,3,4,7. Fix a five-column
frame P of rank four in ann(W), with column sum zero and kernel equal to the
all-ones line. The finite cover includes every such frame, modulo explicitly
checked actual tensor automorphisms and summand permutations.

The stored particular columns C0 have value one at x=E12 and satisfy
`sum P_t C0_t^T = M_x` on all64 actual coefficients. Every solution of these
contraction equations has the form `C_t=C0_t+gamma`, where gamma(x)=0.
The other added family is `B_t=C_t+delta`, where delta(x)=0; delta is already
part of the necessary compatible-C13 query. Thus gamma contributes only seven
new bits. The full completion has300 semantic free bits:234 centralizer
factor bits,52 first-family extension bits,7 delta bits and7 gamma bits.

For a free first coordinate i and1≤j<k≤7, the generic residual equation is

```text
sum_t alpha_i,t B_t[j] C_t[k]
  + sum_s P_s[i] (C0_s[j]+gamma[j]) (C0_s[k]+gamma[k])
  + delta[j] M_x[i,k] = tau[i,j,k].
```

Here t ranges over the13 centralizer terms and s over the5 added terms.
Expanding the second sum and using sum P=0 gives the constant
`sum_s P_s[i] C0_s[j] C0_s[k]` plus
`gamma[j] M_x[i,k] + gamma[k] M_x[i,j]`. This is the exact84-equation
linearization emitted by the new encoder. AND/XOR equivalences represent
the remaining known-pair and alpha products.

The original compatible query already enforces the actual restriction to W,
the diagonal conditions and the required skew-pair equations. Together with
the exact x contractions and the84 upper off-diagonal residual equations,
these determine every one of the512 actual tensor coefficients. The decoder
reconstructs all18 full trace-factor triples and independently checks all512.
An actual-target positive model is also converted through the trace Gram map
and checked on all512 bracket coefficients. Only then is it a decomposition.

Sorting occurs solely within the thirteen centralizer terms. The fixed five
columns retain their paired order; there is no incompatible global sorting
constraint. Every actual branch can relabel the13 terms into this order and
extend every AND/XOR auxiliary to its intended value. The previous centralizer
floors and radical conditions remain necessary conditions on its actual
restriction. These observations give the mathematical model implication;
the exact Lean composition is still pending.

All thirty fixed-frame circuit controls passed every clause and all512
synthetic target coefficients, recorded in
[all_controls.json](../../../results/sl3_F_2/centralizer13_fixed_p/all_controls.json).
Their targets preserve the actual centralizer restriction and x contraction,
but are explicitly synthetic full tensors. They are not bracket witnesses.
The frame-independent generator has34,597 variables and102,808 actual-target
clauses; a fixed300-bit control adds300 clauses.

The [driver](../../../code/sl3_F_2/run_centralizer13_fixed_p.py) records exact
input/source/tool hashes, UTC timing, counts and checked status. All CaDiCaL
histories stream through independent LRAT verification in RAM. A timeout,
incomplete checker or only a subset of frame refutations gives no universal
branch exclusion or rank claim.
