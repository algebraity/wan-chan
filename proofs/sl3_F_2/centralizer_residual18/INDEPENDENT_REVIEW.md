# Independent residual and generic completion review

The residual rank proof is sound for the conditional exactly-13-live
centralizer setup. The centralizer restriction lower13 premise is the
existing `rrank_radical_E12_ge_13` in `lean/Sl3Rank/N13.lean`; it forces
minimality of the 13 restricted terms and independence of their pair
columns. Thus both opposite covectors vanish at x. Rank-four contraction
floors and tightness exclude support four among the five remaining slots,
so both opposite evaluations equal one on all five. These steps do not
assume factor distinctness or nonzero factors globally.

For the five added first columns P, rank four and the all-ones dependence
give ker(P)=span(ones). Therefore im(Pᵀ) is the even-weight subspace E of
F2^5. The transpose contraction is C Pᵀ and has rank four, so C maps E
injectively. Any vector in ker(C) is even because evaluating Cλ at x sums
its coefficients. It then belongs to E and is zero by this injectivity.
Thus C has five independent columns. This implication is valid even though
the contraction itself has only rank four.

The residual matrix C diag(Pᵀv) Cᵀ has rank exactly the diagonal rank:
C is injective and Cᵀ is surjective. This avoids an unjustified assumption
that the columns are orthogonal. The complementary four-space maps
bijectively to E because the kernel of Pᵀ is exactly W. Its 15 nonzero
vectors therefore give ten rank-two and five rank-four residual slices.

The generic completion equation list is also mathematically sufficient.
For fixed complementary v, diagonal compatibility says the residual
quadratic evaluation Q_v(y,y) is the linear form M(v,y). Its off-diagonal
polynomial coefficients therefore vanish, forcing Q_v to be symmetric.
The 84 upper off-diagonal equations specify its upper triangle away from
x. The contraction equations specify its x row and column, and specify
its diagonal because c_s(e_j)^2=c_s(e_j). Thus the lower triangle follows
from symmetry. The W rows already follow from the exact centralizer
algorithm, yielding all 512 full tensor coefficients. This is a semantic
review of the equation reduction; circuit soundness, slot sorting and
formal composition remain separate obligations.

The [independent audit](independent_audit.py) uses actual packed 3×3 matrix
arithmetic without importing the primary residual checker or completion
encoder. It checks exact source-to-model equality, all 256 restriction
coefficients, 1,024 diagonal evaluation equations, the actual residual
profile (eleven rank-six, three rank-four, one rank-eight), and all 15
synthetic rank-two/four slices. It verifies the synthetic P/C kernels and
the even row space explicitly.

The synthetic tensor is only symmetric in its two opposite modes. Therefore
the audit explicitly checks both `target[i][0][j]` and `target[i][j][0]`
against the actual flag contraction. Checking only `target[0][i][j]` would
check the first-mode x row, which follows already from the W restriction,
and would not establish these opposite-mode contractions. The current
synthetic certificate passes the stronger checks.

The negative profile excludes the recorded extension and δ, not every
extension of its restricted algorithm. A verified generic UNSAT with
formal semantic composition would exclude exactly-13-live completions and
imply live(W)≥14. No such conclusion is admitted by this audit. The query
and rank-profile packet remain binary and conditional, and give no new
global rank bound.

```
PYTHONDONTWRITEBYTECODE=1 python3 proofs/sl3_F_2/centralizer_residual18/independent_audit.py
```
