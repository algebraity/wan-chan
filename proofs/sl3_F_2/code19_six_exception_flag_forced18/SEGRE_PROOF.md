# A short Segre proof replacing the canonical point leaf

This proves the same conditional flag-forcing conclusion without enumerating
the3096 canonical point triples. The static finite leaf remains independent
corroboration. Use the independently derived binary rank-four Segre coordinates
X(u,v)=uv-transpose+(v dot u)I3 and their addition criterion from
[rank4_segre_planes_F2](../rank4_segre_planes_F2/README.md).
The complete fourteen-space theorem identifies each all-rank-four three-space
as one fixed-column or one fixed-covector ruling. Transpose if necessary so
the forced space K is a fixed-column ruling with column u.

Write the six exceptional physical matrices as

    a,b,c,d,e,f,
    d=a+b+c, e=a+k+b+c, f=k+c,

where a is the image of source1 and k is the image of source30. Both lie in K,
a and k are independent, and b,c are independent modulo K. In particular
b,c,d,e are outside K. These statements follow from injectivity of the source
basis [1,30,226,6,11]. We assume for contradiction that all six exceptional
matrices are SEM.

Then a=X(u,v_a), with v_a dot u=1. The rank-four point k in K is either FLAG
or SEM. Two distinct SEM points in a shared ruling sum to a FLAG: their two
identity terms cancel and the dot evaluation of the resulting covector is
1+1=0. A SEM pair summing to a FLAG must therefore share a ruling, because
the other case of the Segre addition criterion gives a SEM sum.

## If k is FLAG

Here k=X(u,v_k) with v_k dot u=0. We have c+f=k and d+e=k. Both pairs are
SEM and their sum is FLAG, so each shares a ruling. If the c,f pair shared a
column, the resulting nonzero rank-one k would have that same column u.
Both points would then belong to K, contrary to c outside K. Hence they share
the covector v_k. The same reasoning, using d outside K, makes d,e share v_k.
In particular c and d have the same covector v_k.

Because c and d are distinct SEM points, c+d is a nonzero FLAG with covector
v_k. But c+d=a+b. The SEM pair a,b summing to this FLAG must share a ruling.
It cannot share column u because b is outside K. It must share the covector
v_a, so the same nonzero rank-one FLAG a+b has covector v_a. Uniqueness of
rank-one column/covector parameters over F2 gives v_a=v_k. This contradicts
v_a dot u=1 and v_k dot u=0.

## If k is SEM

Again c+f=k and d+e=k. These are SEM pairs with SEM sum, so they cannot share
a ruling, which would give a FLAG. The addition criterion makes each pair
biorthogonal complementary rank-one projectors. The rank-one representatives
of the three points in either resulting SEM plane sum to I3. Therefore their
column/covector parameters are pairwise biorthogonal. In particular the
covectors of c and d annihilate u, the column parameter of k.

A SEM matrix X(s,t)=I3+s t-transpose sends u to u whenever t annihilates u.
Thus c u=d u=u and (c+d)u=0. The SEM point a in the fixed-u ruling satisfies
a u=0. Since c+d=a+b, we obtain b u=0. The kernel of the SEM matrix b=I3+P_b
is exactly the column line of its rank-one projector P_b. Hence that column
line is span(u), and b belongs to the fixed-u ruling K. This contradicts
b outside K.

Both possibilities for k are impossible. Thus the six exceptional inputs
cannot all be SEM, and at least one is FLAG. No opposite-factor minimum-six
premise, complete GL8 classification or ordinary product enumeration enters.

The proof uses binary completeness of the actual rank-four three-spaces and
the fact that every binary rank-four point is FLAG or idempotent SEM. The
matrix calculations themselves are characteristic-two identities under those
stated hypotheses; this does not classify the corresponding spaces over an
algebraic closure or lift a global rank lower bound.
