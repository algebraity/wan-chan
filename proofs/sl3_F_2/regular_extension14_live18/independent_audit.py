"""Independent complete enumeration and actual transport of the112 U spaces."""
import ast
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


A=module('independent_trace_cells',HERE.parent/'orbit14_two_tight_rank_obstruction/independent_audit.py')
G=module('independent_actual_maps',HERE.parent/'regular_plane_extension13_query/independent_audit.py')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def tensor(x,y,z):
    return sum(A.TAU[i][j][k] for i in range(8) if x>>i&1
               for j in range(8) if y>>j&1 for k in range(8) if z>>k&1)%2


def main():
    data=json.loads((HERE/'data.json').read_text())
    for path,h in data['source_sha256'].items():
        assert sha(ROOT/path)==h
    maps=G.actual_automorphisms()
    aut_path=ROOT/'lean/Sl3RankComp/AutData.lean'
    literal=ast.literal_eval(next(line for line in aut_path.read_text().splitlines()
                                 if line.startswith('def autImgs ')).split(':=',1)[1])
    assert [list(g) for g in maps]==literal
    canonical_R=frozenset({0,27,230,253})
    canonical_U=frozenset(A.span([27,230,5]))
    planes={frozenset(G.action(g,x) for x in canonical_R) for g in maps}
    assert len(planes)==8
    ranks={x:A.rank(A.contraction(x)) for x in range(1,256)}
    expected=set()
    plane_counts=[]
    for R in sorted(planes,key=lambda r:sorted(r)):
        basis=[]
        for x in sorted(R):
            if x not in A.span(basis):
                basis.append(x)
        assert len(basis)==2
        extensions={frozenset(A.span([*basis,x])) for x in range(1,256) if x not in R}
        assert len(extensions)==63
        regular={U for U in extensions if all(ranks[x]==6 for x in U if x)}
        assert len(regular)==14
        expected|=regular
        plane_counts.append(dict(plane=sorted(R-{0}),extensions=63,all_rank6_extensions=14))
    assert len(expected)==112
    assert len(data['spaces'])==112
    assert {frozenset([0]+q['points']) for q in data['spaces']}==expected
    cells=0
    for q in data['spaces']:
        U=frozenset([0]+q['points'])
        assert len(U)==8 and A.span(q['basis'])==set(U)
        contained=[R for R in planes if R<=U]
        assert len(contained)==1
        assert contained[0]==frozenset([0]+q['plane65_points'])
        g,gi=maps[q['transport_aut_index']],maps[q['inverse_aut_index']]
        assert list(g)==q['transport_images']
        assert frozenset(G.action(g,x) for x in canonical_U)==U
        assert frozenset(G.action(g,x) for x in canonical_R)==contained[0]
        assert [G.action(g,x) for x in (27,230,5)]==q['basis']
        for x in range(8):
            assert G.action(gi,G.action(g,1<<x))==1<<x
            assert G.action(g,G.action(gi,1<<x))==1<<x
        for i,j,k in itertools.product(range(8),repeat=3):
            assert tensor(g[i],g[j],g[k])==A.TAU[i][j][k]
            cells+=1
        assert all(ranks[x]==6 for x in U if x)
        assert q['first_family_live_floor']==14 and q['all_modes'] is True
    out=dict(status='PASS',scope='Conditional full-tensor livefloor composition; Lean pending',
             data_sha256=sha(HERE/'data.json'),actual_maps_rebuilt=336,
             plane65_planes=8,all_rank6_extensions_per_plane=14,
             extensions_enumerated=8*63,spaces=112,unique_contained_plane65=True,
             actual_transport_tensor_cells_checked=cells,
             actual_rank6_point_checks=112*7,plane_counts=plane_counts,
             inherited_source_hashes_checked=len(data['source_sha256']),
             no_standalone_rank14_claim=True,no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
