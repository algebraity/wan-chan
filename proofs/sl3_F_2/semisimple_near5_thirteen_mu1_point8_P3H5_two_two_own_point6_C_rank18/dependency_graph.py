"""Resolve every declared legacy path, alias, nested and paired-source dependency."""
from pathlib import Path
import json,hashlib,re
def compute(seed):
 R=Path(__file__).resolve().parents[3]
 fields=('immutable_dependencies','dependency_sha256','dependencies','immutable_dependency_sha256','immutable_data_and_source_pins','source_sha256','all_transitive_immutable_file_pins')
 flat={
  ('minimal_pair_products18','actual_helper'):'proofs/sl3_F_2/cross_mode_rank4_18/verify.py',
  ('minimal_pair_products18','admitted_minimal18_link'):'lean/sl3_F_2/minimal_factors18/Main.lean',
  ('flag_near5_live_profile18','minimal_restriction'):'proofs/sl3_F_2/minimal_restriction_live18/data.json',
  ('flag_near5_live_profile18','radical_live_pair'):'proofs/sl3_F_2/radical_live_pairs19/data.json',
  ('flag_near5_live_profile18','near5_frame_geometry'):'proofs/sl3_F_2/flag_near5_frames18/frames.json',
  ('flag_near5_tight_four_obstruction18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
  ('flag_near5_tight_four_obstruction18','paired_floors'):'proofs/sl3_F_2/flag_minimal_live13_pair_weights18/data.json',
  ('flag_near5_tight_four_obstruction18','Alt3_superspaces'):'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json',
  ('flag_near5_tight_four_obstruction18','Alt3_rank5'):'proofs/sl3_F_2/alternating_three_rank5_F2/data.json',
  ('flag_minimal_live13_pair_weights18','actual_helper'):'proofs/sl3_F_2/cross_mode_rank4_18/verify.py',
  ('flag_minimal_live13_pair_weights18','immutable_radicals'):'proofs/sl3_F_2/minimal_restriction_live18/data.json',
  ('flag_minimal_live13_pair_weights18','pencils'):'proofs/sl3_F_2/pencil_capacity18/data.json',
  ('flag_minimal_live13_pair_weights18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
  ('flag_minimal_live13_pair_weights18','fixed_C13_control'):'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json',
  ('flag_near5_six_obstruction18','actual_geometry_helper'):'proofs/sl3_F_2/rank4_segre_geometry_F2/verify.py',
  ('flag_near5_six_obstruction18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
  ('flag_near5_six_obstruction18','weight6_lines'):'proofs/sl3_F_2/flag_slack_lines18/data.json',
  ('flag_near5_six_obstruction18','Alt3_rank5'):'proofs/sl3_F_2/alternating_three_rank5_F2/data.json',
  ('flag_near5_six_obstruction18','Alt3_superspaces'):'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json'}
 errors=[];pins={};dag={};direct={};active=set();formats={};alias_records=[];shortcuts=[];paired_records=[]
 def ish(h):return isinstance(h,str) and re.fullmatch('[0-9a-f]{64}',h)
 def resolved(rel,key,alias,v):
  owner=Path(rel).parent.name
  if isinstance(v,str):
   if not ish(v):errors.append(['notsha',rel,key,alias,v]);return []
   if '/' in alias:return [(alias,v)]
   p=flat.get((owner,alias))
   if p is None:errors.append(['unknown_alias',rel,key,alias,v]);return []
   alias_records.append([rel,key,alias,p,v]);return [(p,v)]
  if isinstance(v,dict):
   if set(v)=={'path','sha256'} and isinstance(v['path'],str) and ish(v['sha256']):
    alias_records.append([rel,key,alias,v['path'],v['sha256']]);return [(v['path'],v['sha256'])]
   out=[]
   for typ,h in v.items():
    if typ not in ('data_sha256','source_sha256') or not ish(h):errors.append(['unknown_nested',rel,key,alias,typ]);continue
    p=f'proofs/sl3_F_2/{alias}/'+('data.json' if typ=='data_sha256' else 'verify.py')
    out.append((p,h));alias_records.append([rel,key,alias+'/'+typ,p,h])
   return out
  errors.append(['unknown_value',rel,key,alias]);return []
 def pin(p,h,parent,key):
  q=R/p
  if not q.is_file():errors.append(['missing',parent,key,p]);return False
  got=hashlib.sha256(q.read_bytes()).hexdigest()
  if got!=h:errors.append(['mismatch',p,h,got])
  if p in pins and pins[p]!=h:errors.append(['conflict',p,pins[p],h])
  pins[p]=h
  return True
 def visit(rel):
  if rel in active:errors.append(['cycle',rel]);return
  if rel in dag:return
  active.add(rel);d=json.loads((R/rel).read_text());children=set();de=set();fm={}
  if not isinstance(d,dict):d={}
  for key in fields:
   vals=d.get(key)
   if not isinstance(vals,dict):continue
   fm[key]=len(vals)
   for alias,v in vals.items():
    for p,h in resolved(rel,key,alias,v):
     if not pin(p,h,rel,key):continue
     if p.endswith('.json'):
      children.add(p)
      if key!='all_transitive_immutable_file_pins':de.add(p)
      else:shortcuts.append([rel,p])
      visit(p)
  for key,val in d.items():
   if not isinstance(val,str):continue
   h=d.get(key+'_sha256')
   if h is None and key.endswith('_path'):h=d.get(key[:-5]+'_sha256')
   if not ish(h):continue
   qp=Path(val)
   if qp.is_absolute():q=qp
   elif qp.parts and qp.parts[0] in ('proofs','lean','code','results','data','.work'):q=R/qp
   else:q=(R/rel).parent/qp
   try:path=str(q.resolve().relative_to(R))
   except ValueError:errors.append(['outside_repo_paired',rel,key,val]);continue
   paired_records.append([rel,key,path,h])
   if pin(path,h,rel,key) and path.endswith('.json'):children.add(path);de.add(path);visit(path)
  dag[rel]=sorted(children);direct[rel]=sorted(de);formats[rel]=fm;active.remove(rel)
 for p,h in seed.items():
  if pin(p,h,'master','immutable_dependencies') and p.endswith('.json'):visit(p)
 # Check direct graph separately without transitive shortcut edges.
 state={}
 def dfs(p):
  if state.get(p)==1:errors.append(['directcycle',p]);return
  if state.get(p)==2:return
  state[p]=1
  for q in direct[p]:dfs(q)
  state[p]=2
 for p in direct:dfs(p)
 # All shortcut endpoints must be reachable along direct edges already.
 def reach(p,q):
  seen=set();todo=list(direct[p])
  while todo:
   a=todo.pop()
   if a==q:return True
   if a in seen:continue
   seen.add(a);todo.extend(direct[a])
  return False
 nonredundant=[pair for pair in shortcuts if not reach(*pair)]
 if nonredundant:errors.append(['nonredundant_old_master_shortcuts',nonredundant])
 out=dict(data_nodes=len(dag),all_edges=sum(map(len,dag.values())),direct_edges=sum(map(len,direct.values())),unique_file_pins=len(pins),errors=errors,
  alias_entries=len(alias_records),resolved_aliases=alias_records,paired_source_entries=len(paired_records),paired_sources=paired_records,formats=formats,full_dag=dag,direct_dag=direct,allpins=pins,all_transitive_shortcuts_redundant=not nonredundant)
 return out
