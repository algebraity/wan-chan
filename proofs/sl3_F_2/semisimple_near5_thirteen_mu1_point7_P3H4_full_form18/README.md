# Full coordinates for the point-seven P3/H4 branch

In the precise mu-one near-five SEM13 setup with C(x)=7 and active opposite radical ranks `(A,B)=(1,2)`, the preceding support theorem leaves P3/H4. The four full A_H columns lie in a two-plane in N=Ann(W). That plane is **exactly the span of the two outside C columns missing from P**. Consequently its full coordinates are fixed by the outside B frame, leaving only three unordered A_H multiset choices per frame.

This package supplies the complete outside-I and H parameterization with every full lift retained. It is a necessary normal form, not an exclusion or a full algorithm. All nine G terms and their remaining actual tensor equations are untouched. The certified global interval remains18–19.

## The full H plane is fixed

Let I be the original source A point-five support and P its size-three outside kernel. Put L=I minus P, so |L|=2. Let H=support(C_J(x)), |H|=4, and G=J minus H. The earlier point-seven reduction gives full A_H rank two, A_H|W=0, selected B_H radical rank two and full B_H rank four. Its surviving A_H multiplicity type is(2,1,1).

The five full B_I columns span N with unique relation P. Thus the two B_L columns form a basis of a complement to span(B_P). Source A=x gives the actual matrix identity

`M_x=sum_I C_i tensor B_i`.

Its five C_I columns have rank five: their span contains N and has the nonzero common P radical line evaluating one at x. In particular the two C_L columns are independent in N.

Subtract the C=x slice to obtain

`D=sum_P (C_i+A_i) tensor B_i + sum_L C_i tensor B_i`.

Apply the two physical inputs dual to the two B_L basis classes modulo span(B_P). Each resulting column is its corresponding C_L column and lies in im(D)=span(A_H). Both spaces have dimension two. Hence

**`span(full A_H)=span(full C_L)`**.

This equality is in the original full8-dimensional covector space, not a projected identification.

## All outside frames, with no mode normalization

At the actual canonical x=64, W=[1,4,64,128], enumerate every three-element circuit in N. There are35. Pick two unordered B_L columns independent modulo that circuit plane; each circuit has48 such choices. This gives1680 original outside frames, retained separately.

Sort the missing columns as b0,b1 and the circuit as b2,b3,b4, where b4=b2+b3. The basis b0,b1,b2,b3 determines unique full actual dual columns u0,u1,u2,u3 with

`M_x=sum_(j=0..3) u_j tensor b_j`.

Their span is N. The fixed H plane is S=span(u0,u1). Choose any nonzero repeated vector u in S (three choices), and choose v as the smaller of the two other nonzero vectors. After whole-term sorting H its A columns are

`A_H=[v,v+u,u,u]`.

No physical GL4 or GL2 normalization is made. An abstract change between the two bases of S below only expands an already fixed matrix in the same full physical vectors. Actual simultaneous tensor-preserving maps cover all28 SEM inputs and retain all covector coordinates bijectively.

## Complete outside and H formulas

The I order is `[L0,L1,P0,P1,P2]`, the H order is `[H0,H1,H2,H3]`. Choose c,e0,e1 arbitrarily with value one at x, d arbitrarily in Ann(x), and four binary values lambda20,lambda21,lambda30,lambda31. Then

`C_I=[u0,u1,c+u2,c+u3,c]`,

`A_L0=e0`, `A_L1=e1`, `A_P2=c+d`,

`A_P0=C_P0+d+lambda20*u0+lambda21*u1`,

`A_P1=C_P1+d+lambda30*u0+lambda31*u1`.

The actual full defect is

`D=u0 tensor delta0 + u1 tensor delta1`,

where

`delta0=b0+lambda20*b2+lambda30*b3`,

`delta1=b1+lambda21*b2+lambda31*b3`.

These vectors are independent modulo span(b2,b3), so the full defect has rank exactly two for every four-bit lambda value. Express that same actual matrix in the selected H basis as

`D=u tensor du + v tensor dv`.

Choose two full covectors b,b' with independent radical restrictions beta,gamma. Require only that beta(x),gamma(x) are not both zero. There are168 ordered nonzero radical basis choices and four independent N-lift bits in each full b,b'. Every original such pair is retained. Put

`B_H=[dv+du+b+b',du+b+b',b,b']`.

Their radical restrictions are `[beta+gamma,beta+gamma,beta,gamma]`. The actual H plane therefore has rank two, does not annihilate x, and its x-evaluation has weight two or three, as required by the predecessor theorem.

All four C_H columns remain arbitrary full point-one covectors, retaining28 independent bits. Every full A_G,C_G remains in Ann(x), and all original selected B_G coordinates remain free until their actual equations are imposed.

For fixed outside frame, repeated vector and ordered(beta,gamma), the displayed I/H data have68 free bits: c7+d7+e0/e1(14)+lambda4+b/b' lifts8+C_H28. This count excludes G and excludes the still necessary tensor equations. It does not claim68 coordinates parameterize full algorithms.

## Full converse

The A=x slice uniquely gives C_L0=u0, C_L1=u1, C_P0+C_P2=u2, C_P1+C_P2=u3. Thus c=C_P2 is the entire free common C lift. The missing A_L0,A_L1 do not enter the C=x slice and are independent point-one e0,e1.

The full defect image equals S. Compare its coefficients at the independent b2,b3 directions after the two missing-column directions are fixed. This determines the four lambda values and forces exactly the displayed A_P formulas, with d=A_P2+C_P2 arbitrary in Ann(x). No additional A_P coordinate is lost.

Finally the four H A columns imply coefficient equations

`B_H1+B_H2+B_H3=du`, `B_H0+B_H1=dv`.

Taking b=B_H2 and b'=B_H3 gives the displayed full H solution. Their two radical restrictions must be independent because the actual H radical rank is two, and cannot both annihilate x by the earlier support theorem. This retains every original full H factor. The exchanges of the two identical A_H slots are harmless whole-term permutations; keeping all168 ordered(beta,gamma) choices only duplicates some permissible descriptions.

## Exact verification and limits

The verifier reconstructs all1680 full frames, all5040 frame/repeated-vector geometries and all168 ordered radical choices. For each geometry it expands both full actual x-slice identities as ordinary polynomials in34 independent raw coordinates for c,d,b,b',lambda. Every nonconstant coefficient cancels, and the constant is the actual8-by8 M_x. These expressions retain all full factor lifts and use no Boolean square reduction or negative rank oracle.

The further40320 varied partial controls check both full matrix slices, active full ranks5/6, active radical ranks1/2, full A_H rank two and full B_H rank four. They are explicitly partial matrix controls. The e0/e1 and C_H freedoms are justified by their fixed point evaluations; they do not enter either tested x-slice matrix beyond those evaluations. All28 actual input maps are independently checked on14336 tensor coefficients and inverse identities.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py`.

Data SHA256: `39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8`.
Verifier SHA256: `b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a`.

Initial freezing and ordinary JSON replay pass in5.093/5.164 seconds. Independent full review passes in8.917 seconds, audit `031dc41aaf3aa0d44b7ccbd686b10d3d5786644aae7f5d31773c434c5dd5c90e`, receipt `c8538cf7f967d6f9b4dd23864d97907fc6a1d990037daa9603f88b366c28828e`. Lean composition is pending. No existing mathematical artifact or positive local control is modified. The remaining P3/H4 completion branch and exact global rank are open.
