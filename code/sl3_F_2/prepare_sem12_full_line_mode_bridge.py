"""Prepare exact original raw-line rows, complete mode cuts and full domains.

Read-only mathematical preparation except for a new requested output directory.
This is not a Lean acceptance, solver, or production admission utility.
"""
import argparse,hashlib,json
from pathlib import Path
from generate_sem12_base_domain_extraction_lean import (
    ROOT,NAME,records,fullbasis,span,inverse,greedy,dot,app)

DATA=Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'
ANN=[[0,0,0],[2,4,8],[1,4,8],[3,4,8],
     [1,2,8],[2,5,8],[1,6,8],[3,5,8]]
FLAG={1:[1,2,32,64],4:[4,8,16,64],69:[5,10,48,64]}

def digest(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def factorization(mask):
    B=fullbasis(mask);bs=[b for b in B if b]
    C=greedy(v for v in range(256)if all(not dot(v,b)for b in bs))
    m,n=len(C),len(bs);assert n+m==8 and n<=7
    complete=bs[:]
    for i in range(8):
        if 1<<i not in span(complete):complete.append(1<<i)
    Q=complete[n:]
    rows=[sum(((v>>i)&1)<<j for j,v in enumerate(complete))for i in range(8)]
    L=inverse(rows,8)[:n]+[0]*(7-n)
    CQ=[sum(dot(c,q)<<j for j,q in enumerate(Q))for c in C]
    CQinv=inverse(CQ,m)
    R=[sum(dot(sum(((q>>i)&1)<<j for j,q in enumerate(Q)),
       sum(((row>>k)&1)<<j for j,row in enumerate(CQinv)))<<k
       for k in range(m))for i in range(8)]
    C=list(C)+[0]*(8-m)
    brow=[sum(((v>>i)&1)<<j for j,v in enumerate(B))for i in range(8)]
    for i in range(8):assert app(L,brow[i])^app(C,R[i])==1<<i
    return dict(mask=mask,basis=B,brow=brow,left=L,right=R,constraints=C)

def prepare():
    assert digest(ROOT/DATA)==DATA_SHA
    d=json.loads((ROOT/DATA).read_text())
    tables,contexts,offsets,_=records();modes=[];cases=[];leafs=[]
    cutids=sorted({m['certificate']['cut_index']for c in d['cases']
        for o in c['orientations']if o['kind']=='LINES'
        for side in o['modes']for m in side
        if m['certificate']and m['certificate']['kind']=='GLOBAL_LIVE'})
    assert len(cutids)==30
    all_masks=set();viable=0;zero=0;capacity=0
    for ci,c in enumerate(d['cases']):
        for ch,o in enumerate(c['orientations']):
            if o['kind']!='LINES':continue
            ca=len(cases);flags=o['flags'];offset=len(modes)
            assert len(flags)<=3 and len(o['modes'][0])==len(o['modes'][1])
            cases.append(dict(profile=ci,choice=ch,flags=flags,
                offset=offset,mode_count=len(o['modes'][0])))
            for side,mm in enumerate(o['modes']):
                for mi,m in enumerate(mm):
                    raw=[];ids=contexts[offsets[ci]+ch][side]
                    for t,q in enumerate(c['first']):
                        rows=tables[ids[t]]['constraints'][:]
                        for fl,code in zip(flags,m['lines']):
                            rows.extend(app(FLAG[fl['physical']],a)
                                if dot(q,fl['local'])else 0 for a in ANN[code])
                        rows.extend([0]*(17-len(rows)));assert len(rows)==17
                        S=span(rows)
                        # Complement every actual full covector, retaining all lifts.
                        basis=greedy(S)
                        mask=sum(1<<v for v in range(256)
                            if all(not dot(v,r)for r in basis))
                        assert mask==m['domains'][t],(ci,ch,side,mi,t)
                        raw.append(rows)
                    rec=dict(case=ca,side=side,mode=mi,lines=m['lines'],
                        base_ids=ids,raw_rows=raw,certificate=m['certificate'])
                    cert=m['certificate']
                    if cert is None:
                        rec.update(kind=2,viable_id=viable,domains=m['domains'])
                        viable+=1;all_masks.update(m['domains'])
                    elif cert['kind']=='ZERO_FACTOR':
                        t=cert['slot'];assert all(1<<i in span(raw[t])for i in range(8))
                        rec.update(kind=0,zero_slot=t);zero+=1
                    else:
                        assert cert['kind']=='GLOBAL_LIVE'
                        sid=cert['cut_index'];cut=d['cut_sources'][sid]
                        dead=[t for t in range(12)if all(w in span(raw[t])for w in cut['basis'])]
                        assert len(dead)==12-cert['maximum_inside']
                        assert cut['lower']+len(dead)>18
                        rec.update(kind=1,cut=cutids.index(sid),dead_slots=dead,
                            dead_mask=sum(1<<t for t in dead));capacity+=1
                    modes.append(rec)
            for leaf in o['leaves']:
                ma,mc=leaf['modes'];a=o['modes'][0][ma];cc=o['modes'][1][mc]
                if any(fl['weight']==7 and ((x==0)+(y==0)!=1)
                    for fl,x,y in zip(flags,a['lines'],cc['lines'])):continue
                assert a['certificate']is None and cc['certificate']is None
                leafs.append(dict(case=ca,profile=ci,choice=ch,modes=[ma,mc],
                    kind=leaf['leaf']['kind']))
    assert(len(cases),len(modes),zero,capacity,viable)==(15,5670,5072,424,174)
    assert len(leafs)==266 and sum(r['kind']=='LINEAR'for r in leafs)==226
    facs=[factorization(mask)for mask in sorted(all_masks)]
    lookup={r['mask']:i for i,r in enumerate(facs)}
    for rec in modes:
        if rec['kind']==2:rec['domain_ids']=[lookup[m]for m in rec['domains']]
    return dict(status='PREPARATION_ONLY_ALL_RAW_FULL_DOMAINS_AND_CUT_CONTROLS_PASS',
        input_hashes={str(DATA):DATA_SHA},cases=cases,modes=modes,
        cut_source_ids=cutids,cut_sources=[d['cut_sources'][i]for i in cutids],
        factorizations=facs,exact_one_free_actual_leaf_subset=leafs,
        original_full_factors_retained=True,all_finite_Lean_gates_pending=True,
        whole_point7_8_proved=False,production_changed=False,solver_calls=0,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    out=ROOT/a.output;assert not out.exists();out.mkdir(parents=True)
    result=prepare();result['preparation_source_sha256']=digest(__file__)
    dest=out/'preparation.json';dest.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(dict(path=str(dest.relative_to(ROOT)),sha256=digest(dest),
        cases=len(result['cases']),modes=len(result['modes']),
        full_factorizations=len(result['factorizations']),
        actual_leaf_subset=len(result['exact_one_free_actual_leaf_subset']),
        all_finite_Lean_gates_pending=True)))
