# Tight-slot domains also exclude the twenty-weight-six classified code

This package excludes the remaining classified selected code from an actual
ordinary eighteen-term sl3(F2) decomposition whose selected factor family
has weight at least seven on every rank-four input. Combined with
[code19_tight_domain_obstruction18](../code19_tight_domain_obstruction18/README.md)
and the complete two-code classification, it closes that entire selected
high-rank-four branch for every physical GL8 orientation.

It follows that EACH factor family of an actual eighteen-term decomposition
must have some physical rank-four direction of weight at most six. This is a
new necessary constraint, not an exclusion of rank eighteen: weights four,
five and six on rank-four inputs remain possible. The certified global rank
interval remains18–19 until further independent/formal work closes those
escapes. This proof has no catalogue or unverified solver premise.

## Canonical code and tight domains

Pull back all tensor inputs by the inverse selected-code identification, as
in the code19 proof. The twenty-weight-six canonical code has factor columns

    [39,83,121,159,235,1,110,182,218,2,28,4,8,16,224,32,64,128].

Its parity covector is p=120. Every selected weight-six input has actual
matrix rank six in the high-rank-four branch. For each slot t, let H_t be
the span of weight-six inputs on which q_t is one. Tightness forces the
opposite b_t,c_t to annihilate H_t. They are an independent pair: on any
active rank-six slice, the six opposite columns are independently spanning,
and equality of a slot's two factors contradicts the alternating diagonal
by taking a preimage of its coordinate vector. This is the explicit tight
pair argument from the code19 proof and applies to every slot here.

Sixteen H_t have dimension six, so their opposite domains D_t are fixed
two-dimensional spaces span{p,v_t}. The only exceptions are slots2 and5,
whose H_t have dimension four. Both exceptional opposite domains equal

    E = span{12,20,96,160},

a four-dimensional space containing p. Their selected columns are q_2=121
and q_5=1; these are independent and q_2+q_5=p.

## Alternation forces the exceptional pair planes to contain parity

Put W=ker p. For each regular two-dimensional domain, an independent opposite
pair has restricted product b_t(z)c_t(z) equal either zero or v_t(z), for
z in W. Hence all sixteen regular-slot contributions to S(x,z,z) are linear
functions of z. The two exceptional contributions are

    q_2(x)b_2(z)c_2(z) + q_5(x)b_5(z)c_5(z).

Polarize the identity S(x,z,z)=0 in z, using z,w in W. The regular terms
vanish on polarization. Independence of q_2,q_5 makes the two exceptional
polarizations vanish separately:

    b_t(z)c_t(w)+b_t(w)c_t(z)=0, t in {2,5}.

Two binary forms with zero wedge are dependent. Indeed if one is nonzero,
choose a vector where it is one and express the other from the wedge identity.
Thus b_t|W,c_t|W span at most one dimension. Their full pair is independent,
so the projection of its two-dimensional span onto W has a nonzero kernel.
Restriction to W has kernel span{p}. Consequently each exceptional opposite
pair plane also contains p.

The quotient E/span{p} has seven nonzero elements. Choose their explicit
representatives

    12,20,24,160,172,180,184.

Thus every exceptional pair plane is span{p,v_2} or span{p,v_5} with the
respective v in that seven-element list. No independent pair outside these
planes can satisfy the alternating diagonal identity.

## The complete diagonal system has one nonzero pattern

For every slot now define delta_t=1 when neither opposite factor is p and
zero otherwise. On W the product equals delta_t v_t(z). Hence

    sum_t delta_t q_t tensor (v_t restricted to W) = 0.

The sixteen regular 8-by-7 columns are independent. There are seven choices
of each exceptional v and four choices of (delta_2,delta_5), giving exactly
196 cases. The exact finite certificates show:

* In49 cases both exceptional delta values are zero; regular independence
  forces every delta value zero. All contraction ranks are then at most two,
  because every term has p in one opposite mode. These cases are impossible.
* In146 cases the exceptional target lies outside the span of the sixteen
  regular columns. Each has an explicit56-coordinate separating functional
  pairing to zero with every regular column and to one with the target.
* The ONLY remaining case has v_2=v_5=172 and every delta_t=1.

Every membership is checked by its explicit regular coefficient mask, and
every nonmembership by the displayed dual functional. Enumeration covers all
196 small choices; no completeness of Gaussian elimination is assumed.

## Symmetry leaves one tensor with a rank-two contraction

In the remaining case every opposite pair is

    b_t=v_t+epsilon_t p,
    c_t=v_t+(epsilon_t+1)p.

Its eighteen switches therefore give the affine tensor family

    S(epsilon)=sum_t q_t tensor v_t tensor (v_t+p)
                 +sum_t epsilon_t q_t tensor (p tensor v_t+v_t tensor p).

Full symmetry and zero repeated-input coordinates are linear equations in
these switches. Seventeen exact row-combination certificates determine all
switches from epsilon_0. The only two assignments are

    82262 and 179881 = 82262 XOR (2^18-1).

Both give THE SAME alternating tensor, checked on all512 entries. At the
nonzero code input31 its contraction has matrix rank two; the finite data
contains all eight rows and a two-vector basis spanning them. Invertible
pullback preserves matrix rank, while every nonzero actual input contraction
has rank at least four. This contradiction excludes the last diagonal pattern
and hence the entire twenty-weight-six class.

## Composition and remaining scope

The high-rank-four selected branch has minimum six, no six-triple and one of
the two completely classified codes. Both are now analytically excluded.
Thus a full actual eighteen-term decomposition cannot have any factor family
with weights at least seven at all forty-nine rank-four inputs. This holds
for all three families by symmetry. If a factor family already has minimum
six, its forced rank-four low input has weight exactly six; if it has minimum
four or five, this theorem does not change those possibilities.

The global disjunction for a chosen family may be stated as

    there exists an actual rank-four x with weight(x)<=6.

It is valid only after formal composition of the complete classification and
both domain obstructions. It is not yet an admitted production clause.
Agent3 owns that proof chain, Agent4 independent arithmetic replay, and Agent1
any CNF encoding or solver admission. No new solver search or unrestricted
rank bound is claimed here.
