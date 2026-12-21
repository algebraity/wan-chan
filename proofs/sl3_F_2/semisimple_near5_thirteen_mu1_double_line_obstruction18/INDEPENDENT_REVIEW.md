# Independent review: the precise mu-one branch has no two active radical lines

Agent4 independently reviewed the full proof and replayed the new finite calibration successfully. The frozen subject data is `6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358`; its verifier is `713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c`. Neither primary file nor its receipt was changed.

The independently checked statement is exactly the stated near-five SEM13 form: source A(x)=5, selected B radical-live13, mu=1, and nonzero inside relation. In its C=x slice the active A/B radical ranks cannot both be one. This excludes a full-completion branch; it leaves the other active-rank pairs open. In particular at C(x)=7, only (1,2) and (2,1) remain. It does not assert an arbitrary-two-fives balanced form, an unrestricted SEM13 exclusion, or global rank19.

## Full-coordinate hypotheses and the old local cores

The active A line evaluates one at x because the outside kernel is nonzero and each A_P(x)=1. Thus A_H restricts to zero, whereas every A_P restriction is the same line. The B line contains every nonzero selected H restriction, so B_H has a common nonzero beta. The full defect lower2 is supplied by the previously reviewed exact full-factor absorption into a selected-live-at-most12 expression. It does not require global optimality. Sylvester on the full A_H versus restricted B_H relation gives h>=3; the all-mode SEM-live13 floor gives h<=5. At h=3 the full A_H map is a rank-two three-column circuit, including its complete Ann(W) coordinates.

For beta(x)=1, the physical kernel hyperplane avoids x. Original outside I and all h identical H covectors vanish there, so its rank-ten pencil requires 13-h>=10. This excludes h=4,5 without changing any full lift.

For beta(x)=0, K lies in G. Its active A restriction is positive already at k=4 since only 5-h<=2 zero restrictions are available outside H. At k=5 either both active ranks are positive, contradicting defect1, or C_K is zero on W. In the latter case SEM-live13 forces exactly those five zero slots. Relabeling source=B, selected=C, third=A therefore supplies the required zero-on-source-support orientation. The new third-family point-five support is the disjoint original I, hence the new mu is zero and its inside point support is five. The frozen mu-zero h5 negative applies with all full coordinates intact. No unproved conversion of arbitrary two point-fives to a balanced form is used.

At k>=6 both active ranks are positive and at most three, with sum<=k-4. The kernel-volume bound removes 52 of the 55 complete h/k/rank possibilities. Its three exceptions all have h=3:

* (6,1,1): the whole outside double-W contribution cancels by C_I=P*c, common A_P, and the **full** relation sum_P B_I=0. This identity holds for every nonzero P, of any weight. K compresses through its weighted full middle sum, retaining zero markers. Four R terms plus this one product give a minimal rank-five actual alternating-volume tensor, so their five opposite pair products are independent and every full B_R lies in the actual full middle image D3. On first E=ker(active A line) and the two actual four-dimensional O complements annihilating D3, only I5 survives, contrary to the reviewed actual action-pencil rank6. The first restriction is E, not all W.
* (8,2,2): the separately reviewed two-plane block lemma applies to the K block and two remaining ordinary terms, without any outside P condition.
* (10,3,3): the full rank-two A_H circuit compresses the three identical-beta H terms to at most two products **on the local selected-W restriction**. The resulting two-even-beta plus ten-odd count cover is exactly the reviewed 161-list negative. This does not perform a full eighteen-term rewrite.

I checked the earlier beta-zero proofs and their actual input use: none of these three post-normal-form arguments needs |P|=3. Its earlier numerical support-three premise had been used to obtain the common lines and H circuit; the new proof establishes those hypotheses directly.

The beta-one local/direct-sum core also has no P-size input. Selected input ker(beta) leaves G10; its full opposite factors range over Ann(x), regardless of P. The 56 special and 168 generic hyperplane cover and the independently checked complete local polynomial leaves are unchanged. The extra zero slice T(W,x,V)=0 has I contribution zero from B_I(x)=0 and H contribution zero from A_H|W=0. Thus the same four full affine families and their five full two-space pair blocks apply. Direct-sum independence forces each selected-point-active G slot to have A|W=0. At most two such slots exist and each supplies a nonzero C restriction annihilating x, while the three H factors evaluate to one. The selected point therefore either has weight3, or weight at most5 with active C rank at least2; both contradict the actual rank-four point/defect bound. This uses no discarded outside coefficient, no P weight, and no global optimality.

## Independent replay

`independent_audit.py` imports only an earlier Agent4 flat-3-by-3 actual-tensor helper, pinned by hash. It imports neither the subject verifier nor predecessor verifiers. It checks every immutable mathematical dependency and rebuilds all 28 actual SEM inputs, their physical radicals, the complete 224 active-line marker set, and all 224 avoiding hyperplanes with rank-ten pencil membership. It separately enumerates all13 H cases, all6 small selected-weight cases and all55 ordered positive-rank cases, including their exact three exceptional destinations.

The replay additionally checks 1,984 coefficient cancellations over **all31 nonzero five-slot kernel words**, and 24,576 full weighted-middle coefficient identities with zero markers allowed. It checks each of the three correctly oriented mu-zero relabelings. The older large local polynomial leaves already have separate independent reviews and are bound through immutable sources/data; this composition audit does not relabel a primary replay as a second independent polynomial check.

Independent audit source SHA256: `8e88e34b822f27daa4f10c139099bd6ef9c268a5d7e66f207c9754372d9ea847`.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_mu1_double_line_obstruction18/independent_audit.py`.

The complete proof uses the analytically reviewed SEM12/FLAG ancestor chain; final Lean composition remains pending. Its binary line and polynomial core coverage is specific to F2. All original full lifts, projected zeros and repeated factors remain covered, and the certified global interval remains18–19.
