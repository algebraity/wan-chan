# The distinguished code20 quad forces a hook six-space and a rank-four sum

Consider an actual ordinary eighteen-term selected code20 family whose only
rank-four weight-six inputs are the distinguished four canonical inputs

    E={1,3,29,225}.

The same necessary result holds if these are merely the only possible exceptions
to rank-six contractions. Let p=120, l=1, U=ker(p) intersect ker(l), and z=254,
the sum of the four E inputs. In the canonical selected coordinates, the tensor
restriction to U is a fixed nonzero hook three-form with one-dimensional radical
span(z). Consequently the actual physical image of z has contraction rank four,
its four-dimensional contraction radical lies inside the physical image of U,
and the contraction image contains the two-plane span(p,l).

This is a necessary normal form, not an exclusion of the distinguished quad.
It corrects no claim that all six pair sums have rank four: the restricted pair
slices actually have rank two and their full slices may have rank six. No raw
quartet-domain collapse is assumed. The certified interval stays18–19.

## Necessary matrix relaxation

Use the selected canonical code20 columns q in data.json. For every slot define
H_t as the span of its active weight-six inputs outside E and D_t=Ann(H_t).
All those retained slices are rank-six with six active terms. Their tight
alternating slice constraint gives b_t,c_t in D_t.

The sixteen regular slots have dimension-three domains, all containing
L=span(p,l). The two slots2 and5 have full dimension-eight domains: they are
inactive at EVERY retained tight input. No opposite pair independence claim
is made for those two slots. All factors are covered by the linear relaxation

    S in sum_t q_t tensor (D_t tensor D_t).

The explicit matrix-basis outer products yield272 scalar generators G_j.
Symmetry and repeated-input-zero entries give1088 homogeneous necessary
parameter equations. Every actual decomposition is included; arbitrary
slot matrices are permitted in this relaxation.

## Nineteen scalar certificates fix the entire six-space restriction

The data supplies a six-vector input basis

    [a,b,c,d,e,z]

for U. The twenty increasing-index trilinear entries of a symmetric alternating
three-form in dimension six determine it. Nineteen directly replayed XOR
combinations of the1088 source equations force all those entries to be zero
except for

    S(a,b,c)=S(a,d,e)=lambda.

Thus on U the tensor is lambda times the hook form

    H=a* wedge b* wedge c* + a* wedge d* wedge e*,

where the displayed starred covectors are dual to that six-vector basis.
There are no other entries. The row certificates specify each scalar
coefficient combination and source-row indices; they establish necessity
without assuming exhaustive Gaussian enumeration. The basis has full rank
six, and its last vector is the explicit nonzero z=254.

The hook radical is exactly span(z). Indeed contraction at a gives a
nondegenerate alternating form on span(b,c,d,e), so a radical vector must
have zero coefficients on b,c,d,e. Contracting such a vector with b,c forces
its a coefficient to vanish. The z direction contributes no entries and
therefore is the remaining radical. Direct finite counts provide compatibility
checks: H has32 rank-four,30 rank-two and1 zero contraction among63 nonzero
six-space inputs. Those counts are not needed for the necessity proof.

## The scalar is nonzero and the sum has full contraction rank four

If lambda were zero, S(y,U,U)=0 for every y in U. For an eight-by-eight matrix
whose six-by-six U block is zero, rank is at most four: in a basis extending U,
the first six columns have entries in only the two complementary rows and
the last two columns increase rank by at most two. The retained input4 lies
in U and outside E and requires contraction rank six. Thus lambda is nonzero;
over F2 lambda=1.

Since H has z in its radical, S(z,U,U)=0. The same block-rank argument gives
rank S(z,-,-)<=4. The actual nonzero contraction rank floor four makes that
rank exactly four. Its radical W_z therefore has dimension four.

U is a six-dimensional isotropic subspace of this rank-four alternating
matrix. Modulo its four-dimensional radical, an isotropic subspace of the
nondegenerate four-dimensional symplectic quotient has dimension at most two.
Hence dim(U intersect W_z)>=6-2=4 and W_z is contained in U. Equivalently,
the contraction image Ann(W_z) contains Ann(U)=span(p,l).

The four exceptional E inputs all lie outside U in the SAME coset: p(E_i)=0
and l(E_i)=1. Their sum is z. If the no-flag-weight-six hypothesis also holds,
all four actual E points are semisimple rank-four inputs. These are necessary
constraints for a physical host, not that such a host or decomposition exists.

## Field scope and replay

verify.py reconstructs all272 matrix generators and1088 source equations,
checks the nineteen scalar XOR certificates in the explicit hook basis,
checks its six-dimensional independence and z sum, and independently verifies
all63 hook contraction ranks and the one-dimensional radical. It calls no
solver and leaves earlier frozen files untouched.

The fixed-column linear certificates and block-rank argument remain valid
over characteristic-two extension fields under the same retained rank-six
and nonzero-rank-floor hypotheses. There lambda is any nonzero field scalar.
The complete binary code-classification and physical semisimple host counting
are not lifted to an algebraic closure by this statement. Formal composition
and any production use remain pending Agents3 and1.
