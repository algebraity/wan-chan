# Column capacities and weight-six residuals for binary length-eighteen codes

Let C be a binary linear code of length 18 and dimension 8, with every nonzero
word of weight at least six. For an injective parametrization by F2^8, write
its eighteen coordinate functionals as generator columns a_t. Multiplicities
and zero columns are allowed in this theorem. Then:

* Every one-dimensional subspace of the column space contains at most two
  columns, counted with multiplicity and including zero columns.
* Every two-dimensional subspace contains at most three columns, with the
  same counting convention.
* Every three-dimensional subspace contains at most four columns, with the
  same counting convention.
* Each nonzero column occurs at most twice, and at most one nonzero column
  can occur twice. There is at most one zero column. If a zero column occurs,
  every nonzero column is distinct.
* The dual weight-three words have disjoint supports and number at most four.
  If there is a dual weight-two word, there is no dual weight-three word.

These claims are proved below without a code catalogue, an evenness premise,
or projectivity. For a rank-eighteen factor family they apply conditionally
when all of its point weights are at least six. Conciseness supplies the
eight-dimensional injective parametrization; the certified rank lower bound
supplies nonzero factors. The current argument does not prove this minimum
weight premise or exclude rank eighteen. Lean formalization remains pending.

## Elementary residual and packing arguments

For any binary code of minimum weight at least six, suppose c has weight six
and S is its support. Puncture away S. A word in the kernel is supported on
these six positions, so a nonzero such word must be one on all six positions,
and hence must equal c. The puncturing kernel is exactly span(c), and the
residual has dimension dim(C)-1.

If a residual word is nonzero and u is one of its lifts, both u and u+c are
nonzero. Their support weights satisfy

`wt(u)+wt(u+c)=6+2*wt(residual(u))`.

Both left terms are at least six, so the residual word has weight at least
three. This proves the binary weight-six residual lemma directly.

For a code of minimum distance at least 2t+1, radius-t Hamming balls around
distinct codewords are disjoint: a common point would put their distance at
most 2t by the triangle inequality. There are sum(j=0..t,binomial(n,j)) words
in each ball, so a dimension-k binary code must satisfy

`2^k * sum(j=0..t,binomial(n,j)) <= 2^n`.

No binary [15,7,>=6] code exists. If its minimum distance were at least seven,
radius-three balls would require `128*576=73728 <= 32768`, a contradiction.
Otherwise a weight-six word exists; its residual would be [9,6,>=3], requiring
`64*10=640 <= 512`, another contradiction. Similarly [14,6,>=6] is impossible:
the two cases require either `64*470=30080 <= 16384` or a residual [8,5,>=3]
requiring `32*9=288 <= 256`. Padding zero coordinates shows the same
nonexistence for shorter lengths with the indicated dimension and distance.
These arguments permit zero and repeated coordinates at every step.

## Nonexistence of a binary [13,5,>=6] code

Suppose such a code exists, allowing zero and repeated columns. Puncture any
one coordinate. This preserves dimension five: a word in the puncturing
kernel would have weight at most one. Its minimum distance is at least five.
Append the overall parity coordinate. The resulting code E is even, has
length 13 and dimension 5, and has minimum distance at least six. This is an
existence implication used only for a nonexistence proof; it does not assert
that the original code is even or preserve any original tensor placement.

Write A_i for the number of words of weight i in E. Its 31 nonzero words
have weights 6,8,10,12, so `A_6+A_8+A_10+A_12=31`. Each coordinate functional
is either zero or takes value one at exactly 16 of the 32 words. Therefore
the total weight is at most 13*16=208, giving

`A_8+2*A_10+3*A_12 <= 11`.

Two weight-12 words would differ in at most two positions, so A_12<=1. A
weight-12 word and a weight-10 word differ in at most four positions, so
A_12=1 implies A_10=0. The zero sets of distinct weight-10 words have size
three and must be disjoint, since their distance is at most six and must be
at least six. Four such zero sets would cover twelve positions. The XOR of
their four words would have weight twelve, contradicting its distance at
most four to any of them. Thus A_10<=3.

For a word of weight i put `K_2(i)=((13-2*i)^2-13)/2`. This is the sum over
all coordinate pairs of the product of their binary evaluation characters.
Summing a pair's character over the code gives 32 if its two generator
columns are equal and zero otherwise. Hence `sum_i A_i*K_2(i)>=0`, even with
zero or repeated columns. At weights 0,6,8,10,12 the values are
78,-6,-2,18,54. Eliminating A_6 gives

`sum_i A_i*K_2(i) = -108+4*A_8+24*A_10+60*A_12`.

If A_12=1, A_10=0 and A_8<=8, so this is at most -16. If A_12=0,
A_8<=11-2*A_10 and A_10<=3, again it is at most -16. Both contradict
nonnegativity. Therefore no binary [13,5,>=6] code exists, and zero padding
also excludes shorter lengths of dimension five and minimum distance six.

## Shortening on a column subspace

Let L be an s-dimensional subspace of the generator-column space, for
s=1,2,3. Restrict the message inputs to Ann(L), which has dimension 8-s. The code
map is injective on this subspace, so the restricted code has dimension 8-s
and still has minimum weight at least six. Every coordinate whose column is
in L is identically zero on these messages. If L contains m columns, delete
those m coordinates. Deleting identically zero coordinates preserves both
dimension and every word weight.

