# Two remaining branches when a minimum-six family has no flag weight six

Suppose an actual ordinary eighteen-term sl3(F2) decomposition has a selected
family of minimum six, and no actual flag input has selected weight six.
There are two complete conditional branches:

1. There is a six-triple. The selected family is even; every semisimple
   rank-four input has weight six, every flag input has weight eight, and
   its eighteen nonzero covectors lie in the87-element set and three count
   profiles from [residual_triangle_gap18](../residual_triangle_gap18/README.md).
2. There is no six-triple. The selected family has one of the two odd
   classified codes, and has a semisimple rank-four input of weight six.
   Up to actual tensor automorphisms, code automorphisms and simultaneous
   term permutations, this second branch has exactly the four anchor cases
   listed in [data.json](data.json).

This is a complete reduction under the stated selected-family premises.
Neither branch is contradicted here; rank eighteen remains unresolved.

## Why the triangle-free branch has a semisimple low input

The self-contained residual/lift/equivalence packages classify every
triangle-free binary [18,8,>=6] selected code into the two explicit classes
with19 or20 weight-six words. These are odd codes, checked directly from
their generator rows. No published catalogue completeness is used.

The independently reviewed intrinsic code19 and code20 domain obstructions
exclude every physical orientation if all selected rank-four weights are
at least seven. Thus the selected family has some rank-four weight at most
six. Its minimum is six, so that weight is exactly six. The present no-flag
premise makes that input semisimple. This applies the intrinsic results only
to obtain the disjunction; it does not assume that other low inputs have
rank-six contractions in the remaining semisimple branch.

## Four complete anchors

All28 actual semisimple rank-four inputs form one orbit of actual tensor
automorphisms, with representative64. For the19-low code the weight-six
inputs have the complete code-automorphism representatives1 and6. For the
20-low code they have representatives1 and4. These code covers and their
simultaneous coordinate permutations were independently checked in
`triangle_free_code_point_cover18`.

Let M identify physical selected inputs with canonical code inputs, and let
x be a selected semisimple weight-six input. Choose an actual automorphism
phi with phi(64)=x. Choose a code input automorphism H taking y=Mx to the
appropriate code representative s, with coordinate permutation pi satisfying
`E(Hz)=pi E(z)`. Pull back all three physical tensor inputs by phi and
permute all three factor families simultaneously by pi. The resulting
selected identification is

`M'=H M phi`, so `M'(64)=s`.

No other physical GL8 coordinate normalization is made. The first family
retains its canonical column order; a generic whole-term lex restriction
must not be added without a separate stabilizer proof. The complete cases
are code19/s=1, code19/s=6, code20/s=1 and code20/s=4, each anchored at64.

The finite verifier rebuilds the actual336 automorphisms, checks28 explicit
semisimple transport witnesses on all14336 tensor cells, and replays all39
code-point witness maps on9984 codewords. It also checks the parity distinction
between this odd branch and the even six-triple branch.

The ordinary lower bound eighteen supplies original-term nonzeroness for
the even87-column reduction. Actual contraction ranks, pencil/special floors,
the complete code cover and both intrinsic obstructions are inherited
premises. All new compositions remain pending independent and Lean review.
No formula, solver run or negative proof is included in this package.
