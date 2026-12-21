"""Independent complete pair, scalar-switch and exact block-table audit."""
from pathlib import Path
from itertools import combinations,product
import json,hashlib,importlib.util,time

HERE=Path(__file__).resolve().parent
DATA_SHA='7847d5cfff4dbc4353bd67de45b0a5726089a074fd7bad9be39e16a5ae5c2dce'
SOURCE_SHA='06b8878cecc49f503fd351420bd39c0cb610b412976bcb74884f349cbcbc2164'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
 d=json.loads((HERE/'data.json').read_text())
 assert set(d['dependencies'])=={'flag_near5_high_profile18','flag_commuting_minimal_live_pair18','flag_near5_live_profile18'}
 for name,pins in d['dependencies'].items():
  for key,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[key]==sha(HERE.parent/name/file)
 f=json.loads((HERE.parent/'flag_near5_live_profile18/data.json').read_text())['flag_records']
 bases={r['x']:r['radical_basis'] for r in f};flags=sorted(bases)
 actual_flags=[]
 for x in range(1,256):
  mx=G.matrix(x)
  if G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])==1 and G.mul(mx,mx)==G.matrix(0):actual_flags.append(x)
 assert flags==actual_flags and len(flags)==21
 expected=[]
 for x,y in combinations(flags,2):
  if G.mul(G.matrix(x),G.matrix(y))!=G.mul(G.matrix(y),G.matrix(x)):continue
  z=x^y;assert z in flags and z!=0
  expected.append({'x':x,'y':y,'z':z,'Wx_basis':bases[x],'Wy_basis':bases[y]})
 assert d['actual_unordered_pairs']==expected and len(expected)==42
 pp=HERE.parent/'pencil_capacity18/data.json';pencils={tuple(p['points']):p for p in json.loads(pp.read_text())['pencils']}
 planes={tuple(sorted([r['x'],r['y'],r['z']])) for r in expected}
 assert len(planes)==14 and all(pencils[p]['rank']==8 for p in planes)
 rows=d['middle_weight_cases'];assert len(rows)==9
 assert {(r['middle_at_x'],r['middle_at_y']) for r in rows}==set(product((10,11,12),repeat=2))
 allowed=0
 for r in rows:
  k,l=r['middle_at_x'],r['middle_at_y'];zweights=[10,k-5,l-5]
  assert r['z_weights']==zweights
  ok=zweights.count(5) in (0,2)
  assert r['permitted_by_near5_profile']==ok==((k==10)==(l==10))
  assert 13-k<5 and 13-l<5
  allowed+=ok
 assert allowed==5
 exact={'I_x_5':[[1,0],[0,0],[1,1]],'I_y_5':[[0,1],[1,1],[0,0]],
        'I_z_5':[[0,0],[1,0],[0,1]],'R_3':[[0,0],[0,0],[0,0]]}
 assert d['double_ten_block_plane_evaluations']==exact
 terms=[];blocks={};offset=0
 for name,length in [('I_x_5',5),('I_y_5',5),('I_z_5',5),('R_3',3)]:
  blocks[name]=set(range(offset,offset+length));offset+=length
  terms.extend([exact[name]]*length)
 assert len(terms)==offset==18
 assert all(not(a&b) for a,b in combinations(blocks.values(),2))
 supports={}
 for m in range(3):
  for point in range(3):
   supports[m,point]=({t for t,entry in enumerate(terms) if entry[m][point]}
                      if point<2 else {t for t,entry in enumerate(terms) if entry[m][0]^entry[m][1]})
 assert [[len(supports[m,p]) for m in range(3)] for p in range(3)]==[[5,10,5],[5,5,10],[10,5,5]]
 assert supports[0,0]==supports[2,0]==blocks['I_x_5']
 assert supports[0,1]==supports[1,1]==blocks['I_y_5']
 assert supports[1,2]==supports[2,2]==blocks['I_z_5']
 assert [len(supports[m,0]|supports[m,1]) for m in range(3)]==[10,10,10]
 for p,q,r in product(range(2),repeat=3):
  assert (sum(t[0][p]*t[1][q]*t[2][r] for t in terms)&1)==0
 report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
         'independent_audit_sha256':sha(Path(__file__)),'actual_helper_sha256':sha(GP),
         'complete_commuting_FLAG_pairs':42,'existing_rank8_pencil_planes':14,
         'pencil_table_sha256':sha(pp),'middle_scalar_cases':9,'permitted_cases':allowed,
         'all18_slot_evaluation_entries_checked':108,'plane_live_counts':[10,10,10],
         'generic_uniform_cross_support_proof_reviewed':True,'full_factor_frame_coverage_reviewed':True,
         'rank_obstruction_claim':False,'full_decomposition_control_claim':False,
         'formal_pending':True,'production_admitted':False,'global_rank19_claim':False,
         'solver_calls':0,'seconds':time.monotonic()-start}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
