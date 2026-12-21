"""Direct actual rank-four clique edge certificates and affine-SEM geometry."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2


def matrix(x):
    b=[x>>i&1 for i in range(8)]
    return [[b[6],b[0],b[1]],[b[2],b[6]^b[7],b[3]],[b[4],b[5],b[7]]]


def mul(a,b):
    return [[sum(a[i][k]*b[k][j] for k in range(3))%2 for j in range(3)] for i in range(3)]


def bracket(a,b):
    ab,ba=mul(a,b),mul(b,a)
    return [[ab[i][j]^ba[i][j] for j in range(3)] for i in range(3)]


def tau(a,b,c):
    d=mul(bracket(a,b),c)
    return sum(d[i][i] for i in range(3))%2


def span(B):
    U={0}
    for b in B:U|={x^b for x in list(U)}
    return U


def basis(B):
    out=[];U={0}
    for b in sorted(set(B)):
        if b not in U:out.append(b);U=span(out)
    return out


def main():
    start=time.monotonic();M=[matrix(x) for x in range(256)];B=[M[1<<i] for i in range(8)]
    T=[[[tau(a,b,c) for c in B] for b in B] for a in B]
    assert all(T[i][j][k]==T[j][i][k]==T[i][k][j] for i,j,k in product(range(8),repeat=3))
    assert all(not T[i][i][k] for i,k in product(range(8),repeat=2))
    ranks={};images={};rows={}
    for x in range(1,256):
        R=[sum((sum(T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
        assert all((R[j]>>k&1)==(R[k]>>j&1) for j,k in product(range(8),repeat=2))
        rows[x]=R;images[x]=span(R);ranks[x]=len(basis(R))
    assert Counter(ranks.values())==Counter({4:49,6:206})
    R4=sorted(x for x,r in ranks.items() if r==4);alpha={}
    for x in R4:
        square=mul(M[x],M[x])
        if square==M[0]:alpha[x]=0
        else:assert square==M[x];alpha[x]=1
    SEM=sorted(x for x in R4 if alpha[x]);assert len(SEM)==28
    records=[];independent=0;hist=Counter();common_hist=Counter()
    for Q in combinations(R4,4):
        if len(basis(Q))!=4:continue
        independent+=1;pairs=[a^b for a,b in combinations(Q,2)]
        if any(z not in alpha for z in pairs):continue
        qualifying=[(a,b) for a,b in combinations(Q,2) if alpha[a]==alpha[b]==alpha[a^b]]
        assert qualifying
        a,b=qualifying[0];z=a^b
        assert bracket(M[a],M[b])==M[0] and bracket(M[z],M[a])==M[0]
        # Corroboration only: the edge algebra proves this annihilation
        # without an image-intersection finite leaf.
        common=set.intersection(*(images[z0] for z0 in pairs))
        assert all(not dot(c,x) for c in common for x in Q)
        sem_count=sum(alpha[x] for x in Q);hist[(sem_count,len(qualifying))]+=1
        common_hist[len(basis(common))]+=1
        records.append({'points':list(Q),'pair_sums':pairs,'pair_slice_ranks':[ranks[z0] for z0 in pairs],
                        'commuting_edge':[a,b],'edge_sum':z,'common_square_scalar':alpha[a],
                        'point_square_scalars':[alpha[x] for x in Q],
                        'qualifying_edge_count':len(qualifying),
                        'common_image_basis_for_corroboration':basis(common)})
    assert len(records)==210 and hist==Counter({(3,2):168,(4,4):42})
    affine=[];affine_hist=Counter()
    for Q in combinations(SEM,4):
        if Q[0]^Q[1]^Q[2]^Q[3]:continue
        assert len(basis(Q))==3 and tau(*(M[x] for x in Q[:3]))==0
        U=span(Q)-{0};ns=sum(z in SEM for z in U);nf=sum(z in alpha and not alpha[z] for z in U)
        affine_hist[(ns,nf,len(U)-ns-nf)]+=1
        affine.append({'points':list(Q),'span_basis':basis(Q),'span_points':sorted(U),
                       'restricted_triple_volume':0})
    assert len(affine)==98 and affine_hist==Counter({(5,1,1):84,(4,3,0):14})
    data={'scope':'independent four rank4 points with six rank4 pair sums have common slice image annihilating all four',
          'actual_trace_basis_matrices':B,'actual_tensor_coefficients':T,
          'actual_rank4_points':R4,'actual_rank4_square_data':[{'x':x,'matrix':M[x],'square_scalar':alpha[x]} for x in R4],
          'actual_slice_rank_histogram':dict(Counter(ranks.values())),
          'all_rank4_four_subsets':211876,'independent_rank4_quad_count':independent,
          'rank4_pair_clique_count':210,'clique_edge_certificates':records,
          'SEM_affine_quad_count':98,'SEM_affine_quad_certificates':affine,
          'code20_pair_rank4_necessity_proved':False,'global_rank19_claim':False,
          'finite_geometry_extended_to_F2bar':False,'formal_pending':True}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','actual_slices':255,'rank4_points':49,'rank4_square_checks':49,
            'all_rank4_four_subsets':211876,'independent_rank4_quad_count':independent,
            'rank4_pair_cliques':210,'commuting_edge_certificates':210,
            'clique_type_and_edge_counts':[[k[0],k[1],v] for k,v in sorted(hist.items())],
            'corroborating_common_image_dimension_counts':dict(common_hist),
            'SEM_affine_quads':98,'SEM_affine_span_type_counts':[[*k,v] for k,v in sorted(affine_hist.items())],
            'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'solver_calls':0,'code_branch_excluded':False,'formal_pending':True,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
