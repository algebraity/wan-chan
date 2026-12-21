# Common third-factor cancellation with a provided-pair defect

This is a complete mathematical specification before clean implementation. The generic dimension argument has been independently checked, and the stated actual examples have exploratory finite checks. Clean primary, ordinary, independent finite and final root gates remain pending. No new accepted bound or production constraint is asserted by this document alone.

The lemma retains dependent provided pairs and every full original third-factor lift. It extends the independent-pair cancellation used in the seven exceptional P5/H4 planes, and supplies further possible exclusions in the P5/H5 frontier. It does not determine the global rank; the certified ordinary binary interval remains18–19.

## A generic original-factor criterion

Let T be a tensor on three copies of a finite-dimensional vector space V over a field. Fix a subspace W of inputs and a covector subspace S of dimension s. Suppose an ordinary expression for T has an original disjoint partition I/H/G, with |G|=g, satisfying:

* Each original B_i for i in I annihilates W.
* Every original C_i restricted to W for i in I is a scalar multiple of one covector c on W. Zero multiples are included.
* Every full original A_h for h in H belongs to S.

Let F be the actual restriction of T to Ann(S) by W by V, let Q be its actual full third-image covector space, and let k=dim(Ann(Q) intersect W). Suppose an ordinary rank lower bound rho for F is available. Finally suppose every nonzero physical q in W has full third contraction T(-,-,q) of matrix rank strictly larger than s.

Then these original factors are impossible whenever

`rho + k >= g + 2`.

There is no independence, nonzero-projection, minimality, point-weight, selected-live or near-five assumption in this generic criterion. Those may be used separately to supply an actual instance. The three copies of W in the restriction and the final third input use the same identified input subspace of V, as in the trace tensor.

## Provided pairs and the full third quotient

The I terms vanish in the middle restriction and the H terms vanish on Ann(S) in first mode. Thus the same g original G terms supply F. Let p_i be their provided restricted first-middle rank-one products, including possible zero and repeated products, and let d be the rank of their span. Choosing a basis among those same rank-one products and combining their full third coefficients gives an ordinary expression for F of length at most d. Therefore

`rho <= d <= g`.

If rho>g this is already a contradiction. Otherwise keep all original g slots; do not replace the full G family by the shorter restricted expression.

Let P be the linear map from the g-dimensional original slot space to the restricted first-middle matrix space, sending slot i to p_i. Let C be the map from that same slot space to full third covectors, sending slot i to the full original C_i. The actual third flattening of F is C composed with the transpose of P. Its image is exactly Q. The transpose image has dimension d. Projecting C to V*/Q kills that d-dimensional subspace. Hence

`dim(span(full C_G) / Q) <= g-d <= g-rho`.

Here Q is contained in span(full C_G), so the displayed quotient is literal. This conclusion allows every hidden full C lift coming from a dependence among the original provided pairs. Such lifts are not set to zero; their total quotient rank is bounded by the exact kernel dimension g-d. At d=g this reduces to the familiar unique full-C readout Q, but independence is not needed for the lemma.

Restrict all these full covectors to the physical input space K=Ann(Q) intersect W. The Q part vanishes on K. Therefore their restriction span has rank at most g-d, and their common kernel R inside K satisfies

`dim(R) >= k-(g-d) >= k-(g-rho)`.

The hypothesis rho+k>=g+2 makes this dimension at least two. Intersect R with ker(c). The intersection has dimension at least one, so it contains a nonzero physical input q. This step also allows c=0; it does not select or constrain any individual original third lift.

## One full contraction is impossible

Every full original C_G kills q by construction. Every original C_I also kills q because q lies in W and c(q)=0. Consequently the actual full contraction T(-,-,q) is supplied only by the original H terms.

Its first image is contained in S, so its matrix rank is at most s. This contradicts the assumed actual matrix rank floor strictly larger than s for every nonzero q in W. All three containments concern the same original full factor families. No incompatible replacement decompositions or separately normalized third images are combined.

The generic algebraic argument itself is field-independent. An application over another field would still require its own actual rank lower bound rho and image/kernel facts; the binary finite covers below do not supply an algebraic-closure bound.

## Actual binary S3 examples to curate

