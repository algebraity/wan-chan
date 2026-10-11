# Uniform record blocks preserve every original certificate witness

Status: complete generic analytic indexing implication, kernel-checked in the new scratch helper (successful session 79238, with only `propext` and `Quot.sound`) and promoted byte-identically to [UniformBlocks.lean](../../../lean/P_6_3/finite_certificate_chunking/UniformBlocks.lean). Independent public checking remains pending. The new cache exports, actual full-record flatten identities, row widths, block counts and numerical witness checks remain separate obligations. Every original flat source and its natural/field validity predicates stay unchanged. This result establishes no tensor lower bound by itself.

Let an original array contain exactly \(N\) records of an arbitrary type \(A\). The type may be a complete plane, three-space, seed, pair or cover witness, including its actual field vectors, indices, inverse matrices and embeddings. The new representation is an array of arrays whose inner arrays all contain exactly 32 records. The final inner array may be padded with duplicate records; every padded entry must lie after the original prefix of length \(N\).

The required structural identity is an equality of actual record lists:
\[
\operatorname{old.toList}
=\operatorname{take}_N\!\left(
\operatorname{flatMap}(\operatorname{toList},\operatorname{blocks.toList})\right).
\]
This equality contains the full records. Equality of integer proxy labels or a native statement that two generators use the same arguments is insufficient as a formal premise. The explicit additional premises are the original array size \(N\), every inner size 32, and enough blocks to contain \(N\) records.

For a bounded original index \(i<N\), its block number is \(\lfloor i/32\rfloor\) and its within-block index is \(i\bmod32\). Enough blocks make the first index valid, and uniform width makes the second valid. A getter with these explicit proofs needs neither a default record nor an `Inhabited` assumption on \(A\).

The generic list identity is proved by induction on the number of blocks, using optional indexing so it also covers indices beyond the flattened list. In the first block, \(i<32\) gives quotient zero and remainder \(i\), hence the original first-block element. If \(i\ge32\), skip the first block and use \(i-32\); its quotient is one smaller and its remainder is unchanged. The induction hypothesis therefore gives the corresponding element of the remaining blocks. Optional array and list access agree, so the same identity holds for arrays of arrays.

Taking a prefix of length \(N\) does not change optional access at \(i<N\). Apply the structural equality, then the uniform-block indexing identity. The bounded-access proofs convert both optional values to `some` of their actual records. Injectivity of `some` gives equality of the complete original and cached records at every `Fin N` index. No padded record is used in this conclusion.

Any existing predicate on a full witness therefore transfers unchanged: a verified natural check on every cached record rewrites to the same natural check on its actual original record, and its already checked soundness theorem gives the original field conclusion. The same transfer applies directly to actual field predicates. Coverage is the original complete domain `Fin N`; checking an initial cache block alone cannot establish this theorem's quantified check premise.

Every adopted cache needs its own exact source binding, full-record structural identity, original size, uniform row-width and enough-block proofs. The actual finite minor, embedding, transport, threshold, pair-annihilation and classification checks keep their original independent scopes. Record chunking changes the reduction cost of those checks, not their mathematical statements or the search CNF.
