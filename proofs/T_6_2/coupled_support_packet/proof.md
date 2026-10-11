# Exact twelve-flag coupled-support packet

**Status:** Agent 3 kernel/semantic approved. The closed [Link.lean](../../../lean/T_6_2/coupled_support_packet/Link.lean) theorem proves the exact packet extension, including all eighteen membership clauses per flag and all 792 five-position clauses. See [complete semantics](../../../lean/T_6_2/coupled_support_packet/semantics.md) and the [checked audit](../../../lean/T_6_2/coupled_support_packet/verification.json). The generic subset argument uses symbolic finite-set cardinality, without a large truth-table oracle.

This packet follows the approved selected-term normalizer, whose first mask is alpha_0=32. The [native local-factor restriction](../local_factor_restriction/proof.md) proves that at least eight ordinary formula terms have BOTH first and second low-four-bit restrictions nonzero. Term 0 cannot be among them because 32 modulo 16 is zero. Therefore at least eight of the twelve terms indexed 1,...,12 satisfy the coupled property.

## Exact membership flags

For each of these twelve terms introduce one Boolean flag D_s. Let A_0,...,A_3 and B_0,...,B_3 be that term's actual four low first/second primary bits. Emit two five-literal clauses

(NOT D_s) OR A_0 OR A_1 OR A_2 OR A_3,
(NOT D_s) OR B_0 OR B_1 OR B_2 OR B_3,

and the sixteen three-literal clauses

(NOT A_i) OR (NOT B_j) OR D_s, for every i,j in {0,1,2,3}.

If D_s is true, the first two clauses require at least one true A bit and at least one true B bit. Conversely, if both four-bit groups are nonzero, choose true bits A_i and B_j; their three-literal clause forces D_s true. Thus these eighteen clauses hold if and only if D_s equals the coupled low-four-bit predicate. Every primary assignment has exactly one satisfying extension for this flag. The two input masks stay independent.

## Every five-position subset has a true flag

For every five-element subset of the twelve flags emit their positive disjunction. There are binomial(12,5)=792 such clauses. They hold if and only if at most four flags are false, equivalently at least eight flags are true.

If at least eight are true, only four may be false, so no five-element subset can contain only false flags. Conversely, if five or more flags are false, a five-element subset of the false positions violates its disjunction. This is a symbolic finite-set argument for arbitrary bit assignments, not an 8192-by-792 truth-table computation. The generic checked helper uses existence of a subset with any requested cardinality below the original cardinality and the true/false finite partition.

## Mathematical clause necessity

The full projected-restriction theorem gives a cardinal lower bound eight on the exact first/second mask predicate over all thirteen terms. Since the normalized term 0 has first mask 32, its predicate is false. Splitting the cardinal sum into index 0 and the twelve successor indices therefore gives the same lower bound over the tail. Exact membership identifies the twelve Boolean flags with that predicate, and the preceding symbolic theorem supplies every emitted five-position positive clause.

The complete packet has twelve new auxiliary variables and 12*18+792=1008 clauses. It preserves every labeled ordinary coefficient solution already satisfying alpha_0=32, with a unique assignment to the twelve membership flags. Combined with the independently approved normalizer, every hypothetical ordinary length-thirteen formula has an extension satisfying both packets. No output-vector condition or tensor-rank additivity premise is introduced.
