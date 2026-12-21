# Sharp local rank-ten controls for the84 low central spaces

The84 central SEM three-spaces newly treated in the [standalone lower-ten proof](../semisimple_central_hyperplane_lower10_F2/README.md) have ordinary rank exactly ten over F2. This package supplies explicit matching upper bounds. The other112 central spaces retain their separate lower bounds; no full tensor rank or eighteen-term completion follows from these controls.

At x=64 and E=[4,64,128], the ten triples in data.json use a three-bit first covector on that ordered E basis and two complete eight-bit opposite covectors on V. The verifier checks all192 physical coefficients directly against the trace of the actual3-by-3 bracket. Every opposite factor annihilates x, both opposite spans have dimension seven, and all three pair-product lists are independent.

The canonical first family has weight five at x. This is a genuine local expression, consistent with the global completion obstructions that additionally involve the other original eight slots. It must remain a positive control when stronger global hypotheses rule out that selected weight.

The displayed expression was obtained by restricting the existing twelve-term SEM radical witness to a hyperplane on which its twice-repeated first covector vanishes, then applying an actual full tensor automorphism. Discovery is not a premise: the stored ten explicit triples and192 direct coefficient identities prove the upper bound by themselves.

All84 checked actual full maps transport this expression. The full opposite factors are pulled back by the inverse input map, preserving all eight physical coordinates. Each transported expression is rechecked on192 actual cells. Its centered subspace set is exactly the84 spaces in the lower-ten theorem, so the two bounds meet in every case.

Run `python -B proofs/sl3_F_2/semisimple_central_hyperplane_rank10_controls_F2/verify.py` after freezing. Independent review and Lean composition are separate obligations. These are local rank-ten controls, with no claim about the full tensor's exact rank or its rank over the algebraic closure. The certified global ordinary interval remains18–19.
