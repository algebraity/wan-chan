# Complete twelve-way symmetry cover of the physical code orientation branch

The two classified triangle-free codes each require only two selected
weight-six code inputs for a complete symmetry cover. All physical
weight-six inputs in the selected actual branch lie in one of three
actual tensor-automorphism orbits, represented by5,6,25. Therefore the
full physical GL8 branch from
[triangle_free_code_gl8_query](../triangle_free_code_gl8_query/README.md)
is covered by twelve cases, fixing

    M x0 = s,

where x0 is one of5,6,25 and s is one of the two listed code inputs.
All other GL8 and opposite-factor choices remain free. These are
complete symmetry splits, not an assumption that a particular
physical direction is tight.

## Explicit code coordinate automorphisms

For the19-word class, inputs1 and6 suffice: input1 covers itself and
input6 covers the other eighteen weight-six inputs. For the20-word
class, inputs1 and4 suffice, covering four and sixteen inputs respectively.
For every weight-six input y, `data.json` records an invertible linear
code-input map H_y and a permutation pi_y of the eighteen coordinates.
The identities

    pi_y(codeword(z)) = codeword(H_y z) for all256 inputs z,
    H_y y = s

are checked directly. This proves the asserted coverage regardless of
how the permutations were discovered. These maps preserve all codeword
weights. Only explicit certificate identities are used in the proof.

## Explicit physical tensor automorphisms

In an actual query's selected family, every weight-six physical input
has actual contraction rank six because all rank-four directions have
family weight at least seven. It is not one of the24 plane65 points,
whose checked family weights are at least eight. The remaining182
rank-six physical directions have explicit actual automorphisms phi_x
sending a representative x0 in{5,6,25} to x. Their orbit counts are
84,42,56 respectively. The complete table and inverse indices are
checked against the actual512 tensor coefficients.

## Coverage of a complete oriented decomposition

Take any actual decomposition covered by the base query, and choose
a weight-six physical input x, which exists because its classified
code has nineteen or twenty such inputs. Write its selected code
identification as M, and put y=Mx. Choose a certified code map H_y
sending y to s, and a certified physical map phi_x sending x0 to x.

Pull back all three factor families along phi_x. The actual tensor is
preserved. Then apply the simultaneous whole-term permutation pi_y
from the code automorphism. This also preserves the tensor sum, gives
canonical first-column order again, and changes its selected code map
to

    M' = H_y M phi_x.

Now M'x0=H_y Mx=s, as required. The rank-four selected-family guard is
preserved: physical tensor automorphisms preserve contraction ranks,
and coordinate permutations preserve factor weights. The two opposite
families remain unrestricted. There is still no whole-term lex order.

Conversely every split query is a restriction of its base conditional
query. Thus twelve verified negatives, with full semantic/formal
coverage, can close exactly the same selected-family high-rank-four
branch as the two unsplit queries. They do not imply unrestricted rank
nineteen on their own.

The finite witness checker, exact code and physical maps, and all input
source hashes are in `verify.py`, `data.json` and `verification.json`.
Formal composition and any solver execution remain Agent3/Agent1 work.
