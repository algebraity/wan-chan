"""Final two first codes: complete near orientations and full FLAG-line domains."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
P=ROOT/'proofs/sl3_F_2'
s=importlib.util.spec_from_file_location('line_helpers',P/'flag_middle_ten_more_six_line_obstructions18/verify.py');S=importlib.util.module_from_spec(s);s.loader.exec_module(S);V=S.V
TARGET=V.target()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():return {**S.deps(),str((P/'flag_middle_ten_more_six_line_obstructions18/verify.py').relative_to(ROOT)):sha(P/'flag_middle_ten_more_six_line_obstructions18/verify.py')}
def select(index):
 assert index in (0,10);S.FIRST=V.C['survivors'][index]['fixed_first'];return S.FIRST

def mode_table(first,base,name):
 ff=S.flags();assert [r['local'] for r in ff]==[2,3,5];out=[]
 for ch in product(*[S.options(r['radical_basis']) for r in ff]):
  ds=[]
  for t,q in enumerate(first):
   kk=[k for f,c in zip(ff,ch) if V.parity(q,f['local']) for k in c['kernel_inputs']]
   ds.append(V.D.basis([b for b in V.D.span(base[name][t]['basis_covectors8']) if all(not V.parity(b,k) for k in kk)]))
  dom={m:[{'basis_covectors8':d} for d in ds] for m in ('U','V')};bad=V.capacity_certificate(dom)
  if bad is None:
   for f in ff:
    cap=sum(any(any(V.parity(b,w) for w in f['radical_basis']) for b in ds[t]) for t,q in enumerate(first) if V.parity(q,f['local']))
    if cap<2:bad={'kind':'FLAG_ACTIVITY_CAPACITY','local':f['local'],'cap':cap};break
  out.append({'index':len(out),'line_masks':[r['mask'] for r in ch],'domains':ds,'capacity_failure':bad})
 assert len(out)==343;return out

def compact(table):return [{k:v for k,v in r.items() if k!='domains'} for r in table]
def pairdom(U,VV,a,b):return {m:[{'basis_covectors8':d} for d in table[i]['domains']] for m,table,i in [('U',U,a),('V',VV,b)]}
def make_orientation(index,choice):
 first=select(index);base=V.D.branch_domains(first,choice);bad=V.capacity_certificate(base);out={'choice':choice}
 if bad:out.update(kind='BASE_CAPACITY',certificate=bad);return out
 U=mode_table(first,base,'U');us=[r['index'] for r in U if r['capacity_failure'] is None]
 if not us:out.update(kind='MODE_CAPACITY',mode='U',line_choices=compact(U));return out
 VV=mode_table(first,base,'V');vs=[r['index'] for r in VV if r['capacity_failure'] is None]
 if not vs:out.update(kind='MODE_CAPACITY',mode='V',line_choices=compact(VV));return out
 out.update(kind='PAIRS',U_line_choices=compact(U),V_line_choices=compact(VV),U_survivors=us,V_survivors=vs);leaves=[]
 for a,b in product(us,vs):
  dom=pairdom(U,VV,a,b);_,gs=V.generators(first,dom);h=V.membership(gs,TARGET)
  if h is not None:leaves.append({'U':a,'V':b,'kind':'LINEAR_SEPARATOR','separator196':h})
  else:
   leaf=S.make_leaf(dom);S.check_leaf(dom,leaf);leaves.append({'U':a,'V':b,'kind':'MINOR_CONTRADICTION','certificate':leaf})
 out['pair_leaves']=leaves;return out

def check_orientation(index,r):
 first=select(index);choice=r['choice'];base=V.D.branch_domains(first,choice);bad=V.capacity_certificate(base);stats=Counter()
 if r['kind']=='BASE_CAPACITY':assert bad is not None and r['certificate']==bad;stats['base_capacity']=1;return stats
 assert bad is None
 if r['kind']=='MODE_CAPACITY':
  assert r['mode'] in ('U','V');table=mode_table(first,base,r['mode']);assert compact(table)==r['line_choices'];assert all(c['capacity_failure'] is not None for c in table);stats['mode_capacity']=1;return stats
 assert r['kind']=='PAIRS';U=mode_table(first,base,'U');VV=mode_table(first,base,'V');assert compact(U)==r['U_line_choices'] and compact(VV)==r['V_line_choices'];us=[c['index'] for c in U if c['capacity_failure'] is None];vs=[c['index'] for c in VV if c['capacity_failure'] is None];assert us==r['U_survivors'] and vs==r['V_survivors'];assert [(c['U'],c['V']) for c in r['pair_leaves']]==list(product(us,vs))
 for c in r['pair_leaves']:
  dom=pairdom(U,VV,c['U'],c['V'])
  if c['kind']=='LINEAR_SEPARATOR':
   _,gs=V.generators(first,dom);h=c['separator196'];assert 0<h<1<<196 and V.parity(h,TARGET) and all(not V.parity(h,g) for g in gs);stats['linear_negative_pairs']+=1;stats['separator_generator_checks']+=len(gs)
  else:
   assert c['kind']=='MINOR_CONTRADICTION';pc,lc=S.check_leaf(dom,c['certificate']);stats['product_leaves']+=1;stats['minor_polynomials']+=pc;stats['minor_xor_identities']+=lc
 stats['pair_orientations']=1;return stats

def main():
 st=time.monotonic();d=json.loads((HERE/'data.json').read_text());assert d['dependencies']==deps() and d['verifier_sha256']==sha(HERE/'verify.py');assert [r['index'] for r in d['cases']]==[0,10];reports=[]
 for case in d['cases']:
  index=case['index'];first=select(index);assert case['fixed_first']==first;near=V.D.branch_domains(first,0)['near'];assert len(near)==6 and case['near']==near;assert [r['choice'] for r in case['orientations']]==list(range(64));total=Counter()
  for r in case['orientations']:total.update(check_orientation(index,r))
  assert total['base_capacity']==52 if index==10 else total['base_capacity']==52
  assert total['linear_negative_pairs']=={0:896,10:128}[index] and total['product_leaves']=={0:32,10:0}[index]
  reports.append({'index':index,'near_slices':near,'complete_near_orientations':64,**dict(total)})
 report={'status':'FINAL_TWO_MIDDLE10_NEAR_LINE_OBSTRUCTIONS_PASS','scope':'Only representatives0,10; no globalrankbound','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'cases':reports,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
