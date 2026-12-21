# Algebras to study using WAN-CHAN

This is a list of 30 algebras that will be used both as a test of WAN-CHAN and as a primary research objective for the pipeline. Progress will be reported in the [README](README.md) file as it is made.

| Priority | Problem | Definition | Tensor format | Published rank interval | Assessment |
| ---: | --- | --- | --- | --- | --- |
| 1 | \(C_6(2)\) | Cyclic convolution algebra \(\mathbb F_2[x]/(x^6-1)\) | \(6\times6\times6\) | 11–12 | Excellent first target |
| 2 | \(T_6(2)\) | Truncated polynomial algebra \(\mathbb F_2[x]/(x^6)\) | \(6\times6\times6\) | 13–14 | Excellent first target |
| 3 | \(P_6(3)\) | Full product of degree-at-most-5 polynomials over \(\mathbb F_3\) (output degree at most 10) | \(6\times6\times11\) | 14–15 | Strong, though larger output |
| 4 | \(P_6(2)\) | Full product of degree-at-most-5 polynomials over \(\mathbb F_2\) (output degree at most 10) | \(6\times6\times11\) | 16–17 | Strong binary target |
| 5 | \(T_7(2)\) | Truncated polynomial algebra \(\mathbb F_2[x]/(x^7)\) | \(7\times7\times7\) | 16–18 | Natural extension |
| 6 | \(C_7(3)\) | Cyclic convolution algebra \(\mathbb F_3[x]/(x^7-1)\) | \(7\times7\times7\) | 13–16 | Useful ternary problem |
| 7 | \(C_8(2)\) | Cyclic convolution algebra \(\mathbb F_2[x]/(x^8-1)\cong\mathbb F_2[t]/(t^8)\) | \(8\times8\times8\) | 19–22 | More ambitious |
| 8 | \(\mathfrak{sl}_3(\mathbb F_2)\) | Trace-zero \(3\times3\) matrices over \(\mathbb F_2\), with Lie bracket \([X,Y]=XY-YX\) | \(8\times8\times8\) | Not located for specified field | Local study certified 18–19. See the wind-down record in research checkouts with this study. |
| 9 | \(C_6(3)\) | Cyclic convolution algebra \(\mathbb F_3[x]/(x^6-1)\) | \(6\times6\times6\) | 10 ([Wang, Table 5](https://arxiv.org/html/2603.07280v11)) | Exact rank known |
| 10 | \(T_6(3)\) | Truncated polynomial algebra \(\mathbb F_3[x]/(x^6)\) | \(6\times6\times6\) | 12–14 | Small ternary local algebra |
| 11 | \(T_7(3)\) | Truncated polynomial algebra \(\mathbb F_3[x]/(x^7)\) | \(7\times7\times7\) | 14–18 | Moderate ternary extension |
| 12 | \(T_8(3)\) | Truncated polynomial algebra \(\mathbb F_3[x]/(x^8)\) | \(8\times8\times8\) | 17–22 | Larger ternary restriction problem |
| 13 | \(T_9(2)\) | Truncated polynomial algebra \(\mathbb F_2[x]/(x^9)\) | \(9\times9\times9\) | 21–26 | Challenging; improved 26-term upper bound |
| 14 | \(T_9(3)\) | Truncated polynomial algebra \(\mathbb F_3[x]/(x^9)\cong\mathbb F_3[x]/(x^9-1)\) | \(9\times9\times9\) | 19–26 | Also covers cyclic $C_9(3)$ |
| 15 | \(C_{10}(2)\) | Cyclic convolution algebra \(\mathbb F_2[x]/(x^{10}-1)\) | \(10\times10\times10\) | 22–27 | Challenging cyclic target |
| 16 | \(T_{10}(2)\) | Truncated polynomial algebra \(\mathbb F_2[x]/(x^{10})\) | \(10\times10\times10\) | 24–31 | High-complexity stretch target |
| 17 | \(\mathbb F_{3^6}/\mathbb F_3\) | Six-dimensional field-extension algebra \(\mathbb F_{729}\) over its base field \(\mathbb F_3\) | \(6\times6\times6\) | 12–15 | Coding-theory benchmark; comparatively small |
| 18 | \(\mathbb F_{2^7}/\mathbb F_2\) | Seven-dimensional field-extension algebra \(\mathbb F_{128}\) over \(\mathbb F_2\) | \(7\times7\times7\) | 18–22 | Strong binary field target |
| 19 | \(S_6(2)\) | Sextonion subalgebra of split octonions over \(\mathbb F_2\): Zorn vectors \(u=(u_1,u_2,0)\), \(v=(v_1,0,v_3)\) | \(6\times6\times6\) | Not located for specified field | Structural pilot; published rank interval not located |
| 20 | \(S_6(3)\) | Sextonion subalgebra of split octonions over \(\mathbb F_3\): Zorn vectors \(u=(u_1,u_2,0)\), \(v=(v_1,0,v_3)\) | \(6\times6\times6\) | Not located for specified field | Structural pilot; published rank interval not located |
| 21 | \(\mathbb S_{3^5}^{(7)}\) | Five-dimensional commutative semifield over \(\mathbb F_3\), isotopy class #7 in the order-243 classification used by Dumas–Lia–Sheekey | \(5\times5\times5\) | 11–12 ([source](https://arxiv.org/html/2602.09577)) | Distinct nonassociative division algebra; one-unit gap |
| 22 | \(\mathbb F_{2^8}/\mathbb F_2\) | Eight-dimensional finite-field extension algebra \(\mathbb F_{256}\) over \(\mathbb F_2\) | \(8\times8\times8\) | 20–24 ([source](https://arxiv.org/html/2602.09577)) | Coding-theoretic constraints; characteristic-two extension |
| 23 | \(M_3(\mathbb F_3)\) | Full associative algebra of \(3\times3\) matrices over \(\mathbb F_3\), with ordinary matrix multiplication | \(9\times9\times9\) | 19–23 ([sources](https://arxiv.org/html/2603.07280v11)) | Noncommutative simple algebra; ambitious |
| 24 | \(\langle3,3,4\rangle_{\mathbb F_2}\) | Bilinear multiplication \(M_{3,3}(\mathbb F_2)\times M_{3,4}(\mathbb F_2)\to M_{3,4}(\mathbb F_2)\) | \(9\times12\times12\) | 25–29 ([source](https://arxiv.org/html/2603.07280v11)) | Rectangular matrix multiplication; substantial stretch target |
| 25 | \(U_3L_3(2)\) | Product \( (A,B)\mapsto AB\) of upper-triangular and lower-triangular \(3\times3\) matrices over \(\mathbb F_2\) | \(6\times6\times9\) | 9–13 (9 via flattening; 13 [published UB](https://arxiv.org/html/2511.10786)) | Structured noncommutative bilinear map |
| 26 | \(K_3M_3(3)\) | Product of a skew-symmetric \(3\times3\) matrix and an unrestricted \(3\times3\) matrix over \(\mathbb F_3\) | \(3\times9\times9\) | 9–14 (9 via flattening; 14 [published UB](https://arxiv.org/html/2511.10786)) | Low-dimensional input; asymmetric structured product |
| 27 | \(\mathrm{Sym}_3^2(3)\) | Product of two symmetric \(3\times3\) matrices over \(\mathbb F_3\), taking values in all of \(M_3(\mathbb F_3)\) | \(6\times6\times9\) | 9–14 (9 via flattening; 14 [published UB](https://arxiv.org/html/2511.10786)) | Structured product; noncommutative output |
| 28 | \(\mathbb F_2[D_8]\) | Modular group algebra of the dihedral group \(D_8=\langle r,s\mid r^4=s^2=1,\ srs=r^{-1}\rangle\) of order eight | \(8\times8\times8\) | 15–32 (general [LB](https://doi.org/10.1007/PL00001605); derived UB) | Noncommutative modular group algebra; wide provisional gap |
| 29 | \(\Lambda(\mathbb F_3^3)\) | Eight-dimensional exterior (Grassmann) algebra on three generators, with \(e_i^2=0\) and \(e_ie_j=-e_je_i\) | \(8\times8\times8\) | 15–27 (general [LB](https://doi.org/10.1007/PL00001605); monomial UB) | Graded anticommutative algebra; wide provisional gap |
| 30 | \(B_3(2)\) | Multivariate local algebra \(\mathbb F_2[e_1,e_2,e_3]/(e_1^2,e_2^2,e_3^2)\) | \(8\times8\times8\) | 15–24 (general [LB](https://doi.org/10.1007/PL00001605); tensor-product UB) | Three-generator square-zero algebra; symmetry-rich |

### General definitions

For a prime power \(q\) and a positive integer \(n\):

Cyclic convolution algebra:

\[ C_n(q)=\mathbb F_q[x]/(x^n-1). \]

Multiplication is ordinary polynomial multiplication followed by reduction modulo \(x^n-1\).

Truncated polynomial algebra:

\[ T_n(q)=\mathbb F_q[x]/(x^n). \]

Multiplication is ordinary polynomial multiplication with all terms of degree at least \(n\) discarded.

Full polynomial multiplication:

\[ P_n(q): \mathbb F_q[x]_{<n}\times\mathbb F_q[x]_{<n} \longrightarrow\mathbb F_q[x]_{<2n-1}, \]

\[ (f,g)\longmapsto fg, \]

where \(\mathbb F_q[x]_{<m}\) denotes the vector space of polynomials of degree strictly less than \(m\).

Note: Unlike \(C_n(q)\) and \(T_n(q)\), \(P_n(q)\) is a bilinear map rather than multiplication in an \(n\)-dimensional algebra, because its output space is larger. All seven problems nevertheless have well-defined multiplication tensors and tensor ranks.

### Sources

- [Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, arXiv:2603.07280v11, Appendix A, Tables 4–6](https://arxiv.org/html/2603.07280v11). The 26-term bound for $T_9(2)$ and $T_9(3)$ is supplied by the integral decomposition printed below Table 6.
- [Jean-Guillaume Dumas, Stefano Lia, and John Sheekey, *Computational Explorations on Semifields*, arXiv:2602.09577v1, §3.1, Table 1](https://arxiv.org/html/2602.09577).
- [Sextonion structure tensor, Proposition 8.1, *On Linear Spaces of Matrices of Bounded Rank*](https://link.springer.com/article/10.1007/s00029-026-01137-x). This source identifies the sextonion tensor; it does **not** establish a specific rank interval over $\mathbb F_2$ or $\mathbb F_3$.
- [Kashif Bari, *On the Structure Tensor of* $\mathfrak{sl}_n$ (2022)](https://doi.org/10.1016/j.laa.2022.08.012). Its published $\mathfrak{sl}_3$ bounds are over $\mathbb C$, not the $\mathbb F_2$ entry above.

**Avoid duplicate targets:** $C_8(2)\cong T_8(2)$, and $C_9(3)\cong T_9(3)$.

**Definition of sextonions:** In Zorn coordinates $(a,u,v,b)$ for the split octonions, $S_6(q)$ consists of $u=(u_1,u_2,0)$, $v=(v_1,0,v_3)$ with $a,b,u_1,u_2,v_1,v_3\in\mathbb F_q$. This is closed under Zorn multiplication, giving a six-dimensional algebra.
