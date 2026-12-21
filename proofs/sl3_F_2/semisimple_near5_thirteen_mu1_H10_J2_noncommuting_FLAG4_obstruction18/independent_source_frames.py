"""Separate direct full outside-frame cover, last-pivot gauge and full lifts.
Adapted from own completed 04d22949 SEM source-frame audit; no theorem import.
"""
from itertools import product
from collections import Counter
import hashlib

def relation(columns):
    p={};relations=[]
    for i,v in enumerate(columns):
        w=1<<i
        while v:
            bit=v.bit_length()-1
            if bit in p:v^=p[bit][0];w^=p[bit][1]
            else:p[bit]=v,w;break
        if not v:relations.append(w)
    return relations[0] if len(p)==4 and len(relations)==1 else None

def audit(G,T,Nx,published):
    census=Counter()
    for B in product(sorted(Nx,reverse=True),repeat=5):
        P=relation(B)
        if P is not None:assert P and G.combo(B,P)==0;census[P]+=1
    assert census==Counter({P:20160 for P in range(1,32)})
    bases=set();duals={}
    for B in product(sorted(Nx-{0},reverse=True),repeat=4):
        if G.rank(B)!=4:continue
        bases.add(B);fibers={}
        for v in range(256):fibers.setdefault(sum(G.dot(b,v)<<j for j,b in enumerate(B)),[]).append(v)
        assert len(fibers)==16 and all(len(f)==16 for f in fibers.values())
        duals[B]=tuple(T[64][max(fibers[1<<j])] for j in range(4))
        assert G.span(duals[B])==Nx
    records=published['all20160_ordered_physical_Nx_bases_and_full_duals']
    assert len(records)==len(bases)==20160 and {tuple(r['ordered_full_Nx_basis']) for r in records}==bases
    for r in records:
        B=tuple(r['ordered_full_Nx_basis']);assert list(duals[B])==r['constant_full_C_duals']
        for j,v in enumerate(r['full_physical_dual_inputs']):
            assert [G.dot(b,v) for b in B]==[int(k==j) for k in range(4)] and T[64][v]==duals[B][j]
    def constant(B,P):
        last=max(i for i in range(5) if P>>i&1);others=[i for i in range(5) if i!=last]
        C=[0]*5;C[last]=255
        for i,c in zip(others,duals[tuple(B[i] for i in others)]):C[i]=c^(255 if P>>i&1 else 0)
        first=(P&-P).bit_length()-1;shift=C[first]
        C=[c^(shift if P>>i&1 else 0) for i,c in enumerate(C)]
        assert C[first]==0 and all(not G.dot(c,64) for c in C)
        return C
    outer={(b,c):sum(c<<(8*i) for i in range(8) if b>>i&1) for b in Nx for c in range(256)}
    matrix=sum(T[64][u]<<(8*i) for i,u in enumerate(G.U));stream=hashlib.sha256();count=0
    def check(B,C):
        value=0
        for b,c in zip(B,C):value^=outer[b,c]
        assert value==matrix
    for r in records:
        ordered=r['ordered_full_Nx_basis']
        for P in range(1,32):
            first=(P&-P).bit_length()-1;others=[i for i in range(5) if i!=first];B=[0]*5
            for i,b in zip(others,ordered):B[i]=b
            B[first]=G.combo(B,P^(1<<first));assert relation(B)==P
            C=constant(B,P);assert G.rank(C)==4;check(B,C)
            stream.update(bytes([P]+B+C));count+=1
    assert count==624960 and stream.hexdigest()==published['complete624960_BI_C0_original_frame_stream_sha256']
    templates=published['all31_original_circuit_templates_with3968_explicit_lifts']
    assert len(templates)==31 and {r['original_P_word'] for r in templates}==set(range(1,32))
    lifts=0
    for r in templates:
        P=r['original_P_word'];B=r['canonical_full_BI_columns'];C=constant(B,P)
        first=(P&-P).bit_length()-1
        assert relation(B)==P and r['original_pivot_slot']==first and r['other_original_slots']==[i for i in range(5) if i!=first]
        assert [B[i] for i in r['other_original_slots']]==[2,8,16,32] and C==r['constant_full_CI_columns']
        assert r['full_CI_parameter_is_one_SHARED_arbitrary_odd_c']
        rebuilt=[]
        for common in range(256):
            if not G.dot(common,64):continue
            full=[c^(common if P>>i&1 else 0) for i,c in enumerate(C)]
            assert G.rank(full)==5 and sum(G.dot(c,64)<<i for i,c in enumerate(full))==P;check(B,full)
            rebuilt.append(full)
        assert rebuilt==r['all128_canonical_full_C_lifts'];lifts+=len(rebuilt)
    assert lifts==3968 and published['original_full_affine_C_family_count']==79994880
    assert published['arbitrary_GL4_source_basis_change_is_not_actual_tensor_symmetry']
    return dict(direct_all_physical_five_tuples=16**5,complete_rank4_frames=count,all31_relation_words=True,
        all_ordered_Nx_bases=20160,last_supported_pivot_and_maximal_full_input_sections=True,
        exact_full_source_stream_matched=True,shared_full_C_families_retained_symbolically=79994880,
        explicit_canonical_full_C_lifts=lifts,zero_and_repeated_outside_columns_retained=True)
