# The endpoint input plane needs eleven active positions

Status: complete analytic proof and verified necessary packet. The specialized
identity minor, field support theorem, exact same-assignment Boolean clauses,
and full five-packet ordinary-polynomial existence bridge passed kernel
checking with standard axioms only. Root independently compiled the public
sources and manually reviewed the semantics; the
[formal audit](../../../results/P_6_3/rank14/endpoint_plane_tail_support_formal_verification.json)
and [verification manifest](../../../lean/P_6_3/endpoint_plane_tail_support/verification.json)
record the checks. The exact [generator](../../../code/P_6_3/endpoint_plane_tail_support.py)
and [literal auditor](../../../code/P_6_3/audit_endpoint_plane_tail_support.py)
match all 420 clauses and all 1,024 tail activity patterns. This packet requires
neither the large finite support certificates nor a new normalization and
asserts no SAT/UNSAT conclusion.

Work with actual full multiplication \(\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}\to\mathbb F_3[x]_{<11}\). An ordinary formula of length \(r\) has independently chosen covectors \(\alpha_s,\beta_s\) and outputs \(\gamma_s\), with

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)\gamma_s.
\]

Let \(E=\operatorname{span}(1,x^5)\). A position is first-active on \(E\) exactly when \(\alpha_{s,0}\ne0\) or \(\alpha_{s,5}\ne0\). If it is not active, its summand is zero for every first input in \(E\). Thus all restricted products lie in the span of the outputs of active positions, whose dimension is at most their number.

The restricted products span all eleven output coordinates. For output degree \(k\) from 0 through 5 use \(1\cdot x^k\). For output degree \(k\) from 6 through 10 use \(x^5\cdot x^{k-5}\). Every second input has degree below six. The eleven products are exactly the eleven output monomials, so the product-span dimension is eleven. Consequently every exact ordinary formula has at least eleven first-active positions on \(E\). Swapping the two input slots preserves the actual tensor because \(i+j=j+i\); the same support bound holds for second-active positions. This uses commutativity of the target, without assuming any formula is symmetric.

An explicit minor matches the checked [support foundation](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean). List the first inputs as \((1,x^5)\). For its actual \(11\times12\) product coefficient matrix, take every output row and the eleven columns

\[
(0,0),(0,1),\ldots,(0,5),(1,1),\ldots,(1,5).
\]

The selected minor is the identity. Its inverse is therefore the identity, and `inverse_minor_support` gives support at least eleven. This is an actual coefficient identity over \(\mathbb F_3\), with no Gaussian-rank correctness premise.

Now take an exact length-fourteen formula and any set \(S\) of four distinct positions. If both endpoint coefficients vanished at every position in \(S\), these four positions would all be inactive on \(E\). At most ten positions could remain active, contradicting support at least eleven. Hence

\[
\exists s\in S:\quad \alpha_{s,0}\ne0\ \lor\ \alpha_{s,5}\ne0.
\]

The same statement holds with \(\beta\) in place of \(\alpha\). This four-position constraint is necessary for every exact ordinary length-fourteen formula, even before applying the four-evaluation normalizer.

The proposed packet selects each four-element subset of the ten tail positions 4 through 13, separately for the first and second input families. For each subset \(S\), it emits the eight-literal clause

\[
\bigvee_{s\in S}\bigl(\neg A_{s,0,0}\lor\neg A_{s,5,0}\bigr),
\]

or its second-family version, where \(A_{s,i,0}\) is the existing one-hot atom asserting ternary coefficient zero. Under the already checked primary domain clauses, \(\neg A_{s,i,0}\) is equivalent to the actual field coefficient being nonzero. Thus the emitted clause is exactly the proved four-position constraint. Every existing circuit assignment satisfies these new clauses on the same primary and auxiliary values; no fresh variables or reconstruction of an old assignment is required.

In the approved four-evaluation shape, each of the four selected first rows and each selected second row is active on \(E\): the rows have words 1, 243, 364, and 455, and each has a nonzero endpoint coefficient. The support-eleven bound therefore says at least seven of the ten tail rows are active in each input slot. The emitted family expresses this same tail bound by forbidding any four inactive tail rows. The selected shape explains the useful residual count, but is not a premise of the individual eight-literal clauses.

There are \(2\binom{10}{4}=420\) clauses, each with eight distinct literals, totaling 3,360 literals and zero new variables. Approval requires the complete specialized field minor/support theorem, exact one-hot clause bridge and matching generator calibration. Neither the pending nine-seed nor same-color finite certificate is used as a premise.
