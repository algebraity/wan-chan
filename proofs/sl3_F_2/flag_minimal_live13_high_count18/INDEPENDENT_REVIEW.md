# Independent review of the thirteen-live point bound

The local counting proof is sound without a bound on the original
decomposition's length. Any factor zero on W is zero on each of the
four displayed subplanes. Since the ordinary tensor restriction on
each subplane has rank at least ten, at most three of the thirteen
W-live slots can vanish there. No original factor nonzero or
distinctness premise is needed; the thirteen nonzero restricted
covectors may repeat arbitrarily.

The fifteen-covector incidence identity is exactly coefficientwise:
every odd covector is counted once, covectors six and fourteen twice,
and all other nonzero even covectors zero times. Summing the four
zero-count bounds gives k+2(n6+n14)<=12, hence k<=12. This preserves
the genuine centralizer rank-thirteen algorithm and excludes only
own point weight thirteen, with the displayed sharper necessary
multiplicity cuts for ten through twelve.

`independent_audit.py` pins the primary data and verifier without
executing them. It checks all four canonical pencil records against
the already admitted table, rebuilds the exact covector incidence,
and verifies all eighty-four transported witness maps as distinct
four-pencil sets on each of the twenty-one actual FLAG radicals.
Every used automorphism is independently checked as an invertible
linear map preserving all 512 actual trace tensor coefficients,
using direct 3-by-3 matrix arithmetic. Each transported radical is
rebuilt as the actual contraction kernel. Witness orbit bounds
remain the existing certified ordinary pencil theorem; this audit
does not replace or extend those certificates.

The exact pins and successful replay are recorded in
`independent_audit.json`. The coefficient and normalization cover
is binary, and no extension-field bound is inferred. This is a
local PASS pending Lean composition and production admission.
The certified ordinary global interval remains 18–19.
