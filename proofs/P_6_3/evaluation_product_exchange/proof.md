# Direct one-term exchange for an evaluation product

Status: complete analytic lemma and finite four-step construction; pending Lean and Boolean closure. This supplies a simpler formal route to the already independently reviewed [four-evaluation normalization](../four_evaluation_product_normalization/proof.md), avoiding a global rank-one basis construction.

Let an exact ordinary formula over F3 have product matrices R_s=u_s⊗v_s and outputs c_s. Let η be an actual linear output functional whose contraction of the target is a specified nonzero rank-one matrix Q=p⊗q. Put λ_s=η(c_s). Exactness gives Q=Σ_s λ_s R_s.

Choose a position i with λ_i≠0 and put t=λ_i^(-1). Replace just its product factors by p,q and define new outputs

c'_i=t c_i,
c'_s=c_s−λ_s t c_i for s≠i.

For each output coordinate the new formula equals the old one. Indeed

Q·(t c_i)+Σ_(s≠i) R_s·(c_s−λ_s t c_i)
 =Σ_(s≠i) R_s·c_s+(tQ−Σ_(s≠i) tλ_s R_s)·c_i
 =Σ_(s≠i) R_s·c_s+R_i·c_i,

because Q=Σ_s λ_s R_s and tλ_i=1. The displayed products are matrix entries multiplied by output coordinates, so the identity is precisely the actual coefficientExact identity, independently at all 396 coordinates. The new factors p,q are independently permitted ordinary factors; no symmetric formula premise is imposed on the other terms.

The new evaluation row is canonical: η(c'_i)=tλ_i=1 and, for s≠i, η(c'_s)=λ_s−λ_s tλ_i=0. This is field subtraction over F3; its characteristic-two analogue using plus would be incorrect.

Suppose a previously selected set J of positions has fixed product matrices Q_j and canonical output evaluation rows η_j(c_s)=[s=j]. If i∉J then every previous η_j(c_i)=0. The exchange therefore preserves every previous evaluation row: both scaling c_i and subtracting its multiples elsewhere leave those evaluations unchanged. It also preserves every previous selected product matrix, since only product position i is replaced.

To guarantee such an unselected i exists, suppose the new matrix Q is outside span{Q_j:j∈J}. If λ_s were zero at every s∉J, exactness would express Q=Σ_(j∈J)λ_j Q_j, a contradiction. Thus a nonzero coefficient outside J exists. After the exchange, move this complete selected triple to the next designated index by a whole-triple swap that fixes J. All earlier selected products and evaluation rows are preserved.

Apply this lemma successively to Q_0,Q_infinity,Q_1,Q_2 and their output evaluation functionals, using their explicitly proved independence. Initially J is empty; at each later step independence gives the required outside-span premise. After four steps and placement at indices 0,1,2,3, the four evaluation rows and selected input pairs have exactly the form in the reviewed normalization proof. The only changes to the product list are the four individual rank-one replacements and complete-triple swaps. No basis extraction, finrank enumeration or minimality theorem is required.

Zero terms cause no problem. After the four exchanges, any unselected term with zero first factor, zero second factor or zero output can be replaced by the zero-output term (e5,e5,0). It contributes zero before and after. Its output evaluations were already all zero unless it had a zero input factor with an arbitrary output; in that latter case its canonical evaluation rows force all four evaluations zero because it is unselected. Setting the output to zero preserves those rows. No selected term is replaced, because every selected output has one evaluation equal to one and its selected input factors are nonzero. This gives a formula with nonzero first and second input factors everywhere without asserting nonzero outputs.

Finally independently scalar normalize all input pairs with output compensation. The four selected pairs are chosen already normalized, including twice v_2 in both slots, whose matrix is unchanged since 2²=1. Every unselected output has zero evaluation under all four η_j, and rescaling preserves that property. Sort the ten complete unselected triples fixing indices 0,...,3; exactness and all common unselected predicates persist. The same construction with only the first two exchanges supplies the two-extreme normalization and twelve-term suffix sorting.

For formalization, the core helper needs only finite-sum splitting at a distinguished index, the coefficientExact→output-contraction identity, linearity of outputEval, and nonzero scalar inversion. A placement helper is an ordinary complete-triple permutation. The exact source and Boolean extension should retain this conditional statement until all premises and generated arithmetic gates are checked.
