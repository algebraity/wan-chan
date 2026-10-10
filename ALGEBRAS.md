| Priority | Problem      | Definition                                                                                                                | Tensor format          | Published rank interval | Assessment                   |
| -------- | ------------ | ------------------------------------------------------------------------------------------------------------------------- | ---------------------- | ----------------------- | ---------------------------- |
| 1        | \\(C_6(2)\\) | Cyclic convolution algebra \\(\mathbb F_2[x]/(x^6-1)\\)                                                                   | \\(6\times6\times6\\)  | 11–12                   | Excellent first target       |
| 2        | \\(T_6(2)\\) | Truncated polynomial algebra \\(\mathbb F_2[x]/(x^6)\\)                                                                   | \\(6\times6\times6\\)  | 13–14                   | Excellent first target       |
| 3        | \\(P_6(3)\\) | Full multiplication of polynomials of degree at most 5 over \\(\mathbb F_3\\), producing polynomials of degree at most 10 | \\(6\times6\times11\\) | 14–15                   | Strong, though larger output |
| 4        | \\(P_6(2)\\) | Full multiplication of polynomials of degree at most 5 over \\(\mathbb F_2\\), producing polynomials of degree at most 10 | \\(6\times6\times11\\) | 16–17                   | Strong binary target         |
| 5        | \\(T_7(2)\\) | Truncated polynomial algebra \\(\mathbb F_2[x]/(x^7)\\)                                                                   | \\(7\times7\times7\\)  | 16–18                   | Natural extension            |
| 6        | \\(C_7(3)\\) | Cyclic convolution algebra \\(\mathbb F_3[x]/(x^7-1)\\)                                                                   | \\(7\times7\times7\\)  | 13–16                   | Useful ternary problem       |
| 7        | \\(C_8(2)\\) | Cyclic convolution algebra \\(\mathbb F_2[x]/(x^8-1)\\), isomorphic to \\(\mathbb F_2[t]/(t^8)\\)                         | \\(8\times8\times8\\)  | 19–22                   | More ambitious               |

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
