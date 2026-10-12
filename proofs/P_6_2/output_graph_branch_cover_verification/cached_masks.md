# Exact cached spans and stabilizers in a branch-cover certificate

This is an additive verification theorem for the unchanged [selected-color branch problem](proof.md). It permits cached masks and pooled transitions to replace redundant reconstruction at every node. It changes neither the necessary embedding predicate nor any search constraint. A concrete use must check every lookup, transition, child binding and local survivor inclusion described below.

Use packed words (v\in\{0,\ldots,2047\}), actual quotient words (\pi(v)=\lfloor v/8\rfloor\in\{0,\ldots,255\}), the authenticated lower colors (R(v)), and the six checked linear maps (g). A node (n) has depth (d<8), ordered earlier images (a_0,\ldots,a_{d-1}), and selected test indices (T\subseteq\{0,\ldots,2^d-1\}). For an earlier-domain mask (q), let

\[
A_n(q)=\mathop{\mathrm{xor}}_{i<d,\ q_i=1}a_i.
\]

The projected prefix span and its pointwise stabilizer are

\[
H_n=\{\pi(A_n(q)):0\leq q<2^d\},\qquad
G_n=\{g:g(a_i)=a_i\text{ for all }i<d\}.
\]

These definitions do not require an independent prefix. For an empty prefix, (H_n=\{0\}) and (G_n) contains all six maps.

## The two exact recurrences

Suppose a checked edge with candidate (v) leads to a node (m) of depth (d+1), keeps every previous image, and appends (v) at position (d). Write (p=\pi(v)). Partition the child domain masks according to their new bit. Linearity of the actual quotient gives

\[
\boxed{H_m=H_n\cup(H_n+p).}
\]

Indeed masks with the new bit zero give exactly (H_n). Every mask with the new bit one is uniquely (2^d+q) with (q<2^d), and its actual image is (v+A_n(q)), whose quotient is (p+\pi(A_n(q))). This proves both inclusions even when (p\in H_n), in which case the union is unchanged.

An element fixes the child prefix exactly when it fixes the old prefix and also fixes the appended image. Therefore

\[
\boxed{G_m=G_n\cap\operatorname{Fix}(v),\qquad
\operatorname{Fix}(v)=\{g:g(v)=v\}.}
\]

No group multiplication is needed for this recurrence; the already checked action supplies the fixed-point meanings. The group and lower-color axioms are required separately for the global orbit normalization.

Represent (H_n) by a natural mask (h_n) whose bit at quotient (q<256) is its membership. Represent (G_n) by a six-bit mask (s_n). Let `translate256(p,h)` have membership at (q) equal to membership of `h` at (q\mathbin{\mathrm{xor}}p), and let `fixMask(v)` have bit (g) equal to the truth of (g(v)=v). The exact mask recurrences are

\[
h_m=h_n\mathbin{\mathrm{OR}}\operatorname{translate256}(p,h_n),\qquad
s_m=s_n\mathbin{\mathrm{AND}}\operatorname{fixMask}(v).
\]

The translated mask represents (H_n+p), because (q\in H_n+p\) exactly when (q+p\in H_n). The [natural-mask membership lemmas](bit_masks.md) justify OR, AND and XOR translation. A 256-word translation can use the corresponding eight-bit half-block masks, or a proved restriction of the eleven-bit translation; either implementation must have the stated membership meaning.

At an empty root, the correct masks are `h=1` and `s=63`. The former has only bit zero set; the latter has all six group bits set. Higher unused bits need not enter the logical invariant, provided each subsequent mask operation is proved to have its stated membership at the finite relevant indices.

## Pooling removes repeated validation

A finite pool may store each distinct projected-span mask once, with its expanded dependency mask on packed words. Nodes store a bounded pool index and their stabilizer mask. Uniqueness of pool entries is an efficiency choice, not a correctness premise. The expanded mask `fiber(h)` must satisfy

\[
\operatorname{bit}(\operatorname{fiber}(h),v)
=\operatorname{bit}(h,\lfloor v/8\rfloor)
\quad(0\leq v<2048).
\]

Thus all eight prefix-bit choices above an excluded quotient are removed, precisely as required by projected independence.

The pool may also contain a finite transition table. A transition row names a parent pool entry, a quotient (p<256), and a child pool entry, and is authenticated by the displayed projected-span recurrence. That equality need be checked only once for each saved transition row. For each edge, the checker must then establish that its referenced transition row has the node's actual parent pool index, quotient `candidate/8`, and the actual child's pool index. A successful transition lookup alone, without these three matching fields, would not establish the edge's recurrence. The stabilizer AND recurrence is likewise checked against the actual parent, candidate and child, or supplied through a separately authenticated lookup with the same meanings.

The complete proof needs no assertion that the pool contains every possible subspace or every conceivable transition. It needs the checked entries used by every saved edge. The root's indexed pool entry must have mask one. Every used index and candidate must lie in its authenticated finite range.

