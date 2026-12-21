# Domain-only exclusion of the distinguished code20 case

The certified ordinary rank remains **18–19**. The distinguished code20
exact-four case is now excluded for every mixture of actual rank-four input
types. Combined with the reviewed complete quad cover and regular-quad
obstruction, either classified selected factor family needs at least five
rank-four weight-six inputs. This is a conditional code result; the general
weight-four, weight-five and larger-exception cases remain open.

The [analytic proof](../../../proofs/sl3_F_2/code20_special_quad_intrinsic18/README.md)
uses only domains forced by retained tight rank-six inputs and alternation.
Those domains remain unchanged after omission of any one of sixteen retained
inputs. For the nonzero input z=254, a termwise coefficient identity forces
five independent vectors into the contraction kernel. Its matrix therefore
has rank at most three, contradicting the actual rank-four floor. No
exceptional-input rank, physical host, product normalization, or independence
of free opposite factors is needed. The result also requires at least two
rank-four inputs among the sixteen retained code20 inputs themselves.

The [independent review](../../../proofs/sl3_F_2/code20_special_quad_intrinsic18/INDEPENDENT_REVIEW.md)
and [independent finite audit](../../../proofs/sl3_F_2/code20_special_quad_intrinsic18/independent_audit.json)
pass. They rebuild all 288 one-omission domains, check 544 explicit span
witnesses and 20,480 coefficient identities, replay 40 sparse XOR certificates
from 1,088 rebuilt symmetry/alternation rows, and check all 255 actual
nonzero contraction ranks. Root reran the frozen
[independent verifier](../../../proofs/sl3_F_2/code20_special_quad_intrinsic18/independent_audit.py);
[parent_audit.json](parent_audit.json) records UTC start/stop, elapsed time and
all three source pins.

No SAT solver was called; CDCL variable and clause counts are not applicable.
Lean composition and production admission remain pending. The earlier 84
mixed partial matrix completions remain valid partial solutions to their
restricted equations; this whole-tensor argument excludes their realization
in the distinguished branch. No exact rank or algebraic-closure bound is
claimed.
