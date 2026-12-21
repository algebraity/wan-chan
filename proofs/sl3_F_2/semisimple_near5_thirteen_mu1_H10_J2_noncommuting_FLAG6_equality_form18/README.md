# The complementary FLAG six has two full ranks five and coupled coefficient kernels

This complete necessary-form proof precedes code. The directory was checked absent before creation. It concerns only the six noncommuting J2 planes under the original SEM-source-five remaining orientation. It is not an exclusion of that orientation, a six-term FLAG decomposition in general, J2 or H10. The exact same original I5/H10/G3 factors are retained throughout.

The original-factor hypotheses are those of the noncommuting SEM-five orientation form, README `c7df7590c1cf609950662280f9af01e84f8386e541b0fe449b8e4605fba8f385`, and its new-mu form, README `2067dda090c3a63fc1299cb5d41ae2b999f1809d1fb19e73e2454a5d82b879de`. They have mathematical reviews; their proposed complete clean finite calibrations are not supplied here. This proof uses their explicit hypotheses, not an accepted negative conclusion.

## The unchanged source and target columns

At the original SEM point x keep source A, selected B, other C. The original outside B_I has rank four and image N_x, with sole nonzero relation P. Its five full C_I columns are independent, have image T=N_x plus one x-odd line, and satisfy C_I(x)=P. The actual source identity is

`M_x=sum_I B_i tensor C_i`.

Let s be the noncommuting SEM point and f=x+s the FLAG point in E=Ann(span(A_H)). Assume A(s)=5. Its active old I slots are I_s of size two, while I_f has size three and A(f)=6. All three G first values are one at both points. The same full C_G columns are a basis of

`U=N_s intersect Ann(x)`, `dim U=3`.

Their actual intersection with N_x is the isotropic two-plane

`Q=N_x intersect N_s=N_x intersect N_f=N_s intersect N_f`.

Write Py=P|I_s and Pz=P|I_f. Both words are nonzero, the old B_I_s and B_I_f families have ranks two and three, and their spans meet in the nonzero line n, where

`n=M_x(s,-)=M_s(-,x)=sum_(I_s) P_i B_i=sum_(I_f) P_i B_i in Q`.

The same five source-s-active C columns span N_s of rank four. The new near-five orientation selects old C, so C_I_s lies in N_s. In particular C_I_s(s)=0. Set t0 to the swapped nonzero two-word Py, and set

`q=sum_(I_s) t0_i C_i in Q`.

The earlier full source readout gives

`mu=omega_x(B_I_s,1,B_I_s,2)` and `span(B_I_f)=q-perp inside N_x`.

Here omega_x is the inverse actual alternating form on N_x. No arbitrary GL4 identification with a tensor symmetry is used.

## The old active B two-plane meets Q in exactly n

It already contains n. Suppose it were all of Q. Since Q is isotropic, for every q0 in Q and any full d with M_x(d,-)=q0 one has B_I_s(d)=omega_x(B_I_s,q0)=0. The exact full source identity and independence of all five original C_I columns then put every q0 in span(C_I_f).

Consequently span(C_I_f)+U would have dimension three plus three minus two, namely four. At the FLAG source f the exact six active slots are I_f union G, so their full C span would equal the actual image N_f. All six original C columns would annihilate W_f. The completed actual theorem `Sl3Rank.Sl3.FlagNoFive.all_radical_lives_ge_fourteen`, applied to this original ordinary decomposition with r<=18 and the same actual FLAG f, permits at most four C columns zero on W_f. Six contradicts it.

Thus

`span(B_I_s) intersect Q=<n>`.

This does not assume that the five SEM-active full B columns have rank four; it is a further constraint in the remaining rank-five orientation itself.

## The complementary six C columns have rank exactly five

Because Q-perp=Q inside the nondegenerate four-space N_x, the pairing map from span(B_I_s) to Q-dual has rank one. Equivalently the subspace

`Q intersect span(B_I_s)-perp`

is a unique nonzero line. Let its unique nonzero full vector be q_f. The full source-x readout and independence of C_I make

`span(C_I_f) intersect Q=<q_f>`.

Indeed a full q0 in Q has zero I_s coordinates in the C_I basis exactly when omega_x(B_I_s,q0)=0. Since U intersect T=Q and C_I_f is a subspace of T,

`span(C_I_f) intersect U=<q_f>`.

Therefore the full C span of the six FLAG-active slots I_f union G has dimension

`3+3-1=5`.

This is an exact same-column statement, including every full invisible lift; no separately sampled kernel is introduced.

## Their full B rank is also five

