# Six active terms at every nonzero ternary input

**Status:** Complete elementary analytic proof; pending Agent3 kernel
and field-to-Boolean support approval. No solver packet is approved.
The target is full polynomial multiplication over F3, with two six-coordinate
input spaces and an eleven-coordinate output space. Independent ordinary
input forms and arbitrary actual outputs are permitted.

For an exact ordinary formula of arbitrary length r,

ab=sum_s alpha_s(a) beta_s(b)c_s,

the claim is that every nonzero polynomial a of degree<6 satisfies

#{s:alpha_s(a)!=0}>=6,
#{s:beta_s(a)!=0}>=6.

Unlike truncated multiplication, the lower count does not decrease with
the lowest or highest degree of a. There is no coefficient deletion.

## Actual contraction and injectivity

For fixed nonzero a, multiplication b->ab maps the six-dimensional input
space injectively into the eleven-dimensional output space. Indeed F3[x]
is an integral domain, so ab=0 with a!=0 implies b=0. Products of two
degree<6 inputs have degree<11, and the output coordinate representation
retains every coefficient. Thus the actual contraction matrix M_a has
rank6.

An explicit minor gives the same conclusion without using a polynomial
domain theorem. Let d be the lowest index with a_d!=0,0<=d<=5. The actual
11x6 matrix has entries

M_a(k,j)=a_(k-j) if0<=k-j<=5, and0 otherwise.

Select output rows d,d+1,...,d+5 and all six right-input columns0,...,5.
All selected rows are valid output indices because d+5<=10. The6x6
submatrix has zeros above the diagonal and diagonal entries a_d!=0:
when i<j, either d+i-j<0 or this coefficient is below the least nonzero
indexd. A lower triangular matrix over F3 with nonzero diagonal is
invertible. Hence rank M_a>=6; its six columns give the reverse bound.

## Ordinary support factorization

Let I={s:alpha_s(a)!=0}. Contracting the ordinary formula gives

M_a=sum_(s in I) alpha_s(a)c_s beta_s^T.

Each term is an arbitrary rank-one matrix. Factor M_a through F3^I,
using column alpha_s(a)c_s and row beta_s^T at each active index. Its
rank is at mostdim(F3^I)=|I|. Therefore6=rank M_a<=|I|.

This proof allows zero/repeated/dependent factors and arbitrary nonzero
evaluation values1 or2. Activity means nonzero, not equal to1. No scalar
coefficient is silently dropped from the contraction.

The second-input statement follows from the exact coefficient identity
T(i,j,k)=T(j,i,k), or by applying the same injectivity argument with the
inputs exchanged. This does not identify the two input form families.

## Projective reduction

For lambda in F3*={1,2}, alpha_s(lambda a)=lambda alpha_s(a), so the active
positions for a and lambda a are identical. Every nonzero input vector
therefore has exactly one representative whose highest nonzero coefficient
is1, using the convention in
[projective_factor_normalization](../projective_factor_normalization/proof.md).
There are(3^6-1)/(3-1)=364 such input directions. Proving or encoding these
364 counts per independent slot covers all728 nonzero input vectors.
This reduction concerns the input being contracted and is distinct from
normalizing the formula's individual factors.

## Encoding boundary

For each projective input a, an exact evaluator must compute the actual
F3 dot product sum_i alpha_s(i)a_i, or the corresponding second product.
Its support flag is true exactly when that sum is1 or2. A binary XOR
fold is not the ternary evaluation and cannot be reused.

For a fourteen-position search, at least6 true support flags is equivalent
to every nine-position subset containing a true flag. There are
C(14,9)=2002 such positive clauses per direction. Symbolic threshold
encodings may be more compact. Before any injection Agent3 must prove
the exact evaluator/nonzero flag, fresh auxiliary extension and chosen
cardinality clauses, and root must compare actual emitted variable IDs.
