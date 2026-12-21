"""Clean same-original-column mixed-J3 cross-kernel obstruction.

The complete mathematical specification precedes this source. Only literal
positive bit arithmetic/normalizations were copied from the local calibration
041fe029e50971505883e58d520671b53231a051fee09df053d866882d707a4d.
There are no exploratory or negative runtime dependencies, original frame
samples, parameter-word searches, or constituent verifier imports.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import argparse
import hashlib
import json
import time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
WB=[1,4,64,128]
NB=[2,8,16,32]
UNITS=[1<<i for i in range(8)]
ANNX=[1,2,4,8,16,32,128]
BM=[2,4,8,32,64,128,17,272]
X=64
REPS=[130,99,210,33]
SPEC='f96e58f5bfb42bc323c12131d7afd7b8d362f8e8b64e994c1ffd87b05a4fb5d7'

def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    r = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            r ^= b
    return r


def span(bs):
    r = {0}
    for b in bs:
        r |= {x ^ b for x in tuple(r)}
    return r


def reduced(vs):
    p = {}
    for v in vs:
        for j in sorted(p, reverse=True):
            if v >> j & 1:
                v ^= p[j]
        if v:
            j = v.bit_length()-1
            for k in p:
                if p[k] >> j & 1:
                    p[k] ^= v
            p[j] = v
    return tuple(p[j] for j in sorted(p, reverse=True))


def rank(vs):
    return len(reduced(vs))


def rem(v, bs):
    for b in bs:
        if v >> (b.bit_length()-1) & 1:
            v ^= b
    return v


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def subspaces(axes, k):
    for piv in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for word in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for bit, (i, j) in enumerate(free):
                if word >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def mul(a, b):
    r = 0
    for i, j, k in product(range(3), repeat=3):
        r ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return r


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(bm)) for b in bm] for a in bm]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    return table


def full_transports(T):
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    mats = [lin(bm, word) for word in range(256)]
    coord = {m: i for i, m in enumerate(mats)}
    assert len(coord) == 256
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = sum(((cols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        invcols = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = sum(((invcols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        assert mul(g, gi) == mul(gi, g) == 273
        gl.append((g, gi))
    assert len(gl) == 168
    out, trace_cells, dual_cells = [], 0, 0
    for x in range(1, 256):
        if mul(mats[x], mats[x]) != mats[x] or rank(T[x][a] for a in UNITS) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl if mul(mul(g, mats[x]), gi) == mats[X])
        images = [coord[mul(mul(g, mats[a]), gi)] for a in UNITS]
        back = [coord[mul(mul(gi, mats[a]), g)] for a in UNITS]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[a] for a in UNITS]
        assert lin(images, x) == X and all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(T[x][a] for a in UNITS)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[UNITS[i]][UNITS[j]], UNITS[k])
            trace_cells += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dual_cells += 1
        out.append(dict(actual_semisimple_center=x, full_input_images=images,
                        full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(out) == 28 and (trace_cells, dual_cells) == (14336, 57344)
    return out, trace_cells, dual_cells




def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def kernel(columns):
    pivots, relations = {}, []
    for i, value in enumerate(columns):
        tag=1<<i
        while value:
            p=value.bit_length()-1
            if p in pivots:
                value^=pivots[p][0]
                tag^=pivots[p][1]
            else:
                pivots[p]=(value,tag)
                break
        if not value:
            assert tag and not lin(columns,tag)
            relations.append(tag)
    assert rank(relations)==len(relations)==len(columns)-len(pivots)
    return relations


def outer(b,c):
    return sum(c<<(4*i) for i in range(4) if b>>i&1)


def cross_rows(T, wx, wy):
    assert len(wx)==len(wy)==4
    return [sum(dot(T[a][w],v)<<(4*i+j)
                for i,w in enumerate(wx) for j,v in enumerate(wy)) for a in UNITS]


def actual_minor(rows, d, width):
    selected=[]
    for i,row in enumerate(rows):
        if rank([rows[j] for j in selected]+[row])>len(selected):
            selected.append(i)
        if len(selected)==d:break
    assert len(selected)==d
    cs=next(c for c in combinations(range(width),d)
            if rank([sum(((rows[i]>>j)&1)<<k for k,j in enumerate(c))
                     for i in selected])==d)
    small=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(cs)) for i in selected]
    assert rank(small)==d
    return dict(row_indices=selected,column_indices=list(cs),square_rows=small,determinant_F2=1)


def separator(target, generators, width=16):
    bs=reduced(generators)
    residual=rem(target,bs)
    assert residual
    bit=(residual&-residual).bit_length()-1
    f=sum(((rem(1<<i,bs)>>bit)&1)<<i for i in range(width))
    assert dot(f,target) and all(not dot(f,v) for v in generators)
    return f


def geometry(T):
    mats=[lin(BM,v) for v in range(256)]
    gram=[sum(trace(mul(a,b))<<i for i,b in enumerate(BM)) for a in BM]
    assert rank(gram)==8
    point_rows={v:[T[v][u] for u in UNITS] for v in range(1,256)}
    ranks={v:rank(rows) for v,rows in point_rows.items()}
    assert Counter(ranks.values())=={4:49,6:206}
    sem={v for v in range(1,256) if mul(mats[v],mats[v])==mats[v]}
    flag={v for v in range(1,256) if not mul(mats[v],mats[v]) and ranks[v]==4}
    assert len(sem)==28 and len(flag)==21 and sem|flag=={v for v in ranks if ranks[v]==4}
    assert ann(point_rows[X])==span(WB) and span(point_rows[X])==span(NB)
    domains=[];census=Counter();targets={}
    for si,S in enumerate(subspaces(ANNX,6)):
        E=ann(S);v=min(E-{0,X});z=v^X
        outputs=[T[v][w] for w in WB];j=rank(outputs)
        rr=sorted([ranks[v],ranks[z]])
        domains.append(dict(S6_index=si,full_S6_basis=S,full_E2_basis=[X,v],actual_J_outputs=outputs,actual_J_rank=j,other_point_ranks=rr))
        census['J'+str(j)]+=1
        if j!=3:continue
        if rr==[6,6]:census['regular_regular_J3']+=1;continue
        assert rr==[4,6]
        y=v if ranks[v]==4 else z;z=y^X
        wy=list(reduced(ann(point_rows[y])));rows=cross_rows(T,WB,wy);L=list(reduced(rows))
        assert len(wy)==4 and len(L)==6 and X not in span(wy)
        assert span(kernel(rows))==span([X,y])
        assert y not in span(WB) and all(T[y][w]==T[z][w] for w in span(WB))
        Q=span(T[y][w] for w in WB)
        assert len(Q)==8 and all(not dot(c,w) for c in Q for w in span(wy))
        first_f=[1<<(m.bit_length()-1) for m in L]
        assert [[dot(f,m) for m in L] for f in first_f]==[[int(i==j) for j in range(6)] for i in range(6)]
        rankone=sorted(m for m in span(L) if rank((m>>(4*i))&15 for i in range(4))==1)
        byproducts={outer(b,c) for b,c in product(range(1,16),repeat=2) if not rem(outer(b,c),L)}
        assert set(rankone)==byproducts
        fibers={b:list(reduced(c for c in range(16) if not rem(outer(b,c),L))) for b in range(1,16)}
        R3=list(reduced(rankone));caps={b:1+len(fibers[b]) for b in range(1,16)}
        eta=[];segre=None
        if rankone:
            assert len(rankone)==5 and len(R3)==3
            assert sorted(len(fibers[b]) for b in fibers)==[0]*12+[1,1,2]
            b0,=[b for b in fibers if len(fibers[b])==2]
            dirs=[b for b in fibers if fibers[b]];B2=list(reduced(dirs));C2=fibers[b0]
            others=[b for b in dirs if b!=b0];c0,=span(fibers[others[0]])&span(fibers[others[1]])-{0}
            assert len(B2)==len(C2)==2 and c0 in span(C2) and b0 in span(B2)
            assert set(rankone)=={outer(b0,c) for c in span(C2)-{0}}|{outer(b,c0) for b in span(B2)-{0}}
            segre=dict(distinguished_middle_b0=b0,distinguished_third_c0=c0,middle_B2_basis=B2,third_C2_basis=C2)
            quotient=list(reduced(rem(m,R3) for m in L));assert len(quotient)==3
            for q in quotient:
                bit=q.bit_length()-1
                eta.append(sum(((rem(1<<i,R3)>>bit)&1)<<i for i in range(16)))
            assert all(not dot(f,m) for f in eta for m in R3)
            assert rank(sum(dot(f,m)<<i for i,f in enumerate(eta)) for m in L)==3
        else:
            assert not R3 and all(v==1 for v in caps.values())
        k,=span(WB)&span(wy)-{0}
        typ='SEM' if y in sem else 'FLAG';kt='SEM' if k in sem else 'FLAG'
        census[typ+'_y_'+kt+'_k']+=1
        targets[y]=dict(S6_index=si,x=X,y=y,z=z,k=k,y_type=typ,k_type=kt,physical_Wx_basis=WB,physical_Wy_basis=wy,actual_full_Q3_basis=list(reduced(Q)),all8_actual_cross_first_rows=rows,actual_L6_basis=L,positive_actual_first_rank6_minor=actual_minor(rows,6,16),all6_L_coordinate_functionals=first_f,all_actual_rankone_matrices=rankone,actual_rankone_span_basis=R3,all15_actual_middle_fiber_bases=[[b,fibers[b]] for b in range(1,16)],all15_middle_multiplicity_caps=[caps[b] for b in range(1,16)],actual_two_Segre_lines=segre,all3_actual_R3_quotient_functionals=eta)
    assert len(domains)==127 and len(targets)==27
    assert census=={'J2':13,'J3':36,'J4':78,'regular_regular_J3':9,'SEM_y_SEM_k':12,'SEM_y_FLAG_k':3,'FLAG_y_SEM_k':6,'FLAG_y_FLAG_k':6}
    return mats,gram,point_rows,domains,targets,dict(census)


def transpose(m):
    return sum(((m>>(3*i+j))&1)<<(3*j+i) for i,j in product(range(3),repeat=2))


def physical_transport_cover(T,mats,targets):
    normals,ntc,ndc=full_transports(T)
    coord={m:v for v,m in enumerate(mats)};stab=[]
    for cols in product(range(1,8),repeat=3):
        if rank(cols)!=3:continue
        g=sum(((cols[j]>>i)&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
        ic=[next(v for v in range(1,8) if lin(cols,v)==1<<i) for i in range(3)]
        gi=sum(((ic[j]>>i)&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
        if mul(mul(g,mats[X]),gi)!=mats[X]:continue
        for tr in [False,True]:
            images=[coord[mul(mul(g,transpose(mats[u]) if tr else mats[u]),gi)] for u in UNITS]
            back=[next(v for v in range(256) if lin(images,v)==u) for u in UNITS]
            dinv={sum(dot(c,v)<<i for i,v in enumerate(images)):c for c in range(256)}
            dual=[dinv[u] for u in UNITS]
            stab.append(dict(full_input_images=images,full_inverse_input_images=back,full_original_covector_images=dual,conjugating_matrix=g,conjugating_inverse=gi,uses_full_matrix_transpose=tr))
    assert len(stab)==12 and len({tuple(t['full_input_images']) for t in stab})==12
    def check_map(t,x):
        im,bk,du=[t[k] for k in ['full_input_images','full_inverse_input_images','full_original_covector_images']]
        assert lin(im,x)==X and all(lin(bk,lin(im,v))==v for v in range(256))
        for a,b,c in product(UNITS,repeat=3):
            assert dot(T[lin(im,a)][lin(im,b)],lin(im,c))==dot(T[a][b],c)
        for c,i in product(range(256),range(8)):
            assert dot(lin(du,c),im[i])==dot(c,UNITS[i])
    for t in stab:check_map(t,X)
    bindings=[]
    for y in targets:
        hits=[(rep,i) for rep in REPS for i,t in enumerate(stab) if lin(t['full_input_images'],y)==rep]
        assert hits
        rep,i=hits[0];t=stab[i]
        assert lin(t['full_input_images'],targets[y]['k'])==targets[rep]['k']
        assert {lin(t['full_input_images'],v) for v in span(targets[y]['physical_Wy_basis'])}==span(targets[rep]['physical_Wy_basis'])
        bindings.append(dict(canonical_y=y,representative_y=rep,actual_x_fixing_automorphism_index=i))
    assert Counter(r['representative_y'] for r in bindings)=={130:12,99:3,210:6,33:6}
    composed=[]
    for ni,n in enumerate(normals):
        for si,s in enumerate(stab):
            im=[lin(s['full_input_images'],v) for v in n['full_input_images']]
            bk=[lin(n['full_inverse_input_images'],v) for v in s['full_inverse_input_images']]
            du=[lin(s['full_original_covector_images'],v) for v in n['full_original_covector_images']]
            t=dict(original_SEM_x=n['actual_semisimple_center'],normalization_index=ni,stabilizer_index=si,full_input_images=im,full_inverse_input_images=bk,full_original_covector_images=du)
            check_map(t,t['original_SEM_x']);composed.append(t)
    assert len(composed)==336
    full=[]
    for ni,n in enumerate(normals):
        x=n['actual_semisimple_center'];back=n['full_inverse_input_images']
        for r in bindings:
            y=lin(back,r['canonical_y']);rep=r['representative_y'];mi=12*ni+r['actual_x_fixing_automorphism_index'];m=composed[mi]
            assert lin(m['full_input_images'],x)==X and lin(m['full_input_images'],y)==rep
            wx=[lin(m['full_inverse_input_images'],u) for u in WB]
            wy=[lin(m['full_inverse_input_images'],u) for u in targets[rep]['physical_Wy_basis']]
            assert span(wx)==ann(T[x][u] for u in UNITS) and span(wy)==ann(T[y][u] for u in UNITS)
            rows=cross_rows(T,wx,wy)
            assert span(rows)==span(targets[rep]['actual_L6_basis'])
            assert span(kernel(rows))==span([x,y])
            full.append(dict(original_SEM_x=x,original_low_rank4_y=y,original_rank6_z=x^y,representative_y=rep,composed_full_map_index=mi,full_original_Wx_basis=wx,full_original_Wy_basis=wy,all8_original_cross_first_rows=rows))
    assert len(full)==756 and len({(r['original_SEM_x'],r['original_low_rank4_y']) for r in full})==756
    expected=set()
    for n in normals:
        x=n['actual_semisimple_center'];wx=ann(T[x][u] for u in UNITS)
        for y in range(1,256):
            if rank(T[y][u] for u in UNITS)!=4:continue
            if rank(T[x^y][u] for u in UNITS)!=6:continue
            if rank(T[y][w] for w in wx)!=3:continue
            expected.add((x,y))
    assert expected=={(r['original_SEM_x'],r['original_low_rank4_y']) for r in full}
    return dict(all28_actual_source_normalizations=normals,all12_actual_x_fixing_conjugation_transpose_maps=stab,all27_canonical_physical_orbit_bindings=bindings,all336_composed_full_input_inverse_covector_maps=composed,all756_original_mixed_physical_pair_bindings=full,base_trace_coefficients=ntc,base_full_dual_pairings=ndc,stabilizer_trace_coefficients=12*512,stabilizer_full_dual_pairings=12*256*8,composed_trace_coefficients=336*512,composed_full_dual_pairings=336*256*8)


def row_basis_with_certificates(rows):
    pivots={}
    for i,row in enumerate(rows):
        tag=1<<i
        while row:
            p=row.bit_length()-1
            if p in pivots:
                row^=pivots[p][0];tag^=pivots[p][1]
            else:
                pivots[p]=(row,tag);break
    return pivots


def row_certificate(rows,pivots,target,columns):
    left=target;tag=0
    while left:
        p=left.bit_length()-1
        assert p in pivots
        left^=pivots[p][0];tag^=pivots[p][1]
    assert lin(rows,tag)==target
    for i,c in enumerate(columns):assert dot(tag,c)==((target>>i)&1)
    return tag


def candidate_lists(caps):
    def visit(b,left,chosen):
        if b==16:
            if left==0:yield chosen
            return
        for n in range(min(caps[b-1],left)+1):
            yield from visit(b+1,left-n,chosen+(b,)*n)
    yield from visit(1,10,())


def model_cover(target):
    L=target['actual_L6_basis'];R3=target['actual_rankone_span_basis'];fs=target['all6_L_coordinate_functionals'];eta=target['all3_actual_R3_quotient_functionals'];caps=target['all15_middle_multiplicity_caps']
    records=[];census=Counter();row_count=0;rank_bad=0
    for bs in candidate_lists(caps):
        D=kernel(bs)
        if len(D)!=6:
            physical=[sum(((b>>i)&1)<<j for j,b in enumerate(bs)) for i in range(4)]
            u=kernel(physical)[0]
            assert u and all(not dot(u,b) for b in bs)
            records.append(dict(b=list(bs),outcome='rank_below4',positive_nonzero_physical_B_kernel=u));rank_bad+=1
            continue
        assert rank(bs)==4
        tensors=[outer(b,1<<j) for b in bs for j in range(4)]
        columns=[sum((rem(v,L) if q>>(i//4)&1 else 0)<<(16*k)
                     for k,q in enumerate(D)) for i,v in enumerate(tensors)]
        rows=[sum(((v>>i)&1)<<j for j,v in enumerate(columns)) for i in range(96)]
        C=kernel(columns)
        piv=row_basis_with_certificates(rows)
        assert len(piv)==40-len(C)
        imagecols=[sum((v if q>>(i//4)&1 else 0)<<(16*k)
                       for k,q in enumerate(D)) for i,v in enumerate(tensors)]
        images=[lin(imagecols,c) for c in C]
        assert all(not rem((im>>(16*i))&65535,L) for im in images for i in range(6))
        def equation(q,f):
            return sum((dot(f,v) if q>>(i//4)&1 else 0)<<i for i,v in enumerate(tensors))
        joint=[sum(((im>>(16*i))&65535)<<(16*j) for j,im in enumerate(images)) for i in range(6)]
        common=kernel(joint)
        positive=[]
        if common:
            q=lin(D,common[0]);assert q and not lin(bs,q)
            positive=[row_certificate(rows,piv,equation(q,f),columns) for f in fs]
            witness=dict(original_D_word=q)
            kind='fixed_nonzero_first_kernel'
        else:
            output=list(reduced((im>>(16*i))&65535 for im in images for i in range(6)))
            if len(output)<6:
                w=next(w for w in L if rem(w,output));f=separator(w,output)
                positive=[row_certificate(rows,piv,equation(q,f),columns) for q in D]
                assert dot(f,w)==1 and all(not dot(f,v) for v in output)
                witness=dict(positive_actual_L_matrix=w,positive_full_matrix_functional=f)
                kind='fixed_proper_physical_image'
            else:
                assert len(R3)==len(eta)==3
                qjoint=[sum(rem((im>>(16*i))&65535,R3)<<(16*j)
                            for j,im in enumerate(images)) for i in range(6)]
                qker=kernel(qjoint);assert len(qker)>=4
                ds=[lin(D,w) for w in qker[:4]]
                assert rank(ds)==4 and all(not lin(bs,d) for d in ds)
                for d in ds:
                    for f in eta:positive.append(row_certificate(rows,piv,equation(d,f),columns))
                witness=dict(all4_independent_original_D_words=ds)
                kind='fixed_D4_image_in_actual_R3'
        assert len(positive)==(12 if kind=='fixed_D4_image_in_actual_R3' else 6)
        row_count+=len(positive);census[kind]+=1
        records.append(dict(b=list(bs),outcome=kind,complete_C_constraint_rank=len(piv),complete_40bit_C_kernel_basis=C,positive_original96row_combination_masks=positive,witness=witness))
    expected=23881 if R3 else 3003
    assert len(records)==expected and rank_bad==(21 if R3 else 0)
    known={130:{'fixed_nonzero_first_kernel':16828,'fixed_proper_physical_image':6928,'fixed_D4_image_in_actual_R3':104},33:{'fixed_nonzero_first_kernel':16684,'fixed_proper_physical_image':7142,'fixed_D4_image_in_actual_R3':34},99:{'fixed_nonzero_first_kernel':3003},210:{'fixed_nonzero_first_kernel':3003}}
    assert dict(census)==known[target['y']]
    return dict(representative_y=target['y'],all_middle_lists=expected,rank_deficient_B_lists=rank_bad,rank_four_B_lists=expected-rank_bad,positive_certificate_census=dict(census),positive_row_identities=row_count,direct_original_C_column_pairings=40*row_count,all_original_middle_list_certificates=records)


def compute(geometry_only=False):
    assert sha(HERE/'README.md')==SPEC
    T=actual();mats,gram,points,domains,targets,census=geometry(T)
    trans=physical_transport_cover(T,mats,targets)
    covers=[]
    if not geometry_only:
        for y in REPS:covers.append(model_cover(targets[y]))
        assert sum(c['all_middle_lists'] for c in covers)==53768
        assert sum(c['rank_four_B_lists'] for c in covers)==53726
        assert sum(c['positive_row_identities'] for c in covers)==323184
    symmetry=0
    for perm in permutations(range(3)):
        for a,b,c in product(UNITS,repeat=3):
            args=[a,b,c]
            assert dot(T[a][b],c)==dot(T[args[perm[0]]][args[perm[1]]],args[perm[2]])
            symmetry+=1
    assert symmetry==3072
    out=dict(schema_version=1,scope='self-contained binary mixed-J3 local ten-column cross-kernel obstruction with same-original H10/AH6/BH4/ABzero application',mathematical_specification_sha256=SPEC,geometry_preflight_only=geometry_only,immutable_dependencies={},negative_mathematical_predecessors=[],actual_literal_matrix_basis=BM,actual_trace_Gram_rows=gram,actual_trace_Gram_rank=8,all127_actual_S6_domains=domains,exact_actual_plane_type_census=census,all27_actual_mixed_cross_space_contexts=[targets[y] for y in sorted(targets)],all4_actual_representative_middle_list_covers=covers,actual_complete_input_inverse_covector_transport_cover=trans,all6_original_family_permutations=[list(p) for p in permutations(range(3))],actual_whole_mode_symmetry_coefficients=symmetry,all40_original_C_restriction_bits_independent=True,all_zero_repeated_C_and_invisible_original_lifts_retained=True,no_independent_A_resampling_or_arbitrary_GL4_tensor_identification=True,point_weight4_or5_common_radical_bound_and_H9_negatives_unused=True,original_outside_P_word_not_restricted=True,local_ten_column_cross_factorization_excluded=not geometry_only,precise_H10_mixed_J3_excluded=not geometry_only,regular_regular_J3_excluded=False,J2_excluded=False,whole_H10_excluded=False,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
    assert out==json.loads(json.dumps(out))
    return out


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--geometry-preflight',action='store_true');ap.add_argument('--preflight',action='store_true');ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
    assert not(args.freeze and (args.preflight or args.geometry_preflight))
    start=time.monotonic();data=compute(args.geometry_preflight)
    if args.freeze:
        assert not(HERE/'data.json').exists() and not(HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    elif not args.preflight and not args.geometry_preflight:
        assert data==json.loads((HERE/'data.json').read_text())
    result=dict(status='GEOMETRY_PREFLIGHT_ONLY_NO_NEGATIVE_ACCEPTANCE' if args.geometry_preflight else 'MIXED_J3_SAME_ORIGINAL_TEN_COLUMN_CROSS_KERNEL_ALL_POSITIVE_CERTIFICATES_PASS',source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=SPEC,data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,actual_cross_contexts=27,actual_source_normalizations=28,actual_stabilizer_maps=12,original_physical_pair_bindings=756,actual_representatives=4,all_middle_lists=53768 if not args.geometry_preflight else 0,rank_four_B_lists=53726 if not args.geometry_preflight else 0,positive_row_identities=323184 if not args.geometry_preflight else 0,direct_original_C_column_pairings=12927360 if not args.geometry_preflight else 0,actual_regular_regular_J3_or_J2_or_wholeH10_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    if args.freeze:(HERE/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
