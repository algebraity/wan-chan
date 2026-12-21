"""Own complete actual S5/R1 prefix, without legacy H9 data or producer import.
Uses descending physical bases and maximal full cosets; directly checks every
published positive separator and constructs new witnesses in changed bases.
The caller supplies only its independently reconstructed literal tensor.
"""
from itertools import combinations, product
from collections import Counter
import hashlib

def audit(G,T,published):
    X=64;units=[1<<i for i in range(8)];oldmiddle=[1,4,64,128];middle=G.W
    assert published['literal_matrix_basis']==[sum(v<<i for i,v in enumerate(G.mat(u))) for u in units]
    assert published['all512_actual_trace_coefficients']==[[T[a][b] for b in units] for a in units]
    assert published['nondegenerate_trace_Gram_rows']==[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(units)) for a in units]
    assert published['canonical_x']==X and published['actual_middle_radical_basis']==oldmiddle
    assert G.span(middle)==G.span(oldmiddle) and all(T[X][w]==0 for w in G.span(middle))
    def tensor(a,b):return sum(b<<(4*i) for i in range(2) if a>>i&1)
    points={tensor(a,b) for a,b in product(range(1,4),range(1,16))}
    assert len(points)==45 and published['all45_rankone_2_by_4_points']==sorted(points)
    # Direct physical E3 sets in reverse order, followed by actual annihilation.
    reps=[v for v in range(255,0,-1) if not v&X];allE={frozenset(G.span([X,u,v])) for u,v in combinations(reps,2)}
    assert len(reps)==127 and len(allE)==2667
    domains={frozenset(G.ann(E)):E for E in allE};assert len(domains)==2667
    records=published['all2667_positive_S5_domains'];assert len(records)==2667
    seen=set();census=Counter();failures=inside_failures=classes=0;stream=hashlib.sha256();low=[]
    ownmiddlecoords={G.combo(oldmiddle,w):w for w in range(16)}
    def positive(generators,products):
        for f in range(255,0,-1):
            if all(not G.dot(f,p) for p in products):
                target=next((v for v in reversed(generators) if G.dot(f,v)),None)
                if target is not None:return f,target
        raise AssertionError('missing separate proper-span functional')
    def check(witness,generators,products):
        assert isinstance(witness,dict);f=witness['functional'];target=witness['actual_nonzero_target']
        assert 0<f<256 and target in generators and G.dot(f,target)==1
        assert all(not G.dot(f,p) for p in products) and witness['zero_on_all_provided_rankone_points']
    for r in records:
        oldE=r['full_first_annihilator_E3_basis'];S=frozenset(G.span(r['full_S5_covector_basis']))
        assert S in domains and S not in seen and len(S)==32;seen.add(S);E=domains[S]
        assert G.span(oldE)==set(E) and len(oldE)==3 and oldE[0]==X
        line=r['quotient_E_line'];assert len(line)==3 and set(line)|{0}==G.span(line) and all(not v&X for v in line)
        assert G.span([X]+line)==set(E) and G.ann(oldE)==set(S)
        newE=[X]
        for v in sorted(E,reverse=True):
            if G.rank(newE+[v])>len(newE):newE.append(v)
        assert len(newE)==3
        lookup={G.combo(oldE,w):w for w in range(8)}
        firstchange=[lookup[v]>>1 for v in newE[1:]]
        middlechange=[ownmiddlecoords[v] for v in middle]
        def move(matrix):return sum(G.dot(matrix,tensor(a,b))<<(4*i+j) for i,a in enumerate(firstchange) for j,b in enumerate(middlechange))
        assert len({move(v) for v in range(256)})==256 and {move(p) for p in points}==points
        cols=[sum(((T[a][w]>>k)&1)<<(4*i+j) for i,a in enumerate(newE[1:]) for j,w in enumerate(middle)) for k in range(8)]
        oldcols=r['all8_actual_slice_columns'];assert len(oldcols)==8 and [move(v) for v in oldcols]==cols
        J=G.span(cols);j=G.rank(cols);inside=points&J
        assert j==r['actual_image_rank'] and len(J)==1<<j
        assert inside=={move(v) for v in r['all_rankone_points_inside_J']} and G.rank(inside)==r['inside_rankone_span_rank']
        oldinside=r['all_rankone_points_inside_J'];inside_rank=G.rank(inside)
        if inside_rank<j:
            check(r['positive_inside_failure_functional'],oldcols,oldinside)
            f,target=positive(cols,inside);stream.update(bytes([j,255,f,target]));inside_failures+=1
        else:assert r['positive_inside_failure_functional'] is None
        groups={}
        for p in points-J:groups.setdefault(max(p^v for v in J),set()).add(p)
        covered=set();generated=False;local=[]
        for q in r['all_nonzero_rankone_quotient_classes']:
            oldps=q['all_rankone_points'];assert oldps and len(set(oldps))==len(oldps)
            ps={move(v) for v in oldps};key=max(move(q['nonzero_coset'])^v for v in J)
            assert key not in covered and key in groups and ps==groups[key];covered.add(key)
            assert q['nonzero_coset'] not in G.span(oldcols)
            products=inside|ps;provided_rank=G.rank(products);extension=cols+[move(oldps[0])]
            assert G.rank(extension)==j+1==q['actual_extension_rank']
            assert provided_rank==q['rankone_span_rank'] and provided_rank<=j+1
            if provided_rank<j+1:
                check(q['positive_failure_functional'],oldcols+[oldps[0]],oldinside+oldps)
                f,target=positive(extension,products);assert G.dot(f,target) and all(not G.dot(f,p) for p in products)
                stream.update(bytes([j,key,f,target]));failures+=1
                if j<4:local.append(dict(complete_R1_class=sorted(ps),separate_functional=f,actual_target=target))
            else:assert q['positive_failure_functional'] is None;generated=True
            classes+=1
        assert covered==set(groups)
        rho=j if inside_rank==j else j+1 if generated else j+2
        assert rho==r['necessary_provided_space_dimension_lower'] and rho>=4;census[j,rho]+=1
        if j<4:
            assert inside_rank<j and j in [2,3]
            if j==2:assert len(local)==len(groups) and not generated
            low.append(dict(full_S5_basis=G.greedy(S),changed_full_E3_basis=newE,actual_image_rank=j,
                changed_actual_columns=cols,changed_inside_R1_points=sorted(inside),
                separate_inside_positive_witness=list(positive(cols,inside)),all_changed_class_failure_witnesses=local))
    assert seen==set(domains) and sum(census.values())==2667
    assert {str(k):v for k,v in census.items()}==published['exact_image_provided_rank_census']
    assert Counter(r['actual_image_rank'] for r in low)=={2:2,3:7}
    assert published['unconditional_minimum_provided_space_dimension']==4
    assert published['all170688_actual_slice_scalar_coefficients_rebuilt']
    assert not published['count_specific_H9_negative_or_legacy_data_used'] and not published['whole_H10_or_global_or_formal_admission_claim']
    return dict(all_actual_S5_domains=2667,all_nonzero_2_by_4_R1_points=45,actual_scalar_coefficients_checked=170688,
        exact_image_provided_rank_census={str(k):v for k,v in sorted(census.items())},minimum_necessary_provided_dimension=4,
        complete_occupied_R1_quotient_classes=classes,positive_inside_failure_functions=inside_failures,
        positive_extension_failure_functions=failures,all_published_positive_functions_directly_checked=True,
        different_maximal_coset_and_actual_basis_witness_digest=stream.hexdigest(),all9_low_image_domains=low,
        first_middle_basis_changes_preserve_every_actual_coefficient=True,
        old_H9_data_negative_or_subject_helper_execution=False,whole_H10_or_Lean_admission_global_claim=False)
