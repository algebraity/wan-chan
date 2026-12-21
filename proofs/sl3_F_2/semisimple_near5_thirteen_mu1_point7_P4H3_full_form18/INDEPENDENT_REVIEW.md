# Independent review of the complete P4/H3 full-coordinate form

Agent4's mathematical converse/full-lift review and separate finite replay pass. Frozen data is `1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa`, verifier `2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5`. Primary source, data and receipt remain unchanged.

## Deriving the full cross-slot equality

The exact hypotheses are the precise mu-one source A5/selected B13 form, C(x)=7, P4/H3, and a common selected H line beta annihilating x. The full relation makes the three A_H columns sum to zero. The old defect lower2 makes them a full rank-two circuit. The active C=x slice has selected radical rank1; its opposite active A rank is at most2 and cannot be1 by the reviewed double-line obstruction. Thus it is exactly2.

The source A=x identity has full B_I rank4, BP span3, and its missing column B0 outside that span. Its full C_I span contains Ann(W) and a point-one vector, so it has rank5. In particular C0 lies in N and is nonzero; if it were zero the source matrix would use only the three-dimensional BP span, contradicting rank4. Applying a physical B0-dual input to the difference of the two full point-slice identities gives C0 in span(A_H), without projecting either family. As A_H lies in a rank-two active restriction plane and vanishes at x, its own restriction rank is at most1. Rank0 would force AP restrictions common through the unique BP relation, recreating the excluded(1,1) active pair. Therefore the H circuit has exactly one nonzero N-column and it is C0=u0. The other columns are a and a+u0 with a in Ann(x) minus N.

## Complete parameter preimage

Whole-term sorting covers every original outside frame:105 unordered four-circuits in N, each with eight possible complementary B0 columns, gives840. No mode GL4 normalization is used. The actual M_x identity uniquely determines the four full dual covectors U. The nonzero u0 belongs to BP span by evaluating the alternating matrix at a physical B0-dual input twice.

For each frame the56 representatives a modulo a exchanged with a+u0 preserve every full lift. This exchange is a whole H1/H2 permutation: in the displayed formulas it can be accompanied by epsilon replaced with epsilon+zeta and b replaced with b+sum zeta_j B_j, while C_H1/H2 are exchanged. Thus the choice does not identify unrelated factors or freeze their extensions.

The original source slice determines C0=u0 and C_Pj+C_P4=u_j, so the full c=C_P4 is free. Define d=A_P4+C_P4. The two independent row factors of D in its u0,a basis lie in N, and the B0-dual fixes their B0 coordinates to1,0. They therefore uniquely determine epsilon and zeta in the three BP basis coordinates. Defect rank2 is exactly zeta nonzero. Setting b=B_H2 then gives the complete displayed B_H form, and comparing all other BP coefficients gives every A_P formula. The missing outside A0=e is independently point-one and enters neither C=x identity nor the source matrix formula. This extracts every normal-form parameter from the original full columns, establishing the converse coverage.

For fixed frame/a/beta, c,d,e contribute21 full bits, epsilon3, zeta3 restricted to seven nonzero values, b its four independent N-lift bits, and the three arbitrary point-one C_H columns21 more:52 coordinates. This is a constrained parameter set, not52 unconstrained Boolean bits. The free C_H and e coordinates are absent from the two tested matrix identities only because their point evaluations are already fixed. Every G factor remains available subject to the **original** hypotheses, including A_G,C_G annihilating x and selected B_G being W-live. No new G-coordinate restriction is imposed.

Assignments of these parameters need not solve any remaining tensor equation. The phrase complete full-coordinate form means every original completion has such parameters and the displayed parameters reproduce the stated slice/structural identities; it does not mean every parameter assignment is a full tensor algorithm.

## Separate finite and ordinary-polynomial replay

The independent audit imports only the pinned earlier Agent4 flat3-by-3 actual trace helper. It independently enumerates all105 circuits and840 full frames, contracts the actual matrix at literal physical dual inputs to recover U, verifies all56 a representatives per frame, and compares the complete840-plane set. All47,040 frame/a choices are checked.

Its raw polynomial implementation uses separate **scalar** monomial sets for every full physical coordinate, rather than the primary packed-matrix coefficient implementation. Multiplication concatenates ordinary monomials and retains repetitions, without t squared=t. All107,520 scalar identities for both full eight-by-eight x slices cancel to the actual target, over every frame and all34 raw calibration coordinates simultaneously. The a*zeta and a*b terms are explicitly retained. This symbolic calibration enlarges a,b to all Ann(x); the actual allowed planes, nonzero beta and zeta are imposed separately.

The audit checks13,440 varied full-lift partial controls, including every nonzero zeta. Both full matrix identities, active full ranks6/5, radical ranks2/1 and defect rank2 match. These are supplementary partial controls, not full rank18 examples. All28 actual SEM input maps preserve14,336 full tensor coefficients, with both inverse compositions checked on all256 inputs.

Independent source SHA256: `655d93c07a66661d5f9c04cc5852da485593e2caf0688563b170bf01f57fbbf1`. Ordinary independent replay passes in2.215 seconds. Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/independent_audit.py`.

The result preserves all original full lifts, including the independent21 C_H bits, e7 bits and unaltered G freedom. No preliminary global optimality or minimum-six hypothesis is added after the exact branch assumptions. It is not a branch exclusion; Lean composition remains pending and the certified global ordinary interval remains18–19.
