# Authenticate cached XOR translations by one-bit recurrences

This is an additive implementation lemma for the [natural-mask translation proof](bit_masks.md). It preserves the frozen mask proof and does not change the necessary graph problem.

For a cached translation table, choose the greatest set bit `k` of each nonzero word `a`, and put `parent = a XOR 2^k`. The parent is strictly smaller than `a`. Check the zero entry against the base mask and each nonzero entry against `toggle_k(table[parent])`. Strong induction on `a` then proves the same translation membership formula: the toggle reads the parent entry at `v XOR 2^k`, whose original-mask index is `(v XOR 2^k) XOR parent = v XOR a`. Thus checking only one toggle per entry authenticates the entire translation table. The bounded highest-bit and parent identities are finite kernel checks.
