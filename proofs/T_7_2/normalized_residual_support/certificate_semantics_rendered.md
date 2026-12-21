This is a rendering correction to [certificate_semantics.md](certificate_semantics.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `4be0c443911ae1fdb5ec1d3da5c048fdbfe31f916b5c829ef68b28843bf4f28c`.

# Actual residual-contraction minor witnesses

[certificate.json](certificate.json) gives 63 input and 127 output-functional
minors for the actual \(6\times6\times7\)
[residual tensor](proof.md). It uses actual six-coordinate input rows and
columns, and seven-coordinate stored output functionals. Packed inverse
columns use bit \(i\) for entry \(i\).

For a top-active output functional with \(\delta=0\), the witness is the
invertible five-dimensional block on indices one through five. When
\(\delta=1\), the entire six-dimensional Hankel matrix is invertible. Lower
highest-bit classes use their actual anti-triangular minors. Input minors use
their shifted rows and the first \(\min(6,7-d)\) input columns.

[verify.py](verify.py) checks all saved index choices, thresholds and both
inverse orders against actual integer \(i+j=k\) entries. Its shared read-only
arithmetic is [the full-minor verifier](../contraction_support/verify.py).
The [native record](native_verification.json) reports 11,382 scalar inverse
entries; reproduce it with
`python3 proofs/T_7_2/normalized_residual_support/verify.py`.

These witnesses supply genuine contraction-rank lower bounds once their field
interpretation is checked. The separate ordinary active-term factorization
and normalized fifteen-tail index bridge remain necessary for any Boolean
use. The native checks are not a substitute for those semantic kernel proofs.
