# Structural H4/G9 interface in original full factors

The public theorem `Sl3Rank.Sl3.P3H4Pencil.structural_original_G_only_pencil_impossible` strengthens the [physical-context original-slot theorem](PHYSICAL_CONTEXTS_LEAN_SEMANTICS.md). It now derives its nonzero selected G word, outside active count, and active middle/third witness from full original G-span and H4 structural data. The nine-term actual pencil, actual rank-eight lower bound, full coefficient witness, absorption identity, and final actual tight-slice contradiction are all internal to the formal proof.

This is a conditional theorem on explicit full original factors. Automatic coverage of the precise normal form by the 144 context records and these structural hypotheses remains unformalized. The whole P3/H4 branch, global rank 19, production admission, and extension-field transfer are not claimed.

## Exact remaining structural hypotheses

Start with any ordinary full decomposition `D.eval=tau`, a literal physical context `i`, an injective map `g` naming nine original G slots, and an injective map `h` naming four original H slots. Put `x=vec 8 64`. The theorem assumes:

- All original first factors outside G vanish on both physical T basis directions.
- Each original first factor outside G lies in the recorded full S plane, or its original middle factor vanishes at x.
- The span of the full original B_G columns contains every full covector annihilating the recorded physical v. Only this inclusion is needed; no full-rank matrix certificate or catalogue premise is introduced.
- Each original C_H evaluates to one at x.
- At each original slot outside H, the scalar B(x)C(x) is zero.
- The sum of the four full original A_H columns is nonzero, and the original H middle word at x is nonzero.
- Every active original middle slot outside G lies in the H map.

The original factor vectors are not projected, identified with each other, assumed distinct, or stripped of their N lifts. H and G maps are not assumed disjoint by the theorem; the listed full-factor data and the resulting contradiction suffice. The intended original normal-form application does have a disjoint I/H/G partition, which must still be connected to this interface explicitly.

## Nonzero G word from the same actual positive coefficient

The kernel-checked context supplies `tau(w,x,v)=1`. Define the full physical covector `q=M_w(v)`, where `M_w=tau(w,-,-)`. Alternation and full tensor symmetry imply `q(v)=tau(w,v,v)=0`, whereas `q(x)=tau(w,x,v)=1`. Thus the assumed full B_G span contains q. If every original B_G column evaluated to zero at x, linearity would make every vector in its span evaluate to zero at x, contradicting q(x)=1. `GWord.lean` proves this argument with only the standard three axioms. It uses the existing actual positive coefficient and needs no new finite witness table.

## Full H relation and count

For every ordinary actual decomposition, full alternation gives the complete original vector relation

`sum_t B_t(x) C_t(x) A_t = 0`.

`original_middle_third_self_relation` proves it coefficient by coefficient from the full original tensor equation. Injectivity of the H slot map and the zero scalar products at all outside slots restrict it exactly to the original H slots. Since C_H(x)=1, the relation becomes

`sum_u B_h(u)(x) A_h(u) = 0`.

If all four original H middle evaluations were one, this would make the full original H first-column sum zero, contrary to the structural assumption. Hence at most three H middle evaluations are one. The outside-G active-middle coverage then gives at most three active original middle slots outside G. No individual original first coordinate has been dropped in this reasoning.

`full_columns_211_sum_ne_zero` proves directly that the full multiplicity pattern `(p,p,q,p+q)` has total sum p over F2. Thus its repeated nonzero column p supplies the nonzero-sum assumption for the intended (2,1,1) H pattern, after the appropriate H indexing. This does not assume that two distinct full lifts with the same projection are equal: the hypothesis concerns actual full vectors.

The nonzero original H middle word supplies an actual H slot with B(x)=1. Its full original third factor has C(x)=1 by the structural assumption. This derives the active-diagonal witness used in the actual tight-point contradiction.

The remainder is the previously verified original-slot physical pencil theorem. It constructs the G9 pencil, proves both zero contractions and nonzero original C_G(v), absorbs an original full pair relation into a minimal eight-term expression, obtains a unique original selected middle support, and uses the original H count to force global middle weight at most four. The actual alternating symmetric tight slice contradicts the derived original B=C=1 term.

## Fresh verification and reproducibility

The structural gate freshly compiled `HWords.lean`, `GWord.lean`, and `PreciseInterface.lean` in an isolated library. It authenticated all eight preceding fresh context objects and the two fresh original-slot extension objects, including their logs, source bytes and frozen primary receipts. It rechecked all transitive source, tool, input and inherited object pins after compilation. The new three-module gate passed in 7.818988 seconds, from 2026-10-16T05:51:27.467874+00:00 to 2026-10-16T05:51:35.286862+00:00, with 72 transitive source pins and nine exact public axiom checks.

Every new H4 relation/count lemma and G-word span lemma has exactly `propext`, `Classical.choice`, and `Quot.sound`. The final actual-pencil theorem has the exact inherited 73-axiom baseline: those three plus the 70 existing pencil certificate native axioms. There is no new native premise or `sorryAx`. Frozen earlier receipts and source bytes are preserved, and no CNF or running search was modified.

After reproducing the physical-context and original-slot gates described in the earlier semantic file, run:

```sh
python3 code/sl3_F_2/verify_p3h4_structural_interface_lean.py --original-slots-build .work/replay_p3h4_original_slots --output .work/replay_p3h4_structural --result .work/replay_p3h4_structural/verification.json --cpu 57
```

The frozen receipt is `lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/structural_interface_verification.json`, with a matching result copy. The theorem is ordinary binary and conditional on the listed actual structural data. Formal context and normal-form coverage remain a separate obligation.
