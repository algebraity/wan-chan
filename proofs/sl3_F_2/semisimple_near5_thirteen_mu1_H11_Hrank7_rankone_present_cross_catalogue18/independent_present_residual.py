"""Separate actual point ranks, original first factors and full-third G filters."""
from collections import Counter

def points(G,L,T,data,instances):
    slices=data['all255_literal_slice_geometries'];assert len(slices)==255
    ranks={0:0};radicals={}
    for v,rec in enumerate(slices,1):
        rows=[T[v][u] for u in G.U];rank=L.rank(rows);assert rank>=4 and rec['point']==v and rec['rank']==rank
        assert L.minor(rows,8,rec['positive_actual_rank_minor'])==rank
        wb=G.greedy(G.ann(rows));nb=L.basis(rows)
        assert G.span(rec['radical_basis'])==G.span(wb) and len(rec['radical_basis'])==8-rank
        assert G.span(rec['full_image_basis'])==G.span(nb) and len(rec['full_image_basis'])==rank
        square=G.mm(G.mat(v),G.mat(v));typ='SEM' if square==G.mat(v) else 'FLAG' if not any(square) else 'OTHER'
        assert rec['type']==typ;ranks[v]=rank
        if typ!='OTHER':
            assert rank==4 and len(wb)==4
            if typ=='SEM':
                for mode in range(3):
                    r=instances[v,mode];assert r['necessary_live_lower']==13 and G.span(r['radical_basis'])==G.span(wb)
            radicals[v]=dict(type=typ,W=wb,N=G.span(nb),limit=5 if typ=='SEM' else 4)
    published=data['all49_actual_SEM_FLAG_radicals'];assert len(published)==len(radicals)==49
    assert Counter(r['type'] for r in radicals.values())=={'SEM':28,'FLAG':21}
    seen=set()
    for r in published:
        v=r['point'];own=radicals[v];assert v not in seen;seen.add(v)
        assert r['type']==own['type'] and r['known_zero_limit']==own['limit']
        assert G.span(r['W'])==G.span(own['W']) and G.span(r['N_basis'])==own['N']
    return ranks,radicals

