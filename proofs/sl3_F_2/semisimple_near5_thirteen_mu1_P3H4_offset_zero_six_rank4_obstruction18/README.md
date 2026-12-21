# The rank-four offset-zero weight-six cross form is impossible

The precise binary P3/H4 form cannot have offset m(t)=0, original first weight A(t)=6, and actual E' cross first image of dimension four. Together with the separate rank-five cross negative, this excludes the entire offset-zero weight-six stratum. Offset-zero weight five, other precise near-five branches and the global exact rank remain separate. The certified global interval remains 18–19.

All original ordinary factors are retained. In particular no zero projected product is assumed to have a prescribed zero factor, and no repeated full factor is replaced by a projected representative.

## The selected middle point at the original center has weight six

The [complete weight-six cross form](../semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/README.md) gives K6,Z3 and the full H first plane S, with

`span(full B_K)=span(full C_K)=D+N_t`,

`dim(S+span(A_Z))=5`.

Every covector in D+N_t annihilates the original x. Every original B_I also annihilates x. Thus the actual middle point support B(x) is contained in H4 union Z3. The original H point word is a nonzero relation of its full first factors [v,v+u,u,u]; its possible weights are two and three. Consequently B(x)<=6, and at least one original H slot is active. Every such original C_H has C_H(x)=1.

The actual M_x has rank four, so B(x)>=4. If B(x)=4, tightness forces every active third factor into N_x=Ann(W_x), impossible for an active C_H with C_H(x)=1 since x belongs to W_x.

If B(x)=5, Sylvester's inequality forces one of the two active full opposite spans to have dimension four and hence equal the actual image N_x. The active third span contains an original C_H with C_H(x)=1, so it cannot be N_x. Therefore the full active first span is N_x. At least two original Z slots are active, since at most three original H slots are active. Those two original A_Z factors annihilate W_x. All four original A_H already annihilate W_x. This gives at least six original first radical zeros, contradicting the independently established semisimple live-thirteen floor for the original full A family.

Thus B(x)=6. This forces H point weight three and all three original B_Z(x)=1.

## The six active third factors force an impossible projected zero

The active three H first factors form a full circuit and span the entire original plane S. Hence the six active first columns in the B=x matrix expression span

`S+span(A_Z)`,

of dimension five by the preceding equality theorem. Applying Sylvester to this six-term expression for the actual rank-four matrix gives

`4 >= 5 + rank(full active C) − 6`,

so the active full third span has dimension at most five. It contains the intrinsic actual image N_x of dimension four, and an active original C_H with C_H(x)=1 outside that image. It therefore has dimension exactly five and is N_x plus one covector with value one at x.

Every original C_Z has value zero at x, because all original G third factors do. The kernel of evaluation at x in that five-space is exactly N_x. Since all three Z slots are active, every full C_Z consequently belongs to N_x and annihilates W_x.

But the weight-six rank-four cross form has exactly five occupied P5 points with an inactive point missing. The other inactive point is occupied in an original Z slot and its third projected factor a+m is nonzero. Its original C_Z cannot annihilate W_x. This contradicts the full-span conclusion and closes the stratum.

## Calibration and scope

The immutable packet pins the complete full P3/H4 form, the complete weight-six cross form and the semisimple live-thirteen theorem. Its verifier checks all 252 physical rank-four cross contexts and their full B_K spans, all 24 possible original H/Z middle point support words, all 42 positive inactive nonzero third-projection witnesses, and the two Sylvester rank implications. The full proof uses those finite support facts together with generic matrix-image containment; it does not enumerate or constrain arbitrary radical lifts.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. No solver, CNF, retained RAM proof or extension-field assertion enters the proof. Independent review, root replay and actual Lean composition are separate gates. This scoped negative does not determine the global tensor rank.

Independent semantic and finite review: PASS. See [the complete independent review](INDEPENDENT_REVIEW.md) and `independent_audit.py` / `independent_audit.json`. Frozen primary source, data and original receipt were preserved.
