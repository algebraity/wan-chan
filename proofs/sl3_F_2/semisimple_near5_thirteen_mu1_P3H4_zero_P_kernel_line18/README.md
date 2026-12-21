# The zero-P branch also has one full I/H common kernel line

In the precise P3/H4 form, the remaining rank-four zero-P common G kernel cannot have all original I/H first factors vanish on T=W intersect rad(M_v). The one original P first restriction s=c+d is nonzero on T. Hence the full original I/H first span has rank seven and its common kernel is one physical line in T. Together with the previous regular and nonzero-P results, every remaining P3/H4 instance now has a rank-seven full I/H first span and a unique actual rank-four common kernel point t, at which the entire first slice is supplied by G9. This is a necessary form, not a whole P3/H4 exclusion.

## The original full C_G evaluation cannot vanish at v

Use the [reviewed I/H form](../semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/README.md). In the zero-P case, rank(M_v)=4, both missing L slots are active at B=v, S is contained in N_v=im(M_v), and e0,e1 lie in N_v. The actual intersection N intersect N_v is exactly S, of dimension two. The canonical full basis u0,u1 spans S, while u2,u3 are independent modulo S in N.

Suppose every original full C_G column annihilated v. The two missing original C_L columns lie in S, which is contained in N_v, so they also annihilate v. The original C=v matrix slice is then supplied only by a subset of the three original P terms and H4. Expanding H first columns in their full plane S gives a provided first span consisting of S and the active original A_P columns. This span must contain the actual full image N_v of dimension four.

Modulo S the three original A_P columns are s+u2, s+u3 and s, with s=c+d and s(x)=1. All four lambda shifts remain in S and every full lift is retained. There are only three exhaustive possibilities for the number of active P columns in the C=v slice:

* At most one gives first span dimension at most three, below four.
* Exactly two gives first span dimension at most four, so that span must equal N_v. Their difference is a nonzero combination of u2,u3 modulo S and lies in N outside S=N intersect N_v. Thus those two columns cannot both belong to N_v.
* All three give the full first span N+span(s), of dimension five. It contains N and would have to contain N_v as well. But N+N_v has dimension six, a contradiction.

Every possible original C_P(v) word is included in this count argument; no extra constraint on c(v) is assumed. Therefore gamma=C_G(v) is nonzero in the zero-P branch. The earlier nonzero-P coefficient argument proves the same fact in all other full G kernel cases.

## The G-only T pencil is impossible

Assume all original I/H first factors vanish on T. Then G9 alone supplies the actual physical T pencil, whose established rank is at least eight. The full B_G span is Ann(v), so h=B_G(x) is nonzero. The just-proved gamma=C_G(v) is also nonzero. Both are original pair-product relations because x and v commute with every first input in T.

The exact same generic argument as in the [reviewed nonzero-P pencil obstruction](../semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/README.md) now applies: absorb the nonzero h relation to eight ordinary local products; the rank-eight lower bound makes them minimal and their paired products independent. The actual third-v zero slice forces gamma to be a unit word at the removed slot. Returning to its original relation forces that original first restriction to be zero. The original first/third pair kernel is then the same unit line, forcing h itself to be a unit word.

Thus selected B(x) has G weight one plus H weight two or three, namely three or four. Three is below the actual matrix-rank floor; four is tight and contradicts an active original C_H(x)=1. This argument uses no full C_G rank assumption, no global optimality and no new FLAG-live premise.

## One original kernel point, with every full factor retained

On T, both missing e0,e1 and every A_H factor vanish since they lie in N_v. Every original A_P restriction equals the same s=c+d there, since all u and lambda shifts lie in N. If s vanished on T then the preceding G-only pencil obstruction would apply. Thus s|T is nonzero and its kernel in T is exactly one physical line span(t).

The full I/H first span contains N: its P differences span the two complementary directions modulo S and its H factors span S. Every common kernel therefore lies in W. The G-only slice at such a common kernel input annihilates v in the middle mode, forcing that input to lie in rad(M_v), hence in T. It follows that the common kernel is exactly span(t), and the full first span is Ann(t), of dimension seven. The actual A=t slice is entirely G9, while the paired A=t+x weight equals A(t)+5.

The finite cover includes all twelve original zero-P S/v pairs, all192 remaining outside frames and every possible active C_P word. Their six actual T planes each have three rank-four nonzero inputs and pencil bound eight. For each T all96 full point-one s covectors nonzero on T are retained, and all32 annihilating T are excluded; no N lift is identified. Every original d,c,e or individual C_H retains the preceding full-coordinate conditions.

The previous regular branch already has864 full frame cases with a unique I/H kernel line. The nonzero-P pencil result excludes1,728 two-L cases and leaves1,152 one-L cases with such a line. This zero-P result supplies the remaining192. Thus all2,208 remaining original frame/kernel cases have full I/H rank seven and a unique physical rank-four kernel point. These are necessary domain counts, not counts of actual decompositions.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze, ordinary replay, independent review, root replay and actual Lean composition are distinct gates. No solver or retained RAM certificate is used. The certified global ordinary interval remains18–19, with no extension-field conclusion.
