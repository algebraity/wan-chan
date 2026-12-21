"""Independent reusable breadth-first declared-provenance normalizer and Kahn audit."""
from pathlib import Path
from collections import Counter,deque
import hashlib,json,re
ROOT=Path(__file__).resolve().parents[3]

FIELDS=('immutable_dependencies','dependency_sha256','dependencies','immutable_dependency_sha256','immutable_data_and_source_pins','source_sha256','all_transitive_immutable_file_pins')

ALIASES={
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

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):return json.loads(p.read_text())

def ishash(h):return isinstance(h,str) and re.fullmatch('[0-9a-f]{64}',h) is not None

def independent_graph(seed,recorded):
    queue=deque();pins={};full={};direct={};formats={};aliases=[];paired=[];shortcuts=[]
    def add(path,h):
        assert ishash(h) and isinstance(path,str)
        assert (ROOT/path).is_file() and sha(ROOT/path)==h,path
        if path in pins:assert pins[path]==h,path
        else:
            pins[path]=h
            if path.endswith('.json'):queue.append(path)
    for path,h in seed.items():add(path,h)
    while queue:
        rel=queue.popleft()
        if rel in full:continue
        payload=read(ROOT/rel);payload=payload if isinstance(payload,dict) else {}
        full[rel]=set();direct[rel]=set();formats[rel]={}
        owner=Path(rel).parent.name
        for field in FIELDS:
            vals=payload.get(field)
            if not isinstance(vals,dict):continue
            formats[rel][field]=len(vals)
            normalized=[]
            for name,v in vals.items():
                if isinstance(v,str):
                    assert ishash(v)
                    if '/' in name:normalized.append((name,v))
                    else:
                        path=ALIASES[owner,name];normalized.append((path,v))
                        aliases.append([rel,field,name,path,v])
                elif isinstance(v,dict) and set(v)=={'path','sha256'}:
                    normalized.append((v['path'],v['sha256']))
                    aliases.append([rel,field,name,v['path'],v['sha256']])
                else:
                    assert isinstance(v,dict) and set(v)<= {'data_sha256','source_sha256'}
                    for kind,h in v.items():
                        path=f'proofs/sl3_F_2/{name}/'+('data.json' if kind=='data_sha256' else 'verify.py')
                        normalized.append((path,h));aliases.append([rel,field,name+'/'+kind,path,h])
            for path,h in normalized:
                add(path,h)
                if path.endswith('.json'):
                    full[rel].add(path)
                    if field=='all_transitive_immutable_file_pins':shortcuts.append((rel,path))
                    else:direct[rel].add(path)
        for field,path in payload.items():
            if not isinstance(path,str):continue
            h=payload.get(field+'_sha256')
            if h is None and field.endswith('_path'):h=payload.get(field[:-5]+'_sha256')
            if not ishash(h):continue
            q=Path(path)
            if not q.is_absolute():
                q=(ROOT/q) if q.parts and q.parts[0] in ('proofs','lean','code','results','data','.work') else (ROOT/rel).parent/q
            path=str(q.resolve().relative_to(ROOT));add(path,h);paired.append([rel,field,path,h])
            if path.endswith('.json'):full[rel].add(path);direct[rel].add(path)
    # Kahn elimination, independent of the primary depth-first cycle check.
    for graph in (full,direct):
        indeg=Counter({v:0 for v in graph})
        for deps in graph.values():
            for v in deps:assert v in graph;indeg[v]+=1
        ready=deque(v for v,n in indeg.items() if n==0);count=0
        while ready:
            v=ready.popleft();count+=1
            for w in graph[v]:
                indeg[w]-=1
                if indeg[w]==0:ready.append(w)
        assert count==len(graph)
    for start,target in shortcuts:
        visited=set();todo=list(direct[start])
        while todo:
            v=todo.pop()
            if v in visited:continue
            visited.add(v);todo.extend(direct[v])
        assert target in visited
    full={k:sorted(v) for k,v in full.items()};direct={k:sorted(v) for k,v in direct.items()}
    assert full==recorded['full_dag'] and direct==recorded['direct_dag']
    assert pins==recorded['allpins'] and formats==recorded['formats']
    assert sorted(aliases)==sorted(recorded['resolved_aliases'])
    assert sorted(paired)==sorted(recorded['paired_sources'])
    assert not recorded['errors'] and recorded['all_transitive_shortcuts_redundant'] is True
    assert len(full)==recorded['data_nodes']
    assert sum(map(len,full.values()))==recorded['all_edges']
    assert sum(map(len,direct.values()))==recorded['direct_edges']
    assert len(pins)==recorded['unique_file_pins']
    assert len(aliases)==recorded['alias_entries'] and len(paired)==recorded['paired_source_entries']
    return pins,full
