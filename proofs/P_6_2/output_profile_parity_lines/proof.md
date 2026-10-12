# Exact parity relations on output-profile mask lines

Status: complete analytic same-assignment implication and exact clause specification. Formal verification and the mapping to the existing parity flags are required for certified use. These are redundant consequences of the existing exact evaluation DAG, with no new variables or normalization premise.

For each of the thirteen actual output-profile rows \(x_s\in F_2^8\), the [quotient-profile DAG](../output_quotient_tail_support/proof.md) already defines a Boolean flag \(f_{q,s}\) for every nonzero eight-bit mask \(q\). A singleton mask's flag is the corresponding primary coefficient; every nonsingleton flag is the exact recursively defined XOR state. Its proved meaning is

\[
 \iota(f_{q,s})=q\cdot x_s,
\]

where \(\iota\) sends false and true to zero and one in the actual binary field. These are the same states in the full-formula projection and in the standalone profile; this result introduces no independently selected flags.

Let \(a,b\) be two distinct nonzero masks, and set \(c=a\mathbin{\mathrm{xor}}b\). The mask \(c\) is nonzero and differs from \(a,b\). In every coordinate the decoded field vector of \(c\) is the sum of those of \(a,b\). Therefore, for every actual row,

\[
 c\cdot x_s=(a+b)\cdot x_s=a\cdot x_s+b\cdot x_s,
 \qquad
 f_{c,s}=f_{a,s}\mathbin{\mathrm{xor}}f_{b,s}.
\]

This follows solely from distributivity of the actual eight-coordinate dot product and characteristic two. It is valid for every profile primary row, independently of its support weight.

For each unordered mask line \(\{a,b,c\}\), choose the canonical order \(a<b<c\). The four ternary clauses

\[
\begin{aligned}
 &(f_{a,s}\lor f_{b,s}\lor\neg f_{c,s}),\\
 &(f_{a,s}\lor\neg f_{b,s}\lor f_{c,s}),\\
 &(\neg f_{a,s}\lor f_{b,s}\lor f_{c,s}),\\
 &(\neg f_{a,s}\lor\neg f_{b,s}\lor\neg f_{c,s})
\end{aligned}
\]

are exactly the displayed XOR equality. They exclude its four false truth-table patterns and admit its four true patterns. Since all three old flags already have their exact dot-product meanings, every old satisfying assignment satisfies all four clauses without changing any value. Projection is immediate, and adding the clauses preserves satisfiability in both directions.

## The line family incident to the six lowest-bound masks

The unchanged [saved lower table](../output_quotient_tail_support/certificate.json) has exactly six masks with lower number two:

\[
 B_2=\{1,73,146,170,219,255\}.
\]

Define the selected family to contain exactly those unordered binary lines \(\{a,b,a\mathbin{\mathrm{xor}}b\}\) that meet \(B_2\). Enumerate them without duplicates as all integers \(1\leq a<b<c\leq255\) satisfying \(a\mathbin{\mathrm{xor}}b=c\) and \(\{a,b,c\}\cap B_2\ne\varnothing\).

Each nonzero point lies on 127 lines: its 254 possible other nonzero points are paired by addition of the fixed point. Each pair of distinct points determines one line. Among the six selected points there is exactly one complete three-point line, \(\{73,146,219\}\), as checked directly in the saved finite mask data. Inclusion-exclusion thus gives

\[
 6\cdot127-\binom62+1=748
\]

selected lines. This count also follows by the explicit duplicate-free integer enumeration. Applying the four clauses to every selected line and every one of the thirteen rows adds no variables and exactly \(748\cdot13\cdot4=38896\) ternary clauses, containing 116688 signed literals.

The result also holds for any subset of these lines, or for all binary mask lines, by the same dot-product identity. The stated packet counts apply only to the exact 748-line family above. Certified use must bind every actual mask to its existing singleton primary or nonsingleton DAG state, retain all previous assignment values, check the canonical line enumeration and authenticate the four clause signs. The chosen six masks affect only which redundant identities are emitted; their lower bounds are not correctness premises for the XOR implication itself.
