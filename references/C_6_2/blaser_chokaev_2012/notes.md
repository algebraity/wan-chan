# Bläser–Chokaev (2012): minimal multiplicative complexity

Reviewed 2026-10-10 by Agent 4.

Markus Bläser and Bekhan Chokaev, *Algebras of Minimal Multiplicative Complexity*, CCC 2012, pp.224–234, DOI [10.1109/CCC.2012.13](https://doi.org/10.1109/CCC.2012.13). [Author-hosted manuscript](https://mk.cs.msu.ru/images/7/7d/Paper-chokaev-2.pdf); [official conference abstract](https://www.cs.cmu.edu/~venkatg/ccc2012/CCC12papers-with-abstracts.html).

No permissive redistribution license was located; only these notes are tracked.

## Exact scope

Sections I–II distinguish ordinary bilinear rank R from quadratic multiplicative complexity C. Theorem 3 (manuscript p.3) equates attainment of the Alder–Strassen minimum for the two measures. It does not equate them at larger ranks.

Section III (manuscript p.2) restates the local-algebra minimal-rank condition: a quadratic-primary local quotient over a finite base field additionally needs #k ≥ 2 dim(C)−2. For the four-dimensional F2-algebra F4[epsilon]/epsilon², this excludes rank 7, giving only lower bound 8, not 9. The later normal forms concern algebras attaining the minimum, so they cannot be imposed on a potential rank-eight formula for this algebra.

Section II equation (3) describes invertible unit sandwiching of algorithms. It supports the general search for tensor-preserving normalizations. The project explored a broader six-case orbit reduction as historical scratch work; that classification is not required by the retained proof route. The required first-input unit transport instead uses an explicit native tensor coefficient table, checked in [the local wrapper](../../../lean/C_6_2/rank_12_lower_bound/Wrapper.lean). The [closed local lower bound](../../../lean/C_6_2/rank_12_lower_bound/Local.lean) now instantiates that wrapper with the checked hyperplane theorem, independently of this external source.

No result from this source has been used as an unverified CDCL constraint.
