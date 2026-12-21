This is a rendering correction to [certificate_semantics.md](certificate_semantics.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `35617c6493eb3f7b5f5fed3454f7c534c14558aae8a00d78b75c149d89a72451`.

# Actual full-contraction minor witnesses

[certificate.json](certificate.json) gives all 127 nonzero input masks and
all 127 nonzero output-functional masks for the actual \(7\times7\times7\)
tensor in [the support proof](proof.md). Each record supplies a positive
threshold, actual row and column indices, and a square inverse. Entry \(i\)
of an inverse column is bit \(i\) of its packed integer; columns retain their
original order.

[verify.py](verify.py) reconstructs entries from integer \(i+j=k\) in the
actual seven-coordinate tensor and checks both orders of every inverse
identity modulo two. It checks all declared index choices and thresholds.
The [native record](native_verification.json) reports 19,444 scalar inverse
entries. Run `python3 proofs/T_7_2/contraction_support/verify.py` from the
repository root to reproduce those checks.

An actual invertible minor gives its dimension as a contraction-rank lower
bound. The ordinary coefficient/rank-through-active-terms argument in the
proof then gives the support bound. Formal use requires interpreting the
saved bits as actual field entries and checking that same minor identity in
the kernel. The generator's inversion method is not a correctness premise.
The native record is scoped to these saved field identities and does not
assert kernel acceptance or an exact Boolean packet.
