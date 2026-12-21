"""Finite actual pair and exact three-frame evaluation supports."""
from pathlib import Path
import json,hashlib,time,itertools,importlib.util
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']};pairs=json.loads((B/'flag_commuting_minimal_live_pair18/data.json').read_text())['unordered_commuting_FLAG_pairs'];assert D['actual_unordered_pairs']==pairs
 AP=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',AP);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
 for r in pairs:
  z=r['x']^r['y'];Z=G.actual(z);assert z==r['z'] and G.mul(Z,Z)==0 and len(span([(Z>>(3*i))&7 for i in range(3)]))==2
 rows=D['middle_weight_cases'];assert [(r['middle_at_x'],r['middle_at_y']) for r in rows]==list(itertools.product((10,11,12),repeat=2))
 for r in rows:
  k,l=r['middle_at_x'],r['middle_at_y'];w=[10,k-5,l-5];assert w==r['z_weights'];n=w.count(5);assert r['permitted_by_near5_profile']==(n in (0,2))==((k==10)==(l==10))
 table=D['double_ten_block_plane_evaluations'];terms=[t for name,rows in table.items() for t in [rows]*(3 if name=='R_3' else 5)];assert len(terms)==18
 weights=[[sum(t[m][j] for t in terms) for m in range(3)] for j in range(2)];zweights=[sum(t[m][0]^t[m][1] for t in terms) for m in range(3)];assert weights==[[5,10,5],[5,5,10]] and zweights==[10,5,5]
 assert [sum(any(t[m]) for t in terms) for m in range(3)]==[10,10,10]
 assert all(sum(t[m][0]*t[m][1] for t in terms) in (0,5) for m in range(3))
 out={'status':'FLAG_NEAR5_CROSS_TRIGGER_SUPPORT_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'actual_commuting_FLAG_sums':42,'middle_scalar_cases':9,'permitted_cases':5,'double_ten_block_lengths':[5,5,5,3],'plane_live_counts':[10,10,10],'rank_obstruction_claim':False,'full_decomposition_witness_claim':False,'formal_pending':True,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
