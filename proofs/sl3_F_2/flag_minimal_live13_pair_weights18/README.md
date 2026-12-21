# Paired-input necessities for a minimal FLAG restriction in an 18-term completion

Suppose an at-most-18-term actual binary `sl3` decomposition has exactly thirteen factors live in one mode on the radical `W` of a FLAG input `x`. Then every opposite 13-slot family, after deleting the five outside slots, has point weight at least four at every nonzero input of `W/<x>`, and weight at least six on the unique pair whose two actual inputs both have rank six. If the selected family's point weight is six at either input of that pair, both opposite inside weights are exactly seven. The selected family's two weights at that pair cannot both equal six.

These are necessary **completion** conditions. They are not asserted for a bare rank-13 restriction algorithm. The saved compatible C13 algorithm is a genuine rank-13 restriction control but violates the new inside-family floors, so it has a direct small analytic obstruction to completion. No universal C13-plus-five exclusion or global rank-19 claim is made.

## Proof of the five-slot structure

Let the minimal-live mode be A, its thirteen live slots J, and the other five slots I. The preceding [FLAG near-five profile proof](../flag_near5_live_profile18/README.md) establishes the following without nonzero/distinctness or a global minimum-distance premise:

* r=18 and both opposite point weights B(x),C(x) are five, with common support I;
* all inside B and C factors vanish at x;
* the five A factors on I lie in Ann(W), have rank four, and have the sole all-ones relation;
* the five B restrictions to W are one common covector u, and the five C restrictions are one common covector v, with u(x)=v(x)=1.

The last facts also follow directly by contracting `T(y,x,-)=0` for y in W and using the unique relation of the five A columns. Zero original terms are automatically excluded where the restricted rank or the five active bits demand otherwise; no extra nonzero premise is added.

## Exact paired point weights

Take y in W outside {0,x}. The inside B evaluations at y and y+x coincide, since every inside B factor annihilates x. Write their common weight as k. The outside-five evaluations are all u(y) at y and all u(y)+1 at y+x. Thus the two full B weights are

`(k+5u(y), k+5(1+u(y)))`.

Their minimum is k and maximum k+5. The same formula holds for C with its inside count h and common v. Every nonzero actual contraction has rank at least four, so k,h>=4 for every pair. If both actual pair inputs have rank six, k,h>=6.

The frozen geometry gives seven such pairs for each of the twenty-one FLAG radicals: two FLAG/FLAG pairs, four SEM/regular pairs, and one regular/regular pair. Only the ranks are needed for the basic inside-count floors. They are checked directly from the actual 3-by-3 matrix tensor and use the existing immutable radical bases.

## Tight-six refinement at the regular pair

Let y,y+x be the unique regular pair. Their two-dimensional centralizer is P=span(x,y), and its certified pencil restriction rank is eight. Two tight-six supports in distinct modes at any points sharing this P would be disjoint and would make the third P-live count at most r-12<=6, below eight; equivalently the generic shared-radical bound requires r>=6+6+8=20. Hence a selected A weight six at either point forces both opposite full point weights at **both** regular points to be at least seven.

The paired formula then gives k,h>=7. But the six selected active slots lie inside J, and tightness makes all their B/C factors annihilate P. At most seven of the thirteen inside slots can consequently evaluate nonzero at y. Thus k=h=7. The B and C evaluation vectors on J equal the complement of the selected A evaluation vector at y.

If both selected point weights were six, applying this complement description at y and y+x gives the same B vector at both points but two complementary A descriptions. Therefore every inside A factor evaluates zero at x. The outside A factors annihilate W and hence x as well, so A(x)=0, contradicting the actual rank-four contraction. This proves the selected pair cannot have weights (6,6).

The geometry and pencil facts here are the unique regular pair and its already certified rank-eight pencil; no new numerical rank assumption is introduced.

## Explicit genuine C13 control exclusion

The fixed control is copied, with hash, from `results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json`. In the canonical FLAG basis W=[1,2,32,64], the quotient covector basis is [128,16,8,4,32,192,2]. Its thirteen terms reproduce all 256 entries of the actual one-mode restriction, checked directly. The diagonal-compatibility metadata and first extensions are preserved; they are not a full 18-term algorithm.

At the regular pair y=34,y+x=35, each of its two opposite inside families has weight **five**. In a completion the five outside factors form common W covectors evaluating one at x. Their evaluations at these two inputs flip, so one full opposite weight would be five. Both actual contractions have rank six. No extension outside W or choice of the common covectors can repair this defect.

There are further pair defects: one inside B count is two and both inside counts are three at another pair. These are recorded as controls, but the single regular-pair weight-five defect already excludes this fixed restriction algorithm. The control remains a valid sharp rank-13 upper witness; no rank-14 restriction lower bound follows.

## Data and replay

`data.json` pins the near-five profile, immutable twenty-one FLAG geometries, certified pencil table, stable direct-matrix helper and source control. For each FLAG it lists all seven literal pairs and the unique regular pair/pencil witness. It also preserves the complete fixed13 control and inside weights. `verify.py` reconstructs all actual matrix contractions and pairs, checks the shared regular radical and certified rank-eight pencil, and replays all 256 control entries and paired weights. No solver is invoked.

This proof can supply small inside-family cardinality floors to the open thirty C13-plus-five conditional queries. It does not classify those algorithms or refute all thirty cases. Formalization is pending and production is unchanged. The global certified interval remains 18–19.
