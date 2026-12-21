# Proposed exact compression of the capacity and membership certificates

This is a planning memo, not source or a finite run. I read root's complete mathematical review `6d3f97f0a66dd5a4a8d35a9a7f8b98fe03dce09ab46576adc10fb85c8c29e5d1`, bound to README `0ff045afe74f039e81743d9882cd5c6a91268c9c466461ba60f7437bf9c8f227` and CALIBRATION_PLAN `db11e60c20eaf5511af7aba2896ff71958451c0650b1e4deb50da9f4a59969b3`. These files are unchanged. Agent4's complete paper review arrived during drafting and was then fully read: `fcd1c6356209a8a946b8d8618b258d68ad9b3a66469e61b2e6aca66f72dccbf4`, mathematical PASS with all finite obligations pending. Root owns clean code curation; none is implemented or executed here.

## Capacity witnesses are indexed by a domain and a subspace

A certificate for one physical Q and one middle U can cover many supports. Use the fixed literal W basis and deterministic lists of its35 two-spaces and15 three-spaces, each with an explicit full four-coordinate basis and a checked quotient map `p_U:F2^4 -> F2^(4-d)` with kernel exactly U. This universal coordinate arithmetic is not a tensor-symmetry assertion.

For a physical Q of cross dimension j, let the published actual L basis be `l_1,...,l_j`. Form the `(4-d)*6` by j coefficient matrix of `(p_U tensor id)(l_i)`. A record consists of U's index, a row subset and a column subset of the same size t, whose actual square minor is nonsingular. Define `c=d+j-t`. The certificate proves the capacity upper bound `dim U + dim(L intersect U tensor R*) <= c`. It covers exactly those supports S with `popcount(S intersect U)>c`. Neither an exact projected rank nor a matching negative upper-rank claim is needed.

One may take a largest nonsingular minor as a deterministic producer convention, but its maximality is not a reader hypothesis: only its actual entries, equal row/column cardinalities and nonzero determinant are checked. A weaker certified t may cover fewer supports and will simply fail the final complete coverage test if inadequate.

All minimal supports here are distinct. Point capacities never fail: at most one retained vector lies on any nonzero binary point, and rank-one-freeness proves its capacity at least one. Thus only50 middle U values per physical Q are needed. At most1820*50=91,000 minor records suffice, before removing records unused by the cover. Each quotient matrix has at most12 rows and seven columns in these line/hyperplane cases; a16-bit row mask and8-bit column mask suffice. A variable-length record with an8-bit U index therefore uses four raw bytes. Pool records by Q, never by an unverified isomorphism of two different physical cross spaces.

## Universal incidence masks give exact per-support bindings

Represent a middle support as a15-bit word. Enumerate once the complete sorted lists of5005 nine-subsets and1365 eleven-subsets of the fifteen nonzero vectors. For each n, U and relevant threshold c, build the universal support-index bitset

`M[n,U,c] = {s : popcount(S_n[s] intersect U)>c}`.

Construct or verify every bit from those actual support words; a cached opaque bitset or its digest alone is not a proof. These masks depend only on the fixed binary middle coordinate system and n, not on Q, L, a third-factor assignment or an exploratory survivor list. The full combinatorial incidence table can be built by318,500 `(support,U)` occupancy evaluations, since `(5005+1365)*50=318500`, then grouping or cumulatively combining occupancy buckets. It avoids recomputing the same intersection for every Q.

For a domain Q take the bitwise OR of `M[n,U,c]` over its independently checked minor records. Verify that its complement within the exact full support-index range is precisely the serialized surviving support list. This proves every covered support has a positive witness and every remaining support is explicitly passed to the next stage. To expand a canonical per-use binding, assign each covered support to the first record in the domain's ordered pool whose mask contains it. The reader may stream all those assignments and publish their digest/count, while retaining the checked pool plus incidence construction as the proof. No millions-row JSON is necessary.

The desired cover is exact: 2,491,580 total domain/support pairs,834 survivors and2,490,746 covered failures. The OR operation must not hide uncovered supports or use a desired failure count to define coverage. Check the entire complement against the actual834 `(Q,support)` pairs, including both j5 domains with empty complement. Each domain's n is derived from its actual j, not supplied by an unchecked control flag.

Only a few thresholds produce nonempty masks. For a two-space U the support intersection is at most three; a useful certificate therefore has c=two. For a three-space U it is at most seven; at j5, useful possible thresholds are3,4,5,6, and at j7 they are4,5,6 because the quotient has only six rows. This gives at most95 masks for n9 and80 for n11. Their raw byte-aligned storage is at most `95*626+80*171=73150` bytes if published; they can instead be reconstructed by the reader and omitted from the artifact.

## Conservative capacity artifact sizes

The following are upper bounds before any domain-specific pruning. They do not assume that all91,000 minor records will actually be needed.

