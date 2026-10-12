# Branch-cover and direct-transport certificate schema

The [metadata](certificate.json) authenticates the unchanged full classification, failed trees, actual inverse-minor table and six-map table, together with the new witnesses and [generic completeness proof](proof.md). These data support verification of that proof's hypotheses. A native pass is not a Lean theorem or a released tensor-rank result.

## Selected color witnesses

[color_witnesses.bin](color_witnesses.bin) starts with the ASCII line `TanukiBranchColorWitnesses1`, including its newline. All subsequent integers are unsigned little-endian values. A four-byte case count is followed by the cases in the original frozen tree order. Each case has a four-byte case index and an eight-byte node count, then exactly that many node records in the original postorder order.

A node record is one byte giving a count, followed by that many one-byte domain masks. These masks are strictly increasing and lie in `0..2^d-1`, where `d` is the depth of the matching original tree node. They constitute the selected set `T` in the completeness proof. The original frozen tree supplies every depth, packed prefix and child edge; the witnesses create none of these facts.

There are 2,431 cases, 4,435,396 nodes and 9,570,023 selected masks. The binary data occupy 14,034,623 bytes. The greatest selected count is thirteen. Witness selection is not a trusted premise: the branch-cover checker recomputes every selected lower-color mask and verifies survivor inclusion into the original child-image set.

The checker constructs `R(v)` directly from the authenticated selected actual minors. For each integer bound `b<6` and each actual packed mask `u`, it constructs the finite bad-color mask `{v:R(v XOR u)>b}`. For larger bounds that mask is empty. It also reconstructs all group images, normalization masks and projected-span exclusions. It intersects these masks and verifies that every remaining candidate has a child. Every saved edge is checked for its exact extended prefix, depth and earlier index. Its stronger checks of stored-prefix independence and color validity are separate corroboration; the generic branch-cover theorem does not need them.

The kernel representation may derive the translated masks using a proved XOR-index permutation instead of checking all memberships separately. A typed literal translation must still agree with the same saved table. It may similarly omit redundant stored-prefix checks while retaining correct branch covers and child bindings.

## Direct syndrome transports

[direct_transports.json](direct_transports.json) binds the frozen classification and contains fourteen family offsets/counts and 71,524 ordered records. Each record has six integers: the global representative case index, then the five basis-image columns of its actual binary syndrome map. Each column lies in `1..31`. Its map on an arbitrary syndrome point is the XOR of the columns selected by that point's five bits.

The record at family offset plus local vertex index maps that exact frozen normalized singleton set to the singleton set of the stated representative case. The case lies in the same family. The map is invertible, preserves the family's doubled-point set, and fixes its distinguished triple point if present. The fourteen offsets/counts are reconstructed from the unchanged classification. Every vertex has exactly one record; no vertex is omitted.

Checking these direct actions discharges transport coverage without requiring a formal disjoint-set or forest traversal algorithm. The original forest and its native reviews remain unchanged. Equality of syndrome-class multiplicities then gives a common permutation of the thirteen code positions, as in the original normalization proof.

An optional literal Lean export has `RawDirectTransport` fields `representative : Nat` and `columns : Array Nat`, an array of length 71,524, a bounded getter and the fourteen literal family offsets/counts. Source comparison must check every representative and all five columns against this JSON. Array size and source binding alone do not prove the matrix or singleton-action meanings.

## Reproduction

Run [verify.py](verify.py) from any working directory. It checks all authenticated source bytes, the saved mathematical code bindings, every direct transport and every selected-color bitset cover. All temporary inputs and compiled executables are placed in the repository's ignored `.work` directory. It uses no solver and imports no matrix-rank discovery routine. `--data-only` checks bindings and direct transports without replaying branch covers; `--direct-lean PATH` additionally compares a literal direct-transport Lean export to the JSON.
