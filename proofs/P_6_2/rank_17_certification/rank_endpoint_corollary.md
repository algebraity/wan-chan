# Ordinary rank endpoints from the complete code-cover certificate

This corollary is conditional on supplying the complete mathematical
`FinalCodeCover.Certificate` described in the
[full composition proof](../final_code_cover_composition/proof.md). It does
not assert that all concrete finite certificate obligations have already
been discharged.

The composition excludes an exact sixteen-term ordinary coefficient formula
for full degree-less-than-six multiplication over F2. Suppose an arbitrary
exact ordinary formula has length r less than seventeen. Then r is at most
sixteen. Append zero terms to obtain an exact formula of length sixteen,
contradicting the composition. This also covers length zero, repeated or zero
factors, independent first and second covectors, and arbitrary output vectors.
Consequently every exact ordinary coefficient formula has length at least
seventeen, under the stated certificate premise.

The proved coefficient-to-polynomial equivalence identifies coefficient
exactness with reconstruction of the actual full polynomial product for all
inputs of degree less than six. Applying its converse to any genuine product
formula gives the same lower bound. The
[verified seventeen-term witness](../rank_17_upper_bound/proof.md) supplies
the matching coefficient and genuine-polynomial upper formulas independently
of the lower-bound certificate.

The resulting exact-rank specifications consist of an existential
seventeen-term formula and a universal lower bound for every ordinary length
and every pair of independently chosen input-factor families. They retain
the complete certificate premise until a concrete accepted value is supplied;
that final instantiation is required before an unconditional rank release.
