"""Exact transforms of the two frozen588 exporters; no actual coverage inferred."""
from pathlib import Path
import hashlib,json,re
from generate_sem12_seven_eight_first_linear_lean import ROOT,NAME,DATA,INPUTS,sha

REFERENCES={
 'linear':('code/sl3_F_2/generate_sem12_seven_eight_first_linear_lean.py','4f797d147c356636a7e17fe9c46df022010cfabc9b22e0bc91d0fbc599538811'),
 'minor':('code/sl3_F_2/generate_sem12_seven_eight_first_minor_lean.py','bdeb4dfb181fb246dd0869fbb48a05a428531ba7c754a088c12c4403666220ae')}

def all_cases():
 for p,h in INPUTS.items():assert sha(ROOT/p)==h,p
 d=json.loads(DATA.read_text());out=[]
 for ci,c in enumerate(d['cases']):
  for oi,o in enumerate(c['orientations']):
   if o['kind']=='LINEAR':out.append(('linear',(ci,oi,-1)))
   for li,leaf in enumerate(o.get('leaves',[])):out.append((leaf['leaf']['kind'].lower(),(ci,oi,li)))
 assert len(out)==395 and sum(k=='linear'for k,c in out)==325 and sum(k=='minor'for k,c in out)==70
 return sorted(out)

def exporter(kind):
 p,h=REFERENCES[kind];assert sha(ROOT/p)==h,p;text=(ROOT/p).read_text()
 assert text.count('def export():')==1;text=text.replace('def export():','def export(case):')
 if kind=='minor':
  assert text.count('ci,oi,li=2,1,0')==1;text=text.replace('ci,oi,li=2,1,0','ci,oi,li=case')
 else:
  original="d=json.loads(DATA.read_text());ci,oi=5,0;c=d['cases'][ci];o=c['orientations'][oi]\n assert o['kind']=='LINEAR'\n first=c['first'];left,right=map(lambda ds:[fullbasis(m)for m in ds],o['base_domains'])"
  replacement="""d=json.loads(DATA.read_text());ci,oi,li=case;c=d['cases'][ci];o=c['orientations'][oi]
 if li<0:
  assert o['kind']=='LINEAR';domains=o['base_domains'];separator=o['separator196']
 else:
  leaf=o['leaves'][li];assert leaf['leaf']['kind']=='LINEAR';mi,mj=leaf['modes']
  domains=[o['modes'][0][mi]['domains'],o['modes'][1][mj]['domains']];separator=leaf['leaf']['separator196']
 first=c['first'];left,right=map(lambda ds:[fullbasis(m)for m in ds],domains)"""
  assert text.count(original)==1;text=text.replace(original,replacement)
  text=text.replace("o['separator196']>>n",'separator>>n')
  text=text.replace("original_domain_masks=o['base_domains'],separator196=o['separator196']","original_domain_masks=domains,separator196=separator")
 ns={'__name__':'sem12_checked_export_transform_'+kind,'__file__':str(ROOT/p)}
 exec(compile(text,str(ROOT/p),'exec'),ns)
 return ns['export']

def export(kind,case):
 assert(kind,tuple(case))in all_cases()
 if kind=='linear'and tuple(case)==(5,0,-1):
  return 'FirstLinear.lean',(ROOT/'lean/sl3_F_2'/NAME/'FirstLinear.lean').read_text(),dict(kind=kind,case=list(case),reused_frozen_first=True,namespace='FirstLinear')
 if kind=='minor'and tuple(case)==(2,1,0):
  return 'FirstMinor.lean',(ROOT/'lean/sl3_F_2'/NAME/'FirstMinor.lean').read_text(),dict(kind=kind,case=list(case),reused_frozen_first=True,namespace='FirstMinor')
 text,meta=exporter(kind)(tuple(case));label='_'.join('B'if i<0 else str(i)for i in case)
 namespace=('LinearCase'if kind=='linear'else'PhysicalMinorCase')+label
 old='FirstLinear'if kind=='linear'else'FirstMinor'
 text=text.replace('Sem12SevenEightSlots.'+old,'Sem12SevenEightSlots.'+namespace)
 if kind=='linear':
  text='import sl3_F_2.'+NAME+'.FirstLinear\n'+text
  pattern=r'(theorem checkedTarget_matches_actual :[\s\S]*? := by)\n  decide \+kernel'
  text,n=re.subn(pattern,r'\1\n  exact FirstLinear.checkedTarget_matches_actual',text);assert n==1
 meta.update(kind=kind,case=list(case),reused_frozen_first=False,namespace=namespace)
 return namespace+'.lean',text,meta

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 records={}
 for kind,case in all_cases():
  name,text,meta=export(kind,case);path=a.output/name
  if path.exists():assert path.read_text()==text,path
  elif not meta['reused_frozen_first']:path.write_text(text)
  records[name]=dict(source_sha256=hashlib.sha256(text.encode()).hexdigest(),**{k:v for k,v in meta.items()if k in['kind','case','namespace','reused_frozen_first','stages','minors','readouts']})
 p=a.output/'literal_family_preparation.json';body=json.dumps(dict(scope='395 ordinary explicit original full-domain leaves only; actual extraction/cover pending',records=records),indent=2)+'\n'
 if p.exists():assert p.read_text()==body
 else:p.write_text(body)
 print(json.dumps(dict(cases=len(records),fresh_sources=sum(not r['reused_frozen_first']for r in records.values()),preparation_sha256=sha(p))))
