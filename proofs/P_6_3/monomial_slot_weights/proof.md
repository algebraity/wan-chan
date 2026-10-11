# Monomial coefficient support bounds for ordinary P6(3)

**Status:** Complete analytic contraction proof; pending Agent3 kernel
and exact ternary support-flag approval. No packet is approved here.

The target is full multiplication of degree<6 polynomials over F3 into
degree<11 outputs. Its actual coefficient tensor is T(i,j,k)=[i+j=k]
for0<=i,j<=5,0<=k<=10. An ordinary formula has arbitrary independent
scalar covectors alpha_s,beta_s and actual output vectors c_s.

## Twelve input-coordinate counts

For each input coordinate i=0,...,5, contracting by x^i is injective and
has a shifted6x6 identity minor in output rows i,...,i+5. The argument in
[nonzero_input_contraction_weights](../nonzero_input_contraction_weights/proof.md)
therefore gives

#{s:alpha_s(i)!=0}>=6,
#{s:beta_s(i)!=0}>=6.

Both families have constant minimum6, including the degree-five inputs.
They are not the decreasing6-i counts of a truncated quotient.

## Eleven output-coordinate counts

Contracting by the actual output functional which extracts coefficientk
gives the6x6 matrix H_k(i,j)=[i+j=k]. Its only nonzero entries lie on that
anti-diagonal. There are

q_k=min(k+1,11-k,6)

such entries, in distinct rows and columns. For k<=5 select both input
index intervals0,...,k; for k>=5 select both intervals k-5,...,5. In
either case the q_k by q_k selected submatrix is the reverse permutation
matrix, hence invertible over F3. All other rows/columns contain zeros,
so its rank is exactly q_k.

The actual ordinary output contraction is

H_k=sum_s c_s(k) alpha_s beta_s^T.

Deleting terms with c_s(k)=0 and factoring through the remaining positions
gives rank(H_k)<=#{s:c_s(k)!=0}. Thus the output minima, in degree order,
are[1,2,3,4,5,6,5,4,3,2,1]. This is a direct output-functional matrix
argument; a six-dimensional input/output slot permutation is not available
for the6x6x11 tensor and is not assumed.

## Boolean boundary and cardinal clauses

Each coordinate flag must mean that its actual F3 coefficient is nonzero,
so either1 or2. In a valid one-hot ternary encoding this is the OR of its
value1/value2 atoms, with an exact definition if a separate flag is used.
Activity is not the value1 atom alone.

Among fourteen labeled terms a minimumq is equivalent to every subset
of size15-q containing a true flag. Thus all23 elementary count families
are necessary at any exact fourteen-slot solution. Zero and repeated
terms are counted by positions. Agent3 must supply exact field/flag and
subset-extension closure, and root owns the actual Boolean representation
and numerical allocation. None of these counts by itself proves a
fourteen-term formula impossible.
