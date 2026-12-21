"""Independent sparse actual construction and descending physical coordinate bases."""
from pathlib import Path
import hashlib,importlib.util,json
ROOT=Path(__file__).resolve().parents[3];WORK=ROOT/'.work/agent4'
p=ROOT/'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
assert hashlib.sha256(p.read_bytes()).hexdigest()=='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
s=importlib.util.spec_from_file_location('independent_seven_sparse_actual',p);M=importlib.util.module_from_spec(s);s.loader.exec_module(M)
def basis(vs,initial=()):
 out=list(initial);space=M.span(out)
 for v in sorted(vs,reverse=True):
  if v not in space:out.append(v);space=M.span(out)
 return out
def contexts():
 T,_=M.actual();Slist=[[1,4],[1,128],[1,132],[4,128],[4,129],[5,128],[5,129]];WB=[1,4,64,128];X=M.ann([64]);rows=[]
 for i,S in enumerate(Slist):
  ab=basis(M.ann(S),[64])[1:];assert len(ab)==5
  slices=[sum(((T[a][w]>>k)&1)<<(4*j+h)for j,a in enumerate(ab)for h,w in enumerate(WB))for k in range(8)];assert M.rank(slices)==6
  Q=M.span(T[a][w]for a in ab for w in WB);assert len(Q)==64 and Q<=X
  u=next(u for u in sorted(M.span([1,4,128]))if u and M.span(T[u][w]for w in WB)==M.span(S));assert M.ann(Q)==M.span([64,u])
  ys=basis(range(256),[64]+ab)[6:];assert len(ys)==2
  rows.append(dict(id=i,S=S,first_basis=ab,ys=ys,WB=WB,J_slices=slices,Q_basis=basis(Q),Q_ann_physical_u=u,lambda0=max(X-Q)))
 return T,rows

def main():
 T,rows=contexts()
 (WORK/'seven_D2_independent_geometry_20261016.json').write_text(json.dumps(rows,indent=2)+'\n')
 (WORK/'seven_D2_independent_catalogue_input_20261016.txt').write_text(str(len(rows))+'\n'+'\n'.join(' '.join(map(str,[r['id'],len(r['J_slices'])]+r['J_slices']))for r in rows)+'\n')
 print(json.dumps(dict(status='INDEPENDENT_SEVEN_S_GEOMETRY_READY',contexts=len(rows),actual_coefficients=7*5*4*8,first_basis_choice='descending physical quotient basis',all_Q_annihilators_span_x_and_u=True)))
if __name__=='__main__':main()

