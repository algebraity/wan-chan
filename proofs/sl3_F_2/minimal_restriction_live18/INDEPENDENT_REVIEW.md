# Independent review of strict radical-live bounds

The generic tight implication and the two rank-eighteen flag implications in
[README.md](README.md) are mathematically correct under their stated inherited
restriction-rank premises. No original decomposition minimality, nonzero
factor or distinctness premise is needed. Formal composition remains pending.

For a tight first-mode slice, its d opposite columns are independent and span
the actual slice images. Symmetry therefore makes both opposite factors
annihilate W on the active index set I. The assumption x in W gives their
zero evaluations at x; it is essential to this counting argument.

If exactly rho second-mode factors are live on W, the restriction has at most
rho displayed terms and rank at least rho. Thus all these terms are nonzero
and their first/second pair products are independent. A dependent pair-product
list would allow direct elimination of one term by changing the third factors,
contradicting the inherited rank bound. This is minimality of the restriction
under the assumed equality, rather than minimality of the original list.
Contracting its third mode at x gives zero by symmetry and x's radical
property, hence makes all rho corresponding third factors vanish at x.
Their indices are disjoint from I. The third slice weight is consequently at
most r-d-rho and at least d, yielding r>=rho+2d. Its contrapositive gives the
strict opposite live floor. The argument works over an arbitrary field.

For flag weights six and seven at r<=18, inherited restriction rank 13 makes
each opposite family have at most five zero restrictions to W. Its active
restriction rank is therefore positive. Together with the radical-defect
inequality, this gives rank one in both modes at weight six and at least one
mode at weight seven. The proof correctly uses this term-limit condition;
positive controls with nineteen terms do not themselves prove this branch.

In a rank-one binary restricted B block, every nonzero restriction is the
same covector u. Its zero slice contraction gives a nontrivial relation
`sum(c_t)=0` on that block. The full C matrix of the block has rank at most
one less than its length. Its first/third pair sum F has no larger matrix
rank, so replacing `F tensor u` by a matrix-rank decomposition saves one
restricted tensor term. The rank-13 restriction then forces B-live at least
14. This replacement is valid for ordinary tensor rank and handles repeated
or zero full factors. Interchanging B and C proves the second implication.

[independent_audit.py](independent_audit.py) independently rebuilt all 255
actual trace contractions using direct binary 3 by 3 arithmetic from the
prior independent matrix checker. It checked all radicals, membership x in W,
the 21/28/182/24 direction partition, inherited pencil hashes, and all proposed
numerical thresholds. The restriction lower bounds remain inherited premises;
this geometry check does not reprove them.

Every available genuine nineteen-term control was independently checked on
all 512 tensor coefficients. Across the six controls, all 179 tight triggers
passed: 9 flag, 6 semisimple rank-four and 164 other rank-six. None triggered
the plane65 tight case. The 41 flag-weight-six and 12 flag-weight-seven
nineteen-term occurrences also happened to satisfy the stronger conclusions;
they are recorded only as observations outside the proved term limit.
Exact hashes and output are in [independent_audit.json](independent_audit.json).

The new strict-live consequences are conditional on already established
actual restriction bounds. They supply necessary constraints and no new
global tensor-rank lower bound by themselves.
