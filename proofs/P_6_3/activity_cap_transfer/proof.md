# Actual row inclusion transfers finite activity caps

Status: generic field implication publicly checked in [ActivityTransfer.lean](../../../lean/P_6_3/activity_cap_transfer/ActivityTransfer.lean), with the matching [verification record](../../../lean/P_6_3/activity_cap_transfer/verification.json) and [semantic audit](../../../lean/P_6_3/activity_cap_transfer/semantics.md). The only axioms are `propext`, `Classical.choice`, and `Quot.sound`. The finite alignment identities remain pending; this generic proof does not assert that any pending finite support certificate is already closed.

Let \(C_t\) be an \(m\)-row matrix and \(K_t\) a \(p\)-row matrix, each with \(d\) columns over the actual field \(\mathbb F_3\), for each family-member index \(t\). Suppose explicit field matrices \(W_t\) satisfy

\[
C_{t,a,j}=\sum_{b=0}^{p-1}W_{t,a,b}K_{t,b,j}
\]

for every actual index. Thus every row of \(C_t\) is a linear combination of rows of \(K_t\), with the same member index. No inverse for \(W_t\), row-reduction correctness theorem, or equality of row spaces is required.

For a coordinate functional \(h\in\mathbb F_3^d\), define a member to be active when at least one row has nonzero dot product with \(h\). Finite sum interchange and distributivity give

\[
\sum_j C_{t,a,j}h_j
=\sum_bW_{t,a,b}\left(\sum_jK_{t,b,j}h_j\right).
\]

If every row of \(K_t\) has zero dot product with \(h\), every row of \(C_t\) does too. Consequently activity of \(C_t\) implies activity of \(K_t\), member by member. Summing the zero-or-one activity indicators proves that the activity count of \(C\) is at most that of \(K\).

Suppose \(K\) satisfies the finite activity cap

\[
\operatorname{activityCount}(K,h)
\le b\cdot\begin{cases}1&h\ne0,\\0&h=0.\end{cases}
\]

The count inequality transfers exactly the same cap to \(C\), including the zero-functional case. This is the `ActivityCap` interface of the checked [averaging foundation](../../../lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean). The scratch theorems are `row_eval_of_row_inclusion`, `activity_of_row_inclusion`, `activity_count_le_of_row_inclusion`, and `activity_cap_of_row_inclusion`, all in namespace `TanukiP63.Support`.

For the unchanged same-color certificate, each seed's forty three-space embedding matrices have explicit identities \(C_{t}=W_tK_t\) against one common forty-member coordinate-kernel family. The supplied member permutations are the identity. Checking those actual field identities and one common activity cap 39 therefore suffices for every seed family. The thirteen plane-embedding families in the retained three-space data are literally the same ordered coordinate-kernel family, so one cap 12 can be reused there after checking that literal equality. These facts reduce repeated checks; each actual embedding identity, product minor, and transported pair containment remains a necessary separate certificate premise.
