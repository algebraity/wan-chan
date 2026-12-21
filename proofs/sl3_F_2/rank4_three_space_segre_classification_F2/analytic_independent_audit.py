"""Agent2 direct Segre-parameter incidence review; leaves primary artifacts unchanged."""
from pathlib import Path
import json,itertools,hashlib,time
HERE=Path(__file__).resolve().parent;P=HERE.parent/'rank4_segre_geometry_F2/data.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def main():
 st=time.monotonic();files=[HERE/'data.json',HERE/'verify.py',P];before=[sha(p) for p in files];D=json.loads(P.read_text());pt={r['physical_input']:(r['u'],r['v']) for r in D['parametrized_rank4_points']};assert len(pt)==49;assert set(pt.values())==set(itertools.product(range(1,8),repeat=2))
 def ruling(x,y):return pt[x][0]==pt[y][0] or pt[x][1]==pt[y][1]
 def good(x,y):
  u,v=pt[x];w,z=pt[y];return u==w or v==z or (dot(v,u)==dot(z,w)==1 and dot(v,w)==dot(z,u)==0)
 planes=set()
 for x,y in itertools.combinations(pt,2):
  assert good(x,y)==(x^y in pt)
  if good(x,y):planes.add(tuple(sorted((x,y,x^y))))
 assert len(planes)==126;cartan=[p for p in planes if not ruling(p[0],p[1])];rp=[p for p in planes if ruling(p[0],p[1])];assert len(cartan)==28 and len(rp)==98;cw=ri=rex=0
 for p in cartan:
  for x in pt.keys()-set(p):assert any(not good(x,y) for y in p);cw+=1
 for p in rp:
  for x in pt.keys()-set(p):
   joins=[ruling(x,y) for y in p if good(x,y)]
   if len(joins)==3 and all(joins):
    if pt[p[0]][0]==pt[p[1]][0]:assert pt[x][0]==pt[p[0]][0]
    else:assert pt[x][1]==pt[p[0]][1]
    rex+=1
   ri+=1
 assert (cw,ri,rex)==(1288,4508,392);assert before==[sha(p) for p in files]
 report={'status':'ANALYTIC_INDEPENDENT_SEGRE_THREE_SPACE_REVIEW_PASS','primary_data_sha256':before[0],'primary_verifier_sha256':before[1],'complete_point_pairs':1176,'Cartan_nonextension_checks':cw,'ruling_join_checks':ri,'ruling_extensions':rex,'old14space_complete_table_not_read':True,'primary_artifacts_unchanged':True,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
