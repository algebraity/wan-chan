"""Separate BFS/Kahn legacy provenance; alias table decoded as metadata only."""
from pathlib import Path
import ast,json,re,hashlib
def audit(root,seed,declared,graph_source):
    def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
    tree=ast.parse(graph_source.read_text());meta={}
    for n in ast.walk(tree):
        if isinstance(n,ast.Assign):
            for t in n.targets:
                if isinstance(t,ast.Name) and t.id in ['flat','fields']:meta[t.id]=ast.literal_eval(n.value)
    fields=meta['fields'];aliases=meta['flat'];pins={};queue=[];edges={};direct={};formats={};ar=[];pr=[];short=[]
    def pin(p,h):
        assert isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h)
        if p in pins:assert pins[p]==h
        else:assert sha(root/p)==h,p;pins[p]=h
        if p.endswith('.json') and p not in edges and p not in queue:queue.append(p)
    def resolve(rel,key,a,v):
        if isinstance(v,str):
            p=a if '/' in a else aliases[(Path(rel).parent.name,a)]
            if '/' not in a:ar.append([rel,key,a,p,v])
            return [(p,v)]
        assert isinstance(v,dict)
        if set(v)=={'path','sha256'}:ar.append([rel,key,a,v['path'],v['sha256']]);return [(v['path'],v['sha256'])]
        out=[]
        for typ,h in v.items():
            assert typ in ['data_sha256','source_sha256'];p='proofs/sl3_F_2/'+a+('/data.json' if typ=='data_sha256' else '/verify.py')
            ar.append([rel,key,a+'/'+typ,p,h]);out.append((p,h))
        return out
    for p,h in seed.items():pin(p,h)
    while queue:
        rel=queue.pop(0)
        if rel in edges:continue
        edges[rel]=set();direct[rel]=set();formats[rel]={};d=json.loads((root/rel).read_text())
        if not isinstance(d,dict):d={}
        for field in fields:
            table=d.get(field)
            if not isinstance(table,dict):continue
            formats[rel][field]=len(table)
            for a,v in table.items():
                for p,h in resolve(rel,field,a,v):
                    pin(p,h)
                    if p.endswith('.json'):
                        edges[rel].add(p)
                        if field=='all_transitive_immutable_file_pins':short.append([rel,p])
                        else:direct[rel].add(p)
        for key,val in d.items():
            if not isinstance(val,str):continue
            h=d.get(key+'_sha256')
            if h is None and key.endswith('_path'):h=d.get(key[:-5]+'_sha256')
            if not isinstance(h,str) or not re.fullmatch('[a-f0-9]{64}',h):continue
            path=Path(val)
            q=path if path.is_absolute() else root/path if path.parts and path.parts[0] in ['proofs','lean','code','results','data','.work'] else (root/rel).parent/path
            p=str(q.resolve().relative_to(root));pr.append([rel,key,p,h]);pin(p,h)
            if p.endswith('.json'):edges[rel].add(p);direct[rel].add(p)
    def kahn(graph):
        deg={p:len(q) for p,q in graph.items()};reverse={p:set() for p in graph}
        for p,qq in graph.items():
            for q in qq:assert q in graph;reverse[q].add(p)
        ready=[p for p,v in deg.items() if not v];done=[]
        while ready:
            q=ready.pop();done.append(q)
            for p in reverse[q]:
                deg[p]-=1
                if not deg[p]:ready.append(p)
        assert len(done)==len(graph);return done
    kahn(edges);kahn(direct)
    for p,q in short:
        seen=set();todo=list(direct[p])
        while todo:
            a=todo.pop()
            if a in seen:continue
            seen.add(a);todo.extend(direct[a])
        assert q in seen
    assert not declared['errors'] and declared['all_transitive_shortcuts_redundant']
    assert {p:sorted(v) for p,v in edges.items()}==declared['full_dag'] and {p:sorted(v) for p,v in direct.items()}==declared['direct_dag']
    assert pins==declared['allpins'] and formats==declared['formats']
    assert sorted(ar)==sorted(declared['resolved_aliases']) and sorted(pr)==sorted(declared['paired_sources'])
    assert len(edges)==declared['data_nodes'] and len(pins)==declared['unique_file_pins'] and sum(map(len,edges.values()))==declared['all_edges'] and sum(map(len,direct.values()))==declared['direct_edges']
    for p,h in pins.items():assert sha(root/p)==h
    return dict(JSON_nodes=len(edges),full_edges=sum(map(len,edges.values())),direct_edges=sum(map(len,direct.values())),unique_pins=len(pins),resolved_alias_records=len(ar),paired_source_records=len(pr),both_Kahn_orders_complete=True,all_shortcut_edges_directly_redundant=True)
