# Complete336-lift cover of the triangle-free binary minimum-six escape

Every full-support binary[18,8,>=6] code with no weight-six additive
triple is coordinate-equivalent to one of336 explicit generator
matrices in `data.json`. All listed matrices have minimum six, are
odd and projective, and have exactly nineteen or twenty weight-six
words. This is a complete finite cover derived from the self-contained
[two-residual reduction](../triangle_free_min6_residual18/README.md),
without assuming completeness of the918-code catalogue. The matrices
are not claimed to be336 inequivalent codes. Reducing their equivalence
classes and transporting them to the physical sl3 input geometry are
separate next steps. No rank19 claim is made.

## The complete normalized parameter space

Choose a weight-six word c in a triangle-free code. The earlier proof
gives, after coordinate relabeling, one of two canonical residual
generator matrices G of dimension seven on twelve coordinates. Put
c's six support coordinates first. The full code has generators

    c=(111111,0^12),
    (L_i,G_i), i=1,...,7.

Changing a lift by c sets its sixth bit to zero uniquely. Therefore
the first six generator columns have the forms

    (1,f1),...,(1,f5),(1,0), with fi in F2^7.

The code is projective by the earlier triangle-free bound and repeated
column moment certificate. Thus f1,...,f5 are distinct and nonzero.
Permute the first five coordinates to impose their numeric order

    1<=f1<f2<f3<f4<f5<=127.

Every original code has such a normalization. All possible normalized
lifts are consequently covered by the binomial(127,5) choices of five
forms, for each of the two residual types. No residual automorphism or
additional equivalence restriction is used to omit any choice.

## Exact minimum-six and parity tests

Both canonical residual codes are even, have minimum four and have
128 words. For a residual word r of weight four, let h be the five-bit
vector(fi dot r)_i. The two full-code lifts have weights

    4+weight(h), 4+6-weight(h).

Both are at least six exactly when weight(h) is2,3 or4. For residual
weight at least six, both lift weights are automatically at least six.
The zero residual's lifts are0 and c. Therefore the weight-four tests
are necessary and sufficient for the full code's minimum-six property.

The full code is even exactly when f1+...+f5=0, since the residual and
c are even. Triangle-free codes are odd by the preceding exact moment
bound, so this case may be rejected. Among all remaining candidates,
construct the exact weight-six input set: include c, every residual
weight-four input with lift weight two (its first lift) or four (its
other lift), and every residual weight-six input with lift weight zero.
No other input has full-code weight six. Retain only candidates with
at most24 such inputs, the proved triangle-free constant-weight bound.
Finally check explicitly that no pair of distinct retained inputs has
its sum in the weight-six set.

## Exhaustive bitset enumeration and its safe pruning

`audit.cpp` enumerates all increasing four-form prefixes and possible
fifth forms. For each form f it precomputes the bitset of residual
weight-four words on which f evaluates to one. For a four-form prefix,
any residual word currently evaluating zero would have final weight
at most one, so the prefix can be discarded. This is the first safe
pruning rule.

For a surviving prefix, the fifth bit must equal one on each word
currently evaluating exactly once, and zero on each word currently
evaluating four times. Words currently evaluating two or three times
permit either bit. These two bitset tests are exactly the allowed
final weight set{2,3,4}. Thus no minimum-six normalized code is skipped.
The subsequent oddness, exact weight-six count and additive-triple
checks are precisely the proved necessary conditions above.

There are10,009,125 increasing four-form prefixes with room for a
fifth form, for each residual type. The first type has100,680
minimum-six lifts; the second has119,184. In each type exactly168
lifts are odd with at most24 weight-six words. Every one of these
also passes the additive-triple test. The complete336 surviving
matrices are recorded explicitly and independently checked over all256
codewords in `verify.py`.

## Scope and the remaining physical orientation step

For a factor family of an actual length-eighteen decomposition with
minimum six and with all actual rank-four directions of weight at
least seven, the preceding physical pencil argument makes its code
triangle-free. Its factor code must therefore be one of these336
coordinate classes. The evaluation isomorphism between physical F2^8
and a recorded eight-dimensional code is an arbitrary GL8 map; this
orientation freedom has not been omitted or settled. Coordinate
permutations merely relabel terms and are harmless in every mode.

A future complete orientation exclusion must cover all these GL8 maps
and use only proved actual tensor or live-floor conditions. A failure
of particular orientations would not establish a global rank result.
This package completes only the finite code-lift cover. Formal
coverage and any solver admission remain pending.
