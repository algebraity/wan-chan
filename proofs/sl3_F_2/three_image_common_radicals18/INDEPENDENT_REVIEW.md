# Independent review of common radicals

**PASS, 14 October 2026.** The owned independent audit passed in 0.812029
seconds. It independently replayed the three corresponding domain and
homogeneous minor chains, then evaluated radicals directly from the slot
factor coordinates. It did not import the supplement's verifier,
enumerate binary tensor images, run a solver, or change frozen primaries.

Data SHA-256:
`3897d4169a3a6e59b0460ffa7fed689e41d709f0c8284c56d5b06e0a0939fb85`.
Reviewed verifier SHA-256:
`7114e5b5200be9e39886903b1d274de8acc34638fd27e2146c6b1e244953b889`.
Owned audit SHA-256:
`9c62b83540fe88c8d0372ae63d46b1b1f60782f0214ea7a4ac18899b00bff70e`.

All three distinct code/omission keys agree with the parent data. The
audit reconstructed 834 ordered domain generators, 705 explicit RREF
XORs and their canonical unit-free-coordinate solution formulas, 4,952
ordinary unreduced minors, and 69 square-only XOR consequences. Thus the
129 final parameter generators used by the supplement are a necessary
cover over every characteristic-two field, rather than a binary-only
assignment list.

For each final parameter generator, each listed common radical vector
`w`, and the listed nonzero contraction input `x`, the audit evaluated
`T(x,-,w)` as the slotwise sum of `q_t(x)c_t(w)b_t`. All resulting
covectors vanish. This checks all 6,192 scalar entries directly, without
the supplement's packed-tensor contraction computation. Each common
radical basis has six independent binary vectors, whose scalar-extension
rank remains six because binary elimination has unit pivots.

The complete necessary tensor space at the Code19 key therefore has
rank at most two at `x=31`; the two Code20 keys have rank at most two at
`x=254`. These nonzero-input contractions contradict the parent theorem's
stipulated minimum-four rank. No rank assumption is needed on the omitted
inputs themselves. Linearity proves the same radical for arbitrary
scalar combinations; no Boolean square identity or finite coefficient
enumeration is used.

Together with the nine already reviewed direct cases, this supplies a
characteristic-two-field proof of all twelve fixed-binary-factor
arrangements. It does not lift the code classification, complete the
all-six-exception cover, or prove a global rank bound. Lean composition
is pending and the certified binary interval remains 18–19.
