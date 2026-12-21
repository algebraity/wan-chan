"""Independent complete regeneration and finite rank replay; no solver imports."""
import hashlib
import itertools
import json
from pathlib import Path
import subprocess
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SCRATCH=ROOT/'.work/literature_recovery/orbit14_two_tight_rank_obstruction'


def dot(x,y):
    return (x&y).bit_count()%2


def rank(rows,width=8):
    rows=list(rows)
    k=0
    for j in range(width):
        p=next((i for i in range(k,len(rows)) if rows[i]>>j&1),None)
        if p is None:
            continue
        rows[k],rows[p]=rows[p],rows[k]
        for i in range(len(rows)):
            if i!=k and rows[i]>>j&1:
                rows[i]^=rows[k]
        k+=1
    return k


def span(basis):
    out={0}
    for b in basis:
        out|={x^b for x in out}
    return out


def combine(basis,x):
    z=0
    for j,b in enumerate(basis):
        if x>>j&1:
            z^=b
    return z


def matrix_product(a,b):
    return [sum(a[3*i+k]*b[3*k+j] for k in range(3))%2
            for i in range(3) for j in range(3)]


def xor_rows(a,b):
    return [x^y for x,y in zip(a,b)]


def outer(b,c):
    return [c if b>>i&1 else 0 for i in range(8)]


def pack(rows):
    return sum(x<<(8*i) for i,x in enumerate(rows))


def unpack(x):
    return [(x>>(8*i))&255 for i in range(8)]


