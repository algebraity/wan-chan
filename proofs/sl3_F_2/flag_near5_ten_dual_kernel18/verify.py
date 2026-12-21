"""Exact full-active matrix preimage normal form, with partial controls."""
from pathlib import Path
from itertools import product
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
DATA_SHA='bbf3e7c41f8759e5c3f21b91edf3f48ecfa9d5052364c072366f828c262a79ab'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_geometry',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
BETA=[4,8,16,128,2,32,64]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
    r=0
    for x in xs:r^=x
    return r
def app(images,x):return xor(v for i,v in enumerate(images) if x>>i&1)
def transpose(rows,n):return [sum((r>>j&1)<<i for i,r in enumerate(rows)) for j in range(n)]
def mmul(a,b,n):
    cols=transpose(b,n)
    return [sum(G.dot(r,c)<<j for j,c in enumerate(cols)) for r in a]
def controls_formula(L,Li,D,E,M):
    A=[l|(d<<7) for l,d in zip(L,D)]
    DE=[sum(G.dot(d,e)<<j for j,e in enumerate(E)) for d in D]
    Ft=mmul(Li,[m^r for m,r in zip(M,DE)],7)
    C=[r|(e<<7) for r,e in zip(transpose(Ft,7),E)]
    LD=mmul(Li,D,3)
    N=[c|(1<<(7+j)) for j,c in enumerate(transpose(LD,3))]
    return A,C,N

def main():
    start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA
    d=json.loads((HERE/'data.json').read_text())
    assert d['actual_geometry_source_sha256']==sha(GP)
    for name,pins in d['dependencies'].items():
        for field,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[field]==sha(HERE.parent/name/file)
    assert d['FLAG_input']==1 and d['opposite_Annx_basis']==BETA
    m=[G.matrix(x) for x in BETA]
    M=[sum(G.tau(G.matrix(1),a,c)<<j for j,c in enumerate(m)) for a in m]
    assert d['active_target7_rows']==M and G.rank(M)==4
    assert all(not (r>>4) for r in M[:4]) and M[4:]==[0,0,0]
    assert G.rank(M[:4])==4
    gl3=[list(r) for r in product(range(1,8),repeat=3) if G.rank(r)==3]
    assert d['all_E_U_GL3_rows']==gl3 and len(gl3)==168
    controls=d['partial_active_slice_controls'];assert len(controls)==32
    counts={'controls':0,'inverse_entries':0,'slice_entries':0,'kernel_vector_tests':0,'full_actual_slice_cells':0}
    actual_basis=[G.matrix(1<<i) for i in range(8)]
    actualM=[[G.tau(G.matrix(1),a,c) for c in actual_basis] for a in actual_basis]
    for r in controls:
        L,Li,D,E=r['L_rows'],r['L_inverse_rows'],r['D_rows'],r['E_rows']
        assert len(L)==len(Li)==len(D)==len(E)==7
        assert all(0<=x<128 for x in L+Li) and all(0<=x<8 for x in D+E)
        identity=[1<<i for i in range(7)]
        assert mmul(L,Li,7)==mmul(Li,L,7)==identity;counts['inverse_entries']+=98
        assert E[4:] in gl3
        A,C,N=controls_formula(L,Li,D,E,M)
        assert A==r['A_active7_rows'] and C==r['C_active7_rows'] and N==r['kernel_A_basis10']
        assert [n>>7 for n in N]==[1,2,4]
        assert all(not G.dot(a,n) for a in A for n in N)
        kernelA={z for z in range(1024) if all(not G.dot(a,z) for a in A)}
        kernelC={z for z in range(1024) if all(not G.dot(c,z) for c in C)}
        assert kernelA==G.span(N) and len(kernelA)==8
        assert kernelC==G.span(A[4:]) and len(kernelC)==8
        counts['kernel_vector_tests']+=2048
        assert C[4:]==[app(N,e) for e in E[4:]]
        assert G.span(C[4:])==kernelA
        assert G.rank(A)==G.rank(C)==7 and G.rank(A[4:])==G.rank(C[4:])==3
        # Cross product is the fixed full slice, not merely its U×U projection.
        assert [sum(G.dot(a,c)<<j for j,c in enumerate(C)) for a in A]==M
        counts['slice_entries']+=49
        acols=[sum((a>>t&1)<<i for i,a in enumerate(A)) for t in range(10)]
        ccols=[sum((c>>t&1)<<i for i,c in enumerate(C)) for t in range(10)]
        assert all(acols) and all(ccols)
        afull=[app(BETA,a) for a in acols];cfull=[app(BETA,c) for c in ccols]
        assert all(not(a&1) and not(c&1) for a,c in zip(afull,cfull))
        for i,j in product(range(8),repeat=2):
            assert (sum((a>>i&1)*(c>>j&1) for a,c in zip(afull,cfull))&1)==actualM[i][j]
            counts['full_actual_slice_cells']+=1
        assert sum(bool(a>>4) for a in acols)>=6 and sum(bool(c>>4) for c in ccols)>=6
        counts['controls']+=1
    report={'status':'EXACT_FLAG_NEAR5_TEN_ACTIVE_DUAL_KERNEL_NORMAL_FORM_PASS',
            'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
            'all_last_three_U_GL3_choices':168,'counts':counts,
            'full_affine_C_preimage_coverage_proved':True,'independent_mode_GL7_normalization':False,
            'controls_are_full_decompositions':False,'rank_obstruction_claim':False,
            'formal_pending':True,'solver_calls':0,'seconds':time.monotonic()-start}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