## A generic way to authenticate fiber expansion

The fiber relation can be proved once for an efficient dilation function instead of checking 2,048 memberships separately for every pool entry. Clip an arbitrary natural mask to its low 256 bits. For (l=128,64,32,16,8,4,2,1), set

\[
x\leftarrow\bigl(x\mathbin{\mathrm{OR}}(x\ll7l)\bigr)\mathbin{\mathrm{AND}}K_l,
\]

where (K_l) has bit (v) equal to one exactly when (v<2048) and (v\bmod(8l)<l).

After the stage with parameter (l), the original bit at (q<256) is at

\[
f_l(q)=8l\lfloor q/l\rfloor+(q\bmod l),
\]

and all other bits are zero. The initial clipped mask has this property with (l=256). To prove one step, write (q=2la+r) with (r<2l). If (r<l), its old bit at (16la+r) survives unshifted. The shifted copy at (16la+7l+r) is removed by (K_l). If (r=l+t) with (t<l), the old bit is removed, while its shifted copy survives at (16la+8l+t). These are exactly (f_l(q)) in the two cases. Distinct source bits have distinct resulting positions; the mask also removes positions outside 2,048. This proves the invariant by induction through the eight stages.

At the end (l=1), the result (D(h)) has bit (8q) equal to the original bit (q), with every other bit zero. Set

\[
\operatorname{fiber}(h)=D(h)\mathbin{\mathrm{OR}}(D(h)\ll1)
\mathbin{\mathrm{OR}}\cdots\mathbin{\mathrm{OR}}(D(h)\ll7).
\]

For each (v<2048), the only contributing shift is (v\bmod8), and its source is (8\lfloor v/8\rfloor). This proves the fiber membership relation. Literal (K_l) masks and their index meanings still require authentication, and a concrete optimized implementation must be equated to this proved construction. The argument is a finite-mask identity, not a trusted exporter computation.

## The cached survivor mask has the typed local meaning

Suppose the node's two caches are exact. Its survivor mask intersects:

1. The authenticated basis-color mask for (v\notin E) and (R(v)\leq w(2^d)).
2. The complement of its pool entry's expanded dependency mask.
3. The masks (\{v:v\leq g(v)\}) for exactly those (g) whose cached stabilizer bits are one.
4. For every selected (q\in T), the translated color mask with membership (R(A_n(q)\mathbin{\mathrm{xor}}v)\leq w(2^d+q)).

All comparison and color masks have their authenticated actual packed meanings. The dependency mask and exact projected-span cache make item 2 precisely the `independent` condition of typed `Survives`. The exact stabilizer cache makes item 3 precisely its `stabilizer` condition. The other items are its `outside`, `basis_color` and selected `colors` conditions. Exact XOR-to-field addition and packed-prefix decoding supply the same (A_n(q)) as the typed node. Consequently every typed survivor belongs to the computed mask; with exact selected-test scopes these descriptions agree.

Let the saved child-image mask contain every edge's actual candidate. A checked equality `survivor AND childImages = survivor` therefore gives a saved edge for every typed survivor. Checking that edge's earlier child index, next depth and exact extended packed prefix supplies its typed `ChildBinding`. Extra edges and repeated candidates remain harmless. Every selected index must be in the earlier-domain scope, and the packed extension must decode the old prefix and the new candidate exactly; these are explicit side conditions, not consequences of mask inclusion alone.

## Conditional strong induction carries cache correctness

Root initialization and edge recurrences guarantee exact caches along root paths. They need not make an arbitrary unreachable row's caches exact. The correct generic interface is therefore conditional local coverage: when a node's cached masks have the actual prefix-span and stabilizer meanings, every typed survivor has a correct earlier child whose caches have those same meanings.

For every node index (i), prove by strong induction that there is no normalized necessary embedding matching that node together with both exact-cache invariants. Suppose such an embedding existed. Its actual next image is a typed survivor by the [generic local theorem](proof.md). Cache exactness converts it to membership in the computed survivor mask, so the checked inclusion supplies a correct earlier child. The actual child binding preserves the matching prefix. Both displayed recurrences propagate the two exact-cache invariants to that child. The same embedding and those invariants contradict the induction hypothesis.

Every node depth is less than eight. At depth seven a survivor would require a correct child of depth eight, which is impossible under that global side condition. This is the terminal contradiction within the same induction, not an external failure flag. The explicitly initialized depth-zero root has both exact invariants and matches every embedding vacuously. It therefore excludes every normalized embedding; the already verified global orbit-normalization theorem then excludes every necessary embedding.

This proof requires no reachability scan, unique-parent assertion, reconstruction of every node's full span, or validation of unreachable caches. It does require every referenced edge's exact earlier-child and cache-transition bindings, every pool/fiber/normalization/color mask meaning, and acceptance of all concrete rows. A generic conditional theorem without that final finite acceptance does not establish the complete obstruction or an ordinary rank result.
