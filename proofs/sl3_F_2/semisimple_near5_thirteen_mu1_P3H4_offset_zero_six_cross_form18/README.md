# Two exact cross forms at offset-zero weight six

Assume the precise binary P3/H4 form, offset m(t)=0 at its unique I/H first-kernel point, and original first point weight A(t)=6. The nine original G slots split into K6 and Z3. Then exactly one of the following two necessary forms holds.

* The actual E' cross first image has rank four. Exactly five projected P5 points occur, the missing point is inactive at t, and both full active spans B_K and C_K equal D+N_t, of dimension five.
* The actual E' cross first image has rank five. All six projected P5 points occur. The common full middle group parameter tau satisfies tau(x)=1 and tau(t)=0. Every original B_Z(t) is zero, and the two original six-slot words B_K(t) and B_K(x) are equal.

In both cases the three original A_Z columns are independent modulo the fixed full H first plane S. This is a complete necessary split at weight six, with exclusions of the other occupied-count/cross-rank combinations. It is not a negative for all weight-six cases or for P3/H4. Original full lifts, repeated points and both orientations of projected zero products remain covered. The certified global rank interval stays 18–19.

## The three remaining first columns are independent modulo S

The preceding [high-point theorem](../semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/README.md) supplies the full five-dimensional span C_K=Ann(E'), where E' is a physical three-space containing x inside W_t and avoiding t. Only original H4 and Z3 survive the restriction V×W_x×E'. Its actual first image L has rank four, five or six. Their original first factors span

`F = S + span(A_Z)`,

of dimension at most five. Thus actual rank six is impossible. If actual rank five occurs, F=L has dimension five. If actual rank four occurs, L=N_x. Were F of dimension four, it would equal N_x and all A_Z would annihilate W_x. The occupied inactive P5 point provided by the full group code theorem forbids this. Consequently F has dimension five in this case as well. Since S has dimension two, the three original A_Z classes modulo S are independent in every surviving case.

Set the middle input to t in the cross identity. The actual tensor vanishes because E' is contained in the radical W_t. Quotienting its first output by S kills every H term. Independence of the three original A_Z classes then forces the three separate original identities

`B_j(t) (C_j restricted to E') = 0`, for every j in Z.

No nonzero original product is cancelled against a different original slot here.

## Rank four forces five occupied points with an inactive point missing

In the rank-four case F has dimension five and contains N_x of dimension four. Its image modulo N_x therefore has dimension one. In particular the original A_Z projections on W_x span at most one dimension.

If both inactive projected P5 points were occupied, their two nonzero first factors would be distinct and independent, and both would occur among Z. This would contradict that dimension bound. Hence there are five occupied points and the missing point r0 is inactive. All four active points are occupied.

Their full original middle group sums are delta(r+r0), by the five-group theorem. These four sums span the actual full D three-space, because the four corresponding quotient vectors form an affine plane not containing zero. They all lie in span(B_K). That span has dimension five and contains N_t of dimension four. The actual geometry has dim(D intersect N_t)=2, so

`span(full B_K) = D+N_t`.

For the rank-four E' cases, literal actual geometry also gives Ann(E')=D+N_t. Since the full C_K span equals Ann(E'), the two claimed full active spans coincide. This uses original full group sums, without imposing equality on the individual repeated columns.

## Rank five forces six groups and the two evaluations of tau

Suppose the actual cross image has rank five. Then F=L, and L intersect N_x has dimension three. Quotienting first by S leaves actual first rank three, supplied by exactly the three original Z products. Each original selected B_Z restriction on W_x and each original C_Z restriction on E' is therefore nonzero. Otherwise at most two products could give first rank three. The separate identities above consequently force B_Z(t)=0 in all three slots.

If five points were occupied with an active point r0 missing, the full group sum at each occupied inactive point would have t evaluation one: delta(r+r0)(t)=0+1. Every such slot lies in Z, contradicting their zero evaluations. Thus a five-group case could only have an inactive point missing. As in the rank-four argument, all four active group sums would then span D, forcing span(B_K)=D+N_t. Every factor of this space annihilates the original x.

The original B_I also annihilate x. Hence the actual middle contraction at x would be supplied only by original H and Z terms. Its full first image N_x would have to lie inside F=L. But dim(L intersect N_x)=3 whereas dim(N_x)=4. This is impossible. Therefore all six projected points occur.

Write the common full middle group parameter as tau, so every full group sum is delta(r)+tau. An occupied inactive group lies in Z and has zero t evaluation; delta(r)(t)=0, so tau(t)=0. Choose an active group. Its full sum u has u(t)=1 and belongs to span(B_K), which contains N_t and has dimension five. Consequently this entire span is N_t+span(u).

If tau(x)=0, then u(x)=0 and every B_K would annihilate x, giving the same impossible inclusion N_x inside L. Therefore tau(x)=1. The chosen u has both u(x)=1 and u(t)=1, while every covector in N_t vanishes at x and t. Thus each original B_K column has identical evaluations at x and t, proving the stated original-word equality.

## Calibration and verification

The immutable verifier pins the complete earlier high-point, common-point and full-group data and sources. It checks all 1,008 physical E' cases, removes the 168 rank-six cases by the original five-dimensional first-span bound, and records the 840 remaining contexts: 252 rank-four and 588 rank-five images. It verifies the exact intersections with N_x, the dimensions of D+N_t, and its equality with Ann(E') in every rank-four case. The support calibration covers all 147 offset-zero occupied-point contexts and checks the independent inactive pair and four active group sums directly. These computations support the full original-factor proof above; no solver or proof history is used.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Independent review, root replay and Lean composition remain separate gates. No global or extension-field rank claim is made.

Independent semantic and finite review: PASS. See [the complete review](INDEPENDENT_REVIEW.md) and the separate `independent_audit.py` / `independent_audit.json`. Frozen primary bytes and the original receipt were preserved.
