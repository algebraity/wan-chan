# Necessary monomial column weights in all three ordinary T6 slots

**Status:** Agent 3 kernel/semantic approved for arbitrary ordinary formulas in all three slots. See [Weights.lean](../../../lean/T_6_2/monomial_slot_weights/Weights.lean), [complete semantics](../../../lean/T_6_2/monomial_slot_weights/semantics.md), and the [checked audit](../../../lean/T_6_2/monomial_slot_weights/verification.json).

For every ordinary formula of any length r for A=F_2[x]/(x^6), with independent first and second coefficient covectors u_s,v_s and output coefficient vectors w_s, the following eighteen inequalities are necessary:

| Column index i or k | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Number of ones in first column u_s(i) | >=6 | >=5 | >=4 | >=3 | >=2 | >=1 |
| Number of ones in second column v_s(i) | >=6 | >=5 | >=4 | >=3 | >=2 | >=1 |
| Number of ones in output column w_s(k) | >=1 | >=2 | >=3 | >=4 | >=5 | >=6 |

Zero and repeated summands are allowed. There is no symmetric-factor condition.

## First input and explicit identity minors

For a=x^i, multiplication sends x^j to x^(i+j) when i+j<6 and otherwise to zero. In output rows i,...,5 and right-input columns 0,...,5-i its square submatrix is the identity of size 6-i. Thus that submatrix has the identity as its explicit inverse. The approved [minor principle](../contraction_rank_constraints/proof.md) gives rank(M_(x^i))>=6-i. The same proof's actual first-input contraction inequality then gives

6-i <= #{s : u_s(i)=1}.

No general polynomial valuation formula is required: these are six explicit identity minors of the actual truncated multiplication matrices.

## Second input

The target tensor T(i,j,k)=[i+j=k] is symmetric in its two input indices. Exchanging the entire first and second covector families therefore preserves every ordinary coefficient identity. Applying the first-input result to the exchanged formula gives the second-input row of the table. This swaps independent families; it does not assert they were equal.

## Output-to-input involution

Define R(i)=5-i on indices 0,...,5. For any ordinary coefficient solution put

u'_s(i)=w_s(R(i)), v'_s(j)=v_s(j), w'_s(k)=u_s(R(k)).

The coefficient sum at (i,j,k) for these transformed families, by commutativity of F_2 multiplication, is the original sum at (R(k),j,R(i)). Its target is

T(R(k),j,R(i))=[(5-k)+j=5-i]=[i+j=k]=T(i,j,k).

This identity uses integer equality, with no modular reduction. Thus the transformed families give a valid ordinary coefficient solution for the same truncated product. The map is an involution since R(R(i))=i, and it permits arbitrary field vectors in all three slots.

Applying the first-input monomial inequality at i=5-k gives

k+1 <= #{s : w_s(k)=1},

which proves the output row of the table. Equivalently, the output slice at k has its (k+1)-dimensional invertible antidiagonal block, but the checked involution supplies the precise bridge from the existing first-input proof.

These constraints are necessary for every labeled coefficient solution, so they may be added to a continuing search under the approved clause semantics without any reindexing or existence-normalization proviso. They are compatible with the separate selected-term normalization; they do not justify setting any particular output top bit to one.
