# Four pencil capacities bound a thirteen-live FLAG family's point weight by twelve

In any ordinary binary decomposition of the actual `sl3` trace tensor, a factor family with exactly thirteen factors live on a FLAG radical `W=ker M_x` has **own point weight at x at most twelve**. This statement needs no bound on the full decomposition's length and no near-five profile, original minimality or factor distinctness. The sharp genuine FLAG restriction rank thirteen is unchanged.

More precisely, in canonical radical coordinates the point weight k and two specified even-covector multiplicities satisfy

`k + 2(n_6+n_14) <= 12`.

The proof uses four already-certified rank-ten pencils and a fifteen-covector incidence table. It is a local counting deduction pending independent/formal review, not a global rank-nineteen claim; the certified global interval remains 18–19.

## Canonical four pencils

Normalize `x=E12=1` by actual conjugation. In `W=span[1,2,32,64]`, write each restricted binary covector by its four coordinates q in 1 through 15. The first coordinate is its value at x. Among the thirteen live slots all q are nonzero, with arbitrary repeated values allowed.

The following two-dimensional subspaces of W have ordinary restricted tensor rank at least ten by the existing [certified pencil table](../pencil_capacity18/README.md):

| Physical three points | Four-bit local points | Nonzero vanishing covectors | Existing witness |
|---|---|---|---|
| 34,64,98 | 6,8,14 | 1,6,7 | 13695 |
| 35,67,96 | 7,11,12 | 3,13,14 | 13519 |
| 35,66,97 | 7,10,13 | 5,11,14 | 13558 |
| 34,65,99 | 6,9,15 | 6,9,15 | 13509 |

Each witness uses the established `orbit_index*336+automorphism_index` order in `Sl3Rank.PC`. These are existing ordinary pencil lower bounds, not inferred from the new near-five obstructions or a finite-field coding catalogue.

On any one of these pencils at least ten of the thirteen W-live factors must remain live. Every factor that is zero on W is also zero on the pencil, regardless of how many other terms the decomposition has. Thus at most three of the thirteen factors can be zero on each displayed pencil.

Each covector with first bit one occurs in exactly one of the four zero lists. Among nonzero covectors with first bit zero, q=6 and q=14 each occur twice, and the other five occur zero times. If n_q is the multiplicity of covector q, summing the four zero-count bounds gives exactly

`sum_(q odd) n_q + 2(n_6+n_14) <= 4*3=12`.

The odd-covector sum is the own point weight k. Nonnegativity proves k<=12. In particular k=13 would put all thirteen covectors in the four disjoint odd pairs, requiring 13<=12. No integrality search or factor extension assumptions are involved.

## All FLAG inputs and sharper high-count consequences

The twenty-one nonzero FLAG matrices form one actual conjugation orbit. `data.json` contains an existing exact automorphism for each one, its transported four-dimensional radical basis, and the four transported rank-ten pencils with witnesses from the complete frozen table. The zero incidence is unchanged in these transported coordinates.

If k=12, the inequality forces n_6=n_14=0 and each of the four pencil zero counts equals three. If k=11 it still forces n_6=n_14=0; if k=10 their sum is at most one. These are necessary local constraints only, not exclusions of the remaining ten-, eleven- or twelve-weight branches.

Combined with the separate reviewed near-five four-, six-, seven-, eight- and nine-weight exclusions, this eliminates the thirteen alternative and leaves a unique minimal-live mode of weight **10,11 or12**. That composition uses those separate results; the present counting proof does not assume them. Its opposite active full spans then equal `Ann(x)` by the separate high-rank necessity. No claim is made that those remaining branches are impossible.

## Exact finite support replay

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_minimal_live13_high_count18/verify.py`.

The verifier reads the frozen admitted pencil table and exact Lean automorphism/orbit data, checks all four canonical zero lists and their fifteen incidence counts, replays all 84 transported pencil witness identities, and confirms each transported radical equals the actual FLAG radical. It includes the 21 explicit coordinate transports rather than leaving a numerical orbit assumption implicit. It invokes no solver and does not modify any dependency. Trust in the ordinary rank-ten lower bounds remains the existing certified pencil theorem and its documented certificates.

This classification of fifteen nonzero covectors is binary. No algebraic-closure lift is asserted. Production admission and Lean composition are separate pending work.
