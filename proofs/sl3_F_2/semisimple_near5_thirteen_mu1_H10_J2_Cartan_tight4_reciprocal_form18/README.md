# A tight Cartan slice fixes both original G planes and their reciprocal frame

This full necessary-form proof precedes code. The directory was checked
absent before creation. It addresses the three commuting Cartan J2 planes
at a semisimple source, in the subcase with three original G terms active
and one non-source point of original source weight four. It does not
exclude that subcase or any tensor decomposition. Its purpose is to retain
the original outside-frame coupling while reducing the possible full G
factor planes. No negative predecessor is used.

The parent developed this necessary form after the separate FLAG/regular
essential-column argument. Independent mathematical review and literal
finite calibration remain pending. No finite, Lean, production or global
rank acceptance is claimed here.

## One unchanged original decomposition

Let V=sl3(F2) with tau(a,b,c)=tr(a[b,c]). For a physical point t let
M_t=tau(t,-,-), W_t=ker(M_t) and N_t=Ann(W_t), in full covector
coordinates. At the original semisimple source x retain the same I5,
H10 and G3 slots, with original source A, selected B and other C:

- A_i(x)=1 for i in I; A_h(x)=A_g(x)=0 for h in H,g in G.
- B_I has full rank four, spans N_x and has unique nonzero circuit P.
- For one full common c with c(x)=1, the original outside factors obey
  C_j|W_x=P_j(c|W_x), for every original j in I.
- Every original A_h kills E=span{x,y}.

Suppose y is another semisimple rank-four point commuting with x, with
y distinct from x and z=x+y also semisimple rank four. This is the Cartan
case. Assume all three original A_g(y)=1 and the original source weight
A(y)=4. The same original I source values at y therefore have exactly
one active slot i. Binary linearity also gives A(z)=7.

The original full source-y matrix has the tight four-term expression

`M_y = B_i tensor C_i + sum_(g in G) B_g tensor C_g`.

Both full four-column families are bases of N_y, since M_y has rank four.
In particular all displayed factors are original nonzero, independent
columns in N_y. This is derived tightness; it is not a normalization of
the old original factors.

## Two inverse forms and one reciprocal original pair

For t=x or y, define the full-covector inverse alternating form on N_t
by

`omega_t(b,c) = b(d), where M_t(d,-)=c`.

It is well-defined because b kills W_t. It is nondegenerate and
alternating because M_t induces an alternating isomorphism V/W_t to
N_t. In characteristic two it is symmetric.

Since x commutes with y, x belongs to W_y. The tight original C_i lies
in N_y, so C_i(x)=0. The original mu-one identity then gives P_i=0 and
C_i|W_x=0. Also B_i belongs to N_x. Hence

`b=B_i` and `c_i=C_i` both belong to `K=N_x intersect N_y`.

Because P_i=0, the original B_i is essential in the rank-four old B_I
frame. Indeed any relation involving B_i would differ from the sole
nonzero relation P. The other four columns already have that relation,
so their rank is three. A physical dual input d exists with B_i(d)=1
and all other old B_j(d)=0. Evaluating the original full M_x expression
gives the exact original covector equation C_i=M_x(d,-). Consequently

`omega_x(b,c_i)=1`.

This is the generic essential-column fact, including any relaxed zero
or repeated columns elsewhere in the original outside frame. No new
reciprocal C_i is chosen. The actual tight slot i supplies it.

## The actual Cartan decomposition of the covector spaces

Commuting idempotents are simultaneously diagonalizable over F2: each
minimal polynomial divides t(t-1), which has distinct roots, and their
common eigenspaces give a simultaneous basis. Distinct nonzero
trace-zero idempotents in dimension three have rank two. Thus an actual
GL3 conjugation puts

`x=diag(1,1,0)`, `y=diag(0,1,1)`, `z=diag(1,0,1)`.

Use the nondegenerate trace identification with full covectors, and
write U_ab=span{E_ab,E_ba}. The physical image spaces then split as

`N_x = U_13 direct-sum U_23`,

`N_y = U_13 direct-sum U_12`,

`N_z = U_23 direct-sum U_12`.

Hence K=U_13 is a two-space, and put Q=U_12=N_y intersect N_z. Both
are nondegenerate for omega_y and orthogonal to one another. The
restrictions of omega_x and omega_y to K agree: on each displayed root
pair the adjoint of the corresponding diagonal point acts as the
identity, and the inverse form is the trace pairing. In particular

`omega_y(b,c_i)=omega_x(b,c_i)=1`.

The actual full-third image of y times W_x is exactly Q. This follows
in the same simultaneous diagonal coordinates, or directly from the
commutator on the block-diagonal W_x. These statements transport by
actual full input/inverse/covector maps; no arbitrary GL4 is identified
with an actual tensor symmetry.

