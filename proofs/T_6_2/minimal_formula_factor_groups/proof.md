# Factor-group independence in a minimal ordinary formula

**Status:** Complete elementary analytic proof, pending Agent3 kernel and
Boolean-semantic approval. The first corollaries require only the approved
ordinary full rank lower bound13. Later residual corollaries also use
the now approved bilateral normalization. No solver packet is approved here.

Let a tensor T have ordinary rank at least r and admit an exact formula
of length r. Its factors in the three slots are independent arbitrary
field vectors; no symmetric decomposition is assumed.

## Rank of every fixed-factor group

For any fixed first covector h, let J={s:alpha_s=h}, m=|J|, and
M=sum_(s in J) c_s beta_s^T. The group tensor is h tensor M.

If rank(M)=q<m, write M as a sum of q rank-one matrices by choosing a basis
of its column space and expressing every column in that basis. Replace
the m group terms by those q terms with common first factor h, and keep
the other r-m terms. This is an exact formula of length r-m+q<r, contrary
to the lower bound. Therefore rank(M)=m.

Factor M as C B^T, where C and B have columns c_s and beta_s for s in J.
Since rank(M)<=rank(C)<=m and rank(M)<=rank(B)<=m, both C and B have rank
m. Thus the second factors in this group are linearly independent, and
its output factors are linearly independent. The same argument holds
with any slot as fixed factor, by interpreting the other two slots as a
matrix. It is purely an ordinary tensor-rank argument over the field.

## No two terms share two factors

If two distinct indices share first and second covectors, their sum is
alpha tensor beta tensor (c_s+c_t), so they can be replaced by one term.
This gives a length r-1 formula (allowing that merged term to be zero), a
contradiction. Likewise no distinct terms can share first/output factors,
or second/output factors. This is a necessary condition on every exact
length13 T6 formula because the actual full rank lower bound13 is proved.

In particular, in the currently approved left-canonical formula
term0=(32,1,32), every tail must avoid the pair (beta,c)=(1,32). This gives
twelve proposed12-literal clauses forbidding those exact paired masks,
without auxiliary variables. The first/output and first/second pair
conditions against term0 are already forced by each tail alpha5=0.

After the approved bilateral normalization, term1=(1,32,32) additionally
forces every residual index2,...,12 to avoid (alpha,c)=(1,32). These are
eleven further proposed12-literal clauses. Every residual beta5 is zero,
so paired equalities involving beta32 are already impossible.

## Minimality of the eleven-term residual formula

If the residual 5x5x6 tensor R:H5 x H5 -> T6 had a formula of length at
most10, the explicit extension by the two canonical socle terms would
give a full formula of length at most12, contrary to the approved full
lower bound. Hence rank(R)>=11. A hypothetical length13 full formula,
bilaterally normalized, leaves an exact11-term residual formula, which
is therefore minimal and satisfies the same group independence theorem.

Within any fixed residual first covector group its second covectors lie
in a five-dimensional space and are independent, so its multiplicity is
at most5. The same holds for fixed second or output groups, because the
other input spaces each have dimension5. This does not itself classify
the possible groups or rule out the eleven-term formula.

## Stronger group structure for output mask32

In the bilaterally normalized full formula, let J be the residual indices
with actual output c_s=x⁵ (mask32), and let m=|J|. The fixed-output group
also contains both canonical terms. Its scalar matrix in first/right
monomial coordinates is

M=e5 e0^T+e0 e5^T+sum_(s in J) alpha_s beta_s^T,

where each residual alpha_s,beta_s has top coefficient zero. The general
group theorem implies rank(M)=m+2.

Use the two canonical entries as pivots in row5/column0 and row0/column5.
All other entries in row5 or column5 are zero. Row and column elimination
then leaves the4x4 submatrix B on first and second indices1,2,3,4, so

rank(M)=2+rank(B),
B=sum_(s in J) alpha_s|span(x,...,x⁴)
                         (beta_s|span(x,...,x⁴))^T.

Thus rank(B)=m. It follows that m<=4 and both collections of radical
restrictions in this output group are linearly independent. In particular
each is nonzero, recovering the prohibitions (alpha,c)=(1,32) and
(beta,c)=(1,32) above. At most four of the eleven residual outputs can be
exactly32; the total count in the full formula is at most six, including
the two canonical outputs.

This concerns equality to the entire output mask32. It is not an upper
bound on the number of outputs with top coefficient1, nor on the number
active under another output functional.

For the cardinal upper bound alone there is a shorter route: the generic
fixed-output group theorem already forces its first covectors to be
independent in the six-dimensional full input space. Hence at most six
full terms can have any given nonzero output. In the bilateral shape two
of those terms are the canonical outputs32, leaving at most four residual
outputs32. The4x4 pivot argument above strengthens this observation to
independence after restriction to the radical, but is not required to
prove the count bound.

## Formal and Boolean boundaries

The cheapest initial bridge is a closed replacement lemma: if an exact
length13 field formula has distinct indices sharing beta and output,
merge their first factors to construct an exact length12 formula, then
apply the approved ordinary_length_at_least_thirteen theorem. This proves
the twelve left-canonical paired exclusions without any residual rank or
matrix-rank formalization. Other shared-pair exclusions are analogous.

To emit a paired-mask exclusion, take the disjunction of the six literals
asserting inequality to the forbidden first word and the six asserting
inequality to the forbidden second word. It holds precisely when at
least one word differs. The existing differentWord exactness lemma may
be reused, but a closed field/Boolean necessity theorem remains required.

The group-rank and output32 cardinal bounds need their own complete
field bridge before any larger packet is considered. Root owns all
numbering and application; no packets are supplied or approved here.

## A shorter length13 cancellation bridge for the paired exclusions

The cheap paired exclusions can avoid constructing or reindexing a
shorter formula. Suppose i and j are distinct positions with beta_i=beta_j
and c_i=c_j. Keep all second forms and outputs, and define

alpha'_s=alpha_s+[s=i]alpha_j+[s=j]alpha_j.

The two added tensor sums are respectively alpha_j tensor beta_i tensor
c_i and alpha_j tensor beta_j tensor c_j. They are equal, so cancel over
F2. Therefore the new length13 formula is exact. At index j the first
factor is alpha_j+0+alpha_j=0, since i≠j. This contradicts the already
closed no_first_forbidden theorem for forbidden word0. Thus an exact
length13 formula cannot share beta/output factors at distinct indices.
Applying this theorem to the checked input-swapped formula proves the
corresponding alpha/output exclusion. These are all needed for the23
canonical paired-mask clauses described above. The construction permits
zero and repeated terms in its ambient encoding; the mathematical lower
bound is what rules out the resulting zero first factor.
