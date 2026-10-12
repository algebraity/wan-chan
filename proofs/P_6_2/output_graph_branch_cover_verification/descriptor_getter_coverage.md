# Coverage of every descriptor getter index

The descriptor table contains 122,816 records in 480 literal blocks of at most
256 records. Let `check(d)` mean the previously specified local branch-cover
Boolean predicate: intersect the basis, independence, stabilizer and selected
translated-color masks, and check that the resulting survivor mask is contained
in the mask of the listed child candidates. This document concerns transfer of
accepted block predicates to the exact total getter. It adds no search condition.

For each literal block `B`, the checked proposition is
`B.toList.all check = true`. The elementary meaning of list Boolean conjunction
therefore gives `check(d) = true` for every member `d` of that block. If
`r < B.size`, the array element `B[r]` is a member of `B.toList`, and
`B.getD r default = B[r]`. Thus its getter value satisfies the predicate.
If `B.size ≤ r`, the getter returns the default record. The default record has
all scalar fields zero and both arrays empty. Its initial survivor mask is zero:
the bound-zero color mask contains only evaluation words, while the candidate
mask excludes all evaluation words. Hence its survivor mask and child mask are
both zero, and its cover predicate is true as well. These two cases prove the
predicate for every natural offset in every accepted block, including offsets
past the partial last block.

The block dispatcher is the saved balanced comparison tree: its leaves for
`b < 480` are the corresponding named literal blocks, and for `480 ≤ b` it
returns the empty array. A finite proof can split the same comparison intervals,
identify each leaf by its exact natural index and use that block's acceptance
theorem. The empty-array predicate is true by definition. Consequently every
natural block index has an accepted block.

Finally, the public getter is exactly
`getDescriptor(i) = descriptorBlock(i / 256).getD (i % 256) default`.
Apply the preceding two results at `b = i / 256` and `r = i % 256`. This proves
the descriptor cover predicate for every natural `i`. In particular it covers
all 122,816 table entries and every out-of-range getter result. The argument uses
the exact array dispatcher and total getter, rather than an assumption that a
generated enumeration has no omissions. Acceptance of the remaining tree-row
bindings and the generic tree-exclusion theorem are separate premises of the
complete obstruction.
