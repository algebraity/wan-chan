"""Separate full Cartan frames: all three-column maps, maximal dual sections.
The primary positive helper and all negative children remain unexecuted.
"""
from itertools import product,permutations
import hashlib

def audit(G,T,d,minor):
    X=64;U=G.U;Nx=G.span(T[X][u] for u in U)
    roles=d['all6_ordered_Cartan_tight_y_new_source_z_roles'];assert len(roles)==6
    sem={v for v in range(1,256) if G.mm(G.mat(v),G.mat(v))==G.mat(v)}
    expected={y for y in sem-{X} if y^X in sem and T[X][y]==0};assert len(expected)==6
    lifts={c:max(u for u in range(256) if T[X][u]==c) for c in Nx}
    frames=d['all1512_full_original_BI_and_affine_CI_frames'];roots=d['all216_coupled_full_original_G_tight_pairs']
    assert len(frames)==1512 and len(roots)==216
    byframe={};byroot={};byrole={};family={};seenframes=set();seenroots=set();allnew={};readouts=0;sourcechecks=0
    for ri,r in enumerate(roles):
        y,z=r['actual_tight_y'],r['actual_new_source_z'];assert y in expected and y not in byrole and z==X^y
        byrole[y]=(ri,r);Ny=G.span(T[y][u] for u in U);Nz=G.span(T[z][u] for u in U)
        Ky,Kz,Q=Nx&Ny,Nx&Nz,Ny&Nz
        assert [len(Ky),len(Kz),len(Q)]==[4,4,4] and G.span(Ky|Kz)==Nx and G.span(Ky|Q)==Ny and G.span(Kz|Q)==Nz
        assert G.rank(Ky|Kz|Q)==6 and Q==G.span(T[y][w] for w in G.W)
        for key,S in [('Ny',Ny),('Nz',Nz),('Ky',Ky),('Kz',Kz),('Q',Q)]:assert G.span(r['full_'+key+'_basis'])==S
        kb,kzb=r['full_Ky_basis'],r['full_Kz_basis'];ks=[G.combo(kb,w) for w in range(4)];zs=[G.combo(kzb,w) for w in range(4)]
        assert r['full_Ky_inverse_form_table']==[[G.dot(a,lifts[c]) for c in ks] for a in ks]
        assert G.rank(sum(G.dot(a,lifts[c])<<j for j,c in enumerate(kb)) for a in kb)==2
        assert r['full_Kz_Ky_orthogonality']==[[G.dot(a,lifts[c]) for c in ks] for a in zs] and all(not G.dot(a,lifts[c]) for a,c in product(Kz,Ky))
        for p,key in [(y,'actual_y_positive_rank4_minor'),(z,'actual_z_positive_rank4_minor')]:minor(G,[T[p][u] for u in U],r[key])
        assert all(not G.dot(c,v) for c,v in product(Q,[X,y,z]))
    assert set(byrole)==expected
    for i,f in enumerate(frames):
        y=roles[f['actual_role_index']]['actual_tight_y'];key=(y,tuple(f['full_original_BI_columns']))
        assert key not in byframe;byframe[key]=(i,f)
    for r in roots:
        y=roles[r['actual_role_index']]['actual_tight_y'];key=(y,tuple(r['same_original_BIy']),tuple(r['same_original_CGon']))
        assert key not in byroot;byroot[key]=r
    actual_mx=sum(T[X][u]<<(8*i) for i,u in enumerate(U))
    def matrix(B,C):return G.combo([sum(c<<(8*j) for j in range(8) if b>>j&1) for b,c in zip(B,C)],(1<<len(B))-1)
    odd={c for c in range(256) if G.dot(c,X)};assert d['all128_original_shared_full_C_parameters']==sorted(odd)
    for y in sorted(expected,reverse=True):
        ri,r=byrole[y];z=y^X;Ny=G.span(T[y][u] for u in U);Nz=G.span(T[z][u] for u in U);Ky=Nx&Ny;Kz=Nx&Nz;Q=Ny&Nz
        for By in permutations(sorted(Ky-{0},reverse=True),2):
            assert G.rank(By)==2
            Cy=[next(c for c in Ky if [G.dot(b,lifts[c]) for b in By]==[int(j==i) for j in range(2)]) for i in range(2)]
            residual=[T[y][u]^G.combo(Cy,sum(G.dot(b,u)<<i for i,b in enumerate(By))) for u in U]
            assert G.span(residual)==Q
            matched=[]
            for Cg in permutations(sorted(Q-{0},reverse=True),2):
                dual=[max(t for t in range(256) if [G.dot(c,t) for c in Cg]==[int(j==i) for j in range(2)]) for i in range(2)]
                Bg=[sum(G.dot(v,t)<<i for i,v in enumerate(residual)) for t in dual]
                key=(y,By,Cg);rr=byroot[key];assert key not in seenroots;seenroots.add(key)
                assert list(By)==rr['same_original_BIy'] and Cy==rr['same_original_CIy'] and list(Cg)==rr['same_original_CGon'] and Bg==rr['same_original_BGon']
                assert residual==rr['exact_full_tight_y_residual_rows'] and G.span(Bg)==Q
                assert matrix(list(By)+Bg,Cy+list(Cg))==sum(T[y][u]<<(8*i) for i,u in enumerate(U))
                assert G.rank(list(By)+Bg)==G.rank(Cy+list(Cg))==4;matched.append((rr,Bg,list(Cg)))
            for Bz in product(sorted(Kz,reverse=True),repeat=3):
                if G.rank(Bz)!=2:continue
                B=list(By)+list(Bz);key=(y,tuple(B));assert key not in seenframes;seenframes.add(key)
                fi,f=byframe[key];P,=[w for w in range(1,32) if not G.combo(B,w)];assert P&3==0
                assert f['original_unique_P_word']==P and f['original_P_weight']==P.bit_count()
                pivot=max(i for i in range(5) if P>>i&1);others=[i for i in range(5) if i!=pivot]
                duals=[max(a for a in range(256) if [G.dot(B[k],a) for k in others]==[int(k==i) for k in others]) for i in others]
                base=[0]*5
                for i,a in zip(others,duals):base[i]=T[X][a]
                assert matrix(B,base)==actual_mx and f['common_C_pivot_slot']==min(i for i in range(5) if P>>i&1)
                originalpivot=f['common_C_pivot_slot'];families={}
                for c in sorted(odd,reverse=True):
                    C=[v^(c if P>>i&1 else 0) for i,v in enumerate(base)]
                    assert matrix(B,C)==actual_mx and G.rank(C)==5 and G.rank(C[2:])==3 and G.rank(C+list(Q))==7
                    assert sum(G.dot(v,X)<<i for i,v in enumerate(C))==P and C[:2]==Cy
                    assert all(not G.dot(C[i],z) for i in range(2))
                    assert [G.dot(v,z) for v in C[2:]]==[G.dot(c,z)*(P>>(i+2)&1) for i in range(3)]
                    assert [G.dot(v,y) for v in C[2:]]==[(1^G.dot(c,z))*(P>>(i+2)&1) for i in range(3)]
                    assert C[originalpivot] not in families;families[C[originalpivot]]=C;sourcechecks+=1
                assert set(families)==odd and families[f['first_odd_parameter']]==f['exact_full_CI_at_first_odd_parameter'];family[fi]=families
                assert f['exact_affine_CI_lift_coefficients']==[(P>>i)&1 for i in range(5)] and f['all128_common_lift_parameters_shared']
                assert f['P_active_B_rank']==P.bit_count()-1==G.rank(B[i] for i in range(5) if P>>i&1)
                assert f['Ny_plus_P_active_B_rank']==P.bit_count()+3==G.rank(list(Ny)+[B[i] for i in range(5) if P>>i&1])
                other=f['original_independent_slots'];assert other==[i for i in range(5) if i!=originalpivot]
                for a,i in zip(f['full_source_dual_inputs'],other):assert [G.dot(B[k],a) for k in other]==[int(k==i) for k in other]
                for i in range(2):
                    target=[int(j==i) for j in range(5)];a=max(a for a in range(256) if [G.dot(b,a) for b in B]==target)
                    assert T[X][a]==Cy[i] and [G.dot(b,lifts[Cy[i]]) for b in B]==target;readouts+=1
                C=f['exact_full_CI_at_first_odd_parameter'];P3=P>>2
                for rr,Bg,Cg in matched:
                    assert rr['ordered_Ky_B_basis_index']==f['ordered_Ky_B_basis_index']
                    Bnew=B[2:]+Bg;Cnew=C[2:]+Cg;K=(fi,tuple(Bnew),tuple(Cnew));assert K not in allnew
                    assert G.span(Bnew)==Nz and G.rank(Cnew)==5 and [w for w in range(1,32) if not G.combo(Bnew,w)]==[P3]
                    assert matrix(Bnew,Cnew)==sum(T[z][u]<<(8*i) for i,u in enumerate(U))
                    assert [G.dot(v,z) for v in Cnew]==[G.dot(C[originalpivot],z)*(P3>>i&1) for i in range(5)]
                    for u in U:assert matrix(Bnew,[u if P3>>i&1 else 0 for i in range(5)])==0
                    allnew[K]=ri
    assert seenframes==set(byframe) and seenroots==set(byroot) and sourcechecks==193536 and readouts==3024
    stream=hashlib.sha256()
    for i in range(len(frames)):
        for c in sorted(odd):stream.update(bytes(family[i][c]))
    assert stream.hexdigest()==d['all193536_full_source_lift_stream_sha256']
    records=d['all9072_same_original_new_source_full_outside_frames'];seen=set()
    for r in records:
        key=(r['old_BI_frame_index'],tuple(r['exact_same_original_new_outside_B']),tuple(r['exact_same_original_new_outside_C']))
        assert key in allnew and key not in seen;seen.add(key);assert allnew[key]==r['actual_role_index']
        fi=key[0];assert r['unique_full_new_selected_kernel_word']==frames[fi]['original_unique_P_word']>>2
        assert r['full_selected_outside_image_equals_actual_Nz'] and r['common_C_all128_lifts_preserved_by_exact_old_P_relation']
    assert seen==set(allnew) and len(seen)==9072
    return dict(actual_ordered_Cartan_roles=6,all_rank_two_three_column_maps=42,
        all_original_full_source_frames=1512,full_shared_C_families=sourcechecks,essential_full_readouts=readouts,
        same_original_coupled_G_pairs=216,new_full_source_frames=9072,new_source_scalar_coefficients=9072*64,
        new_source_symbolic_full_lift_coverage=9072*128,all_primary_lift_stream_bytes_matched=True,
        greatest_circuit_pivot_and_greatest_full_dual_sections_used=True,primary_positive_helper_executed=False)