Use the actual sl3(F2) trace tensor, x=64, W=span(1,4,64,128) and N=span(2,8,16,32). Every nonzero input q in W has actual matrix rank four or six. Thus the strict floor condition holds for every S of dimension at most three. In the precise near-five form the original restrictions are C_I|W=P_i c, so the common-line hypothesis includes P4 as well as P5: the missing outside C_L restrictions are zero on W. No P5-only hypothesis should be inserted into the generic cancellation.

Enumerate all11811 three-dimensional full covector spaces S in Ann(x), reconstruct each actual Ann(S)/x by W by V tensor, and retain the complete309 contexts with third-image rank at most six as a diagnostic domain. They remain separate from the proposed [J7 full-middle-N obstruction](../semisimple_near5_thirteen_mu1_P5H5_Hrank3_J7_obstruction18/README.md).

Every actual Ann(S) contains x, and tau(x,W,V)=0. Removing that actual zero first coordinate preserves ordinary tensor rank: restriction gives one inequality and extending the smaller first covectors by zero gives the other. This is an equality for the actual tensor, not a premise that each original G first factor vanishes at x. The reduced restriction has format4 by4 by8, with225 nonzero first-middle rank-one matrices. Its actual third-image matrix space has dimension j.

An ordinary expression with at most j+1 terms would provide a rank-one-generated matrix span containing that actual image and of dimension at most j+1. It cannot have dimension below j. At dimension j it equals J, so all its rank-one points are the explicitly enumerated points in J. At dimension j+1 its quotient over J is a line. Rank-one generation requires that nonzero quotient line be represented by a rank-one matrix, so it is exactly one of the occupied quotient classes in the full225-point list. Its complete rank-one subset consists of class zero together with that class. Thus enumerating every occupied class covers every possible containing space. For each, too few points excludes generation by cardinality; otherwise a displayed linear functional kills every contained rank-one point and is nonzero on an actual candidate-space vector. This positively proves that the points span a proper space. Zero and repeated provided products only lower the provided dimension and are included. The complete negative covers therefore prove ordinary rank at least j+2, including all full original third coordinates.

Of those309 contexts,246 have actual third-image rank six. In every such case, the rank-one matrices in J span fewer than six dimensions and no occupied quotient line produces a rank-one-generated containing space of dimension seven. The complete actual containing-space criterion therefore gives ordinary rank at least eight. In210 of these246 cases, Ann(Q) intersect W has dimension two. With rho=8, k=2 and g<=8, the criterion gives a contradiction, retaining every original dependent-pair possibility allowed by the rank bound. At g=8 the rank bound happens to force independence, but it is a consequence rather than a new premise.

There is one further exceptional S3 context, S=D=span(1,4,128), whose actual third-image rank is four and whose full output annihilator in W has dimension four. Its rank-one points do not generate J4, and no occupied quotient line generates a containing five-space, so its ordinary rank is at least six. Here rho=6, k=4 and g<=8 again meet the criterion. This application expressly retains the two possible dimensions of hidden full C_G quotient lifts at g=8; it does not assume eight independent projected G pairs.

In the precise P5/H5 context, the fifteen S3 planes contained in N are separately excluded by the original first-active-line identity at other C(x)=10 and the completed higher-point first-line theorem. They are disjoint from the210 just described and from S=D. Thus these prospective gates, together with the proposed J7 packet and the separate full-H-rank-two cover, would leave83 full S3 contexts:27 with actual J rank six and56 with actual J rank five. The83 are an explicit remaining frontier, not a claimed whole P5/H5 exclusion. No lower-image subset may be silently dropped.

## Required clean verification and scope

The clean finite packet must rebuild every actual S3 tensor and all occupied quotient-line covers needed for the rank-six and rank-four examples. Every proper-span failure needs a directly checked positive functional or exact cardinality obstruction. It must independently reconstruct the full actual Q image, its physical annihilator inside W, and every nonzero-W matrix floor, with literal positive minors. The separate audit must use its own actual primitive, physical bases and elimination convention, compare the complete physical domains, and read the full quotient-defect argument above. All actual center transports, source/data/specification pins and their complete dependency provenance must be checked. The ordinary replay must regenerate the full payload before final root replay.

Actual Lean formalization of the generic quotient-image bound and the original-factor physical application remains required before production admission. No CDCL clause, proof stream, search process, evidence-release marker, global rank or extension-field result is changed by this specification.
