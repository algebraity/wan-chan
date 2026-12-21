"""Independent exhaustive small matrix replay, without encoder imports."""
from collections import Counter
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=ROOT/'proofs/sl3_F_2/orbit14_two_tight_rank_obstruction/independent_audit.py'
spec=importlib.util.spec_from_file_location('independent_trace_matrix',P)
A=importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)


def candidates(x,y,k):
    matrices=[A.contraction(z) for z in (x,y)]
    radicals=[[z for z in range(256) if A.apply(m,z)==0] for m in matrices]
    L=[z for z in range(256) if all(not A.dot(z,w) for K in radicals for w in K)]
    assert len(L)==16 and A.rank(L)==4
    pre=[]
    for m in matrices:
        G={}
        for z in reversed(range(256)):
            G[A.apply(m,z)]=z
        assert all(b in G for b in L)
        pre.append(G)
    frames=[]
    multiplicities=Counter()
    for bs in itertools.permutations(L[1:],k):
        choices=[[c for c in L if all(A.dot(c,G[bs[j]])==int(i==j)
                                    for G in pre for j in range(k))] for i in range(k)]
        for cs in itertools.product(*choices):
            z=[0]*8
            for b,c in zip(bs,cs):
                z=A.xor_rows(z,A.outer(b,c))
            assert A.rank(z)==k
            assert all(A.rank(A.xor_rows(m,z))==6-k for m in matrices)
            packed=A.pack(z)
            frames.append((bs,cs,packed))
            multiplicities[packed]+=1
    assert len(frames)==(192 if k==2 else 48)
    assert len(multiplicities)==(32 if k==2 else 48)
    assert set(multiplicities.values())==({6} if k==2 else {1})
    return L,frames,[A.unpack(packed) for packed in sorted(multiplicities)]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    data=json.loads((HERE/'data.json').read_text())
    bare_path=ROOT/'proofs/sl3_F_2/regular_extension14_bare_query/input.json'
    bare=json.loads(bare_path.read_text())
    assert data['bare_source_sha256']==bare['encoder_sha256']
    outside=[5,30,227,248]
    reports=[]
    for case in data['cases']:
        index=case['case_index']
        pattern=case['pattern']
        assert pattern==bare['first_family_patterns'][index]
        edges=Counter()
        for c,(n,k) in enumerate(zip(pattern['counts'],pattern['alpha_ones_by_color']),1):
            for alpha in [0]*(n-k)+[1]*k:
                active=tuple(j for j in range(4) if alpha^A.dot(c,j))
                assert len(active)==2
                edges[active]+=1
        assert [[list(e),n] for e,n in sorted(edges.items())]==case['edges']
        tight=[i for i in range(4) if pattern['outside_weights'][i]==6]
        assert len(tight)==3
        central=[i for i in tight if all(edges[tuple(sorted((i,j)))]==2 for j in tight if i!=j)]
        assert len(central)==1
        p=central[0]
        q,r=[j for j in tight if j!=p]
        assert edges[tuple(sorted((q,r)))]==1
        assert [p,q,r]==case['central_and_endpoint_indices']
        inputs=[outside[j] for j in (p,q,r)]
        assert inputs==case['central_and_endpoint_inputs']
        matrices=[A.contraction(x) for x in inputs]
        assert matrices==case['contraction_rows']
        for m,K in zip(matrices,case['radicals']):
            assert A.rank(m)==6
            assert A.span(K)=={z for z in range(256) if A.apply(m,z)==0}
        datasets=[]
        frame_counts=[]
        for pair,k,stored in zip([(inputs[0],inputs[1]),(inputs[0],inputs[2]),(inputs[1],inputs[2])],
                                 [2,2,1],case['candidate_data']):
            L,frames,allowed=candidates(*pair,k)
            assert list(pair)==stored['inputs'] and k==stored['count']
            assert L==stored['allowed_vectors'] and len(frames)==stored['frame_count']
            assert set(frames)=={(tuple(f['b']),tuple(f['c']),f['matrix']) for f in stored['frames']}
            assert allowed==stored['matrices']
            datasets.append(allowed)
            frame_counts.append(len(frames))
        passing=[]
        first_count=both_count=0
        stage_histogram=Counter()
        for ia,left in enumerate(datasets[0]):
            for ib,right in enumerate(datasets[1]):
                shared=A.xor_rows(left,right)
                if A.rank(shared)!=4 or A.rank(A.xor_rows(matrices[0],shared))!=2:
                    continue
                passing.append([ia,ib])
                for corner in datasets[2]:
                    x=A.xor_rows(left,corner)
                    y=A.xor_rows(right,corner)
                    ranks=(A.rank(x),A.rank(A.xor_rows(matrices[1],x)),
                           A.rank(y),A.rank(A.xor_rows(matrices[2],y)))
                    stage_histogram[ranks]+=1
                    first_count+=ranks[:2]==(3,3)
                    both_count+=ranks==(3,3,3,3)
        assert passing==case['central_pairs'] and len(passing)==16
        assert first_count==case['first_endpoint_pass']==0
        assert both_count==case['both_endpoints_pass']==0
        assert case['central_pair_tests']==1024 and case['endpoint_tests']==768
        reports.append(dict(case_index=index,inputs=inputs,
            candidate_counts=[len(d) for d in datasets],ordered_frames=frame_counts,
            central_pair_tests=1024,central_pairs_passing=16,endpoint_tests=768,
            first_endpoint_pass=first_count,both_endpoints_pass=both_count,
            complete_rank_tuple_histogram=[dict(ranks=list(k),count=v) for k,v in sorted(stage_histogram.items())]))
    assert [r['case_index'] for r in reports]==[0,1,2,3]
    out=dict(status='PASS',scope='Conditional orbit14 three-tight matrix theorem; Lean pending',
             source_hashes={str(p.relative_to(ROOT)):sha(p) for p in [HERE/'README.md',HERE/'data.json',bare_path,P]},
             actual_matrix_cells_rebuilt=4*3*64,cases=reports,
             central_pair_tests=4096,endpoint_tests=3072,
             no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='cases'}))


if __name__=='__main__':
    main()