For canonical x=64 and y=128, in the standard eight-bit coordinates,

`K=span{2,16}`, `Q=span{1,4}`, `U_23=span{8,32}`.

There are three canonical Cartan E planes and two choices of y per
plane, giving six ordered canonical contexts. Clean geometry must
derive these contexts rather than importing their labels.

## Tightness fixes both full original G planes

For any tight decomposition M_y=sum_(j=0)^3 b_j tensor c_j into two
full bases of N_y, the inverse-form pairings satisfy

`omega_y(b_j,c_k)=delta_jk`.

To see this, choose a physical d_k dual to the b_j. Then
M_y(d_k,-)=c_k, and the definition of omega_y gives the claimed
pairings. This proof preserves each original column.

Apply this with the distinguished old I slot as j=0. The other three
full C columns span the hyperplane orthogonal to the same b=B_i.
Likewise the three original G middle columns span the hyperplane
orthogonal to the same c_i=C_i:

`span(full C_G) = ker(omega_y(b,-)) inside N_y`,

`span(full B_G) = ker(omega_y(-,c_i)) inside N_y`.

Since N_y=K direct-sum Q is an orthogonal sum of two symplectic
two-spaces, with b,c_i in K, these are exactly

`span(full C_G) = Q direct-sum span{b}`,

`span(full B_G) = Q direct-sum span{c_i}`.

Their intersections with the original N_x are therefore

`span(full C_G) intersect N_x = span{B_i}`,

`span(full B_G) intersect N_x = span{C_i}`.

The visible hidden-lambda line is thus an actual original essential
outside column, not a freely selected direction. The old middle
columns outside slot i are constrained as well. Their rank-three span
is the hyperplane orthogonal to c_i for omega_x, by their defining
dual evaluations at d. With K_z=N_x intersect N_z=U_23, this gives

`span{B_j:j in I,j!=i} = K_z direct-sum span{c_i}`.

No first factors were resampled in obtaining any of these equalities.
They hold with their original full coordinates, not only on W_x.

## Complete local tight-G frame parameterization

For a fixed actual ordered pair (x,y), there are exactly six ordered
reciprocal pairs (b,c_i) in K: three nonzero choices for b and two
choices of c_i with omega_y(b,c_i)=1. Fix one such pair and put
U=Q direct-sum span{b}.

The three original full C_G form an ordered basis of U. All such
bases must be retained, including their original G slot order. There
are (8-1)(8-2)(8-4)=168. Given that basis, the full four-column family
[c_i,C_G] is a basis of N_y. Choose physical dual inputs e_j satisfying
C_k(e_j)=delta_kj. Symmetry of the actual M_y gives the unique full
opposite columns

`B_j=M_y(e_j,-)`.

The first of these is exactly the original b, by its reciprocal
pairings with the prescribed full C basis. The remaining three are
the full original B_G; their span is Q direct-sum span{c_i}. Thus this
parameterization covers every original tight four-column y slice,
without an independent choice of B_G and without replacing C_G by
a convenient basis.

Across the six ordered canonical contexts, six reciprocal pairs and
168 ordered G bases, there are 6048 local tight-G frame records. This
is a necessary local frame cover, not a full I/G/H decomposition
catalogue. The other old I columns, the common outside c, every
original first factor, all H columns and every invisible lift remain
subject to their original equations. No extension of one local frame
to the full tensor is asserted.

## Future calibration and exact scope

Before this form is used as a finite reduction, a clean calibration
must reconstruct all 127 canonical S6/E planes and their actual J
ranks, identify the three Cartan J2 planes and all six ordered contexts,
and prove all K/Q/K_z full-space and inverse-form identities above.
It must enumerate all 36 reciprocal pairs and all 6048 ordered tight-G
frames, checking the exact full M_y tensor sum and both original G
planes for each record. All 28 actual source maps must be checked with
their inverses and covector duals, giving 168 ordered physical (x,y)
bindings. The original distinguished I slot and every P with P_i=0
must be retained; P_i=0 is derived rather than imposed on unrelated
circuits. The six whole-family role permutations need their actual
trace-tensor symmetry checks.

The full original essential-column and tightness proofs above justify
arbitrary basis changes used to compute covector coordinates. They do
not confer a new physical tensor automorphism. Independent mathematical
and finite review, unchanged ordinary replay and final root verification
remain required for a curated finite form. No negative predecessor,
FLAG-five theorem, H9 bound or other Cartan exclusion is needed.

This form concerns only Cartan J2 with all three G source-active and
A(y)=4. It leaves the source-weight5/6 alternative and the two-active-G
case separate. It excludes no Cartan plane, whole H10, ordinary tensor
rank or algebraic-closure decomposition. The certified binary rank
interval remains 18–19.
