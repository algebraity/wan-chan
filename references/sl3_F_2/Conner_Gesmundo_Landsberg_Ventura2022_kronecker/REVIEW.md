# Skew Coppersmith-Winograd building blocks

Austin Conner, Fulvio Gesmundo, Joseph M. Landsberg, Emanuele Ventura, *Rank and border rank of Kronecker powers of tensors and Strassen's laser method*, Computational Complexity 31, article 1 (2022), DOI 10.1007/s00037-021-00217-y; arXiv:1909.04785v2.

The [version-of-record source](https://link.springer.com/article/10.1007/s00037-021-00217-y) explicitly gives [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) permission. The unmodified attributed [paper.pdf](paper.pdf) is that licensed published version, downloaded on 2026-10-13; it is not a redistributed arXiv file under an assumed license.

Section 2.2, equation (2.5), identifies the skew small Coppersmith-Winograd tensor with a0 wedge (a1 wedge a_{u+1}+...+a_u wedge a_q). For q=4 this is a five-dimensional alternating form consisting of two volumes sharing a line. The paper works over C and its numerical border-rank bounds are not admitted over F2.

This normal form suggests a constructive bracket ansatz: find a four-volume expression with one pair meeting in a line, then seek an ordinary rank8 binary algorithm for that pair and rank5 algorithms for the other volumes. Both feasibility questions remain open in this continuation. The currently archived four-volume bracket expression has all six pair spans of dimension6, so it does not directly realize this plan.

An independently checked local input is `.work/literature_20261013/hook_inputs.json`: it stores all125 coefficients of a wedge b wedge c + a wedge d wedge e, an11-cube expression and a nine-term ordinary expression. Rank8 is deliberately not asserted. Ordinary Koszul flattenings for this exact binary tensor have ranks5,24,36,24,5 for p=0,...,4; the elementary flattening quotients reach only6. These finite calculations are research inputs, not admitted new lower bounds.
