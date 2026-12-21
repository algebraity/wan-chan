"""Complete588 physical rank4 sets, six actual classes and static minor leaves."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
HOST=HERE.parent/'code20_special_quad_hosts18/data.json'
PRODUCT=HERE.parent/'code20_special_quad_completion18/data.json'
HOST_SHA='9289c8dcbcc6be467dcebf4289fb5d7d15b7e0799f707a8dc71d9ca58a2e1281'
PRODUCT_SHA='d24f04c05bb1c51934d31c4b5488430b429c0dc58129c11f7b7fcb8081a2e0c6'
s=importlib.util.spec_from_file_location('IndependentActualActions',HERE.parent/'code20_special_quad_host_symmetry18/verify.py')
A=importlib.util.module_from_spec(s);s.loader.exec_module(A);G=A.G


def rows(m):return [m>>(6*i)&63 for i in range(6)]
def pack(rr):return sum(v<<(6*i) for i,v in enumerate(rr))


def actual_matrix(e,B):
    return pack([sum(G.tau(G.matrix(e),G.matrix(b),G.matrix(c))<<j for j,c in enumerate(B)) for b in B])


def det(rr,ri,ci):
    n=len(ri);ans=0
    for pp in permutations(range(n)):
        term=1
        for i,j in enumerate(pp):term&=rr[ri[i]]>>ci[j]&1
        ans^=term
    return ans


def minor(rr,n):
    chosen=[];P=[]
    for i,r in enumerate(rr):
        if G.rank(P+[r])>len(P):chosen.append(i);P.append(r)
        if len(P)==n:break
    assert len(chosen)==n
    for cols in combinations(range(6),n):
        if det(rr,chosen,cols):return {'row_indices':chosen,'column_indices':list(cols),'determinant':1}
    raise AssertionError('missing nonzero minor')


def congruence(rr,coordinate_images):
    return [sum(G.dot(G.xor(rr[i] for i in range(6) if a>>i&1),b)<<j
                for j,b in enumerate(coordinate_images)) for a in coordinate_images]


def main():
    start=time.monotonic();assert G.sha(HOST)==HOST_SHA and G.sha(PRODUCT)==PRODUCT_SHA
    H=json.loads(HOST.read_text());P=json.loads(PRODUCT.read_text());R4=set(H['actual_rank4_points']);SEM=set(H['actual_SEM_points'])
    Ns=[r['matrix'] for r in P['rank_at_most_two_N']];assert len(set(Ns))==652
    cases=[];case_by_key={};type_hist=Counter()
    for host in H['surviving21_hosts']:
        z=host['z'];ub=host['U_basis'];U=set(host['U_points']);unseen=set(range(256))
        while unseen:
            c=min(unseen);C={c^u for u in U};unseen-=C
            if not c:continue
            points=sorted(C&R4)
            for E in combinations(points,4):
                if G.xor(E)!=z:continue
                assert G.rank(E)==4
                rec={'z':z,'U_basis':ub,'U_points':sorted(U),'coset_representative':c,'E':list(E),
                     'SEM_count':sum(e in SEM for e in E)}
                key=(z,tuple(sorted(U)),E);assert key not in case_by_key
                case_by_key[key]=rec;cases.append(rec);type_hist[rec['SEM_count']]+=1
    assert len(cases)==588 and type_hist==Counter({0:42,1:168,2:168,3:168,4:42})
    auts=[]
    for mask in range(512):
        M=[[mask>>(3*i+j)&1 for j in range(3)] for i in range(3)]
        if G.rank([sum(M[i][j]<<j for j in range(3)) for i in range(3)])!=3:continue
        Mi=A.inverse(M)
        for transpose in (False,True):
            images=[]
            for i in range(8):
                b=G.matrix(1<<i)
                if transpose:b=[list(r) for r in zip(*b)]
                images.append(A.encode(G.mul(G.mul(M,b),Mi)))
            back={A.apply(images,x):x for x in range(256)};assert len(back)==256
            inv=[back[1<<i] for i in range(8)]
            auts.append({'matrix':M,'matrix_inverse':Mi,'transpose':transpose,
                         'representative_to_source_images':images,'source_to_representative_images':inv})
    assert len(auts)==336 and len({tuple(a['representative_to_source_images']) for a in auts})==336
    remaining=set(case_by_key);representatives=[];transports={};used_images={}
    while remaining:
        key=min(remaining);rep=case_by_key[key];rep_index=len(representatives);rb=rep['U_basis']
        rc={G.xor(rb[i] for i in range(6) if m>>i&1):m for m in range(64)}
        orbit=set()
        for aut in auts:
            I=aut['representative_to_source_images'];target=(A.apply(I,key[0]),tuple(sorted(A.apply(I,x) for x in key[1])),tuple(sorted(A.apply(I,x) for x in key[2])))
            assert target in case_by_key;orbit.add(target)
            if target in transports:continue
            source=case_by_key[target];phi=aut['source_to_representative_images']
            coords=[rc[A.apply(phi,x)] for x in source['U_basis']];assert G.rank(coords)==6
            perm=[rep['E'].index(A.apply(phi,x)) for x in source['E']];assert sorted(perm)==list(range(4))
            transports[target]={'representative_index':rep_index,'source_to_representative_U_coordinates':coords,
                                'source_to_representative_E_permutation':perm,**aut}
            used_images[tuple(phi)]=phi
        assert orbit<=remaining
        rep=dict(rep,orbit_size=len(orbit));representatives.append(rep);remaining-=orbit
    assert len(representatives)==6 and sorted(r['orbit_size'] for r in representatives)==[42,42,84,84,168,168]
    # Direct tensor-preservation check for every literal action used in the cover.
    B=[G.matrix(1<<i) for i in range(8)];tensor_cells=0
    for phi in used_images.values():
        transformed=[G.matrix(A.apply(phi,1<<i)) for i in range(8)]
        for i,j,k in product(range(8),repeat=3):
            assert G.tau(B[i],B[j],B[k])==G.tau(transformed[i],transformed[j],transformed[k]);tensor_cells+=1
    total_minors=0
    for rep in representatives:
        M=[actual_matrix(e,rep['U_basis']) for e in rep['E']];leaves=[];stats=Counter()
        for n in Ns:
            completed=[rows(m^n) for m in M]
            bad=next((i for i,rr in enumerate(completed) if G.rank(rr)>2),None)
            leaf={'N':n}
            if bad is not None:
                witness=minor(completed[bad],3);assert det(completed[bad],witness['row_indices'],witness['column_indices'])==1
                leaf.update(status='BLOCK_RANK_GT2',block_index=bad,minor=witness);total_minors+=1
            else:
                stack=[r for rr in completed for r in rr]
                if G.rank(stack)>3:
                    witness=minor(stack,4);assert det(stack,witness['row_indices'],witness['column_indices'])==1
                    leaf.update(status='COMBINED_ROW_DIM_GT3',minor=witness);total_minors+=1
                else:
                    assert all(G.rank(rr)==2 for rr in completed) and G.rank(stack)==3
                    assert set.intersection(*(G.span(rr) for rr in completed))=={0}
                    leaf.update(status='NECESSARY_MATRIX_COMPLETION',completed_block_rows=completed,
                                completed_block_row_bases=[G.basis(rr) for rr in completed],
                                combined_row_basis=G.basis(stack),common_row_intersection=[0])
            leaves.append(leaf);stats[leaf['status']]+=1
        rep['actual_restricted_matrices']=M;rep['completion_leaves']=leaves;rep['completion_status_counts']=dict(stats)
        good=[r for r in leaves if r['status']=='NECESSARY_MATRIX_COMPLETION']
        assert len(good)==(1 if rep['E']==[4,69,132,196] else 0)
        rep['has_necessary_matrix_completion']=bool(good)
    survivors=[];negative=0;positive=0;source_cells=0
    for key,case in case_by_key.items():
        t=transports[key];rep=representatives[t['representative_index']];coords=t['source_to_representative_U_coordinates'];perm=t['source_to_representative_E_permutation']
        actual=[actual_matrix(e,case['U_basis']) for e in case['E']]
        for i,m in enumerate(actual):
            assert rows(m)==congruence(rows(rep['actual_restricted_matrices'][perm[i]]),coords);source_cells+=36
        out={k:v for k,v in case.items() if k!='U_points'};out['actual_transport']=t
        if rep['has_necessary_matrix_completion']:
            assert case['SEM_count']==2;positive+=1
            leaf=next(r for r in rep['completion_leaves'] if r['status']=='NECESSARY_MATRIX_COMPLETION')
            N=pack(congruence(rows(leaf['N']),coords));RR=[rows(m^N) for m in actual]
            assert all(G.rank(rr)==2 for rr in RR) and G.rank([r for rr in RR for r in rr])==3
            assert set.intersection(*(G.span(rr) for rr in RR))=={0}
            out.update(status='NECESSARY_MATRIX_COMPLETION',N=N,completed_block_rows=RR,
                       completed_block_row_bases=[G.basis(rr) for rr in RR],
                       combined_row_basis=G.basis([r for rr in RR for r in rr]));survivors.append(out)
        else:negative+=1;out['status']='ALL652_CORRECTIONS_REJECTED_BY_TRANSPORTED_MINORS'
        case_by_key[key]=out
    assert negative==504 and positive==84 and total_minors==3911
    assert Counter(r['z'] for r in survivors)==Counter({r['z']:4 for r in H['surviving21_hosts']})
    data={'scope':'code20 exact4 rank4 low branch reduces to84necessary physical configurations each2FLAG2SEM',
          'host_cover_sha256':HOST_SHA,'fixed_product_source_sha256':PRODUCT_SHA,
          'all588_unordered_host_rank4_quad_cases':[case_by_key[k] for k in sorted(case_by_key)],
          'six_actual_action_representatives':representatives,'surviving84_necessary_completions':survivors,
          'exact_rank4_type_histogram':dict(type_hist),'rejected_configuration_count':504,
          'no_flag_weight6_premise_used':False,'zero_free_factors_permitted':True,
          'whole_GL8_orientation_covered':False,'actual_tensor_algorithm_found':False,
          'all_remaining_cases_excluded':False,'global_rank19_claim':False,'formal_pending':True,
          'finite_scope':'binary F2 only'}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','complete_physical_configurations':588,'actual_action_classes':6,
            'actual_class_sizes':[r['orbit_size'] for r in representatives],
            'correction_matrices_per_class':652,'static_minor_witnesses':3911,
            'rejected_physical_configurations':504,'surviving_necessary_completions':84,
            'surviving_composition':'2FLAG+2SEM','survivors_per_FLAG_host':4,
            'actual_tensor_transport_cells':tensor_cells,'restricted_matrix_congruence_cells':source_cells,
            'data_sha256':G.sha(HERE/'data.json'),'verifier_sha256':G.sha(Path(__file__)),
            'frozen_dependencies_unchanged':G.sha(HOST)==HOST_SHA and G.sha(PRODUCT)==PRODUCT_SHA,
            'solver_calls':0,'actual_algorithm_found':False,'global_rank18_excluded':False,
            'formal_pending':True,'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
