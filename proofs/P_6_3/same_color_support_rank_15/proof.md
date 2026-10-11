# Same-color support witnesses directly exclude fourteen terms

Status: complete analytic implication with independently verified native finite candidates; pending Lean closure. This is the smaller final formal interface for the [factor-compatibility obstruction](../factor_compatibility_rank_15/proof.md). The proof needs no exhaustive ambient graph classification or clique enumeration.

Suppose an ordinary formula of length at most fourteen computes the actual full product of degree-below-six F3 polynomials, with all eleven output coefficients. Use the checked zero-padding theorem to obtain length fourteen. Then use the already checked four-evaluation shape-existence theorem. The resulting exact formula has fourteen normalized nonzero first-input covectors. The second-input covectors and outputs remain ordinary independent factors; no relation between first and second tail lists is assumed. For this implication the canonical prefix and output evaluation values are not needed after obtaining nonzero normalized input rows.

There are 364 normalized nonzero first-input rows. Four are the rational evaluation classes, words 1,243,364,455; call their position sets E0,E1,E2,E3. Give every other normalized row the retained color in {0,1,2,3}; call the corresponding four position sets N0,N1,N2,N3. These eight sets are disjoint and cover the fourteen positions.

The independently reviewed compact nine-seed support certificate proves support at least twelve on the kernel of each evaluation row and at least thirteen on the kernel of every other normalized row. Thus each E_t has at most two positions, because three copies would leave at most eleven active positions on its kernel. A nonevaluation row has at most one position, because two copies would leave at most twelve active positions on its kernel.

For any two distinct nonevaluation normalized rows h,l of the same color, the pair certificate supplies:

1. an explicit four-vector seed E whose support is at least thirteen in every exact ordinary formula;
2. an actual invertible full-polynomial substitution P on inputs and Q on outputs, satisfying (Pa)(Pb)=Q(ab);
3. both exact containment identities h(P E_j)=0 and l(P E_j)=0 for all four seed vectors.

The support-thirteen bound transfers to P E by transporting the full formula through P and compensating outputs by Q^(-1). If h,l occurred at two distinct positions, both positions would be inactive on this transported list. At most twelve positions could then be active, contradicting its support thirteen. No equality with the common kernel, dimension computation of that kernel, or graph-edge completeness theorem is needed: the two explicit annihilation identities suffice.

Every N_c therefore has at most one position. If two positions had equal covector rows the nonevaluation multiplicity-one bound would contradict them; if the rows were distinct the same-color support witness would contradict them. It follows that

14=Σ_c |N_c|+Σ_t |E_t|≤4·1+4·2=12,

which is impossible. Hence there is no ordinary formula of length at most fourteen. Together with the separately checked fifteen-term witness, this gives ordinary rank fifteen after the finite field/support premises are formally closed.

The decisive finite pair scope consists of exactly 16218 unordered distinct pairs of same-color nonevaluation normalized rows. They have 9470 distinct common four-space kernels. A native transport cover uses 492 explicit four-vector support-thirteen seeds and one of the same 48 actual input/output substitutions already used in the compact certificate for each pair. Every seed sum of forty three-space lower bounds lies from 471 through 476, exceeding 12·39=468. The exact pair-cover records directly verify both annihilation identities, so neither the completeness of a 23-orbit catalog nor the correctness of a Gaussian reduction algorithm is a premise.

Each seed lower bound follows from explicit thirteen-plane and forty-three-space incidence. Each actual independent plane has support at least eight from its four nonzero input contractions and at least q from a verified invertible q-by-q minor of its actual full-product coefficient matrix. Each three-space has support at least the ceiling of the thirteen assigned plane bounds divided by twelve; each seed has support at least the ceiling of its forty assigned three-space bounds divided by thirty-nine. Every nonzero restricted functional is active on twelve or thirty-nine members respectively, and zero restrictions contribute zero.

If canonical bases are reused to save data, the finite data must contain actual coefficient embedding matrices. For an actual three-space basis A inside seed E, verify A=C E over F3. For an actual plane basis B inside A, verify B=D A. Then verify the finite incidence count for the actual lists of C and D matrices, or their invertible relation to the explicit coordinate kernel families. Mere equality of an untrusted reduction label does not establish the field bridge. Verified output minors must be evaluated at the actual plane basis referred to by that embedding. This requirement is why the final data export includes field inclusion witnesses and finite-count interfaces.

The final formal theorem may rely on the already frozen encoding, padding and four-evaluation existence theorems, the compact hyperplane support certificate, the normalized-row completeness, the color table, the 492 seed support theorems, all exact pair-cover containments and the eight-set counting argument. It does not require the global 363-hyperplane average, a zero-output deletion theorem, or an independent UNSAT event from the running CDCL search. Until these premises are checked, the native result remains a candidate and no exact rank fifteen is declared here.
