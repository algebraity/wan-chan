"""Exact own actual-map/cross primitives from accepted c6926d33 source.
The only map-data schema change is the FLAG normalization field name.
No theorem or earlier output is imported.
"""
from itertools import product

def packed(m): return sum(v<<i for i,v in enumerate(m))


def cross(G,T,first,middle,third):
    return [sum(G.dot(T[a][w],r)<<(4*i+j) for i,w in enumerate(middle)
                for j,r in enumerate(third)) for a in first]


def fibers(G,rows):
    space=G.span(rows)
    return [dict(middle_word=b,all_nonzero_third_words=cs) for b in range(1,16)
            if (cs:=[c for c in range(1,16) if sum(c<<(4*i) for i in range(4) if b>>i&1) in space])]


def minor(G,rows,p):
    rr=p['row_indices'];cc=p['column_indices']
    assert len(rr)==len(cc)==len(set(rr))==len(set(cc))==4
    small=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(cc)) for i in rr]
    assert small==p['literal_square_rows'] and G.rank(small)==4 and p['determinant_F2']==1


def maps(G,T,d,sems):
    group={packed(g):(g,gi) for g,gi in G.gl3()};all_images={};stabilizers=set()
    for key,(g,gi) in group.items():
        u=[G.coord(G.mm(G.mm(g,G.mat(a)),gi)) for a in G.U]
        all_images[key]=u
        if G.combo(u,64)==64:
            for transpose in [False,True]:
                images=[G.coord(tuple(G.mat(v)[3*j+i] for i in range(3) for j in range(3))) if transpose else v for v in u]
                stabilizers.add(tuple(images))
    assert len(group)==168 and len(stabilizers)==12
    checked={};normal={};observed=set()
    records=d['all12_actual_x_fixing_conjugation_transpose_maps']+d['all28_actual_SEM_input_inverse_full_covector_normalizations']
    assert len(records)==40
    for r in records:
        key=r['conjugating_matrix'];g,gi=group[key]
        assert packed(gi)==r['inverse_matrix']
        units=all_images[key]
        if r.get('full_transpose',False):units=[G.coord(tuple(G.mat(v)[3*j+i] for i in range(3) for j in range(3))) for v in units]
        inputs=[G.combo(units,v) for v in range(256)]
        inverse={v:i for i,v in enumerate(inputs)};assert len(inverse)==256
        back=[inverse[v] for v in range(256)]
        cv=[sum(G.dot(c,back[u])<<j for j,u in enumerate(G.U)) for c in range(256)]
        assert inputs==r['full_input_map'] and back==r['full_inverse_input_map'] and cv==r['full_original_covector_map']
        for a,b,c in product(G.U,repeat=3):assert G.dot(T[inputs[a]][inputs[b]],inputs[c])==G.dot(T[a][b],c)
        for c,u in product(range(256),G.U):assert G.dot(cv[c],inputs[u])==G.dot(c,u)
        assert r['all512_actual_coefficients_match'] and r['all2048_full_covector_pairings_match']
        checked[id(r)]=(inputs,back,cv)
        if 'actual_SEM_source' in r:
            center=r['actual_SEM_source'];assert center==inputs[64] and center not in normal
            assert key==min(k for k,us in all_images.items() if G.combo(us,64)==center)
            normal[center]=(inputs,back,cv)
        else:assert inputs[64]==64;observed.add(tuple(units))
    assert set(normal)==sems and observed==stabilizers
    return checked,normal


