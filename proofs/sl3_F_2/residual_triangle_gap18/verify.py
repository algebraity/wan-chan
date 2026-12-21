"""Exact small graph facts and actual no-flag triangle core; no solver."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()


def rank(rows):
    pivots={}
    for v in rows:
        while v:
            i=v.bit_length()-1
            if i not in pivots: pivots[i]=v;break
            v^=pivots[i]
    return len(pivots)


def independence(generators):
    neighbors=[sum(1<<(x^g) for g in generators) for x in range(16)]
    counts=Counter()
    for mask in range(1<<16):
        if all(not(mask&neighbors[x]) for x in range(16) if mask>>x&1):
            counts[mask.bit_count()]+=1
    return counts


def main():
    start=time.monotonic()
    clebsch=independence([1,2,4,8,15])
    rook=independence([1,2,3,4,8,12])
    assert max(clebsch)==5 and max(rook)==4
    assert clebsch==Counter({0:1,1:16,2:80,3:160,4:120,5:16})
    assert rook==Counter({0:1,1:16,2:72,3:96,4:24})
    # All possible common-vertex triangle embeddings reduce to an11-point
    # affine cap and its eight translation pairs. Check the exact occupancy.
    occupancy=Counter()
    for chosen in combinations(range(16),11):
        S=set(chosen)
        pairs=sum(x in S and (x^1) in S for x in range(16) if x<(x^1))
        occupancy[pairs]+=1
    assert min(occupancy)==3

    geom_path=ROOT/'proofs/sl3_F_2/selected_rank4_radical_live18/independent_audit.py'
    spec=importlib.util.spec_from_file_location('IndependentActualMatrices',geom_path)
    G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    matrices=[G.matrix(x) for x in range(256)]
    flags=set();sem=set();slice_rank={}
    for x in range(1,256):
        a=matrices[x]
        centralizer=[y for y,b in enumerate(matrices) if G.multiply(a,b)==G.multiply(b,a)]
        d=8-(len(centralizer).bit_length()-1);slice_rank[x]=d
        if d==4:
            rr=rank([sum(a[i][j]<<j for j in range(3)) for i in range(3)])
            if rr==1 and G.multiply(a,a)==[[0]*3 for _ in range(3)]:flags.add(x)
            else:sem.add(x)
    assert len(flags)==21 and len(sem)==28 and rank(sem)==8
    pencil_path=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json'
    special_path=ROOT/'proofs/sl3_F_2/plane65_capacity13_18/data.json'
    P=json.loads(pencil_path.read_text())['pencils']
    special=json.loads(special_path.read_text())
    assert special['point_weight_lower_bound']==8
    all_planes={tuple(sorted((x,y,x^y))) for x in range(1,256) for y in range(x+1,256)}
    assert {tuple(p['points']) for p in P}==all_planes and len(P)==10795
    excluded=flags|set(special['directions'])
    edges={tuple(p['points']) for p in P if p['rank']<=9 and not(set(p['points'])&excluded)}
    assert len(edges)==266
    degree=Counter(x for e in edges for x in e)
    assert Counter(degree.values())==Counter({1:98,2:84,19:28})
    assert {x for x,d in degree.items() if d==19}==sem
    regular_vertices=set(degree)-sem
    assert len(regular_vertices)==182 and all(slice_rank[x]==6 for x in regular_vertices)
    core={e for e in edges if not(set(e)&regular_vertices)}
    cd=Counter(x for e in core for x in e)
    assert len(core)==28 and set(cd)==sem and set(cd.values())=={3}
    reached={min(sem)}
    while True:
        new=reached|{x for e in core if set(e)&reached for x in e}
        if new==reached:break
        reached=new
    assert reached==sem

    incidence=Counter();allowed=[]
    for a in range(1,256):
        f=sum((a&x).bit_count()%2 for x in flags)
        s=sum((a&x).bit_count()%2 for x in sem)
        assert f<=s
        incidence[f,s]+=1
        if f==s:allowed.append({'covector':a,'flag_and_sem_count':f})
    assert incidence==Counter({(8,8):21,(12,12):42,(14,14):24,
                               (10,14):84,(12,16):56,(6,18):28})
    profiles=[list(t) for t in product(range(19),repeat=3)
              if sum(t)==18 and 8*t[0]+12*t[1]+14*t[2]==168]
    assert profiles==[[12,6,0],[13,3,2],[14,0,4]] and len(allowed)==87
    deps=[geom_path,pencil_path,special_path]
    data={'residual_scope':'binary[12,7,>=3], zero or>=3 weight3 words',
          'clebsch_independent_subsets_by_size':dict(sorted(clebsch.items())),
          'rook_independent_subsets_by_size':dict(sorted(rook.items())),
          'eleven_point_affine_pair_counts':dict(sorted(occupancy.items())),
          'flags':sorted(flags),'semisimple_points':sorted(sem),
          'eligible_no_flag_planes':sorted(map(list,edges)),
          'eligible_vertex_degrees':{str(x):degree[x] for x in sorted(degree)},
          'semisimple_cubic_core':sorted(map(list,core)),
          'core_connected':True,'semisimple_span_rank':8,
          'covector_incidence_classes':[{'flag':f,'sem':s,'covectors':n}
                                       for (f,s),n in sorted(incidence.items())],
          'allowed_covectors':allowed,'selected_column_class_profiles':profiles,
          'inherited_premises':['ordinary tensor rank>=18 for original nonzero terms',
                                'pencil rank lower bounds','plane65 point floor8',
                                'actual nonzero contraction ranks4/6'],
          'no_six_triple_branch_closed':False,'global_rank18_excluded':False,
          'dependency_sha256':{str(p.relative_to(ROOT)):sha(p) for p in deps}}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','clebsch_all_subsets':65536,'clebsch_independence':5,
            'rook_all_subsets':65536,'rook_independence':4,
            'affine_eleven_subsets':sum(occupancy.values()),'minimum_translation_pairs':3,
            'actual_planes':10795,'eligible_planes':266,'regular_vertices_removed':182,
            'connected_sem_core_vertices':28,'connected_sem_core_edges':28,
            'sem_core_vertex_degree':3,'allowed_selected_covectors':87,
            'class_count_profiles':profiles,'lean_pending':True,'new_global_bound':False,
            'solver_calls':0,'data_sha256':sha(HERE/'data.json'),
            'verifier_sha256':sha(Path(__file__)),'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
