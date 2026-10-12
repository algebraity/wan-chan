# Exact adjacent-list evaluation of singleton ordering

Let an array a have length N, and let key be the singleton word of a record.
The original `strictBlockCheck` tests each `(record,i)` in
`a.toList.zipIdx`. If i+1<N, it requires `key(record)<key(a[i+1]!)`;
otherwise it returns true. An equivalent recursive Boolean check on a list
requires each consecutive pair x,y to satisfy `key(x)<key(y)` and then checks
the list starting at y. The empty and one-element lists both return true.

For any list L, induction on its length shows that the recursive check returns
true exactly when every consecutive pair at indices i,i+1 is strictly
increasing. The empty and one-element cases have no pairs. For x::y::rest,
its first comparison is the pair at index zero, and the induction hypothesis
checks exactly the remaining pairs at indices one onward. Boolean conjunction
therefore gives the stated equivalence.

The members of `a.toList.zipIdx` are exactly `(a[i],i)` for 0≤i<N.
For i+1<N, the standard array/list element identity and the bounded array
get-default identity identify `a[i+1]!` with the next actual list element.
The original last-index branch has no consecutive pair and returns true.
Thus the original array check and the recursive list check have the same
truth condition. Since each result is a Boolean, equality of their true
conditions gives equality of their Boolean values. This includes empty,
one-record and final partial arrays, without a prescribed block size.

The original `blockCheck` conjoins the unchanged full record checks with this
ordering check. Replace only the ordering Boolean using the proved equality.
All record predicates, actual index/map/target bounds, full literal data,
array sizes and inter-block boundaries remain identical. The new local
ordering computation returns the exact original `blockCheck` value, and its
accepted theorem can therefore export the original endpoint directly.
Concrete kernel checking of that generic equality remains required before
using the alternative computation in a numerical leaf.
