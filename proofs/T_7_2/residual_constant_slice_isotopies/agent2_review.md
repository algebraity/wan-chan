# Independent review of the complete representative reduction

The [full proof](proof.md) and [literal certificate](certificate.json)
give an exact same-length ordinary transport for every one of the
sixty-four actual deformed tensors. The displayed representative lists
cover the parameters zero through sixty-three exactly once. They are a
sufficient list; the proof does not require a classification of all
linear isotopies or require distinct representatives to be inequivalent.

The direction of the third-slot map and the output transpose are
correct. The source basis vector \(h_k(c_z)\) maps to the linear
combination with coefficients \(C_{\ell k}\) in the target third-slot
basis. Pairing against that vector therefore reads the \(k\)-th
coordinate of \(C^{\mathsf T}D_{r(z)}(A a,A b)\). This gives the actual
source tensor, with natural degree \(i+j=k+1\) and the sole additional
coefficient \(z_k[i=0][j=0]\). Both inputs are changed by the same
invertible coordinate map, but their ordinary decomposition
functionals remain independent. The output map is invertible too.
The reverse transport uses \(A^{-1}\) in both input slots and
\(C^{-\mathsf T}\) in the output slot. Neither direction changes the
number of terms; zero and repeated terms and every natural length
remain covered.

The ring derivation has the required unit and trace identities.
Equation \(F(\tau(f))=F(df)\) gives \(d_0=1\); multiplying before
substitution in the three slots by \(d^{-1},d^{-1},d\) preserves the
triple trace. It also preserves the first two actual hyperplanes and
maps the third annihilator parameter to \(\tau(c_zd^{-2})\).
The symmetric reformulation uses maps from \(H(c^3)^3\) to the
original three hyperplanes, with multiplier product one. It identifies
the ordinary tensor with a symmetric restricted form and makes no
inference about symmetric rank or equal decomposition factors.

The independent [read-only verifier](agent2_verify.py) does not import
the construction or original verifier. It reconstructs the actual
tensor by its coefficient rule, applies the saved maps directly,
checks both inverse orders on every word, checks every scalar
coefficient and checks all input pairs. Its
[frozen receipt](agent2_native_review.json) records 16,384 inverse
word equalities, 13,824 scalar coefficient identities and 262,144
actual input-pair identities. No mathematical scope or direction gap
was found. This is native corroboration and a mathematical review;
concrete Lean acceptance remains a separate gate.

Composing this transport with the complete constant-slice extraction
reduces the unrestricted ordinary seventeen-term question for genuine
\(T_7(2)\) to fourteen-term formulas for the ten stated tensors.
No such formula is supplied by this certificate, and no tensor in the
list is excluded by the representative reduction itself.

