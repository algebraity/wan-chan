"""Deterministic full-domain and certificate extraction for actual case5.

Every computed finite claim is exported for a separate Lean kernel check.
The frozen original full-factor product certificates and simultaneous transports are kept.
"""
from pathlib import Path
import json,importlib.util,hashlib
R=Path(__file__).resolve().parents[2]
P=R/'proofs/sl3_F_2'
SOURCE_SHA='4595c2c3042fbbb340b077e73150ccf86543f91e34a3c5a15616285e4ca3d3b5'
# Explicit necessary coefficient witnesses, checked again in the Lean kernel.
# No positive Gaussian membership result is a proof premise.
ONE_MODE_NEGATIVES={228: 3163262358290516463605276037357238457874209974412600410112, 230: 3163262358290516463605276037357238457874209974412600410112, 312: 3163262358290516463605276037357238457874209974412600410112, 314: 3163262358290516463605276037357238457874209974412600410112}

def build():
 src=P/'flag_middle_ten_six_line_obstruction18/data.json'
 assert hashlib.sha256(src.read_bytes()).hexdigest()==SOURCE_SHA
 d=json.loads(src.read_text())
 for p,h in d['dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
 assert hashlib.sha256(src.with_name('verify.py').read_bytes()).hexdigest()==d['verifier_sha256']
 sp=importlib.util.spec_from_file_location('rep26_frozen_input_helper',src.with_name('verify.py'));M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);V=M.V
 c=d;first=M.FIRST;flags=M.flags();opts=[M.options(f['radical_basis'])for f in flags]
 base=V.D.branch_domains(first,0);assert base['near']==[]
 tight=[g for g in V.D.GEOMETRY if g['local']in base['tight']]
 raw=[];rawids={};bases=[];bids={}
 def add(eq,bs):
  eq=tuple(sorted(set(eq)));bs=tuple(bs);key=eq,bs
  if bs not in bids:bids[bs]=len(bases);bases.append(list(bs))
  if key not in rawids:
   assert set(V.D.span(bs))=={v for v in range(128)if all(not V.parity(v,z)for z in eq)}
   rawids[key]=len(raw);raw.append(dict(equations=list(eq),basis=bids[bs]))
  return rawids[key]
 def base_eq(t):return [w>>1 for g in tight if V.parity(first[t],g['local'])for w in g['radical_basis']]
 baseids=[add(base_eq(t),[b>>1 for b in base['U'][t]['basis_covectors8']])for t in range(13)]
 slot=[]
 for rec in c['mode_choices']:
  ch=[rec['index']//49,(rec['index']//7)%7,rec['index']%7];row=[]
  for t,q in enumerate(first):
   eq=base_eq(t)+[w>>1 for f,o,k in zip(flags,opts,ch)if V.parity(q,f['local'])for w in o[k]['kernel_inputs']]
   row.append(add(eq,[b>>1 for b in rec['domains'][t]]))
  slot.append(row)
 outcomes=[];pool=c['separator_pool'].copy();poolids={h:i for i,h in enumerate(pool)}
 for rec in c['mode_choices']:
  bs=rec['domains'];bad=[];live=sum(any(b&98 for b in row)for row in bs)
  if live<11:bad.append(dict(kind='LIVE',cap=live))
  for v,floor in enumerate([6,6,7,5,5,5,5],1):
   cap=sum(any(V.parity(b,V.D.B.lin([2,32,64],v))for b in row)for row in bs)
   if cap<floor:bad.append(dict(kind='POINT',v=v,cap=cap))
  for f in flags:
   cap=sum(any(any(V.parity(b,w)for w in f['radical_basis'])for b in row)for q,row in zip(first,bs)if V.parity(q,f['local']))
   if cap<2:bad.append(dict(kind='ACTIVITY',input=f['local'],cap=cap))
  if bad:r=dict(choice=rec['index'],kind='SIMPLE',witness=bad[0])
  else:
   h=ONE_MODE_NEGATIVES.get(rec['index'])
   if h is not None:
    dom={'U':[{'basis_covectors8':row}for row in bs],'V':base['U']};_,gs=V.generators(first,dom)
    assert V.parity(h,V.target()) and all(not V.parity(h,g)for g in gs)
   if h is None:r=dict(choice=rec['index'],kind='RETAIN')
   else:
    if h not in poolids:poolids[h]=len(pool);pool.append(h)
    r=dict(choice=rec['index'],kind='LINEAR',separator=poolids[h])
  outcomes.append(r)
 ret=[r['choice']for r in outcomes if r['kind']=='RETAIN']
 back={v:i for i,v in enumerate(c['surviving_mode_indices'])};retback={v:i for i,v in enumerate(ret)}
 rows=[];rowids={};facts=[];factids={}
 def fact(h,q,u,v):
  key=h,q
  if key not in rowids:
   rowids[key]=len(rows);mask=pool[h]
   rm=[sum((sum(((mask>>(49*k+7*i+j))&1)*((q>>k)&1)for k in range(4))%2)<<j for j in range(7))for i in range(7)]
   rows.append(dict(mask=h,q=q,rows=rm))
  key=rowids[key],u,v
  if key not in factids:factids[key]=len(facts);facts.append(dict(row=key[0],left=u,right=v))
  return factids[key]
 modefacts=[]
 for r in outcomes:
  modefacts.append([fact(r['separator'],q,raw[slot[r['choice']][t]]['basis'],raw[baseids[t]]['basis'])if r['kind']=='LINEAR'else 0 for t,q in enumerate(first)])
 occ=[];pairseps=[]
 for a in ret:
  oo=[];ss=[]
  for b in ret:
   h=c['pair_separator_table'][back[a]][back[b]];ss.append(h if h>=0 else len(pool))
   oo.append([fact(h,q,raw[slot[a][t]]['basis'],raw[slot[b][t]]['basis'])if h>=0 else 0 for t,q in enumerate(first)])
  occ.append(oo);pairseps.append(ss)
 stabs={r['automorphism_index']:r for r in c['actual_stabilizer']};allstabs={r['automorphism_index']:r for r in V.C['stabilizer']};cover=[]
 for old in c['positive_pair_cover']:
  a,b=[c['surviving_mode_indices'][z]for z in old['source']]
  if a not in retback or b not in retback:continue
  k=next(i for i,l in enumerate(c['product_leaves'])if l['pair']==old['representative']);h=old['automorphism_index'];p=stabs[h]['whole_term_permutation'];inv=[p.index(i)for i in range(13)];assert h in [0,2,4,5]
  qmap=allstabs[h]['W_covector_action'];bmap=allstabs[h]['quotient_covector_basis_images'];assert all(qmap[first[inv[t]]]==first[t]for t in range(13))
  ru,rv=[c['surviving_mode_indices'][z]for z in c['product_leaves'][k]['pair']]
  for t in range(13):
   au=b if old['swap']else a;av=a if old['swap']else b
   assert {V.D.B.lin(bmap,x)for x in V.D.span(bases[raw[slot[au][inv[t]]]['basis']])}<=set(V.D.span(bases[raw[slot[ru][t]]['basis']]))
   assert {V.D.B.lin(bmap,x)for x in V.D.span(bases[raw[slot[av][inv[t]]]['basis']])}<=set(V.D.span(bases[raw[slot[rv][t]]['basis']]))
  cover.append(dict(sourceU=retback[a],sourceV=retback[b],leaf=k,autInverse=h,orderInverse=inv,swap=old['swap']))
 assert len(cover)==sum(h==len(pool)for row in pairseps for h in row)
 return dict(source_data_sha256=SOURCE_SHA,first=first,tight=tight,flags=flags,options=opts,raw_domains=raw,bases=bases,base_domains=baseids,slot_domains=slot,mode_outcomes=outcomes,retained=ret,separator_pool=pool,separator_rows=rows,separator_facts=facts,mode_slot_facts=modefacts,pair_separator_indices=pairseps,negative_slot_facts=occ,positive_cover=cover,canonical_leaves=[dict(pair=[c['surviving_mode_indices'][z]for z in l['pair']],certificate=l['certificate'])for l in c['product_leaves']])

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);p=ap.parse_args().output
 x=build();p.write_text(json.dumps(x,indent=2)+'\n');print({k:len(x[k])for k in ['raw_domains','bases','retained','separator_pool','separator_rows','separator_facts','positive_cover','canonical_leaves']})
