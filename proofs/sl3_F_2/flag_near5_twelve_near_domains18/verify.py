"""Complete near-domain orientation/circuit/static-dual replay; no solver."""
from pathlib import Path
from itertools import product
import json,hashlib,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];BASE=HERE.parent/'flag_near5_twelve_first_code18'
DATA='f0d21cd043927df13572a573745006a0b324f0ea48b424974f6edd04a428561f'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(B,x):
 r=0
 for i,b in enumerate(B):
  if x>>i&1:r^=b
 return r
def span(B):return {app(B,x) for x in range(1<<len(B))}
def dot(a,b):return (a&b).bit_count()&1
def rank(vs):
 ps={}
 for v in vs:
  while v:
   p=v.bit_length()-1
   if p in ps:v^=ps[p]
   else:ps[p]=v;break
 return len(ps)
def mm(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(x,y,z):
 a,b,c=(app(MAT,p) for p in (x,y,z));m=mm(a,mm(b,c)^mm(c,b));return (m^(m>>4)^(m>>8))&1
def gen(q,b,c):return sum((q>>k&1)*(b>>i&1)*(c>>j&1)<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def check_tail(e,base):
 assert e['raw_u']==base['raw_u'] and e['raw_v']==base['raw_v'] and e['target']==base['target'] and e['fixed_first']==base['fixed_first']
 assert e['clauses'][:len(base['clauses'])]==base['clauses'] and e['gates'][:len(base['gates'])]==base['gates']
 n=base['nvars'];out=[];tail=e['gates'][len(base['gates']):];pos=0;eqs=[]
 for mode,name in enumerate(('U','V')):
  ids=e['raw_u'] if mode==0 else e['raw_v']
  for t,d in enumerate(e['domain'][name]):
   for row in d['constraint_rows7']:
    assert 0<row<128;vs=[ids[t][i] for i in range(7) if row>>i&1];z=vs[0];poly=1<<z
    for a in vs[1:]:
     n+=1;assert list(tail[pos])==['XOR',z,a,n];pos+=1
     out += [[z,a,-n],[-z,-a,-n],[z,-a,n],[-z,a,n]];poly^=1<<a;z=n
    assert poly==sum(1<<ids[t][i] for i in range(7) if row>>i&1)
    out.append([-z]);eqs.append((mode,t,row,z))
 assert n==e['nvars'] and pos==len(tail) and out==e['clauses'][len(base['clauses']):] and eqs==e['domain_equations']
 return len(out)
def modelcheck(e,u,v):
 vals={7*t+i+1:bool(u[t]>>i&1) for t in range(13) for i in range(7)};vals.update({92+7*t+i:bool(v[t]>>i&1) for t in range(13) for i in range(7)})
 for kind,a,b,z in e['gates']:vals[z]=(vals[a] and vals[b]) if kind=='AND' else (vals[a]!=vals[b])
 assert all(any(vals[abs(l)]==(l>0) for l in c) for c in e['clauses'])
 for mode,t,row,z in e['domain_equations']:assert not dot((u if mode==0 else v)[t],row)
 assert all(e['target'][k][i][j]==sum((q>>k&1)*(b>>i&1)*(c>>j&1) for q,b,c in zip(e['fixed_first'],u,v))%2 for k,i,j in product(range(4),range(7),range(7)))
 return len(e['clauses'])
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;D=json.loads((HERE/'data.json').read_text());C=json.loads((BASE/'data.json').read_text());dep=D['dependencies']
 for key,p in [('first_cover_data_sha256',BASE/'data.json'),('first_cover_verifier_sha256',BASE/'verify.py'),('first_query_source_sha256',BASE/'query.py'),('three_orbit_data_sha256',HERE.parent/'flag_near5_twelve_code_symmetry18/data.json'),('three_orbit_verifier_sha256',HERE.parent/'flag_near5_twelve_code_symmetry18/verify.py'),('actual_helper_sha256',HERE.parent/'cross_mode_rank4_18/verify.py')]:assert sha(p)==dep[key]
 assert sha(HERE/'query.py')==D['encoder_source_sha256']
 spec=importlib.util.spec_from_file_location('frozen_near_query',HERE/'query.py');Q=importlib.util.module_from_spec(spec);spec.loader.exec_module(Q)
 first=C['survivors'][8]['fixed_first'];assert D['case']==8 and D['fixed_first']==first
 W=[1,2,32,64];BB=[2,4,8,16,32,64,128];base8=[1<<i for i in range(8)]
 target=[[[tau(a,b,c) for c in BB] for b in BB] for a in W];assert target==D['actual_target196'];T=sum(target[k][i][j]<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 geo=D['actual_geometry'];assert [r['local'] for r in geo]==list(range(1,16));images={}
 for r in geo:
  p=app(W,r['local']);assert p==r['physical'];rows=[sum(tau(p,a,b)<<i for i,b in enumerate(base8)) for a in base8];im={x for x in range(256) if all(not dot(x,z) for z in r['radical_basis'])};rad={x for x in range(256) if all(not dot(x,z) for z in rows)}
  assert rank(rows)==r['rank'] and rank(r['radical_basis'])==8-r['rank'] and span(r['radical_basis'])==rad
  assert len(im)==1<<r['rank'] and all(not (b&1) for b in im);images[r['local']]=im
 weights={r['local']:sum(dot(q,r['local']) for q in first) for r in geo};near=[r['local'] for r in geo if weights[r['local']]==r['rank']+1];tight=[r['local'] for r in geo if weights[r['local']]==r['rank']]
 assert near==D['near_local_inputs']==[6,7,8,9,12,13] and not tight
 assert [app(W,p) for p in near]==D['near_physical_inputs']
 records=D['all64_orientations'];assert [r['choice'] for r in records]==list(range(64));remaining=[];dualchecks=kernelchecks=syntheticclauses=0;totalclauses=0
 base=Q.B.build(first)
 for rec in records:
  choice=rec['choice'];dom=rec['domain'];assert dom['near']==near and dom['tight']==[]
  wanted={'U':[set(range(0,256,2)) for _ in first],'V':[set(range(0,256,2)) for _ in first]}
  for j,p in enumerate(near):
   name='U' if choice>>j&1 else 'V'
   for t,q in enumerate(first):
    if dot(q,p):wanted[name][t]&=images[p]
  for name in ('U','V'):
   for t,r in enumerate(dom[name]):
    bs=r['basis_covectors8'];cs=r['constraint_rows7'];assert rank(bs)==len(bs) and all(0<b<256 and not(b&1) for b in bs)
    assert span(bs)==wanted[name][t] and rank(cs)==len(cs)==7-len(bs)
    for b in range(128):assert (not any(dot(b,c) for c in cs))==((b<<1) in wanted[name][t]);kernelchecks+=1
  gs=[gen(q,b>>1,c>>1) for q,u,v in zip(first,dom['U'],dom['V']) for b,c in product(u['basis_covectors8'],v['basis_covectors8'])]
  assert len(gs)==rec['slot_matrix_generators'];leaf=rec['linear_leaf'];assert rank(gs)==leaf['linear_rank']
  if leaf['kind']=='STATIC_SEPARATING_FUNCTIONAL':
   h=leaf['separator196'];assert 0<h<1<<196 and dot(h,T)==1
   assert all(not dot(h,g) for g in gs);dualchecks+=len(gs)+1
  else:
   assert leaf['kind']=='RELAXED_LINEAR_TARGET_PREIMAGE';m=leaf['generator_mask'];assert 0<=m<1<<len(gs) and xor(g for j,g in enumerate(gs) if m>>j&1)==T;remaining.append(choice)
  e=Q.encode_orientation(choice);assert e['domain']==dom and (e['nvars'],len(e['clauses']))==(rec['nvars'],rec['clauses']) and Q.cnf_sha256(e)==rec['cnf_sha256'];check_tail(e,base);totalclauses+=len(e['clauses'])
  if 'synthetic_product_control' in rec:
   c=rec['synthetic_product_control'];ce=Q.build(first,choice,c['target']);assert Q.cnf_sha256(ce)==c['cnf_sha256'];check_tail(ce,Q.B.build(first,c['target']));syntheticclauses+=modelcheck(ce,c['second'],c['third'])
 assert remaining==D['remaining_choices']==[21,22,25,26,37,38,41,42]
 assert D['four_swap_representatives']==[21,22,25,26] and D['swap_pairs']==[[21,42],[22,41],[25,38],[26,37]]
 for a,b in D['swap_pairs']:
  assert a^b==63 and records[a]['domain']['U']==records[b]['domain']['V'] and records[a]['domain']['V']==records[b]['domain']['U']
 assert all(target[k][i][j]==target[k][j][i] for k,i,j in product(range(4),range(7),range(7)))
 controls=Q.genuine_controls();assert len(controls)==2;genuineclauses=0
 for (e,c),expected in zip(controls,D['genuine_actual_C13_controls']):
  assert c==expected;check_tail(e,Q.B.build(c['first']));genuineclauses+=modelcheck(e,c['second'],c['third'])
 report={'status':'COMPLETE_REP8_NEAR_DOMAIN64_COVER_AND_EXACT_BRANCH_EMITTER_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),'encoder_source_sha256':D['encoder_source_sha256'],'complete_near_orientations':64,'linear_separator_negatives':56,'linear_preimage_relaxations':8,'opposite_swap_representatives':[21,22,25,26],'domain_kernel_truth_checks':kernelchecks,'separator_scalar_checks':dualchecks,'actual_branch_CNFs':64,'actual_branch_clauses':totalclauses,'synthetic_product_controls':8,'synthetic_control_clauses':syntheticclauses,'genuine_C13_controls':2,'genuine_control_clauses':genuineclauses,'all_raw_opposite_bits_retained':182,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
