# Independent ternary factor normalization and whole-term sorting

**Status:** Complete elementary analytic existence proof; pending Agent3
kernel and exact Boolean-semantic approval. No packet is approved here.
The target is ordinary full multiplication of polynomials of degree<6
over F3, with output degrees0,...,10. No quotient or truncation is used.

An exact length-r ordinary formula has arbitrary independent covectors
alpha_s,beta_s in(F3^6)* and actual output vectors c_s in F3^11:

ab=sum_s alpha_s(a) beta_s(b)c_s.

Zero and repeated terms are permitted, so a shorter formula may be
represented by zero padding. We normalize each term by its two
independent scalar freedoms, then permute whole terms. No multiplication
by a polynomial unit or arbitrary input basis map is needed.

## Highest nonzero coefficient convention

For a nonzero covector h=(h0,...,h5), let d(h) be its highest nonzero
coordinate. Its value there is1 or2. Define sigma(h)=h_d^-1, a nonzero
scalar in F3. For h=0 define sigma(h)=1. Put N(h)=sigma(h)h.

Thus N(h)=0 when h=0. Otherwise it has exactly the same nonzero
coordinates as h and its highest nonzero coefficient equals1. In F3
the inverse of2 is2; the inverse of1 is1. No choice of an additional
nonzero input functional is assumed.

For every original triple independently set

alpha'_s=N(alpha_s),
beta'_s=N(beta_s),
c'_s=(sigma(alpha_s)sigma(beta_s))^-1 c_s.

For every input pair its contribution is unchanged:

alpha'_s(a)beta'_s(b)c'_s
=sigma(alpha_s)sigma(beta_s)
  alpha_s(a)beta_s(b)(sigma(alpha_s)sigma(beta_s))^-1 c_s
=alpha_s(a)beta_s(b)c_s.

Consequently all396 full target coefficient equations are preserved,
at every length r, with no equal-input-factor restriction. Outputs
remain arbitrary actual eleven-coordinate vectors; they are not also
forced to have leading coefficient1. The two scalar freedoms have
already been used on the two independent input factors.

If desired, any original or normalized triple with at least one zero
factor can instead be replaced by the entirely zero triple: both
contributions are identically zero. This optional further convention
preserves existence and padding, but is not required for the normalization
constraints below. In particular the proof does not justify excluding
zero factors before an independent ordinary lower bound has been proved.

## Exact allowed input words

Represent a covector by its unsigned base3 word

word(h)=sum_(i=0)^5 repr(h_i)3^i, 0<=word(h)<729,

where repr(0),repr(1),repr(2) are0,1,2. This representation is complete
and unique. A normalized nonzero word has its highest nonzero base3
digit1, and all lower digits may be arbitrary. There are
1+3+9+27+81+243=364 normalized nonzero words, plus the zero word.
These365 words are not an initial interval of the729 unsigned words;
for example2 is not normalized while485 is normalized.

An equivalent exact coordinate predicate is

for every i=0,...,5: if h_i=2, some j>i has h_j!=0.

If a word's highest nonzero coefficient were2, it would violate this
condition there. Conversely a normalized highest coefficient1 witnesses
the condition for each lower coefficient2. The zero word satisfies it
vacuously. Thus each normalized input vector has top coefficient in{0,1},
and the other five implications give the complete condition.

In a future one-hot ternary encoding with atoms[h_i=0],[h_i=1],[h_i=2],
the exact clause for each i is

NOT[h_i=2] OR OR_(j>i)([h_j=1] OR[h_j=2]).

For i=5 this is the unit NOT[h5=2]. Two input families of fourteen terms
would give14*2*6=168 such primary clauses, no new variables. The actual
Boolean representation and numbering must be independently connected
to these field predicates. Other ternary representations require their
own exact clause expansion.

## Sorting whole triples

The finite set of r whole normalized triples has a total order, for
example first by unsigned first word, then unsigned second word, then
unsigned output word. Choose a permutation which sorts this complete
key. Apply that same permutation to alpha',beta',c'; no factor family
is sorted independently. Each target coefficient is a finite sum whose
terms are merely permuted, so exactness is preserved. Every input
normalization predicate is also preserved because it holds termwise.

Sorting only by the first word is a valid weaker alternative. Either
version permits repeated first words and repeated complete triples.
No selected index is fixed by this argument; sorting all fourteen terms
is justified. An additional distinguished-term condition would require
a new compatible existence proof and cannot be combined with this global
ordering by assumption.

## Ternary selection caveat and formal interface

In F3 a coefficient sum equal to1 only guarantees a nonzero summand.
It need not contain a summand of value1, since2+2=1. Therefore no output
coordinate of a selected term may be fixed to1 by the binary selection
argument. The scalar normalization above does not use such a selection.

A complete formal interface should assert: from arbitrary independent
exact arrays alpha,beta:Fin r->F3^6 and c:Fin r->F3^11, produce new exact
arrays satisfying both highest-coefficient1 input predicates and the
chosen whole-term ordering. It must supply fresh extensions for actual
ternary arithmetic gates and ordering comparators. The field theorem
alone does not approve a particular Boolean ternary encoding or emitter.
