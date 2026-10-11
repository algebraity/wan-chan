# A square-zero difference between two minimal unit contractions

**Status:** Complete analytical proof; pending Agent 3 kernel/semantic approval.

Let A=F_2[x]/(x^6). Suppose an ordinary formula has exactly six active first terms at each of two unit inputs a and a+z, where z^2=0. Then

#{s : alpha_s(z)=1} >= 2 rank(L_z).

The second forms and output vectors are unrestricted. More generally the same argument holds in an n-dimensional commutative binary algebra with these active counts exactly n.

Normalize the two contraction matrices by multiplying their outputs by a^-1. They become I and I+N, with N=L_(a^-1 z). Then N^2=0, and rankN=rankL_z since unit multiplication is invertible. Terms whose first form is zero on both a and z vanish throughout this two-dimensional restriction. Group the others by their evaluations on (a,z): (1,0), (0,1), and (1,1). Let their rank-one matrix sums be A0, B, and C, with counts p,b,c respectively. The two contractions are

I=A0+C, I+N=A0+B, N=B+C.

The active counts say p+c=p+b=n, hence b=c and p=n-c. Each matrix has rank at most its term count. The invertibility of I and I+N forces equality throughout the rank-sum inequalities: rankA0=p and rankB=rankC=c. Moreover the images of A0 and C are complementary, and their sum is the identity. Therefore C is the projection onto U=imC=kerA0, and dimU=c.

Put Q=(I+N)^-1 B. The identity I=(I+N)^-1 A0+Q likewise writes I as the sum of two maps of complementary ranks p,c. Thus Q is a projection, with image ker((I+N)^-1 A0)=kerA0=U. In particular V=kerQ direct-sum U. Since B=(I+N)Q,

N=(I+N)Q+C.

For v in kerQ this gives Nv=Cv in U. Put W=N(kerQ)=C(kerQ), a subspace of U. From N^2=0, N vanishes on W. Thus the restriction of N to U has rank at most dimU-dimW. Because V=kerQ direct-sum U, the whole image of N is the sum of W and N(U), so

rankN <= dimW + rank(N restricted to U) <= dimU=c.

Finally the z-active terms are exactly those of types (0,1) and (1,1), so their count is b+c=2c>=2rankN=2rankL_z, proving the claim.

For truncated T6 every z in the ideal (x^3) is square-zero. Thus a first-form code with all unit-input weights six must have weight at least six at every radical input of valuation three, at least four at valuation four, and at least two at valuation five. This stronger constraint uses exact minimal-unit contractions; it is not asserted when either unit weight is larger than six. The kernel-of-top-coefficient H5 restriction has unit weights six in the special complementary-pair subclass described privately; the same conditional result applies there.
