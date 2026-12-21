# Three actual orbits cover the twenty FLAG middle-twelve codes

The twenty necessary first-factor lists in [the complete middle-twelve cover](../flag_near5_twelve_first_code18/README.md) form exactly three orbits under actual tensor automorphisms fixing `x=1=E12`. Their representatives are cases **0, 6, 8**, with orbit sizes **8, 8, 4**. Satisfiability of each exact 196-coefficient query is preserved in both directions. Thus verified refutations of these three representative queries, together with the formal cover and encoder composition, would suffice for the full middle-twelve branch. This package records no solver result or global rank conclusion.

## Simultaneous physical transport

Let h be any of the sixteen actual automorphisms fixing x. It preserves `W=ker M_x`, whose ordered basis is `[1,2,32,64]`. Every such h preserves all 512 coefficients of the actual tensor and has an explicit inverse in the same actual automorphism table. These facts are replayed directly using packed 3×3 matrix multiplication and trace.

Pull back every full factor by the **same** h: `f' = f composed with h`. This sends a tensor expression for T to one for `h^*T=T`. On W the four-bit selected covector q becomes the covector with entries `q(h(W_i))`. Every opposite factor annihilates x; h(x)=x ensures its pullback does too. On the seven-coordinate input complement `Q=[2,4,8,16,32,64,128]`, its new entries are `b(h(Q_i))`. The full quotient map is invertible, so every opposite coordinate remains free. Components of h(Q_i) along x contribute zero, which explains the right shifts by one in the quotient matrices stored in data.

This is an actual simultaneous input automorphism, rather than independent changes of bases in the two opposite modes. In particular it preserves the exact actual target tensor; it does not assume that the ambient GL8 acts as automorphisms.

After pullback, sort the thirteen transformed selected covectors. The data gives a permutation of all thirteen **whole terms**, used for all three factors. Repeated selected covectors are retained, and the permutation is a bijection. It does not impose a global raw-factor lexicographic order. Applying h inverse and the inverse term permutation gives the reverse query correspondence.

The termwise identity behind the correspondence is

`q'(w) b'(u) c'(v) = q(h(w)) b(h(u)) c(h(v))`.

Summing it and using actual tensor invariance proves that every satisfying product assignment transports to one for the transformed fixed-first query. The exact gate encodings of the base package supply the intended gate extension after either transport. No gate variable itself is assumed to transform linearly.

## Complete finite orbit cover

All sixteen automorphisms with h(x)=x are enumerated from the frozen actual table. Their four-bit covector actions preserve the twenty necessary selected lists. The three complete orbits are:

- Representative 0: cases `0,1,2,3,4,5,12,13`.
- Representative 6: cases `6,7,14,15,16,17,18,19`.
- Representative 8: cases `8,9,10,11`.

For each of the twenty cases, data gives a source representative, actual automorphism index, actual inverse index and whole-term permutation. The verifier checks that the resulting selected list equals the target list exactly. This explicit twenty-record cover is sufficient for the reduction; no search for an unspecified equivalence is trusted.

The representative CNF identities are unchanged from the base encoder:

| Case | Variables | Clauses | DIMACS SHA256 |
|---|---:|---:|---|
| 0 | 2191 | 7595 | `2973d087bc692339067e8b30187e8ac67e15e631fb231f37ab2e10fef4a34774` |
| 6 | 2191 | 7595 | `f2a58f1a0c9805779021e3e9fdfbc932441a3e08f59463247a6b7ec0a06fd573` |
| 8 | 2093 | 7203 | `3bd2b26f2e6cc969678fc12f1d6f4dc009ca70f491d52ef5ce77bbd8ed1fd79e` |

## Replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_twelve_code_symmetry18/verify.py`.

The replay checks the exact complete sixteen-element stabilizer, 8,192 actual tensor cells, 4,096 full-input inverse identities, 14,336 full opposite-factor coupling identities and 14,700 transported synthetic coefficient cells. The twenty whole-term transports cover every case of the already independently reviewed base cover. The original base inputs and encoder are unchanged.

Data SHA256: `fc23e30a242f5f342b10d38a705d6bf1040ccc0662e9868cb7da65b9d776d1b4`.

Verifier SHA256: `9448d277be39348e0193cc467d7e41b7a3c33d2112c8c652bdf55a07f74cee88`.

Own replay passed in 1.213 seconds. Independent review and formal composition are pending. The bound thirteen for a bare FLAG restriction remains sharp; no general rank-thirteen algorithm is refuted here. No single representative outcome is promoted to a full branch closure without verified refutations and the full formal coverage chain. The global certified interval remains 18–19.