def model(G,L,T,domain,record,ranks,radicals):
    AH=record['full_original_AH'];bs=record['original_BH_occurrences']
    assert len(AH)==len(bs)==11 and L.rank(AH)==7 and all(a and not a&64 for a in AH)
    zero_counts={v:sum(a in rad['N'] for a in AH) for v,rad in radicals.items()}
    bad={v for v,rad in radicals.items() if zero_counts[v]>rad['limit']}
    if bad:
        assert record['route']=='H_RADICAL_FAILURE';w=record['positive_H_radical_witness'];v=w['point'];rad=radicals[v]
        assert v in bad and w['type']==rad['type'] and w['unknown_I_G_may_all_be_live']
        ids=w['same_original_H_indices'];assert len(ids)==len(set(ids))==rad['limit']+1 and all(0<=i<11 for i in ids)
        assert all(AH[i] in rad['N'] for i in ids)
        return dict(route='H_RADICAL_FAILURE',point=v)
    assert record['route']=='J7_SAME_ORIGINAL_G_IMPOSSIBLE';r=record['same_G_residual']
    original=[L.outer(a,b,4) for a,b in zip(AH,bs)];pk=L.pivots(original);kh=len(pk)
    assert not L.xor(original,2047)
    assert len(r['exact_KH_basis'])==L.rank(r['exact_KH_basis'])==kh and L.rank(original+r['exact_KH_basis'])==kh
    assert len(r['KH_basis_original_H_words'])==kh
    assert all(0<=w<1<<11 and L.xor(original,w)==v for w,v in zip(r['KH_basis_original_H_words'],r['exact_KH_basis']))
    assert L.minor(original,32,r['positive_exact_KH_rank_minor'])==kh
    quotient=r['exact_quotient_all32_units'];assert len(quotient)==32 and L.rank(quotient)==32-kh
    assert all(not L.reduce((1<<i)^v,pk) for i,v in enumerate(quotient)) and all(not L.xor(quotient,v) for v in original)
    zp=[L.xor(quotient,sum(G.dot(T[a][w],c)<<(4*i+k) for i,a in enumerate(G.U) for k,w in enumerate([1,4,64,128]))) for c in G.U]
    assert zp==r['actual_full_third_slices'] and L.minor(zp,32,r['positive_actual_residual_rank_two'])==2
    # Rebuild a different actual quotient before using any full C label.
    ownproducts=[L.outer(a,L.reverse4(b),4) for a,b in zip(AH,bs)];op=L.pivots(reversed(ownproducts))
    assert len(op)==kh
    projected=[L.reduce(sum(G.dot(T[a][w],c)<<(4*i+k) for i,a in enumerate(G.U) for k,w in enumerate(G.W)),op) for c in G.U]
    assert L.rank(projected)==2 and all(not L.xor(projected,v) for v in domain['published']['R_basis'])
    assert all(not L.xor(zp,v) for v in domain['published']['R_basis'])
    assert r['full_CG_rank_two_DERIVED_here'] and r['no_initial_CG_rank_assumption']
    q=domain['published']['Q_basis'];sections=[]
    for value in [1,2]:sections.append(next(v for v in range(255,-1,-1) if sum(G.dot(v,c)<<i for i,c in enumerate(q))==value))
    targets=[L.xor(projected,v) for v in sections]
    assert L.rank(targets)==2
    assert all(projected[i]==((targets[0] if q[0]>>i&1 else 0)^(targets[1] if q[1]>>i&1 else 0)) for i in range(8))
    targets.append(targets[0]^targets[1])
    ps=r['actual_Q_sections'];assert len(ps)==2 and [sum(G.dot(v,c)<<i for i,c in enumerate(q)) for v in ps]==[1,2]
    pt=[L.xor(zp,v) for v in ps];pt.append(pt[0]^pt[1]);assert pt==r['three_quotient_directions']
    labels=[[[0,1],[q[0],q[1]]],[[0,2],[q[0]^q[1],q[1]]],[[1,2],[q[0]^q[1],q[0]]]]
    assert r['exact_direction_full_CG_label_pairs']==labels
    first={a for a in range(1,256) if not a&64};allowed=set(first)
    for v,rad in radicals.items():
        assert zero_counts[v]<=rad['limit']
        if zero_counts[v]==rad['limit']:allowed-=rad['N']
    lives={v:sum(G.dot(a,v) for a in AH) for v in range(1,256) if not v&64}
    for v,live in lives.items():
        required=ranks[v]+ranks[v^64]
        if 5+2*(live+2)<required:allowed.clear()
        elif 5+2*(live+1)<required:allowed={a for a in allowed if G.dot(a,v)}
    assert r['complete_allowed_first_covectors']==sorted(allowed)
    rejections=r['individual_first_rejections'];assert len(rejections)==len(first-allowed)
    assert {a for a,_,_ in rejections}==first-allowed and len({a for a,_,_ in rejections})==len(rejections)
    for a,kind,v in rejections:
        if kind==0:
            rad=radicals[v];assert zero_counts[v]==rad['limit'] and a in rad['N']
        else:
            assert kind==1 and v in lives and 5+2*(lives[v]+G.dot(a,v)+1)<ranks[v]+ranks[v^64]
    fibers=[set(),set(),set()]
    for a in sorted(allowed,reverse=True):
        for b in range(15,0,-1):
            value=L.reduce(L.outer(a,b,4),op)
            for i,t in enumerate(targets):
                if value==t:fibers[i].add((a,L.reverse4(b)))
    published=r['all3_complete_permissible_product_fibers'];assert len(published)==3
    for f,expected in zip(published,fibers):assert len(f)==len({tuple(v) for v in f}) and {tuple(v) for v in f}==expected
    assert sum(bool(f) for f in fibers)<=1 and r['at_most_one_direction_nonempty']
    assert r['complete_original_factor_domain']==1905 and r['explicit_admissible_product_checks']==15*len(allowed)
    assert r['rejected_a_witness_applies_to_all15_middle_values'] and r['rejection_route_0_radical_1_pair']
    assert r['no_selected_B_FLAG_no5_or_H10_or_AH6_negative_used']
    return dict(route='J7_SAME_ORIGINAL_G_IMPOSSIBLE',KH_dimension=kh,
                allowed_first=len(allowed),explicit_products=15*len(allowed),factor_domain=1905,
                nonempty_directions=sum(bool(f) for f in fibers),rejection_witnesses=len(rejections))
