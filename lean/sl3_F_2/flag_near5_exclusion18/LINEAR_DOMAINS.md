Finite linear-domain completeness
=================================

`LinearDomain7.mem_of_good` proves that any actual seven-coordinate factor
satisfying explicitly listed linear annihilator equations belongs to the span
of the displayed basis masks. Its `good` predicate checks all 128 possible
binary vectors by the existing echelon/reduction functions. The generic soundness
proof uses the proved span preservation of echelon insertion and reduction.
It adds no Gaussian-completeness axiom and assumes no membership of an actual
factor in a displayed basis.

The generic theorem has exactly the three standard axioms. Source pins and
fresh isolated full-premise alias replay are recorded in
`linear_domains_verification.json`; reproducer
`code/sl3_F_2/verify_flag_linear_domains_lean.py`. No native premise is added.

Actual geometric equations and per-branch finite `good` checks remain caller
obligations. This generic engine addition supplies no representative exclusion
or production cut by itself.
