# Inputs for the later algebraic-closure phase

This note prepares the separately requested phase after exact rank over F2 and the WAN-CHAN entry. It does not change the current F2 search, assert an exact closure rank, or admit a new lower bound.

A decomposition with coefficients in F2 remains a decomposition over every characteristic-two extension. Thus the checked19-term witness gives an upper construction over the algebraic closure. A lower bound over F2 need not remain a lower bound after extending scalars, since additional decompositions become available.

## Methods with a field-independent route

Ordinary flattening and Koszul-flattening lower bounds use matrix rank, multilinearity, and a per-summand rank cap. An explicit binary nonzero minor remains nonzero under extension. For the raw8×8×8 bracket tensor, an independent binary calculation gave these candidate inputs:

| Exterior degree p | Matrix size | Binary matrix rank | Rank-one cap | Candidate lower bound |
|---:|---:|---:|---:|---:|
|0|64×8|8|1|8|
|1|224×64|63|7|9|
|2|448×224|215|21|11|
|3|560×448|404|35|12|
|4|448×560|404|35|12|
|5|224×448|215|21|11|
|6|64×224|63|7|9|
|7|8×64|8|1|8|

The numerical record is `.work/literature_20261013/sl3_koszul_base_extension_inputs.json`. The cap is binomial(7,p). To turn the strongest entry into an admitted universal bound, formally define the Koszul map, prove the rank-one cap and subadditivity, certify a nonzero minor of size at least386, and prove preservation of this minor under the field embedding. No external numerical bound is needed. These data have not yet received semantic Lean verification.

The [Conner–Gesmundo–Landsberg–Ventura paper](Conner_Gesmundo_Landsberg_Ventura2022_kronecker/REVIEW.md) describes Koszul methods and explicit restrictions. Its published complex rank values must be recomputed in characteristic two. For example, the five-dimensional two-volume hook has binary Koszul ranks5,24,36,24,5; these quotients reach only6.

Substitution arguments and rank-one-spanned matrix-space extensions also have a field-independent linear-algebra core. The [Wang review](Wang2026_automated_lower_bounds/REVIEW.md) separates these elementary statements from finite-field orbit enumeration. A universal proof must either avoid enumeration of coefficient values or cover a parameterized family over every extension.

Centralizer dimensions and contraction ranks may be established over arbitrary characteristic-two fields using matrix identities or the classification of3×3 trace-zero matrices over the algebraic closure. Finite checks of the255 binary directions are not such a proof. In particular, extending a table of binary directions is insufficient to cover the infinitely many extension-field projective directions.

Border-apolarity and geometric substitution are possible later tools, but the [Bari complex proof](Bari2021_structure_tensor/REVIEW.md) relies on characteristic-zero representation spaces. Reduction modulo2 cannot be presumed to preserve its decompositions, ideal growth, or ranks.

## Inputs that require replacement

The established lower17 argument uses nonexistence of a **binary** [16,8,6] code and finite centralizer certificates. An extension-field factor code is not binary; its columns and values range over the larger field. Binary Griesmer refinements, binary MacWilliams integer enumerators, the255-point direction table and code-catalogue exclusions cannot be imported unchanged.

Some binary identities use x²=x for each scalar coordinate. That identity does not hold for general elements of the algebraic closure of F2. Alternation and characteristic2 survive, while a derived self-orthogonal binary-code interpretation can fail to survive. Each current restriction therefore needs a hypothesis-by-hypothesis review before it can constrain a closure-rank search.

The future verification requirement remains the same: an explicit proof, a Lean formalization over the intended extension field, and a semantic explanation tying the theorem to the actual bracket tensor. None of the candidates in this note has been used by current CDCL.
