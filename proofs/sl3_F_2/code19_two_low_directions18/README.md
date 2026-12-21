# Code19 requires at least two physical rank-four low inputs

Suppose a factor family in an ordinary eighteen-term decomposition of the
actual sl3(F2) trace tensor has the classified code with nineteen weight-six
words. Then at least TWO of those words correspond to physical rank-four
inputs. Under the additional no-flag-weight-six premise, at least two are
semisimple inputs. This sharpens the existing intrinsic code19 obstruction,
which only forced one rank-four low input.

This proof does not assume that the other factor families have minimum six.
It makes no global rank-nineteen claim and does not exclude the branches with
two or more rank-four low inputs. It is a new analytic result awaiting Lean
composition. No solver search or catalogue completeness is used.

## Canonical coordinates and the two exceptional input cases

The selected canonical columns are

    q=[39,83,121,159,173,1,110,182,218,2,28,4,8,16,224,32,64,128].

Their parity covector is p=62 and their weight-six input set Y has size19.
Pull back all three tensor inputs through the same invertible code
identification and permute all terms simultaneously. The resulting tensor
S=sum_t q_t tensor b_t tensor c_t is symmetric and alternating; all nonzero
matrix contractions have rank at least four. Suppose at most one input u
in Y fails to have contraction rank six. The established code automorphism
cover transports u to1 or6. If there is no such input, choose u=1 anyway.
Thus it suffices to assume rank S(y,-,-)=6 for every y in Y minus {u}, with
u=1 or u=6. No rank assumption at u is needed.

The code automorphism here acts simultaneously on all tensor inputs and
permutes whole terms; it preserves alternation, symmetry and the nonzero
contraction rank floor. The complete existing code-point cover supplies the
maps for all nineteen possible u. No physical GL8 placement is enumerated.

## Relaxed domains and independent opposite slot pairs

Define H_t=span{y in Y minus {u}:q_t(y)=1}, and D_t=Ann(H_t). Tightness at
all retained rank-six inputs forces b_t,c_t into D_t, since an alternating
slice has y in its radical. Every slot remains active at a retained input,
so its two opposite factors are independent: at that slice both active
column matrices have rank six. If b_t=c_t, choose an input z whose B-active
evaluation vector is the t-th unit vector; then z^T M_y z=1, contradicting
alternation. Both factors are nonzero and over F2 unequal means independent.

For u=1, slots0 through5 have dimension-three D_t; all other domains have
dimension two. For u=6, exactly slots8,9,10,11 have dimension-three domains;
all others have dimension two. Every domain contains p. The corresponding
exceptional selected columns q_t are linearly independent (six columns in
the first case, four in the second). These claims have direct finite bases
and rank certificates in data.json.

## Polarization forces every opposite pair plane to contain p

Put W=ker(p). For each dimension-two domain, an independent opposite pair
spans the whole domain, which contains p; its two restrictions to W are
dependent. Polarize the alternating identity S(x,z,z)=0 in z on W:

    sum_t q_t tensor (b_t|W tensor c_t|W + c_t|W tensor b_t|W)=0.

The dimension-two terms vanish. The remaining exceptional q_t are linearly
independent, so each exceptional alternating pair product vanishes too.
Consequently b_t|W and c_t|W are dependent for every slot. The independent
full pair span has dimension two and its restriction to W has dimension at
most one. Its kernel therefore intersects Ann(W)=span(p) nontrivially;
hence its plane contains p. This includes the case where one restriction
is zero. No exception to slot independence or nonzeroness has been made.

Thus every opposite pair has the form of an ordered basis of span(p,v_t),
for some v_t in D_t outside span(p). On W, its pointwise product is either
zero (one factor equals p) or v_t|W (neither factor equals p). Write w_t
for that product, regarded as a linear form in D_t/span(p).

## A single expanded diagonal relation determines all planes

Choose an explicit quotient basis r_(t,j) for each D_t/span(p), and write
w_t=sum_j z_(t,j) r_(t,j)|W. The diagonal-zero identity is

    sum_(t,j) z_(t,j) q_t tensor (r_(t,j)|W)=0.

There are24 scalar variables when u=1 and22 when u=6. In each case, the
8-by-7 matrix equation has a ONE-dimensional kernel. data.json supplies an
explicit nonzero kernel vector K and23 or21 checked XOR row combinations
forcing every coefficient to be K_i times one free bit. These row
combinations are replayed against the full56 source rows; no Gaussian
completeness claim is left unverified.

If the free bit is zero, every w_t is zero. Because each pair plane contains
p, this means each tensor term has p in one of its opposite factors. Every
first-mode contraction then has form p tensor v + w tensor p and rank at
most two, contradicting the nonzero contraction rank floor four.

Therefore the free bit is one. The resulting w_t is nonzero at EVERY slot,
checked explicitly. It determines a unique nonzero quotient v_t mod p for
every slot. Neither opposite factor equals p, so for some epsilon_t in F2

    b_t=v_t+epsilon_t p, c_t=v_t+(epsilon_t+1)p.

Any choice of representative v_t only changes that switch bit.

## Alternation fixes one tensor and reveals a rank-two slice

As in the earlier intrinsic proof, all remaining tensors form the affine
switch family

    S(epsilon)=sum_t q_t tensor v_t tensor (v_t+p)
          +sum_t epsilon_t q_t tensor
                    (p tensor v_t + v_t tensor p).

The full necessary symmetry and repeated-input-zero equations are linear
in the eighteen switches. In each u case, seventeen explicitly replayed
row combinations force epsilon_i+epsilon_0 to prescribed values, leaving
only two assignments. The two assignments differ by the all-ones vector
and produce exactly the SAME512 tensor coefficients. Both are checked
against every necessary equation, so the certificate specifies the entire
possible tensor rather than only eliminating selected assignments.

For both u=1 and u=6 this tensor has rank TWO at nonzero input31. The data
records all eight contraction rows, a two-vector spanning basis and its
sixteen possible XOR combinations. All rows lie in that span. Since the
physical code identification is invertible, this corresponds to a nonzero
actual contraction, which must have rank at least four. This contradiction
excludes both one-exception cases, proving the stated at-least-two result.

## Scope and replay

[verify.py](verify.py) constructs the retained input spans and annihilator
bases directly, checks all exceptional selected-column independence and
slot activations, replays the expanded diagonal certificates and the switch
certificates, and checks all512 resulting tensor cells and rank-two rows.
The code automorphism transport is inherited from
[the complete point cover](../triangle_free_code_point_cover18/README.md).
The nonzero contraction rank floor and symmetric alternating trace tensor
are established actual tensor premises. The original intrinsic obstruction
remains unchanged; this package has separate data and sources.

This proves a conditional code-class statement, not that a general factor
family has minimum six or that rank eighteen is impossible. Under the
minimum-six/no-flag-six reduction, the two code19 anchor cases now each
require another semisimple weight-six input; the two code20 cases remain
separate.
