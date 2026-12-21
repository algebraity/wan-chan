# Independent review of the complete336 normalized lift cover

The normalization, pruning and finite code cover are correct. Every injective
full-support binary[18,8,>=6] code with no additive weight-six triple is
coordinate-equivalent to a listed generator. This does not establish336
inequivalent classes, restrict the remaining physical GL8 orientation, or
exclude a tensor decomposition. Its generic Lean coverage is pending.

The prior two-residual reduction chooses a weight-six word c and supplies
one of two canonical residual bases. Each residual basis row has exactly two
lifts differing by c, so setting the sixth support bit to zero is a unique
linear gauge. The first five support columns are then(1,f_i), and the sixth
is(1,0). The repeated-column moment bound combined with A6<=24 proves that
a triangle-free code is projective. Therefore all five f_i are nonzero and
distinct. Permuting those five coordinates sorts them without changing the
residual basis or omitting a code. The complete normalized domain has
binomial(127,5)=254,231,775 choices per residual type.

Both residuals are even with minimum four. The five evaluation bits need
weight2,3,4 on every residual weight-four word; every residual weight at
least six automatically permits both lifts. This makes the authored
minimum-six tests sufficient as well as necessary. A four-form prefix with
a weight-four word evaluating zero cannot be completed: the fifth bit leaves
its weight at most one. At a surviving prefix, a current weight-one word
requires fifth bit one, while a current weight-four word requires fifth bit
zero. Current weights two and three allow both. These tests discard exactly
the invalid minimum-six completions. Their complements are masked correctly
by the existing bitset factors.

Since c and the residual are even, the full code is even precisely when
the XOR of the five forms is zero. Such codes cannot be triangle-free by
the prior exact bound, so their rejection is justified. The authored
weight-six input formula includes c, the appropriate lift of residual
weight-four words, and the first lift of residual weight-six words with
zero support part. There is no omitted second weight-six lift of a
weight-six residual: it would require support weight six, impossible with
the zero-bit gauge. Higher residual weights cannot give weight six.
The final count and additive-triple tests are exactly the necessary
triangle-free conditions.

[independent_audit.cpp](independent_audit.cpp) uses a separate count-state
recurrence for the four-form prefix and evaluates both full lift weights
for every residual input. It reproduced all enumeration counts and the
336 surviving form tuples exactly. In each type all10,009,125 four-form
prefixes were covered; their eligible counts are479,376 and587,160, and
their minimum-six completions100,680 and119,184. Each type has168 odd
short completions, all triangle-free.

[independent_audit.py](independent_audit.py) reconstructed every recorded
generator and checked all86,016 codewords. Every code is dimension eight,
full-support, projective, odd, minimum six and triangle-free. Counts by
(residual type,A6) are(0,19):96,(0,20):72,(1,19):144,(1,20):24. The
independent run completed in less than one second and is recorded in
[independent_audit.json](independent_audit.json). Frozen data SHA256 is
`ce15cfa3ec45111b24c76575372557de5d3a56a94ee4c5901016299d4af81805`.

All code equivalences here are coordinate permutations and code-basis
changes. For the tensor application their full physical orientation must
still be covered. No completeness assertion about the external catalogue
is used anywhere in this independent replay.
