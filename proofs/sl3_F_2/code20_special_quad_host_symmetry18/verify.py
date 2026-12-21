"""Complete explicit actual transports of42 unordered host/SEM configurations."""
from pathlib import Path
from itertools import product
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
HOST=HERE.parent/'code20_special_quad_hosts18/data.json'
HOST_SHA='9289c8dcbcc6be467dcebf4289fb5d7d15b7e0799f707a8dc71d9ca58a2e1281'
s=importlib.util.spec_from_file_location('IndependentActualMatrices',HERE.parent/'code20_special_quad_hosts18/verify.py')
G=importlib.util.module_from_spec(s);s.loader.exec_module(G)


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def apply(images,x):return G.xor(v for i,v in enumerate(images) if x>>i&1)


def encode(m):
    assert (m[0][0]^m[1][1]^m[2][2])==0
    return m[0][1]|m[0][2]<<1|m[1][0]<<2|m[1][2]<<3|m[2][0]<<4|m[2][1]<<5|m[0][0]<<6|m[2][2]<<7


def inverse(P):
    R=[sum(P[i][j]<<j for j in range(3))|(1<<(3+i)) for i in range(3)]
    for j in range(3):
        k=next(k for k in range(j,3) if R[k]>>j&1);R[j],R[k]=R[k],R[j]
        for i in range(3):
            if i!=j and R[i]>>j&1:R[i]^=R[j]
    assert [r&7 for r in R]==[1,2,4]
    return [[R[i]>>(3+j)&1 for j in range(3)] for i in range(3)]


def main():
    start=time.monotonic();assert sha(HOST)==HOST_SHA
    d=json.loads(HOST.read_text());cases=d['surviving42_unordered_SEM_sets'];assert len(cases)==42
    cz=1;cub=[1,2,32,64,24,128];cU=G.span(cub);cE=[72,74,200,203]
    assert len(cU)==64 and set(cE).isdisjoint(cU) and G.xor(cE)==cz
    target={(r['z'],tuple(sorted(G.span(r['U_basis']))),tuple(r['E'])) for r in cases}
    assert len(target)==42
    auts=[];by_target={};identity=[[1,0,0],[0,1,0],[0,0,1]]
    for bits in range(512):
        P=[[bits>>(3*i+j)&1 for j in range(3)] for i in range(3)]
        if G.rank([sum(P[i][j]<<j for j in range(3)) for i in range(3)])!=3:continue
        Pi=inverse(P);assert G.mul(P,Pi)==G.mul(Pi,P)==identity
        for transpose in (False,True):
            images=[]
            for i in range(8):
                m=G.matrix(1<<i)
                if transpose:m=[list(row) for row in zip(*m)]
                images.append(encode(G.mul(G.mul(P,m),Pi)))
            assert G.rank(images)==8
            inverse_points={apply(images,x):x for x in range(256)};assert len(inverse_points)==256
            inverse_images=[inverse_points[1<<i] for i in range(8)]
            key=(apply(images,cz),tuple(sorted(apply(images,x) for x in cU)),tuple(sorted(apply(images,x) for x in cE)))
            rec={'conjugating_matrix':P,'conjugating_matrix_inverse':Pi,'transpose_before_conjugation':transpose,
                 'canonical_to_source_images':images,'source_to_canonical_images':inverse_images}
            auts.append(rec)
            if key in target:by_target.setdefault(key,rec)
    assert len(auts)==336 and len({tuple(r['canonical_to_source_images']) for r in auts})==336
    assert set(by_target)==target
    coordinates={G.xor(cub[i] for i in range(6) if mask>>i&1):mask for mask in range(64)}
    B=[G.matrix(1<<i) for i in range(8)];records=[];cells=0;restricted_cells=0
    for case in cases:
        z=case['z'];ub=case['U_basis'];U=G.span(ub);E=case['E'];key=(z,tuple(sorted(U)),tuple(E));aut=by_target[key]
        phi=aut['source_to_canonical_images']
        assert apply(phi,z)==cz and {apply(phi,x) for x in U}==cU and sorted(apply(phi,x) for x in E)==cE
        point_perm=[cE.index(apply(phi,x)) for x in E];assert sorted(point_perm)==list(range(4))
        ucoords=[coordinates[apply(phi,x)] for x in ub];assert G.rank(ucoords)==6
        transformed=[G.matrix(apply(phi,1<<i)) for i in range(8)]
        for i,j,k in product(range(8),repeat=3):
            assert G.tau(B[i],B[j],B[k])==G.tau(transformed[i],transformed[j],transformed[k]);cells+=1
        for a,b,c in product(ub,repeat=3):
            assert G.tau(G.matrix(a),G.matrix(b),G.matrix(c))==G.tau(G.matrix(apply(phi,a)),G.matrix(apply(phi,b)),G.matrix(apply(phi,c)))
            restricted_cells+=1
        records.append({'source_z':z,'source_U_basis':ub,'source_E':E,
                        'source_to_canonical_U_coordinates':ucoords,
                        'source_to_canonical_E_permutation':point_perm,**aut})
    data={'scope':'all42unordered physicalhostSEMset configurations have explicit actualtensor transports to one representative',
          'host_data_sha256':HOST_SHA,'canonical_z':cz,'canonical_U_basis':cub,'canonical_E':cE,
          'canonical_U_points':sorted(cU),'transport_witnesses':records,
          'all_ordered_code_identifications_covered':False,'whole_GL8_orientation_covered':False,
          'rowspace_union_and_intersection_invariants_point_permutation_invariant':True,
          'global_rank19_claim':False,'formal_pending':True}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','hostSEMset_transports':42,'explicit_actual_matrix_automorphisms':336,
            'unordered_configuration_orbits_under_checked_actions':1,'full_tensor_transport_cells':cells,
            'restricted_tensor_transport_cells':restricted_cells,'sixspace_coordinate_matrices':42,
            'exceptional_point_permutations':42,'data_sha256':sha(HERE/'data.json'),
            'verifier_sha256':sha(Path(__file__)),'host_data_unchanged':sha(HOST)==HOST_SHA,
            'solver_calls':0,'code_branch_excluded':False,'formal_pending':True,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