| Representation | Raw bytes | What must still be checked |
| --- | ---: | --- |
| Positive minor pool, at most91,000 four-byte records | 364,000 | Every actual minor and its U binding |
| Per-Q offset plus count, five bytes for1820 domains | 9,100 | Complete, ordered, nonoverlapping pool ranges |
| All834 survivor support words, two bytes each | 1,668 | Their Q grouping and exact OR-complement equality |
| Optional universal support incidence masks | 73,150 | Every bit from canonical support words |
| Optional one-byte selector for every domain/support pair | 2,491,580 | Selected minor covers that exact support; survivor sentinel agrees |

The preferred form is the minor pool plus offsets/survivors and freshly reconstructed incidence masks: under375KB of certificate-specific binary data, excluding the independently published actual domain/L/R geometry. Base64 for a single such binary section adds roughly one third, so about500KB before small JSON descriptors. Publishing the optional incidence masks raises this by under100KB in base64. The one-byte selector stream is a simple alternative if a consumer requires explicit stored per-support choices, about2.49MB raw or3.32MB base64 in addition to the pool; it is not needed for sound exact bindings.

A fully human-readable integer-record JSON is also reasonable, approximately2–4MB for the capacity pool depending on key repetition and indentation. Avoid one dictionary per failed support: that would add hundreds of megabytes without adding mathematical information. Packing must never replace exact geometry bindings or direct determinant checks. Compression is a storage choice only.

## Membership XOR certificates

For each of the780 proper-image `(Q,B_support)` cases, fix and publish or deterministically reconstruct the SAME original D basis7 and actual Ann(L) basis17. The119-by66 E rows have order `(D_index,AnnL_index)`; the66 variable bits have order `(original H_slot,R_coordinate)`. An output separator ell is a24-bit word, and a nonzero-L witness is one of seven actual L generators with ell=one. A row-XOR mask for each of seven D basis words is a119-bit integer.

Check each mask against the119 actual66-bit E rows, using exact XOR. Its output must equal the complete66-bit coefficient row for `ell(Psi(d_i))`. Packed comparison checks all66 scalar identities, provided both producer and reader enforce widths and reject set bits outside the119-row/66-variable ranges. All5460 masks therefore check360,360 coefficient identities. The coefficient target is reconstructed from actual b, D, ell and the physical R basis; it is not copied from an asserted negative result.

The masks require `5460*15=81900` raw bytes, with one unused high bit in each fifteen-byte record required zero. A single base64 block is109,200 characters, or fixed thirty-hex-digit strings use163,800 hexadecimal characters plus about16KB JSON punctuation. Add2,340 raw bytes for780 separators and780 bytes for generator indices. Domain/support bindings need only a few additional kilobytes. A common exact Ann(L) basis can be pooled per physical Q, but a different basis used by a separate verifier must be explicitly related or the row identities rederived and directly checked.

If D bases are published, each needs77 bits, so ten bytes per support; all834 require8,340 raw bytes. A complete17-vector Ann(L) basis uses51 bytes per physical Q, at most22,950 bytes across the450 surviving Q domains. Their validity, independence and annihilation/spanning dimensions are separate positive checks already required by the main plan. Do not make a certificate smaller by silently trusting a primary pivot routine or a shared negative helper.

## Concerns to retain in the clean source review

- The incidence masks are universal finite combinatorics, not frozen negative outputs. All their bits or an equivalent complete occupancy enumeration must be checked before using them to cover2,490,746 cases.
- One Q/U minor can be shared across many supports only with the exact same actual L and quotient coordinates. The source must reject an incorrect Q index, support ordering, complement mask length or trailing high bits.
- Bounds from a positive minor are one-sided and sufficient. A cached claimed rank, even if correct exploratorily, must not control a coverage threshold unless its positive witness has been checked.
- The covered-support union and834-support complement must be checked as sets. Equal counts or matching stream hashes alone are insufficient.
- A separator nonzero on actual L and seven membership row identities prove a universal proper image; a common first kernel is not required. Do not strengthen this branch to an unsupported classification of all solutions.
- The54 exceptional membership systems still need their full positive59-minors, seven kernel vectors and invertible induced maps. The780 separators do not replace that branch.
- E uses the full six-coordinate R restrictions. Individual original C_H do not descend modulo x. Only a common C gauge acts as zero on D.
- All storage estimates are planning bounds. Neither the proposed witness availability nor the exact counts are newly accepted through this memo. Both paper reviews now pass; full source review, complete clean and separate replays, restored root and later formal/admission gates remain in order.

This compression preserves the proof's positive-minor/positive-equation structure. It requires no new tensor-symmetry reduction or C-assignment enumeration. Both mathematical paper reviews are now complete; implementation remains root's separate next task, subject to its own full source review before any clean gate.
