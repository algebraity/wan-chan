# Seven possible first-form lists for a length-seven local hyperplane formula

**Status:** Verified in Lean, including the generic integer classification, duplicate-aware whole-summand permutation, and the bridge from every actual seven-term ordinary H formula to one of these profiles. See [semantic verification](../../../lean/C_6_2/local_hyperplane_profiles/semantics.md). The separate direct hyperplane proof excludes the resulting canonical formulas.

Let B=F_4[epsilon]/epsilon^2 and H=span_F2{1,theta,theta epsilon}. In the ordered
input basis (1,theta,theta epsilon), encode H vectors and linear forms by
three-bit masks. The contraction-rank lower profile in parameter order is

rho=[0,4,4,4,2,4,4,4].

This proof concerns only a list fs of at most seven linear-form masks, with
code weights w(a)=sum_{h in fs} parity(a AND h) satisfying w(a)>=rho(a).
It does not require knowledge of the second forms or outputs. Every formula
for H multiplication gives such a list by the contraction rank inequality.

## Integer counts and explicit bounds

Write n_h for the number of occurrences of mask h, h=0,...,7. Then
sum_h n_h<=7. The seven rank inequalities are

n1+n3+n5+n7>=4,
n2+n3+n6+n7>=4,
n1+n2+n5+n6>=4,
n4+n5+n6+n7>=2,
n1+n3+n4+n6>=4,
n2+n3+n4+n5>=4,
n1+n2+n4+n7>=4.

Every nonzero form takes value one on four nonzero parameters. Summing all
seven inequalities gives 4*sum_{h nonzero} n_h>=26. The sum on the left is an
integer multiple of four; hence sum_{h nonzero} n_h>=7. Since the total is
at most seven, it equals seven and n0=0.

For each nonzero h, its kernel is a plane with three nonzero vectors. Every
other nonzero form restricts nontrivially to this plane and takes value one
on exactly two of those vectors. Consequently the sum of the code weights
on the plane is 2*(7-n_h).

If h is one of 1,2,3, it vanishes on the radical vector of mask4. Its kernel
plane has that vector of rank2 and two units of rank4. The total rank lower
bound is ten, so 2*(7-n_h)>=10 and n_h<=2. If h is one of 4,5,6,7, it is
nonzero on the radical; all three nonzero vectors in its kernel are units.
Their rank lower bound is twelve, so 2*(7-n_h)>=12 and n_h<=1.

These arguments prove exact coordinate bounds: n0=0; n1,n2,n3 lie in
{0,1,2}; n4,n5,n6,n7 lie in {0,1}. There are only 3^3*2^4=432 bounded tuples.

## Complete finite classification

Testing the displayed seven integer inequalities and the length bound on
these 432 tuples leaves exactly the following seven count rows, shown as
(n0,n1,...,n7):

[0,2,1,2,0,1,0,1],
[0,1,2,2,0,0,1,1],
[0,2,2,1,0,1,1,0],
[0,1,1,1,1,1,1,1],
[0,2,1,2,1,0,1,0],
[0,1,2,2,1,1,0,0],
[0,2,2,1,1,0,0,1].

The finite certificate is small enough to check directly by exhaustive exact
integer arithmetic. `verify.py` does so independently. The Lean draft uses
kernel `decide` on these bounded tuples; it uses `omega` only for the eight
unbounded-to-bounded integer implications, all justified above.

The corresponding canonical mask lists are

[1,1,2,3,3,5,7],
[1,2,2,3,3,6,7],
[1,1,2,2,3,5,6],
[1,2,3,4,5,6,7],
[1,1,2,3,3,4,6],
[1,2,2,3,3,4,5],
[1,1,2,2,3,4,7].

A finite list is a permutation of another exactly when each element has the
same count in both. Thus fs is a permutation of precisely one of these lists.
Reordering the whole rank-one summands by that permutation puts a tensor
formula into one of these first-form patterns while leaving its independently
chosen second forms and outputs attached to their original first forms.
All seven lists have length seven; zeros or shorter formulas are already
excluded by the summed rank inequalities. Repeated first masks are explicitly
retained; no strict sorting or symmetric-input condition is imposed. QED.

## Lean interface and purpose

The draft theorem `forms_perm_canonical` in `.work/agent2/HyperplaneProfiles.lean`
proves the statement for an arbitrary List(Fin8), deriving both weighted
count and total-count identities by list induction and then using
`List.perm_iff_count`. It compiled with only Lean's standard foundational
axioms [propext,Classical.choice,Quot.sound], without sorry, native_decide,
or bespoke assumptions.

The seven canonical patterns match exactly the 904-case certificate in
`../local_hyperplane_rank_8_direct/`. This count route avoids needing the
separate radical-plane theorem in the formal critical path. Agent 3 still
must connect the actual F_2-linear first forms of a hypothetical tensor
formula to these masks and prove their contraction lower bounds.
