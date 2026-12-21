"""Exact near-tight intersection and choice-graph audit; no solver."""
from collections import deque
from itertools import combinations
from pathlib import Path
import argparse,importlib.util,json
R=Path(__file__).resolve().parents[3]
sp=importlib.util.spec_from_file_location('tight_core',R/'proofs/sl3_F_2/tight_radical_orientation/verify.py');C=importlib.util.module_from_spec(sp);sp.loader.exec_module(C)
def basis(vectors):
 out=[];piv={}
 for x in vectors:
  v=x
  while v:
   p=v.bit_length()-1
   if p in piv:v^=piv[p]
   else:piv[p]=v;out.append(x);break
 return out
def odd_cycle(vertices,edges,e):
 ignored=e if isinstance(e,set) else {e}
 adj={x:[] for x in vertices}
 for (x,y),ts in edges.items():
  if any(t not in ignored for t in ts):adj[x].append(y);adj[y].append(x)
 color={};parent={}
 for root in vertices:
  if root in color:continue
  color[root]=0;parent[root]=None;q=deque([root])
  while q:
   x=q.popleft()
   for y in adj[x]:
    if y not in color:color[y]=color[x]^1;parent[y]=x;q.append(y)
    elif color[y]==color[x]:
     px=[];u=x
     while u is not None:px.append(u);u=parent[u]
     py=[];u=y
     while u not in px:py.append(u);u=parent[u]
     cycle=px[:px.index(u)+1]+list(reversed(py));assert len(cycle)%2==1
     used=[]
     for a,b in zip(cycle,cycle[1:]+cycle[:1]):
      ts=edges[tuple(sorted((a,b)))];t=next(t for t in ts if t not in ignored);used.append(t)
     return {'vertices':cycle,'edge_slots':used}
 return None

def audit_family(A):
 assert len(A)>=1 and all(0<a<256 for a in A)
 weights={x:sum(C.dot(a,x) for a in A) for x in C.ROWS};tight=[x for x in C.ROWS if weights[x]==C.RANK[x]];near=[x for x in C.ROWS if weights[x]==C.RANK[x]+1]
 Rt=[basis(v for x in tight if C.dot(a,x) for v in C.RAD[x]) for a in A];forced={};edges={}
 for t,a in enumerate(A):
  active=[x for x in near if C.dot(a,x)]
  for x in active:
   B=basis(Rt[t]+C.RAD[x])
   if len(B)==8:forced.setdefault(t,{'near_direction':x,'full_rank_basis':B})
  for x,y in combinations(active,2):
   if C.rank(Rt[t]+C.RAD[x]+C.RAD[y])==8:edges.setdefault((x,y),[]).append(t)
 exceptions=[]
 for e in range(len(A)):
  others=[t for t in forced if t!=e]
  if others:exceptions.append({'exception_slot':e,'other_forced_slot':others[0]});continue
  cycle=odd_cycle(near,edges,e)
  if cycle:exceptions.append({'exception_slot':e,'odd_cycle':cycle})
  else:exceptions.append({'exception_slot':e,'compatible_bipartite_graph':True})
 mandatory_slots={t for t,a in enumerate(A) if any(C.dot(a,x) for x in tight)}
 mandatory_edges={e:[t for t in ts if t in mandatory_slots] for e,ts in edges.items() if any(t in mandatory_slots for t in ts)}
 mandatory_cycle=odd_cycle(near,mandatory_edges,-1)
 first=odd_cycle(near,edges,-1);disjoint=None
 if first:
  second=odd_cycle(near,edges,set(first['edge_slots']))
  if second:disjoint=[first,second]
 return {'mandatory_nonzero_slots':sorted(mandatory_slots),'mandatory_odd_cycle':mandatory_cycle,'excluded_unconditionally':bool(mandatory_cycle or any(t in mandatory_slots for t in forced)),'disjoint_odd_cycles':disjoint,'A':A,'tight_directions':tight,'near_directions':near,'tight_radical_bases':Rt,'forced_zero_slots':forced,'choice_edges':[{'x':x,'y':y,'slots':ts} for (x,y),ts in sorted(edges.items())],'exception_audits':exceptions,'excluded_under_lower17':all('compatible_bipartite_graph' not in q for q in exceptions)}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('inputs',nargs='+');ap.add_argument('--out',required=True);a=ap.parse_args();rs=[]
 for p in a.inputs:
  j=json.loads(Path(p).read_text());fs=j.get('families',j.get('reports',[j]))
  for f in fs:
   A=f.get('lex_ordered_trace_A',f.get('A'));r=audit_family(A);r.update(seed=f.get('seed'),source=p);rs.append(r);print('NEAR',r['seed'],'forced',list(r['forced_zero_slots']),'edges',len(r['choice_edges']),'excluded',r['excluded_under_lower17'],flush=True)
 Path(a.out).write_text(json.dumps({'status':'EXACT_NEAR_TIGHT_NECESSARY_CONDITION_AUDIT','families':rs,'not_global_rank_bound':True},indent=2)+'\n')
if __name__=='__main__':main()