The actual matrix M_f has rank four. Six-term Sylvester and the full C rank five bound the full active B rank by five. If it were four, its span would equal N_f and all six original active B columns would annihilate W_f, again contradicting the B clause of the same completed actual FLAG-live-fourteen theorem. Thus both full opposite ranks are five.

Let u_B and u_C be their unique nonzero six-entry coefficient kernels in the fixed old ordering I_f followed by G. The image of the transpose C map is the five-dimensional orthogonal complement of u_C. The composed matrix has rank four, so that five-space meets ker(B)=<u_B> in dimension one. Hence

`u_B dot u_C=0`.

These are not independent new words; they are the exact full kernels of the same original six columns.

More precisely, let eta be the unique nonzero three-word with sum_(I_f) eta_i C_i=q_f, and let g(q_f) express q_f in the original ordered C_G basis. Then

`u_C=(eta,g(q_f))`.

Both three-word parts are nonzero because each original three-column C family is independent.

## Exact old I point words

The actual symmetric source-x matrix, evaluated at third s, gives

`n=sum_I C_i(s) B_i`.

Its I_s coefficients vanish because those C columns lie in N_s. The unchanged old P relation already expresses n as sum_(I_f) P_i B_i. Independence of the three same original B_I_f columns therefore forces

`C_I(s)=(0 on I_s, Pz on I_f)`.

Adding the unchanged x word P gives

`C_I(f)=(Py on I_s, 0 on I_f)`.

All original C_G values at s and f are zero. Thus every one of the six FLAG-source-active C columns has value zero at f, although their full span has dimension five and cannot be N_f. The total original point counts satisfy

`C(s)=weight(Pz)+weight(C_H(s))`,

`C(f)=weight(Py)+weight(C_H(f))`,

`C(s)+C(f)=weight(P)+10`,

because C_H(x)=1 makes the two H point words complementary. These are exact counts, not separate point lower bounds.

## The full C kernel is tied to the old mu words

Let beta=B_I_f(s), and let g(v) denote the same ordered C_G coordinates for v in U. The complete earlier point identities give

`B_(I_f union G)(f)=(beta,g(n)+mu*g(q))`.

This word lies in ker(C) for the source-f matrix, since M_f(f,-)=0. If q differs from n, beta is nonzero, so it must be exactly u_C. Therefore in this case

`q_f=n+mu*q`, `eta=beta`,

with no new choice of q_f or eta. In particular mu zero has q_f=n, while mu one and q distinct from n has q_f=n+q.

If q=n, the earlier full inverse readout forces mu one and beta zero. The displayed B point word is then zero, so it does not specify u_C. The line q_f is still uniquely determined by the original B_I_s plane and Q; it is not zero and must not be replaced by n+q=0 or assigned the zero eta word. In this exceptional case n is not orthogonal to the B_I_s plane, so q_f is distinct from n.

## Exact radical-restriction supports of the six active columns

The full B and C spans both contain N_f with codimension one. Projecting the source-f identity modulo N_f in its first factor forces the six B quotient values to span the kernel line u_C. Projecting in its second factor similarly gives the six C quotient values u_B. Thus there are nonzero actual covectors ell_B and ell_C on W_f with

`B_(I_f union G)|W_f=u_C tensor ell_B`,

`C_(I_f union G)|W_f=u_B tensor ell_C`.

The completed FLAG-live-fourteen theorem allows at most four zero original restrictions in either family, so both kernel words have weight at least two. Their support overlap is even by u_B dot u_C=0. The already proved vanishing of all active C columns at f also gives ell_C(f)=0. If q differs from n, the nonzero B point word equals u_C and hence ell_B(f)=1; if q=n, ell_B(f)=0. These support statements concern the same actual six slots and retain all other twelve factors.

## Future finite interfaces and scope

A future positive calibration must authenticate the exact compiled all-family FLAG-live-fourteen theorem and its r<=18, D.eval=tau and actual-FLAG hypotheses. It must reconstruct all six original noncommuting planes, full inverse-form Q isotropy, the full source-column readouts, original I_s/I_f labels and both full six-column coefficient maps. Arbitrary repeated or zero relaxed columns are retained until the displayed rank and essentialness conditions force otherwise. All actual simultaneous input/inverse/full-original-covector transports are required; generic basis-invariance algebra must not be called an arbitrary GL4 tensor symmetry.

No executable calibration, finite or root acceptance of this new form has occurred. It supplies exact necessary span, circuit, point and radical-support identities. It does not exclude the remaining old-C-selected SEM-five orientation, a source-four alternative, a whole noncommuting J2 family, H10, a global rank, an extension-field rank, actual Lean assembly or production admission. The certified ordinary binary interval remains18–19.
