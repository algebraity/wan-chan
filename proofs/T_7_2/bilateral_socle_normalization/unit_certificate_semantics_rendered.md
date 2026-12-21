This is a rendering correction to [unit_certificate_semantics.md](unit_certificate_semantics.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `8a96919fb6008d8fb9a7511efc764957385d790237a64400a0f33bca9bb5ddf6`.

# Actual unit witnesses for the bilateral normalization

[unit_table.json](unit_table.json) lists the 64 selected covectors with top bit
one, their seven-bit reversals \(z\), and actual inverses \(u\) modulo \(x^7\).
The symbolic unit and full ordinary normalization argument is in
[proof.md](proof.md).

[verify_units.py](verify_units.py) reconstructs genuine truncated polynomial
multiplication, checks \(zu=uz=1\), verifies \(h(ua)=a_6\) and preservation of
the constant coefficient on all 128 inputs, and checks

\[
z((ua)b)=ab
\]

on all 16,384 ordered input pairs for every row. It also verifies
\(zx^6=x^6\), which preserves the first canonical socle term during the right
unit isotopy. The [native record](native_verification.json) covers 8,192
covector evaluations and 1,048,576 ordered isotopy identities. Run
`python3 proofs/T_7_2/bilateral_socle_normalization/verify_units.py` from the
repository root to reproduce it.

The table covers all possible selected masks, and each asserted equality is
an identity in the actual quotient algebra. Formal normalization additionally
requires the selection, slice replacement, common triple permutation,
inactive-term cleanup, and joint auxiliary extension in the full proof.
Those conclusions are not inferred from the native table checks alone.
