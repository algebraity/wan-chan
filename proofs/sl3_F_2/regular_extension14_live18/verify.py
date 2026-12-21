"""Actual geometry transport for the new conditional full-tensor U-live floor."""
from pathlib import Path
import ast,hashlib,importlib.util,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
COVER=ROOT/'proofs/sl3_F_2/regular_plane_extension13_query/input.json'
AUT=ROOT/'lean/Sl3RankComp/AutData.lean'
PROOFS=[ROOT/'proofs/sl3_F_2/orbit14_three_tight_rank_obstruction/data.json',ROOT/'proofs/sl3_F_2/orbit14_two_tight_rank_obstruction/data.json']
p=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('ActualMatrices',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(I,x):
 z=0
 for i,b in enumerate(I):
  if x>>i&1:z^=b
 return z
def tensor(x,y,z):return Q.tr(Q.mul(Q.mul(Q.actual(x),Q.actual(y))^Q.mul(Q.actual(y),Q.actual(x)),Q.actual(z)))
def main():
 cover=json.loads(COVER.read_text())
 line=next(x for x in AUT.read_text().splitlines() if x.startswith('def autImgs '));auts=ast.literal_eval(line.split(':=',1)[1]);index={tuple(a):i for i,a in enumerate(auts)}
 out=[]
 for plane in cover['plane_transports']:
  for ext in cover['extension_table']:
   if ext['representative_index']!=1:continue
   I=[app(plane['images'],v) for v in ext['images']]
   ai=index[tuple(I)];ii=next(j for j,J in enumerate(auts) if all(app(J,app(I,1<<k))==1<<k for k in range(8)))
   basis=[app(I,x) for x in (27,230,5)];space=sorted(Q.span(basis)-{0});R=sorted([app(I,x) for x in (27,230,253)])
   assert space==sorted(app(plane['images'],x) for x in ext['extension'])
   assert len(space)==7 and len(Q.span(basis))==8
   for x in space:
    rows=[sum(tensor(x,1<<j,1<<k)<<k for k in range(8)) for j in range(8)]
    assert Q.rank(rows)==6
   assert all(tensor(I[i],I[j],I[k])==Q.T[i][j][k] for i in range(8) for j in range(8) for k in range(8))
   out.append({'points':space,'basis':basis,'plane65_points':R,'transport_aut_index':ai,'inverse_aut_index':ii,'transport_images':I,'first_family_live_floor':14,'all_modes':True})
 assert len(out)==112 and len({tuple(r['points']) for r in out})==112
 allR=[set(p['plane']) for p in cover['plane_transports']]
 assert all(sum(R<=set(q['points']) for R in allR)==1 for q in out)
 data={'scope':'Necessary live floor in full actual ordinary decompositions of length at most18; not standalone restricted rank','spaces':sorted(out,key=lambda q:q['points']),'source_sha256':{str(p.relative_to(ROOT)):sha(p) for p in [COVER,AUT,*PROOFS]},'premises':['actual_plane65_live13_and_T8','all18_histogram_cover','six_actual_aut_orbits','three_tight_matrix_obstruction','two_tight_matrix_obstruction'],'formal_composition_pending':True}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'ALL_112_PHYSICAL_EXTENSION_TRANSPORTS_VERIFIED','spaces':112,'actual_tensor_transport_cells':112*512,'all_rank6_input_checks':112*7,'unique_contained_plane65':True,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'new_global_bound':False,'formal_composition_pending':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
