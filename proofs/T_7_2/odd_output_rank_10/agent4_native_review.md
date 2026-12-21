# Independent review of the odd-output rank-ten argument

The unrestricted lower-bound argument in [proof.md](proof.md) is sound,
and its ten-term witness has the actual tensor coefficients. The
[independent finite checker](verify_odd_certificate.py) and
[receipt](agent4_native_verification.json) corroborate the concrete
matrices, original inverse minors, all necessary output multiplicity
profiles, and the witness. This review does not claim a closed Lean
endpoint or authorize a production packet.

The tensor is exactly the `6 x 6 x 3` projection onto actual output
coordinates `1,3,5`, with coefficient `[i+j=2k+1]` using natural-index
equality. Right multiplying every slice by the same reversal `J` gives
`N²,N,I`, where `N(i,j)=[j=i+2]`. This is an invertible change in the
second factor alone, so a constituent becomes `u ell` with
`ell=vᵀJ`. It preserves arbitrary independent first and second factors.
The checker constructs these matrices from index equality, rather than
assuming an abstract Jordan normal form, and recomputes their ranks by
binary elimination. All seven original inverse minors are checked in
both multiplication orders at their exact frozen source addresses.

For a sum of `r` dyads representing a matrix of rank `r`, the span of
the constituent columns contains the matrix image and has dimension
at most `r`. The two dimensions are therefore equal, all columns are
independent, and their span is the matrix image. Applying the same
argument to the transpose gives the constituent row space and forces
each row to annihilate the matrix kernel. No separate nonzero-factor
assumption is necessary: a zero factor would contradict the forced
independence. For an invertible matrix `U` and six constituents,
expanding `U U⁻¹u_s=u_s` in that independent column basis gives
`ell_s(U⁻¹u_s)=1`. This argument applies even when the two original
input families differ.

Deleting only zero projected outputs from a formula of length at most
nine leaves at most nine terms. The seven slice ranks sum to 34;
each nonzero output word activates exactly four covectors, so the
remaining length must be nine. Summing the four unit supports and the
three nonunit supports forces the pure highest-output multiplicity
to be three or four. The finite checker additionally examines every
composition for every length zero through nine: none below nine
survives the slice-rank inequalities, and exactly seven profiles at
length nine survive. This finite classification supplies only the
output-code facts; it is not an unsuccessful formula search.

When the pure multiplicity is three, all four unit supports are tight.
Their equations pair the six nonpure multiplicities. The three low
support profiles are `(4,4,4)`, `(2,6,4)`, `(2,4,6)`, each with two
distinct tight low covectors. Two distinct nonzero covectors on the
binary two-dimensional low output space are independent, and every
nonpure word activates at least one. Thus every nonpure dyad has image
inside `R=im N` and annihilates `S=ker N`. The identity slice then
forces the sum `P` of the three pure dyads to fix `S` and satisfy
`pi P=pi` for `pi:V→V/R`. Since `S` is contained in `R`, the image
of `P` has dimension at least `dim S+dim(V/R)=4`. Equivalently its
minor on indices `0,1,4,5` has blocks `[[I,X],[0,I]]`.
All sixteen possible binary blocks `X` are checked invertible. A sum
of three dyads has rank at most three, producing the contradiction.

When the pure multiplicity is four, the low supports are exactly
`2,4,4`. The four unit supports have a common parity; their sum 26
rules out odd parity, and their lower bounds six force the pattern
`6,6,6,8`. Every dyad active in the tight `N²` slice activates two
unit covectors, hence at least one of the three tight units. Tightness
for `N²` puts its column in `S` and makes its row annihilate `R`.
Every unit inverse fixes `S`, forcing `ell(U⁻¹u)=0`. Tightness for
the invertible unit forces the same scalar to be one. The checker
independently verifies every unit inverse and all 64 possible zero
pairings allowed by these two subspaces. The generic constituent
pairing argument, rather than that finite enumeration alone, excludes
the arbitrary formula.

The explicit ten terms are checked against all 108 coefficients and
all 4,096 pairs of actual six-bit inputs. This verifies the constructive
upper bound for the projection only. Neither the lower proof nor the
construction uses tensor direct-sum additivity or an outside module
bound. Projecting any full residual formula and deleting zero odd
outputs consequently gives at least ten nonzero odd outputs. For the
normalized seventeen-slot T7 formula the two canonical outputs have
only bit six, so these ten outputs belong to the same fifteen tails.
A later packet can express this using the existing odd-output OR
flags, provided its joint endpoint retains all preceding predicates
and flags on one assignment.

The native boundary is explicit: concrete finite facts and the witness
are independently executable; the universal two-case proof is reviewed
mathematically here and still requires its actual closed Lean endpoint,
semantic correspondence, original producer authentication, and fresh
Root release gate before any new packet is approved. Exact rank ten
of this projection does not decide the full T7 rank.
