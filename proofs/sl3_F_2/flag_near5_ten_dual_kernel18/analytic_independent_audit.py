"""Agent2 direct-array replay of the full active slice parametrization."""
from pathlib import Path
import json,hashlib,itertools,time,importlib.util
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def dot(a,b):return (a&b).bit_count()%2
def columns(rows,n):return [sum((r>>j&1)<<i for i,r in enumerate(rows)) for j in range(n)]
def multiply(A,B,n):return [sum(dot(a,b)<<j for j,b in enumerate(columns(B,n))) for a in A]
def app(B,x):
 y=0
 for i,b in enumerate(B):
  if x>>i&1:y^=b
 return y
def main():
 st=time.monotonic();files=[P/'data.json',P/'verify.py'];pins=[sha(p) for p in files];D=json.loads(files[0].read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']};beta=[4,8,16,128,2,32,64];assert D['opposite_Annx_basis']==beta
 ap=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',ap);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
 M=[sum(G.T[0][b.bit_length()-1][c.bit_length()-1]<<j for j,c in enumerate(beta)) for b in beta];assert M==D['active_target7_rows']==[8,4,2,1,0,0,0]
 assert D['all_E_U_GL3_rows']==[list(t) for t in itertools.product(range(1,8),repeat=3) if len(span(t))==8]
 checks=0
 for r in D['partial_active_slice_controls']:
  L,Li,Z,E=r['L_rows'],r['L_inverse_rows'],r['D_rows'],r['E_rows'];assert multiply(L,Li,7)==multiply(Li,L,7)==[1<<i for i in range(7)]
  A=[l|(z<<7) for l,z in zip(L,Z)];B0=[m^sum(dot(z,e)<<j for j,e in enumerate(E)) for m,z in zip(M,Z)];F=columns(multiply(Li,B0,7),7);C=[f|(e<<7) for f,e in zip(F,E)]
  NZ=multiply(Li,Z,3);N=[n|(1<<(7+j)) for j,n in enumerate(columns(NZ,3))];assert A==r['A_active7_rows'] and C==r['C_active7_rows'] and N==r['kernel_A_basis10']
  kerA={v for v in range(1024) if all(not dot(v,a) for a in A)};kerC={v for v in range(1024) if all(not dot(v,c) for c in C)};assert len(kerA)==len(kerC)==8 and kerA==span(N)==span(C[4:]) and kerC==span(A[4:]);checks+=2048
  assert C[4:]==[app(N,e) for e in E[4:]] and E[4:] in D['all_E_U_GL3_rows']
  assert [sum(dot(a,c)<<j for j,c in enumerate(C)) for a in A]==M and len(span(A))==len(span(C))==128
  aa=[app(beta,a) for a in columns(A,10)];cc=[app(beta,c) for c in columns(C,10)];assert all(aa) and all(cc)
  for i,j in itertools.product(range(8),repeat=2):assert sum((a>>i&1)*(c>>j&1) for a,c in zip(aa,cc))%2==G.T[0][i][j]
 assert len(D['partial_active_slice_controls'])==32 and pins==[sha(p) for p in files]
 out={'status':'ANALYTIC_INDEPENDENT_FLAG_TEN_DUAL_KERNEL_PASS','primary_data_sha256':pins[0],'primary_source_sha256':pins[1],'controls':32,'complete_kernel_vector_tests':checks,'actual_slice_entries':2048,'all_U_GL3_choices':168,'full_affine_preimage_formula_reviewed':True,'whole_term_permutation_only':True,'no_mode_GL7_normalization':True,'full_18_witness_claim':False,'rank_obstruction_claim':False,'primary_artifacts_unchanged':True,'seconds':time.monotonic()-st};(P/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
