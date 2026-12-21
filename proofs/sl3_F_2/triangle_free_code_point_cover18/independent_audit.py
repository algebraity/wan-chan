"""Independent code and actual tensor point-cover witness replay."""
from collections import Counter
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    result=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


A=module('independent_trace',HERE.parent/'orbit14_two_tight_rank_obstruction/independent_audit.py')
G=module('independent_actual_maps',HERE.parent/'regular_plane_extension13_query/independent_audit.py')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def tensor(x,y,z):
    return sum(A.TAU[i][j][k] for i in range(8) if x>>i&1
               for j in range(8) if y>>j&1 for k in range(8) if z>>k&1)%2


def main():
    data=json.loads((HERE/'data.json').read_text())
    for path,digest in data['source_sha256'].items():
        assert sha(ROOT/path)==digest
    codes=json.loads((HERE.parent/'triangle_free_min6_equivalence18/data.json').read_text())['canonical_codes']
    code_maps=0
    orbit_counts=[]
    for ci,cover in enumerate(data['code_covers']):
        assert cover['code_index']==ci
        rows=codes[ci]['generator_rows']
        low={x for x in range(1,256) if A.combine(rows,x).bit_count()==6}
        assert {w['source'] for w in cover['low6_input_maps']}==low
        assert len(cover['low6_input_maps'])==len(low)
        reps=[1,6] if ci==0 else [1,4]
        assert cover['representatives']==reps
        counts=Counter()
        for w in cover['low6_input_maps']:
            perm=w['coordinate_permutation']
            H=w['input_linear_images']
            assert sorted(perm)==list(range(18)) and len(H)==8 and len(A.span(H))==256
            assert A.combine(H,w['source'])==w['representative'] in reps
            for z in range(256):
                source=A.combine(rows,z)
                moved=sum(((source>>i)&1)<<perm[i] for i in range(18))
                assert moved==A.combine(rows,A.combine(H,z))
            counts[w['representative']]+=1
            code_maps+=1
        assert counts==({1:1,6:18} if ci==0 else {1:4,4:16})
        orbit_counts.append(dict(counts))
    maps=G.actual_automorphisms()
    canonical_R={0,27,230,253}
    special={G.action(g,x) for g in maps for x in canonical_R if x}
    assert len(special)==24
    expected={x for x in range(1,256) if A.rank(A.contraction(x))==6 and x not in special}
    orbits={r:{G.action(g,r) for g in maps} for r in (5,6,25)}
    assert {r:len(points) for r,points in orbits.items()}=={5:84,6:42,25:56}
    assert set.union(*orbits.values())==expected
    assert all(not (orbits[a]&orbits[b]) for a,b in itertools.combinations(orbits,2))
    assert len(data['physical_covers'])==182
    assert {w['physical_input'] for w in data['physical_covers']}==expected
    cells=0
    for w in data['physical_covers']:
        g,gi=maps[w['aut_index']],maps[w['inverse_aut_index']]
        assert list(g)==w['images']
        assert w['physical_input'] in orbits[w['representative']]
        assert G.action(g,w['representative'])==w['physical_input']
        for i in range(8):
            assert G.action(gi,G.action(g,1<<i))==1<<i
            assert G.action(g,G.action(gi,1<<i))==1<<i
        for i,j,k in itertools.product(range(8),repeat=3):
            assert tensor(g[i],g[j],g[k])==A.TAU[i][j][k]
            cells+=1
    cases=[dict(case_index=k,code_index=ci,code_input=s,physical_input=x)
           for k,(ci,s,x) in enumerate((ci,s,x) for ci,cover in enumerate(data['code_covers'])
                                      for s in cover['representatives'] for x in (5,6,25))]
    assert data['cases']==cases and len(cases)==12
    out=dict(status='PASS',scope='Complete conditional12-case point cover; physical GL8 freedom retained',
             data_sha256=sha(HERE/'data.json'),code_point_maps=code_maps,
             codeword_identities_checked=code_maps*256,code_orbit_counts=orbit_counts,
             actual_maps_rebuilt=336,physical_point_maps=182,
             physical_orbit_sizes={r:len(p) for r,p in orbits.items()},
             actual_tensor_cells_checked=cells,split_cases=12,formalization_pending=True,
             no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))
    return out


if __name__=='__main__':
    main()
