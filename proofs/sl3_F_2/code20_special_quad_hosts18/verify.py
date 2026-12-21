"""Independent complete735 physical hosts, hook/transversal filters and SEM sets."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
SHAPE=HERE.parent/'code20_special_quad_sixspace18/data.json'
SHAPE_SHA='a52f621c8d476f1d8cedb855efb83b366a11bfbdde8ddb24676c2a2d2595460d'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2


def xor(values):
    v=0
    for w in values:v^=w
    return v


def matrix(x):
    b=[x>>i&1 for i in range(8)]
    return [[b[6],b[0],b[1]],[b[2],b[6]^b[7],b[3]],[b[4],b[5],b[7]]]


def mul(a,b):
    return [[sum(a[i][k]*b[k][j] for k in range(3))%2 for j in range(3)] for i in range(3)]


def tau(a,b,c):
    ab,ba=mul(a,b),mul(b,a)
    bc=[[ab[i][j]^ba[i][j] for j in range(3)] for i in range(3)]
    d=mul(bc,c);return sum(d[i][i] for i in range(3))%2


def span(B):
    U={0}
    for b in B:U|={x^b for x in list(U)}
    return U


def rank(B):
    P={}
    for v in B:
        while v:
            i=v.bit_length()-1
            if i not in P:P[i]=v;break
            v^=P[i]
    return len(P)


def basis(B):
    out=[];U={0}
    for b in sorted(set(B)):
        if b not in U:out.append(b);U=span(out)
    return out


def main():
    start=time.monotonic();assert sha(SHAPE)==SHAPE_SHA
    shape=json.loads(SHAPE.read_text());Q=shape['code_columns'];E=shape['exceptional_inputs'];zc=shape['sum_input']
    HB=shape['hook_input_basis'];retained={y for y in range(1,256) if sum(dot(q,y) for q in Q)==6}-set(E)
    assert len(retained)==16 and E==[1,3,29,225] and zc==xor(E)==254
    coords={xor(HB[i] for i in range(6) if m>>i&1):m for m in range(64)}
    assert len(coords)==64 and coords[zc]==32
    canonical_half={x for x,m in coords.items() if m&1}
    canonical_pairs={tuple(sorted((y,y^zc))) for y in canonical_half}
    assert len(canonical_pairs)==16 and all(len(set(pair)&retained)==1 for pair in canonical_pairs)
    assert all((coords[y]>>5&1)==((coords[y]>>1&1)*(coords[y]>>2&1)^((coords[y]>>3&1)*(coords[y]>>4&1))) for y in retained)
    M=[matrix(x) for x in range(256)];B=[M[1<<i] for i in range(8)]
    T=[[[tau(a,b,c) for c in B] for b in B] for a in B]
    assert all(T[i][j][k]==T[j][i][k]==T[i][k][j] for i,j,k in product(range(8),repeat=3))
    assert all(not T[i][i][k] for i,k in product(range(8),repeat=2))
    slices={};ranks={}
    for x in range(1,256):
        R=[sum((sum(T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
        slices[x]=R;ranks[x]=rank(R)
    assert Counter(ranks.values())==Counter({4:49,6:206})
    R4=sorted(x for x,r in ranks.items() if r==4)
    SEM={x for x in range(1,256) if mul(M[x],M[x])==M[x]}
    FLAG={x for x in R4 if mul(M[x],M[x])==M[0]}
    assert len(SEM)==28 and len(FLAG)==21 and SEM|FLAG==set(R4)
    def bil(x,a,b):return dot(xor(slices[x][i] for i in range(8) if a>>i&1),b)
    planes={tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)}
    assert len(planes)==35
    hosts=[];survivors=[];seen=set();census_hist=Counter();bad_hist=Counter();perz=Counter()
    for z in R4:
        W={y for y in range(256) if all(not dot(r,y) for r in slices[z])};wb=basis(W)
        assert len(W)==16 and len(wb)==4 and z in W
        complement=[];whole=W.copy()
        for v in (1<<i for i in range(8)):
            if v not in whole:complement.append(v);whole=span(wb+complement)
        assert len(complement)==4 and len(whole)==256
        lift=lambda m:xor(complement[i] for i in range(4) if m>>i&1)
        for plane in sorted(planes):
            a,b=lift(plane[0]),lift(plane[1])
            if bil(z,a,b):continue
            U=span(wb+[a,b]);ub=basis(U);assert len(U)==64 and len(ub)==6
            key=(z,tuple(sorted(U)));assert key not in seen;seen.add(key);perz[z]+=1
            assert W<=U and all(not bil(z,a0,b0) for a0,b0 in product(ub,repeat=2))
            # Six-by-six local slice matrices in the U basis, from direct
            # actual full slice rows. This is independent of root's scan.
            local=[[sum(bil(x,y,w)<<k for k,w in enumerate(ub)) for y in ub] for x in ub]
            local_ranks={}
            for mask in range(1,64):
                y=xor(ub[i] for i in range(6) if mask>>i&1)
                rr=[xor(local[i][j] for i in range(6) if mask>>i&1) for j in range(6)]
                local_ranks[y]=rank(rr)
            census=Counter(local_ranks.values());census_hist[tuple(sorted(census.items()))]+=1
            rec={'z':z,'radical_basis':wb,'quotient_complement_basis':complement,
                 'isotropic_quotient_plane':list(plane),'U_basis':ub,'U_points':sorted(U),
                 'restricted_tensor_slice_rows':local,'restricted_nonzero_rank_census':dict(census)}
            if census!=Counter({4:32,2:30,0:1}):
                assert census==Counter({2:56,0:7});rec['status']='REJECT_HOOK_CENSUS'
            else:
                assert {0}|{y for y,r in local_ranks.items() if not r}=={0,z}
                half={y for y,r in local_ranks.items() if r==4}
                pairs={tuple(sorted((y,y^z))) for y in half}
                assert len(pairs)==16 and all(set(pair)<=half for pair in pairs)
                bad=sorted(pair for pair in pairs if ranks[pair[0]]==ranks[pair[1]]==4)
                rec['restricted_rank4_pairs']=[list(pair) for pair in sorted(pairs)]
                rec['bad_transversal_pairs']=[list(pair) for pair in bad];bad_hist[len(bad)]+=1
                if bad:rec['status']='REJECT_RETAINED_RANK6_TRANSVERSAL'
                else:
                    assert z in FLAG and all(ranks[y]==6 for y in half)
                    rec['status']='SURVIVES_NECESSARY_HOST_FILTERS'
                    unseen=set(range(256));cosets=[]
                    while unseen:
                        v=min(unseen);C={v^u for u in U};unseen-=C
                        if not v:continue
                        S=sorted(C&SEM)
                        quads=[list(q) for q in combinations(S,4) if xor(q)==z]
                        assert all(rank(q)==4 for q in quads)
                        cosets.append({'representative':v,'SEM_points':S,'SEM_quad_sumz_sets':quads})
                    assert sum(len(c['SEM_quad_sumz_sets']) for c in cosets)==2
                    rec['nonzero_coset_semisimple_data']=cosets
                    survivors.append(rec)
            hosts.append(rec)
    assert len(hosts)==735 and all(n==15 for n in perz.values())
    assert census_hist==Counter({((0,1),(2,30),(4,32)):637,((0,7),(2,56)):98})
    assert bad_hist==Counter({0:21,1:420,2:168,3:28}) and len(survivors)==21
    assert {r['z'] for r in survivors}==FLAG
    semsets=[{'z':r['z'],'U_basis':r['U_basis'],'E':q} for r in survivors for c in r['nonzero_coset_semisimple_data'] for q in c['SEM_quad_sumz_sets']]
    assert len(semsets)==42
    # Optional cross-check against root's independently generated tables.
    root=HERE.parents[2];hp=root/'.work/sl3_F_2/rank4_maximal_isotropic_hosts.json';tp=root/'.work/sl3_F_2/rank4_host_transversal_filter.json'
    root_checks={}
    if hp.exists():
        hd=json.loads(hp.read_text());assert {(r['z'],tuple(sorted(span(r['U_basis'])))) for r in hd['records']}==seen
        root_checks['735_host_data_sha256']=sha(hp)
    if tp.exists():
        td=json.loads(tp.read_text());assert {(r['z'],tuple(sorted(span(r['U_basis'])))) for r in td['surviving_hosts']}=={(r['z'],tuple(r['U_points'])) for r in survivors}
        root_checks['21_transversal_data_sha256']=sha(tp)
    data={'scope':'complete necessary physical(U,unorderedSEM E) cover for distinguishedcode20exact4noflag branch',
          'sixspace_shape_source_sha256':SHAPE_SHA,'actual_trace_basis_matrices':B,
          'actual_tensor_coefficients':T,'actual_rank4_points':R4,'actual_SEM_points':sorted(SEM),
          'actual_FLAG_points':sorted(FLAG),'canonical_Y16':sorted(retained),
          'canonical_hook_rank4_pairs':[list(pair) for pair in sorted(canonical_pairs)],
          'all735_hosts':hosts,'surviving21_hosts':survivors,'surviving42_unordered_SEM_sets':semsets,
          'all_GL8_orientations_covered':False,'actual_decomposition_found':False,
          'global_rank19_claim':False,'formal_pending':True,'finite_code_scope':'F2 only'}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','actual_rank4_inputs':49,'isotropic_planes_per_quotient':15,'complete_hosts':735,
            'hook_census_rejections':98,'hook_compatible_hosts':637,'bad_pair_rejections':616,
            'bad_pair_count_histogram':dict(bad_hist),'surviving_FLAG_hosts':21,
            'SEM_sets_per_surviving_host':2,'surviving_unordered_SEM_sets':42,
            'independent_root_table_cross_checks':root_checks,
            'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'shape_data_unchanged':sha(SHAPE)==SHAPE_SHA,'solver_calls':0,
            'global_rank18_excluded':False,'formal_pending':True,'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
