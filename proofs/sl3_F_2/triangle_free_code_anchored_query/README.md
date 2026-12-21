# Frozen twelve-way anchored GL8 code queries

The twelve actual cases implement the complete symmetry cover in
[triangle_free_code_point_cover18](../triangle_free_code_point_cover18/README.md).
Their base is the frozen full-tensor code query in
[triangle_free_code_gl8_query](../triangle_free_code_gl8_query/README.md).
The base source is unchanged. Each case imposes only the eight
linear bits of Mx0=s, with x0 in{5,6,25} and the recorded weight-six
code input s. No other matrix or opposite-factor choices are fixed.

The encoder additionally writes eighteen positive/negative units to
its already existing first-family evaluation gates at x0. Their
values are q_t dot s. These follow from the code-column identities
and Mx0=s, so they do not restrict the case further. Exactly six
are active, exposing the tight slice directly to the existing
point-rank/radical circuits. The wrapper captures the existing gates
while the base encoder constructs them; it does not introduce a
second factor-evaluation convention.

Whole-term lex remains omitted. Any parent-supplied proved raw-bit
packets are added by the base builder before the M/code suffix,
preserving the frozen allocation and coverage conditions. The
encoder is `.work/analytic/triangle_free_code_anchored_query.py`.
`input.json` pins this source, the unchanged base source, point-cover
data, and all twelve actual/control hashes.

Each synthetic control constructs an invertible M sending its chosen
x0 to s. It fixes all496 raw factor/M bits and uses deterministic
B=C factors, with its exact512 target coefficients computed from
those displayed terms. This validates all anchor and implied point
units, as well as the base full coefficient and code circuits. The
control omits the actual rank-four branch guards and actual admitted
packets, as required for the explicit synthetic target. The same
source verification checks all twelve controls; Agent1 must check
full clauses through its RAM SAT-model verification before relying
on a run.

Twelve formally covered verified negatives would close precisely
the selected-family branch in which every actual rank-four input
has weight at least seven. They would not alone prove unrestricted
rank nineteen. Exact actual SAT models are verified by all512 trace
and original bracket coefficients, code/M equations, invertibility,
branch weights and the anchor. No solver is run by this package.