For s=1, m>=3 would give a code of length at most 15 and dimension 7, ruled
out above. For s=2, m>=4 would give length at most 14 and dimension 6, also
ruled out. For s=3, m>=5 would give length at most 13 and dimension 5, ruled
out by the preceding proof. This proves all three capacities. A third occurrence of a nonzero
column violates the first capacity. Two different doubled nonzero columns
span a two-dimensional subspace containing at least four columns, violating
the second. Two zero columns, together with any nonzero column, violate the
first; such a nonzero column exists because the full generator has rank eight.
One zero column and a doubled nonzero column also violate the first capacity.

For a factor code with no zero columns, its dual has no word of weight one.
A dual word of weight two is exactly a pair of equal generator columns.
Consequently its second dual weight coefficient B_2 is either zero or one.
This is a conditional exact moment restriction available to MacWilliams
arguments, rather than an assumption that all factors are distinct.

## Dual triangles and a 38-word anticode

A dual word is a linear relation among the indexed generator columns.
Two distinct weight-three dual words are independent. If their supports
overlap in one position, their union contains five columns of rank at most
three, violating the three-dimensional capacity. If they overlap in two
positions, their union contains four columns of rank at most two, violating
the two-dimensional capacity. Thus all weight-three dual supports are
disjoint. A weight-two and a weight-three dual word are also independent;
their union has three, four or five columns of rank at most one, two or
three respectively. The corresponding capacities exclude every case.
Consequently B_2=1 implies B_3=0.

If five weight-three dual words existed, permute their disjoint supports
into five consecutive three-coordinate blocks. Every codeword is even on
each block. Thus C lies in a binary linear space H consisting of five
even-parity three-coordinate blocks and three arbitrary remaining bits.
It has dimension 5*2+3=13 and cardinality 8192.

Construct A in H as follows. Take all eight words with zero blocks and
arbitrary remaining bits. For each of the five blocks, choose one of its
three nonzero even words and leave the other blocks zero; pair it with
remaining bits either 000 or 001. This adds 5*3*2=30 words, giving |A|=38.
Two words of the latter kind differ in at most four block positions and
one remaining bit. A word of the former kind and one of the latter kind
differ in two block positions and at most three remaining bits. Hence A
has Hamming diameter at most five.

The translates c+A for c in C are disjoint: an intersection would give a
nonzero codeword equal to a difference of two A words, with weight at most
five. All translates lie in H, so they would require
`256*38=9728 <= 8192`, a contradiction. Therefore B_3<=4. This proof again
allows zero and repeated generator columns and uses no catalogue.

For the full-support factor-code branch, the resulting exact moment bounds
are `B_1=0`, `B_2 in {0,1}`, `B_3<=4`, and `B_2=1 => B_3=0`.

## A complete residual-lift description at a weight-six word

For any weight-six word c in C, the residual R has length 12, dimension 7,
and minimum distance at least three. If C has no zero coordinate, neither
does R: at a remaining coordinate a word witnessing nonzero evaluation in
C still witnesses it after puncturing. A rank-five parity-check matrix for R
has twelve nonzero distinct columns in F2^5. A zero column would give a
weight-one word of R; equal columns would give a weight-two word. Conversely,
these two conditions exclude all words of weights one and two. Full support
of R means that deleting any one parity-check column leaves rank five.

Choose a coordinate in S and move it first. Every residual word has a unique
lift with zero in that coordinate, since its two lifts differ by c. These
chosen lifts depend linearly on the residual word. Thus C is completely
specified by R, c, and a linear map from R to the five other S coordinates.
Choosing a basis of R gives exactly 35 binary lift parameters. For a residual
word r of weight w, let h be the weight of its chosen five-coordinate lift.
The two full weights are `w+h` and `w+6-h`. The distance-six condition is
therefore exactly:

| Residual weight w | Allowed h |
|---:|---|
| 3 | 3 |
| 4 | 2, 3, 4 |
| 5 | 1, 2, 3, 4, 5 |
| at least 6 | 0, 1, 2, 3, 4, 5 |

Every nonzero residual word must satisfy its row of this table; these
conditions also suffice because the only other nonzero word is c. This is a
complete mathematical parametrization once a weight-six word is chosen. No
parity-check point-set classification or lift-map exclusion has been run.
Ordinary code equivalence does not remove the need to cover the placement of
the eight-dimensional factor family relative to the actual tensor.

The weight-three words of R have a particularly exact interpretation. Their
two lifts each have weight six, and sum to c. Conversely every pair of
weight-six words summing to c punctures to the same weight-three word.
Therefore the number of binary code planes through c whose three nonzero
words all have weight six equals A_3(R). In the parity-check representation,
A_3(R) is exactly the number of triples of the twelve distinct columns
whose XOR is zero. Equivalently, c has 2*A_3(R) other weight-six words whose
support intersects its support in three positions. Distinct weight-six
supports always intersect in at most three positions, since their difference
has weight at least six.

## Verification and source scope

[verify.py](verify.py) checks the exact packing arithmetic, even-code moment
contradiction, all 38 anticode words and their pair distances, and the residual
weight identities. It also checks all three column capacities, the dual
triangle restrictions, and the
residual-lift description on the 918 literal published generators already
cached in this repository, including their repeated-column records. Its
output [verification.json](verification.json) is explicitly a diagnostic on
listed objects; it is not a proof of catalogue completeness. The universal
proof above is independent of those objects.

The published full-support classification and its limits are reviewed in
[the 2025 primary-source review](../../../references/sl3_F_2/Bouyuklieva_DzhumalievaStoeva2025_optimal_hulls/REVIEW.md).
Residual classification by canonical augmentation is reviewed in
[the 2020 primary-source review](../../../references/sl3_F_2/Bouyuklieva_Bouyukliev2020_residuals/REVIEW.md).
The residual and shortening arguments used here have been proved in full
above, so no external theorem or classification is needed for their
correctness.
