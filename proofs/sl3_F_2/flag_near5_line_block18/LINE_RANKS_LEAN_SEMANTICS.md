The full canonical near-five rank-one-active-block exclusion, including middle
weights above seven, now has a [Lean proof](../../../lean/sl3_F_2/flag_near5_line_block18/LINE_RANKS.md).
`Sl3Rank.Sl3.FlagLine.canonical_active_ranks_ge_two` proves both opposite active
restriction ranks at least two for an actual tau18 decomposition, canonical
FLAG x=1, A/C point weights five, and middle point weight at least seven.

The formal proof replaces the separate shared-line polynomial lemma by the
frozen complete P5 classifier. Weight seven uses two added plane-basis
products, as in the frozen base verification. Middle weight at least eight
uses three added standard-basis products, at most five real remaining slots,
and the same actual zero cube/middle rank-three kernel inequality. The
resulting dimension-five AC span cannot contain two nonzero products sharing
one factor with distinct other factors. This holds even if an aggregate
middle coefficient is zero. All remaining slots and arbitrary full lifts are
retained.

The actual theorem has the inherited FLAG13 premise and the three standard
axioms only; it adds no native premise. Exact matrices, hypotheses, hashes
and fresh-source replay are recorded in
[line_verification.json](../../../lean/sl3_F_2/flag_near5_line_block18/line_verification.json).
The weight-eight/nine completion arguments using these bounds remain pending;
this dependency alone changes no production formula or global rank bound.
