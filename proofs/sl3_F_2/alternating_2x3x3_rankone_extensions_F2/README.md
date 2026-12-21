# Rank-one extensions of the binary alternating two-by-three pencil

Let T(a,b,c)=det(a,b,c) over F2, with a in span(e1,e2) and b,c in F2^3. Identify first/third products with two-by-three matrices, packing the first row in the low three bits. The middle flattening image is

`K=span(32,4,10)`.

Its three nonzero rank-one matrices are 4,32,36. They span only a two-dimensional space. Consequently T has ordinary tensor rank at least four: a three-term expression would have to span the three-dimensional image K using rank-one matrices lying in K. The four nonzero determinant monomials give an explicit four-term expression, so its rank is exactly four.

There are exactly seven four-dimensional subspaces S containing K. Enumerating the seven nonzero cosets in Mat(2,3)/K gives representatives 1,2,3,16,17,18,19. The dimensions of the spans of their rank-one matrices are respectively 3,4,4,3,3,4,2. Thus precisely the extensions represented by 2,3,18 can be spanned by rank-one matrices. Each has seven nonzero rank-one matrices and twenty-one unordered rank-one bases. Every minimal four-term expression of T yields one of these spaces; all rank-one bases and their unique middle coefficients are checked literally.

For example, representative 2 gives the space with matrix entries (row0,col0) and (row1,col1) zero. Its nonzero rank-one matrices are 2,4,6,8,32,36,40. The functional f(M)=M_(0,1)+M_(1,0) has kernel K inside this S. Its value is one on 2,6,8,40 and zero on 4,32,36.

## Equality through eight original slots

More generally, embed the middle space of T into any finite-dimensional F2 space V. Suppose the same tensor has an eight-slot expression

`T=sum_i b_i tensor p_i`,

where b_i are arbitrary full vectors in V and each p_i is an original first/third product (possibly zero). If span(b_i) has dimension seven, then span(p_i) has dimension exactly four and is one of the three spaces above.

Indeed the middle flattening has rank three. If the pair-product span has dimension p, Sylvester gives 3>=7+p-8, hence p<=4. Ordinary rank four gives p>=4: a basis chosen from the original rank-one products would otherwise produce a shorter ordinary expression by collecting middle coefficients. Equality follows. The actual middle image K in the pair-product space is contained in span(p_i), so the complete seven-extension classification applies. This argument does not assume that the original products are nonzero or distinct.

For any functional f on that four-space with kernel K, the original word kappa_i=f(p_i) is nonzero because the products span the four-space. Applying f to the complete tensor identity gives sum_i kappa_i b_i=0. The full seven-rank middle matrix has one-dimensional kernel, so this word spans its entire kernel. If all original b_i are nonzero, its support has at least two slots; without that extra premise unit words are retained. Both zero pair products and repeated products remain covered.

This is a generic local equality lemma. Applying it to a physical SEM13 configuration requires a separate proof of the original cross restriction, its effective coordinates and full middle rank seven. No such application, complete SEM13 exclusion, production admission or global rank change is asserted here. The classification is over F2 only.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. The finite checker constructs every binary matrix and every extension directly, verifies all sixty-three rank-one bases and their exact four-term tensor reconstructions, and retains the explicit minimum-rank witness. Independent review and Lean formalization are separate gates.
