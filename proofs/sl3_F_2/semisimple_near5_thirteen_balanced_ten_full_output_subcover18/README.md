# Full-output certificates for thirty additional balanced SEM13 profiles

This package constructs a static algebraic obstruction for thirty balanced SEM13 selected-point-ten profiles. It retains all eight physical output coordinates and imposes 384 full tensor cells in addition to the original 256 W-middle equations, all full middle-factor lifts, and the correlated fourteen-parameter outside family. The certificate construction and replay status are recorded separately in `verification.json`; independent review and Lean composition are separate obligations.

The proposed thirty profiles are disjoint from the preceding [sixty tight-domain](../semisimple_near5_thirteen_balanced_ten_tight_subcover18/README.md), [twenty-four near-domain](../semisimple_near5_thirteen_balanced_ten_near_subcover18/README.md) and [seventy-eight FLAG-six-domain](../semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/README.md) subcovers. The primary, independent and fresh root replays pass. Their union excludes 192 of 309 profiles and leaves 117 open. This is a partial balanced-case result; it does not exclude every SEM13 decomposition or resolve the global rank.

## Actual support and complete domain choices

Work at the canonical SEM input x=64, with radical W having basis [1,4,64,128]. The thirteen inside terms J have full first and third factors in Ann(x), and prescribed nonzero middle restrictions q_j on W. The five outside terms I have middle factors in Ann(W) and common first/third point support I. The surrounding 309-profile classification inherits its explicit reviewed analytic FLAG dependencies.

The twelve previously checked physical tensor automorphisms fixing x transport the displayed thirty profiles to representatives 24,25,142,143. Their orbit sizes are 12,6,6,6. The full 512-cell tensor identities and invertibility of these maps are replayed through the preceding geometry checker. Each transformation applies to every full factor and permutes whole terms when sorting the prescribed middle restrictions. No arbitrary quotient congruence is asserted to preserve the tensor, and no outside frame is identified with another.

At a tight middle slice, both active opposite full factors belong to its full matrix image, the annihilator of its radical. These conditions give the initial full domains. At any selected FLAG point f of weight six, the active opposite radical ranks are both positive: a zero rank would leave only twelve terms on one FLAG restriction, contradicting its established lower bound thirteen. The matrix defect bound gives their rank sum at most two, so both equal one. Since x belongs to the FLAG radical and every inside opposite factor annihilates x, all seven nonzero lines on the three-dimensional quotient of that radical must be covered independently in both opposite modes. Their full upper domains are Ann(W_f)+span(ell). Intersections retain every full lift and zero restriction.

Each unresolved node therefore has all 49 ordered line-domain children at its next selected FLAG-six point. Choices at different points remain independent. A node may instead terminate with a complete ordinary linear/minor contradiction from the preceding rectangular-domain checker. No failed computation is a proof leaf, and no active-zero, marker-support or extra inside-capacity condition is used here.

## Rectangular products and full middle lifts

For each inside slot j, let its current full opposite domains have bases a_ju and c_jv. Replace its ordinary product by the complete rectangular matrix X_j in those bases. Every actual ordinary product has rank at most one, including zero. Its full physical readout is

`X_j(i,k) = sum_uv X_j(u,v) a_ju(i)c_jv(k)`.

All 256 actual V x W x V coefficient equations form one binary affine linear system in the complete rectangular matrices. The verifier constructs an exact free-coordinate parameterization. It checks every original equation, and each free coordinate is a literal parameter; the triangular pivot equations give the converse for every solution. A selected preimage never replaces the full affine solution set.

Each full middle factor is retained as

`B_j = extension(q_j) + sum_r beta_jr n_r`,

where n_1,...,n_4 form the full Ann(W). Thus there are 52 independent middle-lift bits. The canonical extension is legitimate because the listed W basis is self-dual for the coordinate pairing, which the verifier checks. Every full extension occurs.

## The correlated outside tensor is affine in fourteen shared bits

The reviewed [outside normal form](../semisimple_near5_thirteen_balanced_ten_normal_forms18/README.md) has exactly 168 unordered binary middle five-frames. For each frame its five outside triples are

`(a+u_i) tensor b_i tensor (a+d+u_i)`,

with the same a and d in every slot, a(x)=1 and d(x)=0. The fourteen coordinates of a and d range freely over their complete affine spaces. This retains all outside full lifts and every allowed middle frame.

For each of the 168 frames, the verifier expands the original five triples symbolically in the binary Boolean polynomial ring. It checks the cancellation of every mixed quadratic coefficient in all 512 tensor cells. The resulting outside tensor F_frame(a,d) is affine in the fourteen shared bits. This is a symbolic identity, not an inference from evaluations at the origin and coordinate points. Binary squares reduce by z²=z; no extension-field conclusion follows.

## Full-output polynomial contradictions

The actual full tensor identity becomes

`sum_j X_j(A,C) tensor B_j(B) + F_frame(a,d) = tau`.

After the exact W-middle affine parameterization, every rectangular X_j entry is affine, each full B_j entry is affine in its four lift bits, and F_frame is affine in the shared fourteen bits. Hence each of the 512 actual equations is a polynomial of degree at most two. Include also every 2-by-2 minor of every rectangular X_j; those vanish for all actual ordinary factors.

Only the 384 full tensor cells whose first or third coordinate input belongs to W are needed. Every canonical u_i annihilates W, so the frame-dependent outside cubic tensor Q_frame vanishes on these cells. The verifier checks the stronger literal identity that all 384 outside affine coefficient polynomials agree with frame zero for every one of the 168 frames. It also checks that every canonical u_i annihilates W. Thus a single certificate at frame zero covers all frames, with the same shared parameter values and full original factors.

At a terminal full-output domain the stored certificate gives a sequence of literal XOR identities among its ordinary minors and these 384 tensor equations. An identity may yield an affine consequence, in which case the entire exact affine solution space is substituted into every X_j entry, every B_j coordinate, the outside affine tensor, and all physical readouts. The final identity is the constant polynomial one. An actual completion would make every source polynomial zero at every stage, so the final identity contradicts it.

The checker checks each XOR, each original affine row, all free-coordinate converses, all rectangular minors and the 384 selected full tensor equations. Its geometry and original outside expansion are checked on all 512 physical cells; no omitted equation is needed for the contradiction. Elimination is used to discover certificates, not as an unproved nonexistence oracle. No ordinary factor is assumed distinct or nonzero; no original full factor extension is discarded.

## Replay and limits

Run `python -B proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_full_output_subcover18/verify.py`. Frozen data pins the source, the complete tree and polynomial certificates, the preceding full-domain geometry and checker, and the full outside normal-form query source. Static algebraic XOR certificates may be stored on disk; they are not CDCL proof histories. There is no solver call or RAM-proof-holder change.

Primary generation and its complete checker replay passed in 32.914766 seconds. Frozen ordinary replay, independent review and fresh root replay now pass, as recorded in the linked result report. Lean composition remains pending. No production clause, complete balanced-case exclusion, global rank-nineteen claim, algebraic-closure result or WAN-CHAN transfer is made. The certified global ordinary interval remains 18–19.
