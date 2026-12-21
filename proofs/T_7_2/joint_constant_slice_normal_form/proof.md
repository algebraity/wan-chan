# A joint constant-slice normal form for genuine T₇(2)

Work over \(K=\mathbb F_2\). Let \(T\) be the actual seven-coordinate
quotient product
\[
T(a,b)_k=\sum_{\substack{0\le i,j<7\\i+j=k}}a_i b_j
\quad(0\le k<7),
\]
where the equality of degrees is natural equality. Let \(R\) be its
actual residual product on two independent six-coordinate inputs, with
the same output coordinates zero through six. Degree six is retained.

An ordinary formula of length at most seventeen exists for \(T\) if
and only if there is one exact seventeen-slot formula with all of the
following properties simultaneously:

1. Slots zero and one are respectively
   \((64,1,64)\) and \((1,64,64)\).
2. Slot two is \((1,1,c)\), for a seven-bit output word \(c\) whose
   constant bit is one.
3. In slots three through sixteen, both input words are nonzero and
   have zero degree-six coefficient. Every output has constant
   coefficient zero.
4. The first input words of slots three through sixteen are
   nondecreasing in their unsigned six-bit order.
   Slot two precedes them and has first word one, so the whole
   fifteen-term residual tail is nondecreasing as well.

The two input words in each term are independent. No symmetry of
those words, nonzero output, distinctness, minimum rank or prescribed
value of the six higher bits of \(c\) is assumed.

## One final formula, including repeated first words

Start with any ordinary formula of length at most seventeen. Apply
ordinary zero padding and the exact
[bilateral socle normalization](../bilateral_socle_normalization/proof.md).
Its two canonical slots are the slots in item 1. Its remaining fifteen
terms give \(R\), have nonzero low-six words in both input families,
and have arbitrary seven-coordinate outputs. Cleanup of an inactive
term sets both of its input words to a nonzero low-six word and its
output to zero. Consequently zero padded slots cause no exception.

Let \(\lambda(v)=v_0\) on the output. The canonical outputs both have
\(\lambda=0\). The residual constant coefficient is exactly
\[
\lambda(R(a,b))=a_0b_0.
\]
Thus at least one residual term \(j\) has \(\lambda(c_j)=1\).
In particular no selection is made from a canonical slot.

Use the exact rank-one slice replacement from
[constant-slice extraction](../residual_constant_slice_extraction/proof.md):
replace the selected input pair by the two constant input forms, keep
its output \(c=c_j\), and replace every other residual output by
\[
c'_s=c_s+\lambda(c_s)c.
\]
The complete product stays exact. Each retained output now has
constant coefficient zero; the selected output has constant
coefficient one. All other input words are unchanged. The replacement
selected words are both one, so all residual input words remain
nonzero and low-six. The two canonical terms have not changed.

Move this selected residual triple to slot two. Sort only the other
fourteen complete triples by their first words, using one common
permutation on their first words, second words and outputs.
Their first words are all at least one. Hence the selected first word
one followed by their sorted first words gives the required
nondecreasing order for all fifteen residual terms.

This argument does not require that the first word one be unique.
If another term has first word one, the selected term is placed before
it in the tie. A nondecreasing comparator allows this tie. The second
input family is never independently sorted. Every permutation is a
permutation of entire summands, so it preserves the exact tensor.

This constructs one formula meeting items 1–4 simultaneously.
Conversely any formula satisfying those items is already an ordinary
exact formula of length seventeen. This proves the claimed existence
equivalence, including arbitrary smaller original lengths and zero
or repeated terms.

## The fourteen-slot core is exactly one of the sixty-four deformations

The selected residual contribution is \(a_0b_0c\).
Remove it and read the other outputs in coordinates one through six.
The remaining fourteen summands give precisely
\[
D_c(a,b)_k
  =\sum_{\substack{0\le i,j<6\\i+j=k+1}}a_i b_j
     +c_{k+1}a_0b_0
\quad(0\le k<6).
\]
The constant bit of \(c\) is one, so \(c=1+2z\) for exactly one
\(z\in\{0,\ldots,63\}\).

Conversely, take any ordinary formula with at most fourteen terms for
one of these actual \(D_c\). Pad it to fourteen terms and replace
each term with a zero input word by \((1,1,0)\), preserving exactness.
Lift each six-output word \(d\) to \((0,d)\), append the selected term
\((1,1,c)\), and append the two canonical socle terms. The result is
the exact seven-coordinate product, by the displayed equation and
the two degree-six boundary contributions. Sort the fourteen
remaining complete triples as above. All four normal-form conditions
hold. Inactive outputs may remain zero.

Thus no additional minimum-rank hypothesis is concealed in the
fourteen-slot core:
\[
\operatorname{rank}T\le17
 \quad\Longleftrightarrow\quad
 \exists z<64,\ \operatorname{rank}D_{1+2z}\le14
 \quad\Longleftrightarrow\quad
 \text{a formula satisfying items 1–4 exists}.
\]
The polynomial quotient correspondence is the actual coefficient
equivalence for \(K[x]/(x^7)\), not a full polynomial product.

## Joint extension of universal necessary properties

This transformation changes one pair of input primaries, many output
primaries and their labels. It does not preserve auxiliary assignments
from the original formula. All necessary properties must be evaluated
on the one final formula just constructed.

That formula remains an exact bilaterally normalized seventeen-slot
formula with the same two canonical terms, nonzero low-six residual
inputs and one common first-word ordering. Therefore the previously
proved residual contraction supports, projected output support,
input multiplicity caps, input and output unions, alternating
coupling and inverse-pairing coupling apply to it as their original
universal theorems state. This includes both independent input
families. No new assumption about its output vectors is required.

Assign every coefficient product gate, comparator, output parity,
whole-input equality, trigger and inverse-pairing parity its actual
value on this final formula. The same values witness all their
necessary gate and cardinality statements together. In particular an
output parity is computed from its actual output word, and a pairing
parity is computed from its actual independent input covectors.
They are not newly chosen independent query variables. The stronger
normalization does not justify retaining old auxiliary bits across
the changed formula.

An actual numerical packet would still need its own literal indexing,
gate and same-formula correspondence proof. This result itself
asserts no numerical clause insertion or refutation.

## Exact remaining mathematical decision boundary

Before imposing any optional symmetry or necessary support
predicates, the direct fourteen-slot core has fourteen triples of
six input, six independent second-input and six output coefficients,
together with six free higher coefficients of \(c\).
That is \(14\cdot18+6=258\) Boolean primary coefficients.
Fixing a specified \(c\) leaves \(14\cdot18=252\).
These counts describe coefficients, not a claimed CNF size.

The normal form neither constructs a fourteen-term \(D_c\) formula
nor excludes any of the sixty-four cases. A genuine improved upper
bound still requires its complete actual triples and coefficient and
quotient checks. A global lower eighteen requires a complete
exclusion of every admissible case. The only premises used for this
existence reduction are the two exact normalization identities
linked above.

