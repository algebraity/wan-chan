# Nonzero factors in a 17-term decomposition of the sl3(F2) tensor

Assume the already certified bound `rank(T) >= 17`. Let

`T = sum_{t=0}^{16} a_t ⊗ b_t ⊗ c_t`

be an exact 17-term decomposition over F2. Then each of `a_t`, `b_t`, and `c_t` is nonzero.

## Proof

Suppose, for some term index `s`, one of the three factors is zero. Its elementary tensor is zero by multilinearity. Remove this term from the sum. The remaining sixteen elementary tensors still sum to `T`, and consequently `rank(T) <= 16`. This contradicts `rank(T) >= 17`.

The argument applies separately to each factor in each term. Applying the invertible trace Gram map to the third factor preserves whether it is zero, so the assertion also holds for all three covector families of the trace tensor. No assumptions of factor distinctness, coding distance, or symmetry normalization enter this deduction.

## Formalization target

A generic theorem should state that a decomposition whose length equals tensor rank has no zero summands or zero individual factors. Its specialization to length17 needs only the already proved lower bound, plus the decomposition equation. The semantic audit must verify that the third family is converted by an invertible Gram map before comparing the trace and bracket conventions.
