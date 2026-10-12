# Montgomery (2005): source of the published upper bound

Peter L. Montgomery, *Five, Six, and Seven-Term Karatsuba-Like Formulae*, IEEE Transactions on Computers 54(3), pp. 362–369, March 2005. Primary publisher identifier: [DOI 10.1109/TC.2005.49](https://doi.org/10.1109/TC.2005.49), [IEEE article 1388200](https://ieeexplore.ieee.org/document/1388200).

[Wang's current primary theorem/table](https://arxiv.org/html/2603.07280v11) cites this paper for full P_6(2) upper 17. The publisher endpoint currently returns a JavaScript verification page, and the full paper body was not retrieved during this review. No claim about a particular Montgomery algorithm's coefficients or their equality to the author-certificate witness is made here.

No license allowing repository redistribution was established, so no PDF is retained publicly. The independently reproducible 17-term coefficient witness is instead available in the separately licensed [Wang certificate](../wang_2026/cert_full_q02_n06.pb.txt), unconstrained entry 546. Its eventual Lean check can establish the upper bound directly without using either paper as a correctness premise.

The separate repository [literal upper witness](../../../proofs/P_6_2/rank_17_upper_bound/proof.md) now has a [checked genuine-polynomial Lean proof](../../../lean/P_6_2/rank_17_upper_bound/semantics.md). This establishes ordinary upper seventeen directly. The targeted publisher recheck still yielded no inspectable full paper body; no unsupported claim that these coefficients are Montgomery's specific algorithm is added.
