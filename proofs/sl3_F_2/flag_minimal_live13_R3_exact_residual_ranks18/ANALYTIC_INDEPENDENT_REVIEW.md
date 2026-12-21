# Agent2 independent review

PASS. The kernel/image proof gives the exact formula stated in the primary README. A dependence among the five S columns extends to the unique eight-column kernel precisely when its R coordinates vanish. Thus each five-column rank is four or five as claimed. When both are four, alternation makes the two nonzero kernel indicators orthogonal; the kernel line then belongs to the opposite four-dimensional image and drops product rank to exactly three. The same proof works for T because all inside factors annihilate x. No choice of full N coordinates or alternation of N is assumed.

The separate [packed-bit audit](analytic_independent_audit.py) imports no primary verifier. It checks all 147 actual slice entries with direct 3x3 multiplication, all 961 nonzero five-bit kernel pairs, all 465 orthogonal pairs, and the three rank-three matrices and displayed factor/control ranks. The partial control's five-slot counts are four in S and T, zero in R, hence the inside regular count is eight. It is explicitly a three-slice control; remaining centralizer coefficients and common-line floors are not claimed.

The frozen data and primary source remain unchanged. Audit passed in 0.056 seconds; exact pins and audit hash are in [the report](analytic_independent_audit.json). Formal composition and any production use remain separate.
