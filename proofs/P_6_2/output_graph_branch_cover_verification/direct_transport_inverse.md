# Actual inverse bases for the direct syndrome transports

The unchanged [direct transport certificate](direct_transports.json) assigns every normalized syndrome vertex an actual five-dimensional binary linear map to its indexed representative. This additive witness supplies an inverse for that same map. It preserves the original source and target indices, columns, point-set equalities, multiplicities and all classification/tree artifacts.

At global normalized-vertex index `i`, let `m_0,...,m_4` be the five columns in the original transport record and let `n_0,...,n_4` be the new inverse columns. Every column must be checked to be an actual five-bit field vector. Let `M,N` be the corresponding linear maps on `F_2^5`. Require both sets of actual basis identities:

\[
N(m_j)=e_j,\qquad M(n_j)=e_j
\qquad(j=0,...,4).
\]

Linearity and the standard coordinate expansion give `NM=MN=id` on every actual syndrome vector. Thus `M` is a genuine linear equivalence with inverse `N`. This is the same basis-identity principle used by the [heavy-shape cover](../heavy_syndrome_shape_cover/proof.md); it does not trust native inversion or a saved nonsingularity flag.

Each new record explicitly includes its global normalized-vertex index. The finite checker must bind that index to the original transport record's five forward columns. Those forward columns continue to be responsible for the actual singleton-set and heavy-multiplicity transport checks, and the original representative index must still refer to the same checked representative code. Merely verifying an inverse for a different matrix at the same array position would not establish this binding.

The complete direct-transport domain consists of the unchanged 71,524 normalized vertices in their fourteen-family order. Every inverse record is required to have the exact corresponding index. Once its two basis identities are accepted, it can be combined with the original record's checked point-set transport to obtain the actual invertible syndrome coordinate change used in the [representative graph transfer](../prefix_refined_output_code_obstruction/representative_code_transport.md).

An exporter may discover inverse columns by enumerating the thirty-two possible points and locating preimages of the five unit vectors. Correctness uses the ten actual basis identities, their index/column bindings and the generic linearity argument. Native reproduction and hashes alone are not premises for the rank lower bound, and the complete finite-cover and failed-tree checks remain separate requirements.