def actual_tensor():
    basis=[]
    for i,j in [(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]:
        b=[0]*9
        b[3*i+j]=1
        basis.append(b)
    basis.extend([[1,0,0,0,1,0,0,0,0],[0,0,0,0,1,0,0,0,1]])
    out=[]
    for a in basis:
        plane=[]
        for b in basis:
            ab,ba=matrix_product(a,b),matrix_product(b,a)
            bracket=[x^y for x,y in zip(ab,ba)]
            row=[]
            for c in basis:
                t=matrix_product(bracket,c)
                row.append(t[0]^t[4]^t[8])
            plane.append(row)
        out.append(plane)
    for i,j,k in itertools.product(range(8),repeat=3):
        assert out[i][j][k]==out[j][i][k]==out[i][k][j]
        assert i!=j or out[i][j][k]==0
    return out


TAU=actual_tensor()


def contraction(x):
    return [sum((sum(TAU[i][j][k] for i in range(8) if x>>i&1)%2)<<k
                for k in range(8)) for j in range(8)]


def apply(rows,x):
    return sum(dot(row,x)<<i for i,row in enumerate(rows))


def factor_reverse(matrix):
    cols=[sum(((matrix[i]>>j)&1)<<i for i in range(8)) for j in range(8)]
    b=[]
    for col in reversed(cols):
        if col not in span(b):
            b.append(col)
    assert len(b)==4
    coords={combine(b,q):q for q in range(16)}
    c=[sum(((coords[cols[j]]>>i)&1)<<j for j in range(8)) for i in range(4)]
    assert rank(b)==rank(c)==4
    made=[0]*8
    for bi,ci in zip(b,c):
        made=xor_rows(made,outer(bi,ci))
    assert made==matrix
    return b,c


def split(matrix,projections,factor=None):
    b,c=factor_reverse(matrix) if factor is None else factor
    results=[]
    for h in projections:
        z=[0]*8
        for i,j in itertools.product(range(4),repeat=2):
            if h>>(4*i+j)&1:
                z=xor_rows(z,outer(b[i],c[j]))
        assert rank(z)==rank(xor_rows(matrix,z))==2
        results.append(pack(z))
    assert len(set(results))==560
    return sorted(results)


def check_recorded_factor(matrix,record):
    b,c=record['left_columns'],record['right_columns']
    assert len(b)==len(c)==4 and rank(b)==rank(c)==4
    z=[0]*8
    for bi,ci in zip(b,c):
        z=xor_rows(z,outer(bi,ci))
    assert z==matrix


def main():
    started=time.time()
    SCRATCH.mkdir(parents=True,exist_ok=True)
    data_path=HERE/'data.json'
    data=json.loads(data_path.read_text())
    projections=[]
    for h in range(65536):
        rows=[(h>>(4*i))&15 for i in range(4)]
        if rank(rows,4)==rank([row^(1<<i) for i,row in enumerate(rows)],4)==2:
            # Independent equivalence: all passing matrices are projections.
            assert all(combine([apply(rows,1<<j) for j in range(4)],row)==row
                       for row in [apply(rows,1<<j) for j in range(4)])
            projections.append(h)
    assert projections==data['projection_matrices_packed4'] and len(projections)==560
    outside=[5,30,227,248]
    patterns=[]
    for counts in sorted(set(itertools.permutations([3,5,5]))|set(itertools.permutations([4,4,5]))):
        for ones in itertools.product(*(range(n+1) for n in counts)):
            w=[sum(ones[c-1] if not dot(c,r) else counts[c-1]-ones[c-1]
                   for c in range(1,4)) for r in range(4)]
            if min(w)>=6:
                patterns.append(dict(counts=list(counts),ones=list(ones),weights=w))
    # Do not assume an encoder order: read its frozen metadata and reconstruct
    # the requested case profiles directly, then check all actual edge counts.
    bare=json.loads((ROOT/'proofs/sl3_F_2/regular_extension14_bare_query/input.json').read_text())
    assert len(patterns)==18
    assert {(tuple(p['counts']),tuple(p['ones']),tuple(p['weights'])) for p in patterns}=={
        (tuple(p['counts']),tuple(p['alpha_ones_by_color']),tuple(p['outside_weights']))
        for p in bare['first_family_patterns']}
    lines=['2']
    checked_cases=[]
    for case in data['cases']:
        p,q=case['tight_inputs']
        r=case['near_input']
        matrices=[contraction(x) for x in (p,q,r)]
        assert matrices==case['actual_matrices']
        assert all(rank(m)==6 for m in matrices)
        radicals=[[z for z in range(256) if apply(m,z)==0] for m in matrices[:2]]
        assert all(len(k)==4 for k in radicals)
        L=[z for z in range(256) if all(not dot(z,k) for K in radicals for k in K)]
        assert len(L)==16 and rank(L)==4
        pre=[]
        for m in matrices[:2]:
            images={}
            for z in reversed(range(256)):
                images[apply(m,z)]=z
            assert all(b in images for b in L)
            pre.append(images)
        frames=0
        shared={}
        for b1,b2 in itertools.permutations(L[1:],2):
            b=[b1,b2]
            choices=[]
            for i in range(2):
                choices.append([c for c in L if all(dot(c,G[b[j]])==int(i==j)
                                                  for G in pre for j in range(2))])
            for c1,c2 in itertools.product(*choices):
                z=xor_rows(outer(b1,c1),outer(b2,c2))
                assert rank(z)==2
                assert all(rank(xor_rows(m,z))==4 for m in matrices[:2])
                shared.setdefault(pack(z),0)
                shared[pack(z)]+=1
                frames+=1
        assert frames==192 and len(shared)==32 and set(shared.values())=={6}
        assert set(shared)=={pack(d['shared_rows']) for d in case['shared_records']}
        lines.append(f"{case['case']} 32 {pack(matrices[2])}")
        split_sets={}
        different_basis_count=0
        for row in case['shared_records']:
            z=row['shared_rows'];key=pack(z)
            left,right=[xor_rows(m,z) for m in matrices[:2]]
            assert left==row['left_residual_rows'] and right==row['right_residual_rows']
            for m,side in [(left,'left'),(right,'right')]:
                check_recorded_factor(m,row[side+'_factorization'])
                if factor_reverse(m)[0]!=row[side+'_factorization']['left_columns']:
                    different_basis_count+=1
            ls,rs=split(left,projections),split(right,projections)
            for m,side,got in [(left,'left',ls),(right,'right',rs)]:
                f=row[side+'_factorization']
                assert got==split(m,projections,(f['left_columns'],f['right_columns']))
            split_sets[key]=(set(ls),set(rs))
            lines.append(f'{key} 560 560')
            lines.extend([' '.join(map(str,ls)),' '.join(map(str,rs))])
        ex={key:pack(value) for key,value in case['minimum_example'].items()}
        assert ex['shared'] in split_sets
        ls,rs=split_sets[ex['shared']]
        assert ex['left'] in ls and ex['right'] in rs
        assert rank(unpack(pack(matrices[2])^ex['left']^ex['right']))==4
        # Independently determine each retained first factor's edge, using
        # source metadata only for the fixed counts/alpha-one histogram.
        records=bare['cases']
        meta=next(c for c in records if c.get('case_index',c.get('case'))==case['case'])
        if 'metadata' in meta:
            meta=meta['metadata']
        colors=meta['fixed_R_colors']
        alphas=meta['fixed_extension_bits']
        expected_colors=[]
        expected_alphas=[]
        for c,(n,k) in enumerate(zip(meta['counts'],meta['alpha_ones_by_color']),1):
            expected_colors.extend([c]*n)
            expected_alphas.extend([0]*(n-k)+[1]*k)
        expected_colors.extend([0]*5)
        expected_alphas.extend([0]*5)
        assert colors==expected_colors and alphas==expected_alphas
        assert sorted(meta['counts'])==[4,4,5]
        edges={pair:0 for pair in itertools.combinations(outside,2)}
        for color,alpha in zip(colors,alphas):
            active=[outside[t] for t in range(4) if alpha^dot(color,t)]
            if color==0:
                assert active==[]
                continue
            assert len(active)==2
            edges[tuple(active)]+=1
        s=next(x for x in outside if x not in (p,q,r))
        assert edges[tuple(sorted((r,s)))]==3
        assert all(v==2 for pair,v in edges.items() if pair!=tuple(sorted((r,s))))
        assert [sum((alpha^dot(color,t)) for color,alpha in zip(colors,alphas))
                for t in range(4)]==meta['outside_weights']
        checked_cases.append(dict(case=case['case'],actual_matrices_rebuilt=True,
            shared_frames=frames,shared_matrices=32,frames_per_shared=6,
            radical_dimensions=[2,2],common_annihilator_dimension=4,
            different_factor_bases=different_basis_count,
            split_sets_rebuilt=64,split_count_per_set=560,
            edge_multiplicities=[dict(inputs=list(pair),terms=n) for pair,n in edges.items()],
            recorded_minimum_example_passed=True))
    payload=SCRATCH/'input.txt'
    payload.write_text('\n'.join(lines)+'\n')
    binary=SCRATCH/'audit'
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'independent_audit.cpp'),'-o',str(binary)],check=True)
    with payload.open() as f:
        result=subprocess.run([str(binary)],stdin=f,capture_output=True,text=True,check=True)
    replay=json.loads(result.stdout)
    for got,want in zip(replay,data['cases']):
        assert got['case']==want['case']
        assert got['rank_histogram']==want['rank_histogram']
        assert got['minimum_residual_rank']==want['minimum_residual_rank']==4
        assert sum(got['rank_histogram'])==data['checked_pairs_per_case']==10035200
    hashes={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
            for p in [data_path,HERE/'independent_audit.py',HERE/'independent_audit.cpp',
                      ROOT/'proofs/sl3_F_2/regular_extension14_bare_query/input.json',
                      ROOT/'code/verification/sl3.py']}
    assert hashes['proofs/sl3_F_2/regular_extension14_bare_query/input.json']==data['bare_input_sha256']
    assert hashes['code/verification/sl3.py']==data['source_tensor_sha256']
    out=dict(status='PASS',scope='Conditional orbit14 two-tight profiles only; Lean pending',
             source_hashes=hashes,projection_matrices_tested=65536,
             rank_two_projections=560,cases=checked_cases,rank_replay=replay,
             total_remainder_ranks_checked=20070400,
             seconds=time.time()-started)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
