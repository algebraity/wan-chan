# Generic binary hyperplane support averaging

**Status: CHECKED, generic counting component only.** [averaging_verification.json](averaging_verification.json) authenticates the complete eight-source closure of [Support.lean](Support.lean) and [Averaging.lean](Averaging.lean), with two fresh kernel commands and six exact accepted source/object reuses. Sources and actual imports remained unchanged under the preserved unique before-command manifests. Only `propext`, `Classical.choice` and `Quot.sound` occur.

The hyperplane argument in [the complete mathematical proof](../../../proofs/T_7_2/rank_16_lower_bound/proof.md) is formalized for every dimension n and every coordinate covector. `annihilator_exact` proves directly that a form vanishing on the kernel of a nonzero binary covector h is either zero or h: choose a coordinate of h equal to one and evaluate the form on each explicitly constructed kernel vector. Thus `KernelActive c h` is exactly c≠0 and c≠h.

The coordinate space has exactly 2^n elements. Removing zero and one specified nonzero form leaves 2^n−2 elements. `kernel_active_count` proves that a nonzero form is active on exactly that many of the nonzero-covector kernels, while a zero form contributes zero. `hyperplane_support_sum` sums this identity across arbitrary labeled terms and exchanges the finite sums. Consequently the sum of all coordinate hyperplane supports equals `(2^n−2)` times the original coordinate support, even with zero or repeated forms.

`hyperplane_average` turns any complete family of child support lower bounds into a containing-space lower bound through this exact identity and a checked strict integer inequality. The counting rule has no rank, orbit-classification, source-data or tensor-symmetry premise.

This accepted component alone proves no T7 lower-sixteen endpoint. The actual ordinary tensor transports, plane rules, injectivity rule, complete finite child coverage and global induction are separate obligations before the mathematical rank conclusion can be released. No native certificate result is used as an axiom here.
