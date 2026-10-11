# Algebras to study using WAN-CHAN

| Priority | Problem | Definition | Tensor format | Published rank interval | Assessment |
| ---: | --- | --- | --- | --- | --- |
| 1 | \(C_6(2)\) | Cyclic convolution algebra \(\mathbb F_2[x]/(x^6-1)\) | \(6\times6\times6\) | 11–12 | Excellent first target |
| 2 | \(T_6(2)\) | Truncated polynomial algebra \(\mathbb F_2[x]/(x^6)\) | \(6\times6\times6\) | 13–14 | Excellent first target |
| 3 | \(P_6(3)\) | Full product of degree-at-most-5 polynomials over \(\mathbb F_3\) (output degree at most 10) | \(6\times6\times11\) | 14–15 | Strong, though larger output |
| 4 | \(P_6(2)\) | Full product of degree-at-most-5 polynomials over \(\mathbb F_2\) (output degree at most 10) | \(6\times6\times11\) | 16–17 | Strong binary target |
| 5 | \(T_7(2)\) | Truncated polynomial algebra \(\mathbb F_2[x]/(x^7)\) | \(7\times7\times7\) | 16–18 | Natural extension |
| 6 | \(C_7(3)\) | Cyclic convolution algebra \(\mathbb F_3[x]/(x^7-1)\) | \(7\times7\times7\) | 13–16 | Useful ternary problem |
| 7 | \(C_8(2)\) | Cyclic convolution algebra \(\mathbb F_2[x]/(x^8-1)\cong\mathbb F_2[t]/(t^8)\) | \(8\times8\times8\) | 19–22 | More ambitious |
| 8 | \(\mathfrak{sl}_3(\mathbb F_2)\) | Trace-zero \(3\times3\) matrices over \(\mathbb F_2\), with Lie bracket \([X,Y]=XY-YX\) | \(8\times8\times8\) | Not located for specified field | More ambitious |
| 9 | \(C_6(3)\) | Cyclic convolution algebra \(\mathbb F_3[x]/(x^6-1)\) | \(6\times6\times6\) | 12–14 | Small ternary cyclic target |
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

### General definitions

For a prime power \\(q\\) and a positive integer \\(n\\):

Cyclic convolution algebra:

\\[ C_n(q)=\mathbb F_q[x]/(x^n-1). \\]

Multiplication is ordinary polynomial multiplication followed by reduction modulo \\(x^n-1\\).

Truncated polynomial algebra:

\\[ T_n(q)=\mathbb F_q[x]/(x^n). \\]

Multiplication is ordinary polynomial multiplication with all terms of degree at least \\(n\\) discarded.

Full polynomial multiplication:

\\[ P_n(q): \mathbb F_q[x]\_{\<n}\times\mathbb F_q[x]\_{\<n} \longrightarrow\mathbb F_q[x]\_{<2n-1}, \\]

\\[ (f,g)\longmapsto fg, \\]

where \\(\mathbb F_q[x]\_{\<m}\\) denotes the vector space of polynomials of degree strictly less than \\(m\\).

Note: Unlike \\(C_n(q)\\) and \\(T_n(q)\\), \\(P_n(q)\\) is a bilinear map rather than multiplication in an \\(n\\)-dimensional algebra, because its output space is larger. All seven problems nevertheless have well-defined multiplication tensors and tensor ranks.

### Sources and cautions

- [Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, arXiv:2603.07280v11, Appendix A, Tables 4–6](https://arxiv.org/html/2603.07280v11). The 26-term bound for $T_9(2)$ and $T_9(3)$ is supplied by the integral decomposition printed below Table 6.
- [Jean-Guillaume Dumas, Stefano Lia, and John Sheekey, *Computational Explorations on Semifields*, arXiv:2602.09577v1, §3.1, Table 1](https://arxiv.org/html/2602.09577).
- [Sextonion structure tensor, Proposition 8.1, *On Linear Spaces of Matrices of Bounded Rank*](https://link.springer.com/article/10.1007/s00029-026-01137-x). This source identifies the sextonion tensor; it does **not** establish a specific rank interval over $\mathbb F_2$ or $\mathbb F_3$.
- [Kashif Bari, *On the Structure Tensor of* $\mathfrak{sl}_n$ (2022)](https://doi.org/10.1016/j.laa.2022.08.012). Its published $\mathfrak{sl}_3$ bounds are over $\mathbb C$, not the $\mathbb F_2$ entry above.

**Avoid duplicate targets:** $C_8(2)\cong T_8(2)$, and $C_9(3)\cong T_9(3)$.

**User-reported progress (not independently audited here):** WAN-CHAN has reported $R(C_6(2))=12$ and $R(T_6(2))=14$. Their older published gaps remain in this planning table for provenance.

**Definition of sextonions:** In Zorn coordinates $(a,u,v,b)$ for the split octonions, $S_6(q)$ consists of $u=(u_1,u_2,0)$, $v=(v_1,0,v_3)$ with $a,b,u_1,u_2,v_1,v_3\in\mathbb F_q$. This is closed under Zorn multiplication, giving a six-dimensional algebra.



