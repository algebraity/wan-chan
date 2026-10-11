# Conditional output-image constraints at minimal unit contractions

**Status:** Complete elementary analytic proof; pending Agent3 field and
Boolean-semantic approval. It uses the now approved bilateral formula
shape and the actual ordinary multiplication tensor. No packet is
supplied or approved.

Let H=span(1,x,x²,x³,x⁴) in A=F2[x]/x^6. In a bilaterally normalized
length13 formula, term0=(32,1,32), term1=(1,32,32), and the eleven residual
terms at indices2,...,12 compute H x H -> A. Their first and second
covectors are arbitrary independent five-bit forms.

Fix a unit a in H, so a0=1 and a5=0, and put

I_a={s=2,...,12:alpha_s(a)=1}, t_a=|I_a|.

The actual contraction M_a:H->A, b->ab, is injective because multiplication
by a unit on A is invertible. Its image aH has dimension5. The residual
formula gives

M_a(b)=sum_(s in I_a) beta_s(b)c_s.

Its image is contained in C_a=span{c_s:s in I_a}. Therefore

5=dim(im M_a)<=dim(C_a)<=t_a,

including formulas with arbitrary zero or repeated factors.

## Every active output lies in the actual image when t_a=5

If t_a=5, the displayed inequalities force dim(C_a)=5. Since aH is a
five-dimensional subspace of C_a, they are equal. Thus c_s belongs to aH
for every active residual index s.

Let lambda extract coefficient5, and define the actual output functional
psi_a(c)=lambda(a^-1 c). Multiplication by a^-1 maps aH back onto H, and
H=ker(lambda), so c belongs to aH if and only if psi_a(c)=0. Consequently

t_a=5 and alpha_s(a)=1 imply psi_a(c_s)=0

for every residual index s. The inverse is taken in A, not in T5; its
coefficient5 may be nonzero even though a5=0.

Equivalently, if both alpha_s(a)=1 and psi_a(c_s)=1 at a residual index,
then t_a>=6. In the full formula the canonical term0 is inactive at a,
while canonical term1 is active, so its full first-contraction weight is
t_a+1. Hence

alpha_s(a)=1 and psi_a(c_s)=1 imply
#{q=0,...,12:alpha_q(a)=1}>=7.

This is a necessary conditional constraint on every full formula in the
bilateral shape, strengthening the ordinary unit-contraction lower count6
when this termwise obstruction occurs. It does not claim all unit weights
are at least7.

## Second input

Commutativity applies the same image argument with a fixed unit b in H
in the second input. The two canonical terms exchange their active roles:
term0 has beta=1 and is active; term1 has beta=32 and is inactive. Thus

beta_s(b)=1 and psi_b(c_s)=1 imply
#{q=0,...,12:beta_q(b)=1}>=7

for residual indices s. No equality of alpha and beta is used.

## Concrete functional masks

For each of the16 unit masks a in {1,3,...,31}, let u=a^-1 in A. Then the
coordinate mask of psi_a is reversal of the six-bit u, because
lambda(uc)=sum_(i=0)^5 u_(5-i)c_i. Every such psi has top coefficient1.

These sixteen masks are exactly the rank4 top-active output-contraction
masks in the earlier
[residual Hankel calculation](../bilateral_output_contraction_weights/proof.md).
Indeed the actual residual contraction H_(psi_a) has left-kernel vector
a: for every b in H its scalar value psi_a(ab)=lambda(b)=0. That vector
is nonzero, so the rank is at most4, and the universally invertible bottom
4x4 block gives rank at least4. Conversely every top-active rank4 Hankel
matrix has a one-dimensional kernel. Its kernel vector has constant
coefficient1: if its constant coefficient were0, the bottom4x4 block
would force all four remaining coordinates zero. Thus its unique kernel
vector is a unit in H, recovering psi_a. This is an actual bijection,
not a guessed relation between masks.

## Boolean boundary

The already approved all63 evaluation bits can express alpha_s(a),
beta_s(a), and psi_a(c_s) with no new parity variables. A future packet
would need an exact conditional cardinality bridge for the count at
least7, together with the image/minimality field theorem above. For a
fixed residual s, one direct expansion emits, for every six-element
subset J of the other ten residual positions,

NOT alpha_s(a) OR NOT psi_a(c_s) OR
OR_(q in J) alpha_q(a).

If both antecedents are true, these clauses mean the other ten positions
contain at least5 true first evaluations, hence t_a>=6. There are
C(10,6)=210 such clauses per(a,s), with the analogous second family.
Their total would be large, so this document recommends no particular
packet size or encoding; a symbolic threshold extension could be more
compact. Root owns numbering and chooses which formally approved
constraints to apply. No claim here depends on hypothetical Boolean
clauses before that exact bridge is proved.
