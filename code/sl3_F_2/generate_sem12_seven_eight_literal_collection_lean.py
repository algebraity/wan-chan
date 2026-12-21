"""Metadata-only packaging of the unchanged395 original full-domain leaves."""
from pathlib import Path
import hashlib,json
from generate_sem12_seven_eight_first_linear_lean import ROOT,NAME,DATA,INPUTS,fullbasis,arr
from generate_sem12_seven_eight_literal_family_lean import all_cases

REL=Path('lean/sl3_F_2')/NAME
PREP=REL/'literal_family_preparation.json'
PREP_SHA='8a8d6dff9cc084a774bf2d1b7d39ff569330aebc7088fce104cb7bf3f752748c'
PRE='Sl3Rank.Sl3.Sem12SevenEightSlots.'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def key(kind,case):
 ci,oi,li=case
 return '{linear:='+('true'if kind=='linear'else'false')+',profile:='+str(ci)+',orientation:='+str(oi)+',leaf:='+('none'if li<0 else'some '+str(li))+'}'

def records():
 for p,h in INPUTS.items():assert sha(ROOT/p)==h,p
 assert sha(ROOT/PREP)==PREP_SHA
 prep=json.loads((ROOT/PREP).read_text())['records'];lookup={}
 for name,meta in prep.items():
  k=meta['kind'],tuple(meta['case']);assert k not in lookup
  assert sha(ROOT/REL/name)==meta['source_sha256'],name
  lookup[k]=(name,meta)
 data=json.loads(DATA.read_text());out=[]
 for index,(kind,case)in enumerate(all_cases()):
  name,meta=lookup[kind,tuple(case)];ci,oi,li=case;c=data['cases'][ci];o=c['orientations'][oi]
  if li<0:
   assert kind=='linear'and o['kind']=='LINEAR';domains=o['base_domains']
  else:
   leaf=o['leaves'][li];assert leaf['leaf']['kind'].lower()==kind
   mi,mj=leaf['modes'];domains=[o['modes'][0][mi]['domains'],o['modes'][1][mj]['domains']]
  left,right=[[fullbasis(m)for m in side]for side in domains]
  out.append(dict(index=index,kind=kind,case=list(case),source=str(REL/name),source_sha256=meta['source_sha256'],namespace=meta['namespace'],profiles=c['first'],left=left,right=right))
 assert len(out)==395 and len({(r['kind'],tuple(r['case']))for r in out})==395
 assert sum(r['kind']=='linear'for r in out)==325
 return out

def export():
 rs=records();files={};chunks=[]
 for block in range(13):
  rr=rs[32*block:32*(block+1)];name='LiteralCollectionChunk'+str(block).zfill(2)
  text='import sl3_F_2.'+NAME+'.LiteralFamilyTypes\n'
  text+=''.join('import '+r['source'][5:-5].replace('/','.')+'\n'for r in rr)
  text+='\nnamespace '+PRE+'LiteralFamily.Collection\nopen Matrix Finset Bits\nset_option maxHeartbeats 16000000\nset_option maxRecDepth 200000\n\n'
  defs=[]
  for r in rr:
   number=str(r['index']).zfill(3);cn='certificate'+number;ns=PRE+r['namespace'];defs.append(cn)
   text+='def '+cn+' : Certificate where\n'
   text+='  metadata := {key:='+key(r['kind'],r['case'])+',profiles:='+arr(r['profiles'])+',left:='+arr([arr(v)for v in r['left']])+',right:='+arr([arr(v)for v in r['right']])+'}\n'
   text+='  impossible := by\n    intro af cf hT hA hC\n'
   if r['kind']=='linear':
    text+='    apply '+ns+'.checkedTarget_ordinary_impossible af cf ?_ hA hC\n'
    text+='    intro h i k\n    rw ['+ns+'.checkedTarget_matches_actual]\n    exact hT h i k\n\n'
   else:text+='    exact '+ns+'.checkedTarget_ordinary_impossible af cf hT hA hC\n\n'
  text+='def chunk'+str(block).zfill(2)+' : List Certificate := ['+','.join(defs)+']\n'
  text+='theorem chunk'+str(block).zfill(2)+'_length : chunk'+str(block).zfill(2)+'.length='+str(len(rr))+' := by decide +kernel\n'
  text+='end '+PRE+'LiteralFamily.Collection\n'
  text+='#print axioms '+PRE+'LiteralFamily.Collection.chunk'+str(block).zfill(2)+'_length\n'
  # These gates traverse every packaged ordinary proof, rather than just
  # the computable key/length projections which can erase proof fields.
  for cn in defs:text+='#print axioms '+PRE+'LiteralFamily.Collection.'+cn+'\n'
  files[name+'.lean']=text;chunks.append('chunk'+str(block).zfill(2))
 text=''.join('import sl3_F_2.'+NAME+'.LiteralCollectionChunk'+str(i).zfill(2)+'\n'for i in range(13))
 text+='\nnamespace '+PRE+'LiteralFamily.Collection\nopen Matrix Finset Bits\nset_option maxHeartbeats 16000000\nset_option maxRecDepth 200000\n\n'
 text+='def allCertificates : List Certificate := '+ '++'.join(chunks)+'\n'
 text+='def allLiteralKeys : List CaseKey := ['+','.join(key(r['kind'],r['case'])for r in rs)+']\n'
 text+='theorem all395_count : allCertificates.length=395 := by decide +kernel\n'
 text+='theorem all395_exact_keys : allCertificates.map (fun c=>c.metadata.key)=allLiteralKeys := by decide +kernel\n'
 text+='theorem all395_keys_nodup : allLiteralKeys.Nodup := by decide +kernel\n'
 text+='theorem all395_ordinary_impossible (c : Certificate) (hc : c∈allCertificates) : OrdinaryImpossible c.metadata := c.impossible\n'
 text+='end '+PRE+'LiteralFamily.Collection\n'
 for n in ['all395_count','all395_exact_keys','all395_keys_nodup','all395_ordinary_impossible']:
  text+='#print axioms '+PRE+'LiteralFamily.Collection.'+n+'\n'
 files['LiteralCollectionMain.lean']=text
 return files,rs

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args()
 a.output.mkdir(parents=True,exist_ok=True);files,rs=export()
 for name,body in files.items():
  p=a.output/name
  if p.exists():assert p.read_text()==body,p
  else:p.write_text(body)
 p=a.output/'literal_collection_metadata_preparation.json';body=json.dumps(dict(scope='metadata-only395certificatepackaging; no completed leaves rebuilt; no finite-domain or whole7-8 claim',records=rs,sources={n:hashlib.sha256(b.encode()).hexdigest()for n,b in files.items()}),indent=2)+'\n'
 if p.exists():assert p.read_text()==body
 else:p.write_text(body)
 print(json.dumps(dict(sources=len(files),records=len(rs),preparation_sha256=sha(p))))
