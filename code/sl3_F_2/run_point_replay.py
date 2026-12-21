import argparse,json
from pathlib import Path
from point_multiset import encode,decode_verify
from ram_cdcl import solve_cnf
p=argparse.ArgumentParser();p.add_argument('instance');p.add_argument('--cpu',type=int,default=20);p.add_argument('--timeout',type=float,default=600);p.add_argument('--out',required=True);a=p.parse_args()
d=json.loads(Path(a.instance).read_text());enc,factors,basis=encode(d['points'],d['point_count'],d['constraints'])
out=Path(a.out);out.parent.mkdir(parents=True,exist_ok=True)
def started(r):
    r.update(status='RUNNING',scope='conditional multiset point capacity; no global tensor rank claim',instance=a.instance,orbit=d['orbit'],L=d['L'])
    out.write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r),flush=True)
r=solve_cnf(enc.n,enc.clauses,a.timeout,a.cpu,0,started)
r.update(scope='conditional multiset point capacity; no global tensor rank claim',instance=a.instance,orbit=d['orbit'],L=d['L'])
if 'model' in r:
    ok,values=decode_verify(r.pop('model'),factors,basis,d['points'],d['constraints']);r.update(point_model_verified=ok,selected_points=values)
out.write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r),flush=True)
