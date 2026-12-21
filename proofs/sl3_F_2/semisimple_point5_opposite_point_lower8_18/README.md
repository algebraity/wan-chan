# A semisimple point-five slice has an opposite point of weight at least eight

In any ordinary at-most-eighteen-term expression of the binary trace-bracket tensor, suppose an actual semisimple input x has A(x)=5. Then max(B(x),C(x)) is at least eight. More precisely, every zero-radical near-five orientation derived from that actual slice is selected-live thirteen, and its other point weight is at least eight. Thus a point profile with one family of weight five and both opposite families of weight at most seven is impossible. This statement does not exclude all point-five slices or change the global certified interval 18–19.

All factors below are the original complete eight-coordinate covectors. No projected factor, local replacement algorithm or presumed orientation is used.

## The actual matrix determines a valid near-five orientation

Let I be the five original A(x)-active slots. The actual point matrix M_x is symmetric of rank four with image N_x=Ann(W_x), and x is in its radical W_x. Its expression on I is the product of the full B_I and C_I column maps. Both full column spans contain the appropriate actual image N_x and have dimensions at least four. They have dimensions at most five. Sylvester's inequality gives

`4 >= rank(B_I)+rank(C_I)-5`.

Consequently at least one full opposite column span has dimension exactly four and equals N_x. Name that family the selected family. If it is B, every one of the five original B_I covectors annihilates W_x. The established semisimple radical-live floor thirteen permits at most five zero restrictions in an eighteen-term expression. Thus these five slots are its entire radical-zero set and B has exactly thirteen live slots. No zero slot outside I is silently removed. The same argument with B and C exchanged handles the other orientation.

For selected B, the full five-column B_I map has rank four and a unique nonzero binary kernel vector P. The actual zero tau(x,V,W_x) implies that every original third restriction has the form C_i restricted to W_x=P_i c. In particular the outside third point word is either zero or P according as mu=c(x) is zero or one. These are exactly the precise full-defect normal-form hypotheses. They are derived here from the original rank-five slice and the actual completion live floor, rather than imposed as a guess.

## Both exact mu alternatives put the other point at least eight

For mu zero, the [complete zero-mu small-support theorem](../semisimple_near5_thirteen_zero_mu_small_support18/README.md) gives C(x)>=8 in the source A, selected B, other C orientation. The relation-zero third word cannot evade the theorem: if the entire inside third relation were zero as well, the full third point contraction would be zero, contrary to the actual rank-four point matrix.

For mu one, the [complete precise other-point lower-eight theorem](../semisimple_near5_thirteen_mu1_other_point_lower8_18/README.md) gives C(x)>=8. Its zero-inside-relation case is explicitly the exact balanced-support normal form and is excluded by the earlier balanced theorem; its nonzero relation case uses the two positive opposite radical ranks and the complete other-point-six/seven negatives. No arbitrary balancing statement is required.

If the zero-radical family is instead C, the full tensor factor symmetry gives the same proof with source A, selected C, other B, yielding B(x)>=8. These are all matrix rank possibilities. Hence at least one opposite point weight is eight or larger.

There is a useful orientation consequence. If B(x)<=7, a selected-C orientation would have forbidden other B point at most seven. Thus every available zero-radical orientation selects B, so the original B_I span is N_x and B is exactly thirteen-live. The swapped statement holds when C(x)<=7. In particular two opposite point weights at most seven cannot occur with A(x)=5.

## Complete calibration and limits

The checker lists every actual semisimple input, its complete point matrix and image space, a literal positive four-by-four minor and its full radical. It checks all six factor permutations on all 512 tensor coefficients. It records the complete five-column rank table and all seventy-six selected-family/mu/other-weight cases; forbidden cases and necessary remaining weights are distinguished. The full normal-form and lower-eight predecessors are pinned with their exact source and data bytes.

The statement is specific to actual semisimple inputs and at-most-eighteen ordinary terms over F2. It is not a global minimum-eight assertion, a FLAG theorem, a full rank-eighteen exclusion or an extension-field transfer. Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze, ordinary replay, independent semantic review, root replay, Lean composition and production admission remain separate gates. No solver, CNF or proof history is used.
