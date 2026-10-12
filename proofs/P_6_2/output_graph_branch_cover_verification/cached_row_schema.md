# Bundled literal rows for the cached branch checker

This is an additive data layout for the [descriptor authentication proof](descriptor_authentication.md) and [cached-mask induction](cached_masks.md). It changes no candidate condition and supplies no independent rank bound. The original postorder trees, selected-color witnesses, representative codes and their verification records remain unchanged.

Each case supplies its exact node count, root index, 256 ordered weights, 256 original domain points and thirteen profile rows. The root is the last node. Node indices and child indices are local to that case. The interpretation of these weight and domain arrays must be obtained from the actual checked representative syndrome/kernel data, rather than from their agreement with a native input file.

The raw branch node has four fields, in this order:

1. `depth : Nat`.
2. `packedPrefix : Nat`, with image number `j` in bits `11*j,...,11*j+10`.
3. `selectedTests : Array Nat`.
4. `children : Array (Nat × Nat)`, whose entries are `(candidate, childIndex)`.

A bundled cached row has five fields, in this order:

1. `node : RawBranchNode`.
2. `spanIndex : Nat`.
3. `stabilizerMask : Nat`.
4. `transitionRefs : Array Nat`, in the exact child-edge order.
5. `descriptorRef : Nat`.

The mathematical node contains the finite set represented by `selectedTests`. The array may be reordered from the original selected-color certificate, provided its set is unchanged. In the exported rows its order agrees exactly with the descriptor's actual `(prefixSum(q), weight(2^depth+q))` query order. Every ordered query, child candidate and transition reference is still individually authenticated as specified by the descriptor proof.

Literal arrays are divided into blocks of at most 64 rows, and source modules contain at most 32 such blocks. A balanced dispatcher selects the block containing a requested local index. Within that block the offset is the index modulo 64. The bundle getter defaults outside the stated case size; such defaults have no theorem meaning. The checker requires each referenced index to be in the stated size before using its interpretation. The five ordinary lookup functions are projections from the same bundle getter. Thus these functions cannot silently select rows from different cases or orderings.

## Checked local meanings

For every in-range row, the Boolean row predicate must establish:

* `depth < 8` and `packedPrefix < 2^(11*depth)`.
* The span, stabilizer, descriptor and transition indices are in their respective checked tables.
* Every selected test is below `2^depth`.
* The descriptor has precisely this row's span index, stabilizer mask and basis bound `weight(2^depth)`.
* Its query array is precisely the ordered array reconstructed from this row's actual prefix, selected tests and ordered weights.
* Its child-candidate array is precisely the first-coordinate projection of this row's actual child edges.
* Its transition-reference array has precisely the child-edge length.

For each edge `(v,j)` in child position `k`, the edge predicate additionally establishes `v < 2048`, `j < i`, and `j` below the case node count. It checks the child's depth is the parent's depth plus one and its packed prefix is

\[
\operatorname{prefix}(i)\mathbin{\mathrm{OR}}
\bigl(v\ll 11\operatorname{depth}(i)\bigr).
\]

The parent's prefix bound ensures that this inserts exactly one new eleven-bit image without changing any earlier image. The child's own checked bound excludes extra later coordinates. The transition reference must name exactly the triple `(parentSpanIndex, v/8, childSpanIndex)` in the checked transition table. The child's stabilizer must equal the parent's stabilizer bitwise intersected with the checked fixed-map mask of `v`.

The root is checked to have depth zero, packed prefix zero, projected span pool entry `{0}` and stabilizer mask containing all six maps. These facts initialize the conditional path invariant. The checked transition and fixed-map identities then propagate its actual span and stabilizer meanings along every followed edge. No assertion about parent pointers, unique indegrees or reachability of every stored node is required.

## Completeness consequence

Suppose the checked representative case admitted a normalized actual embedding. Its first eight basis images define a candidate at every node on its followed path. The root invariants hold. At a path node, the [descriptor proof](descriptor_authentication.md) turns the embedding's true selected-color inequalities into descriptor survivor membership. The descriptor's checked mask inclusion and exact child-array binding supply an earlier child with that image. The edge checks preserve the actual extended prefix and conditional invariants.

Strong induction on the local postorder index excludes such a path: every successor is an earlier node, while depths are strictly increased and every stored depth is below eight. In particular, a depth-seven node could not supply the required valid depth-eight child. This is exactly the previously proved conditional branch-cover argument, with the bundled projections providing its authenticated lookup functions.

The block partition is an evaluation choice. Its correctness rests on all literal local predicates, exact indexing and the generic conditional argument being accepted. Native concatenation and byte hashes help reproduce these data bindings; neither replaces the kernel's checks or the representative-code semantics. A tensor-rank conclusion also requires the separate exhaustive syndrome coverage, actual color-minor and six-map normalization bridges.
