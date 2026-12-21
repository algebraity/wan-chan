# Own-eight active planes avoid the REG/REG central pencil

In the precise P4/H3 mu-one form with B(x)=8, neither active opposite W plane can annihilate the unique central pencil whose two noncentral inputs are both regular. Each active plane retains six choices, hence thirty-six ordered plane pairs. This necessary cut does not exclude own-eight.

All full original factors and the individual B_K lifts remain free. The proof uses the preceding exact compressed middle span D+span(dv), not an assumption that every individual B_K lies there. It introduces no new FLAG/SEM live, optimality, minimum-six, field-extension or solver premise after the stated predecessors.

## Literal actual geometry

Let S=D+span(dv), of dimension four, and let L be its full input annihilator. Then dim(L)=4 and L intersect W=span(x): D's kernel inside W is span(x) and dv annihilates W.

There is exactly one central two-plane E=span(x,u) whose other two nonzero inputs u,z=x+u both have rank-six contractions. Their full radicals equal E, since each radical has dimension two and contains the independent commuting inputs x and u. Therefore

    rank(M_u restricted to L)=rank(M_z restricted to L)=3.

The source reconstructs all seven central pencils at each of the twenty-eight SEM centers, identifies the unique REG/REG pencil, and checks both full radicals literally. For every one of the fifteen physical dv choices it constructs L with x as the first basis vector. For each regular input it stores three independent actual full outputs and a positive three-by-three coordinate minor. All 840 lower-rank certificates are positive minors.

## First active-plane kernel

Suppose E is the kernel inside W of the active A_K restriction plane P. On E_A times L_B times V_C, all K terms vanish in first mode. Both original B_R coefficients vanish on L because they lie in S. The selected H coefficients B_H1=b+dv and B_H2=b vanish on L as well. The remaining H0 has first factor u0 in N, so vanishes on E contained in W.

Only the five original I terms remain. Every A_I column evaluates one at x. Thus their evaluations at u and z=x+u are complementary bits. Their active supports partition the five original slots, so the sum of the two represented matrix ranks is at most five. The actual restricted matrices have rank sum six by the positive minors, a contradiction. Zero or repeated original factors can only lower those represented ranks.

## Third active-plane kernel

Suppose instead E is the kernel of the active C_K restriction plane Q. On V_A times L_B times E_C, K vanishes in third mode, both R middle factors vanish on L, and the H1/H2 middle factors vanish as before. The I0 third factor is u0 in N and vanishes on E.

Only the four original P slots and the single H0 slot remain. Their third factors all evaluate one at x. Their u,z evaluations therefore partition those five slots, again giving a rank sum at most five against the actual sum six. The two rank-three lower bounds are unchanged by exchanging the full opposite modes because the actual slice matrices are symmetric.

Neither active plane can have the REG/REG kernel. The source records the exact six retained physical D-section planes at each center and all thirty-six ordered remaining pairs. It does not identify the two planes or constrain their full N lifts.

## Reproduction and scope

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Own freeze and ordinary replay pass. The complete finite support includes all twenty-eight centers, fifteen dv values each, 840 positive three-minors and all thirty-two arbitrary paired five-slot support words. Every displayed rank bound follows from the original product support; no compression that changes the global number of terms is performed.

Independent review passed in 0.638 seconds: audit `1b6c49721602ce5a22b0f93f8f47326296379e823cb285cd5b4a0e8127fffdac`, receipt `1af1297f1f72e9a3d7c8a51f4559efaa20113f8af00430adf0534ba6d9c4e928`. The separate checker rebuilt all 196 pencils, 420 full kernels, 840 positive three-minors and 32 support partitions while preserving the primary files. Lean composition is pending. This package alone leaves the other thirty-six plane pairs and the general point-seven problem open. The certified global interval remains18--19.
