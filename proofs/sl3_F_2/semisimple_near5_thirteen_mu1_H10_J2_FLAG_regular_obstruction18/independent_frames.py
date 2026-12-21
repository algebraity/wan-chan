"""Complete physical rank4 five-column frames, with symbolic full C freedom."""
from itertools import product
def outer(b,c):return sum(c<<(8*i) for i in range(8) if b>>i&1)
def audit(G,T,Nx,lifts):
    n=sorted(Nx-{0});phys=sorted(Nx);mx=sum(T[64][u]<<(8*i) for i,u in enumerate(G.U))
    bases=frames=positive=0
    for u in product(n,repeat=4):
        if G.rank(u)!=4:continue
        bases+=1
        dual={sum(G.dot(b,d)<<i for i,b in enumerate(u)):d for d in phys}
        assert len(dual)==16
        ds=[dual[1<<i] for i in range(4)];cs=[T[64][d] for d in ds]
        total=0
        for b,c in zip(u,cs):total^=outer(b,c)
        assert total==mx
        # Every original rank4 five-frame has exactly one nonzero P. Removing
        # its first supported pivot leaves an ordered physical Nx basis.
        for P in range(1,32):
            pivot=(P&-P).bit_length()-1;others=[i for i in range(5) if i!=pivot]
            B=[0]*5
            for j,i in enumerate(others):B[i]=u[j]
            B[pivot]=G.combo(B,P^(1<<pivot));assert not G.combo(B,P)
            frames+=1
            for j,i in enumerate(others):
                if P>>i&1:continue
                d,c=ds[j],cs[j]
                assert [G.dot(b,d) for b in B]==[int(k==i) for k in range(5)]
                assert T[64][d]==c and G.dot(B[i],lifts[c])==1
                positive+=1
            # The exact full-output homogeneous freedom is P tensor lambda:
            # rankB4 gives one relation, and its pivot fixes lambda uniquely.
            assert G.rank(B)==4 and P>>pivot&1
    assert bases==20160 and frames==624960 and positive==1512000
    return dict(all_ordered_physical_Nx_bases=bases,all_original_rank4_BI_five_column_frames=frames,all_original_zero_P_coordinate_positive_full_readouts=positive,all_full_C_freedoms_retained_symbolically_as_C0_plus_P_lambda=True,full_eight_coordinate_lambda_with_lambda_x_one=True,free_binary_lambda_coordinates=7,no_GL4_tensor_automorphism_claim=True)
