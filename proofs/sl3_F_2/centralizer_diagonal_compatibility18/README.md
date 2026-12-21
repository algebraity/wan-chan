# Diagonal-symmetry obstruction to the fixed centralizer 13-plus-5 ansatz

This result excludes a specified family of structured length-18 constructions. It makes no claim about unrestricted rank-18 decompositions. All arithmetic is over F2.

Let V=sl3(F2), represented in the project's eight trace coordinates, and let τ be its alternating symmetric trilinear trace tensor. Write x=e0 and W=span(e0,e1,e5,e6), the four-dimensional flag centralizer used by the construction. The bilinear form M(v,y)=τ(v,x,y) has rank 4. A fixed rank-13 algorithm for τ restricted to W in its first mode has opposite covectors β_t,γ_t vanishing on x, for 1≤t≤13. Its first covectors α_t have prescribed restrictions to W; their values on e2,e3,e4,e7 remain free.

The ansatz adds exactly five terms p_s⊗b_s⊗c_s, where every p_s vanishes on W and b_s(x)=c_s(x)=1. Suppose, toward a contradiction, that these eighteen terms reproduce τ on the entire V³.

## Forced common difference of the five added pairs

Let P be the 8-by-5 matrix with columns p_s. Because all thirteen fixed opposite covectors vanish at x, alternation τ(v,x,x)=0 gives Σ_s p_s=0. Contraction at x in the second mode gives

M(v,y)=Σ_s p_s(v)c_s(y),

and contraction in the third mode gives the same equality with b_s(y). Since rank M=4, rank P≥4. Its columns lie in the four-dimensional annihilator of W, so rank P=4. Its one-dimensional kernel therefore consists of zero and the all-ones vector, already in the kernel by Σ_s p_s=0.

Subtract the two contraction equations. For every coordinate y, the vector (b_s(y)+c_s(y))_s lies in ker P. Consequently there is a single covector δ, independent of s, such that b_s+c_s=δ for all five s. Also δ(x)=0 because b_s(x)=c_s(x)=1.

## Necessary linear equations

Alternation in the opposite arguments requires τ(v,y,y)=0. The five added terms contribute

Σ_s p_s(v)b_s(y)c_s(y)
 = Σ_s p_s(v)(c_s(y)+δ(y))c_s(y)
 = (1+δ(y))Σ_s p_s(v)c_s(y)
 = (1+δ(y))M(v,y).

The middle equality uses u²=u for u∈F2. Thus every proposed completion necessarily satisfies

Σ_(t=1)^13 α_t(v)β_t(y)γ_t(y) + M(v,y)δ(y) = M(v,y).   (1)

For v in {e2,e3,e4,e7}, there are 52 unknown first-factor extension coordinates α_t(v). Since δ(x)=0, δ has seven unknown coordinates. Equation (1) is linear in these 59 unknown bits. It is quadratic as a function of the seven coordinates of y modulo span(x), so it can be encoded using seven diagonal monomials and 21 off-diagonal monomials for each of four v, giving 112 equations. The certificate verifier does not need polynomial coefficient reconstruction: it checks a sparse sum of actual evaluation equations (1).

## Exact certificate and scope

`certificate.json` contains the original rank-13 centralizer algorithm and the 256 tensor-preserving flip variants already used by the glue search. For each algorithm it lists selected evaluation pairs (v=e_i,y). The verifier independently checks:

1. The fixed algorithm reproduces all 196 coefficients of the actual restriction τ|W, using the supplied quotient lift; its two opposite covectors vanish at x.
2. The matrix M has rank 4, by exhaustive binary row-span cardinality.
3. The sum of the selected equation left sides has zero coefficient for each of the 52 unknown α coordinates and each of the seven unknown δ coordinates.
4. The sum of the selected right sides is one.

These checks give the impossible equation 0=1. Every one of the 257 algorithms is excluded, using between four and 24 actual evaluation equations. Gaussian elimination was used only to discover the sparse sums; verifying them requires no solver, elimination certificate or assumption of Gaussian completeness.

The actual bracket tensor is reconstructed in `verify.py` from packed 3-by-3 matrix multiplication and trace. The verifier also checks a genuine five-term synthetic control obtained from five columns p_s spanning the annihilator of W with sole dependence Σp_s=0, opposite pairs sharing δ, and direct evaluation of the displayed five-term diagonal identity. A successful identity in that control ensures that the forced-common-difference calculation is checked on an actual completion-shaped object.

This is a necessary filter for new rank-13 centralizer algorithms before attempting the same five-term gluing construction. It neither excludes other numbers of flag-annihilating terms nor algorithms with different opposite lifts or first-factor restrictions. The binary squaring identity in the diagonal calculation is field-specific; this proof does not automatically extend to the algebraic closure.

Formal verification is pending. No global CDCL premise is admitted by this result.
