"""Filter constructive fixed-factor families by certified restriction bounds.

This is pruning of an upper ansatz, never a global rank exclusion. Ordinary
pencil bounds and the22 Lean-checked 3D records apply in every tensor mode.
Raw bracket output factors are first converted into trace covectors with G.
"""
import argparse,collections,hashlib,json,sys,time
from pathlib import Path
from ram_cdcl import REPO,utc
sys.path.insert(0,str(REPO/'code/search'));sys.path.insert(0,str(REPO/'code/search/packets'));sys.path.insert(0,str(REPO/'code/verification'))
from pencil_weights17 import all_pencils,apply_aut
from symmetry import automorphisms
from sl3 import GRAM

def span(B):
    s={0}
    for v in B:s|={x^v for x in s}
    return tuple(sorted(s-{0}))
def gram(p):
    return sum((sum(GRAM[i][j]*(p>>j&1) for j in range(8))%2)<<i for i in range(8))

def main():
    p=argparse.ArgumentParser();p.add_argument('input');p.add_argument('--out',required=True);a=p.parse_args()
    started=utc();t=time.monotonic();source=Path(a.input);d=json.loads(source.read_text());planes=sorted(all_pencils().items(),key=lambda q:-q[1]);g=automorphisms();records=json.loads((REPO/'code/search/packets/subspace3_ranks.json').read_text())['orbits'];r3={}
    for i,rec in enumerate(records):
        if i==13:continue
        audit=json.loads((REPO/f'lean/sl3_F_2/subspace3_capacity17/record{i:02}_verification.json').read_text());assert audit['status']=='LEAN_NATIVE_LRAT_AND_SEMANTICS_VERIFIED'
        for imgs in g:
            U=span([apply_aut(imgs,b) for b in rec['basis']]);r3[U]=max(rec['rank'],r3.get(U,0))
    triples=sorted(r3.items(),key=lambda q:-q[1]);kept=[];fail=collections.Counter();failed_examples=[]
    for candidate in d['candidates']:
        A=[gram(v) for v in candidate['factors']] if candidate['mode']==2 else candidate['factors']
        weights=[sum((x&v).bit_count()&1 for v in A) for x in range(256)]
        bad=next(((sorted(W),R) for W,R in planes if sum(weights[x] for x in W)<2*R),None)
        if bad:
            fail['pencil']+=1
            if len(failed_examples)<8:failed_examples.append({'family':candidate['factors'],'mode':candidate['mode'],'plane':bad[0],'rank':bad[1]})
            continue
        bad=next(((U,R) for U,R in triples if sum(weights[x] for x in U)<4*R),None)
        if bad:fail['subspace3']+=1;continue
        kept.append(candidate)
    result={'status':'UPPER_ANSATZ_FILTER_COMPLETED','started_utc':started,'stopped_utc':utc(),'elapsed_s':round(time.monotonic()-t,3),
            'input_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'input_count':len(d['candidates']),'retained_count':len(kept),'rejections':dict(fail),
            'pencils':len(planes),'certified_3D_subspaces':len(triples),'omitted_3D_record':13,'failed_examples':failed_examples,'candidates':kept,
            'scope':'fixed-factor ansatz only; no global tensor rank exclusion','point_convention':d.get('point_convention')}
    Path(a.out).write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items() if k!='candidates'}),flush=True)

if __name__=='__main__':main()
