"""Separate packed actual algebra, low-pivot affine and monomial-set replay."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='6aef7636b4ff03d6622082943eaf0a0fda46535284ca5f82b1e96b573f6fedb2'
SOURCE='f81ef7f579ecce4a1d924ff03b77ffc70a6c239992f3ecde78db1c57fd3919eb'
CERT='3c4efaf1995bcdcf9c0a20d0cfedcf2337adb449fbd8602e75e426908ebed46c'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
X=64;W=[1,4,64,128];U=[1,4,128];E=[4,64,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,v):return xx(bs[i]for i in bits(v))
def span(vs):
 z={0}
 for v in vs:z|={v^w for w in tuple(z)}
 return z
def rank(vs):
 pp={}
 for v in vs:
  while v:
   j=(v&-v).bit_length()-1
   if j in pp:v^=pp[j]
   else:pp[j]=v;break
 return len(pp)
def basis(vs):
 out=[]
 for v in sorted(vs):
  if rank(out+[v])>len(out):out.append(v)
 return out
def compositions(n,k):
 if k==1:yield(n,);return
 for v in range(n+1):
  for w in compositions(n-v,k-1):yield(v,)+w
def pull(q,iv):return sum(dot(q,w)<<i for i,w in enumerate(iv))
def affine(rows,n,free):
 assert free==sorted(set(free))and set(free)<=set(range(n));cols=[i for i in range(n)if i not in set(free)]
 rr=list(rows);at=0;piv={};mask=(1<<n)-1
 for col in cols:
  j=next((j for j in range(at,len(rr))if rr[j]>>col&1),None);assert j is not None
  rr[j],rr[at]=rr[at],rr[j]
  for k in range(len(rr)):
   if k!=at and rr[k]>>col&1:rr[k]^=rr[at]
  piv[col]=at;at+=1
 assert all(v==0 for v in rr[at:])
 vals=[0]*n
 for i,col in enumerate(free):vals[col]=1<<(i+1)
 for col,j in piv.items():
  r=rr[j];assert(r&mask)&sum(1<<c for c in cols)==1<<col
  vals[col]=(r>>n)&1
  for i,f in enumerate(free):
   if r>>f&1:vals[col]^=1<<(i+1)
 assert all(xx(vals[j]for j in bits(v&mask))==v>>n for v in rows)
 # RREF pivots and these literal free coordinates give both directions.
 return vals
def apoly(v):return({0}if v&1 else set())|{1<<i for i in bits(v>>1)}
def mul(a,b):
 out=set()
 for u,v in product(a,b):
  w=u|v
  if w in out:out.remove(w)
  else:out.add(w)
 return out
def minors(vals,aa,cc,off):
 out=[]
 for ab,cb,o in zip(aa,cc,off):
  nc=len(cb)
  for i,j in combinations(range(len(ab)),2):
   for k,l in combinations(range(nc),2):out.append(mul(apoly(vals[o+i*nc+k]),apoly(vals[o+j*nc+l]))^mul(apoly(vals[o+i*nc+l]),apoly(vals[o+j*nc+k])))
 return out
def pxor(ps,h):
 z=set()
 for i in bits(h):z^=ps[i]
 return z
def compose(v,sub):return(v&1)^xx(sub[i]for i in bits(v>>1))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE and sha(H/'certificates.json')==CERT
 before={n:sha(H/n)for n in('data.json','verify.py','certificates.json','verification.json')}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('own7_mixed_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=read(H/'data.json');g=d['geometry']
 for rel,pin in g['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 count=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json');comps=list(compositions(10,7));assert len(comps)==8008;rebuilt=[]
 for cl in count['canonical_profile_classes3']:
  eb=cl['E_basis'];floors=[rank(A.rows(lin(eb,t)))for t in range(1,8)];assert floors==cl['point_rank_floors'];good=[]
  for ns in comps:
   ws=[sum(n*dot(q,t)for q,n in enumerate(ns,1))for t in range(1,8)]
   if any(a<b for a,b in zip(ws,floors))or any(10-n<f for n,f in zip(ns,cl['pencil_rank_floors_by_normal'])):continue
   good.append(dict(first_counts_q1_to7=list(ns),all7_point_weights=ws,center_weight=ws[cl['center_coordinate']-1]))
  assert good==cl['all_necessary_ten_term_first_profiles'];rebuilt.append(good)
 assert list(map(len,rebuilt))==[281,6,21]and[max(z['center_weight']for z in r)for r in rebuilt]==[8,4,6]
 own=[i for i,z in enumerate(rebuilt[0])if z['center_weight']==7];assert own==[9,16,39,54,56,68,69,71,116,143,149,163,164,171]
 records=g['all14_own7_profiles'];assert len(records)==14 and[z['profile_index']for z in records]==own;kept={};bad=[]
 for z in records:
  i=z['profile_index'];base=rebuilt[0][i];assert all(z[k]==v for k,v in base.items())
  first=[q for q,n in enumerate(base['first_counts_q1_to7'],1)for _ in range(n)];assert z['whole_term_sorted_first_restrictions']==first
  tight=[];near=[];flag=[]
  for t,w in enumerate(base['all7_point_weights'],1):
   v=lin(E,t);r=rank(A.rows(v))
   if w==r:tight.append([v,t])
   elif w==r+1:near.append([v,t])
   if w==5 and not A.mm(A.M[v],A.M[v]):flag.append(v)
  assert z['tight_physical_local_inputs']==tight and z['near_physical_local_inputs']==near and z['FLAG5_inputs']==flag
  if flag:assert flag==[4];bad.append(i)
  else:kept[i]=z
 assert bad==g['FLAG5_excluded_profiles']==[9,16,56,71,149,171]
 assert list(kept)==[39,54,68,69,116,143,163,164]
 assert g['all8_retained_profiles']==list(kept.values())
 planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,8),2)});assert list(map(list,planes))==g['all7_active_upper_planes']
 assert {v for v in range(256)if all(not A.image(e,v)for e in E)}=={0,X}
 flatten=[sum(A.image(e,1<<i)<<(8*k)for k,e in enumerate(E))for i in range(8)];assert rank(flatten)==7
 recovered=set();expectedphys=set()
 for cols in product(range(1,8),repeat=3):
  if rank(cols)!=3:continue
  invcols=[next(v for v in range(1,8)if lin(cols,v)==1<<i)for i in range(3)]
  G=sum((cols[j]>>i&1)<<(3*i+j)for i,j in product(range(3),repeat=2));Gi=sum((invcols[j]>>i&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
  im=[A.COORD[A.mm(A.mm(G,b),Gi)]for b in A.BS];iv=[A.COORD[A.mm(A.mm(Gi,b),G)]for b in A.BS]
  recovered.add(tuple(im));expectedphys.add((lin(im,X),pull(1,iv)))
 assert len(recovered)==168 and len(expectedphys)==84
 seen=set();cells=pullchecks=0
 for z in g['all84_actual_transports']:
  im,iv=z['forward_images8'],z['inverse_images8'];assert tuple(im)in recovered and rank(im)==rank(iv)==8
  assert all(lin(im,lin(iv,1<<i))==lin(iv,lin(im,1<<i))==1<<i for i in range(8))
  x=lin(im,X);beta=pull(1,iv);assert z['SEM_input']==x and z['full_beta_D']==beta and z['central_E_basis']==[lin(im,e)for e in E]
  assert(x,beta)not in seen;seen.add((x,beta))
  for i,j,k in product(range(8),repeat=3):assert A.tau(im[i],im[j],im[k])==A.T[i][j][k];cells+=1
  for q,w in product(range(256),W):assert dot(pull(q,iv),lin(im,w))==dot(q,w);pullchecks+=1
 assert seen==expectedphys and cells==43008 and pullchecks==86016
 annx={v for v in range(256)if not dot(v,X)}
 active={p:{v for v in annx if sum(dot(v,u)<<j for j,u in enumerate(U))in{0,*p}}for p in planes}
 active.update({(p,):{v for v in annx if sum(dot(v,u)<<j for j,u in enumerate(U))in(0,p)}for p in range(1,8)})
 radicals={v:{w for w in range(256)if not A.image(v,w)}for v in span(E)-{0}}
 annrad={v:{q for q in annx if all(not dot(q,w)for w in rad)}for v,rad in radicals.items()}
 target=sum(A.image(e,1<<i)<<(64*k+8*i)for k,e in enumerate(E)for i in range(8))
 def system(rec,side,line,plane,word):
  first=rec['whole_term_sorted_first_restrictions'];pa,pc=((line,),plane)if side==0 else(plane,(line,));aa=[];cc=[]
  for q in first:
   ab=set(active[pa])if dot(q,2)else set(annx);cb=set(active[pc])if dot(q,2)else set(annx)
   for v,t in rec['tight_physical_local_inputs']:
    if dot(q,t):ab&=annrad[v];cb&=annrad[v]
   for k,(v,t)in enumerate(rec['near_physical_local_inputs']):
    if dot(q,t):
     if word>>k&1:cb&=annrad[v]
     else:ab&=annrad[v]
   aa.append(basis(ab));cc.append(basis(cb));assert span(aa[-1])==ab and span(cc[-1])==cb
  gs=[];off=[]
  for q,ab,cb in zip(first,aa,cc):
   off.append(len(gs))
   for a,c in product(ab,cb):
    ac=sum(c<<(8*i)for i in bits(a));gs.append(xx(ac<<(64*k)for k in bits(q)))
  n=len(gs);rows=[sum(((g>>r)&1)<<j for j,g in enumerate(gs))|(((target>>r)&1)<<n)for r in range(192)]
  return aa,cc,rows,n,off
 expected={(i,s,l,p,w)for i,z in kept.items()for s,l,p in product(range(2),range(1,8),planes)for w in range(1<<len(z['near_physical_local_inputs']))}
 cert=read(H/'certificates.json');assert len(cert)==len(expected)==4704;got=set();stats=Counter()
 for z in cert:
  key=z['profile_index'],z['line_side'],z['active_line'],tuple(z['active_plane']),z['near_orientation_word'];assert key in expected and key not in got;got.add(key)
  i,s,l,p,w=key;aa,cc,rows,n,off=system(kept[i],s,l,p,w);stats['full_slot_domains']+=20
  if z['leaf']=='LINEAR':
   h=int(z['dual'],16);assert h and h.bit_length()<=192 and xx(rows[j]for j in bits(h))==1<<n;stats['linear']+=1;continue
  assert z['leaf']=='MINOR';stats['minor']+=1
  vals=affine(rows,n,z['initial_free_coordinates']);m=len(z['initial_free_coordinates']);stats['affine_preimages']+=1
  for ri,r in enumerate(z['rounds']):
   assert r['parameters']==m;ps=minors(vals,aa,cc,off);assert len(ps)==r['minor_count'];stats['raw_minors']+=len(ps);stats['minor_rounds']+=1
   if 'constant_one_hint'in r:
    assert ri==len(z['rounds'])-1;h=int(r['constant_one_hint'],16);assert h and h.bit_length()<=len(ps)and pxor(ps,h)=={0};stats['xor_hints']+=1;break
   ls=r['linear_consequences'];assert ls
   for v in ls:
    h=int(v['hint'],16);q=int(v['linear'],16);assert h and h.bit_length()<=len(ps)and q and q.bit_length()<=m+1 and pxor(ps,h)==apoly(q);stats['xor_hints']+=1
   eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls];ff=r['remaining_free_coordinates'];sub=affine(eq,m,ff);assert len(ff)<m
   vals=[compose(v,sub)for v in vals];m=len(ff);stats['affine_preimages']+=1
  else:raise AssertionError('missing final constant one')
 assert got==expected and stats['linear']==4528 and stats['minor']==176 and stats['affine_preimages']==456 and stats['raw_minors']==131632 and stats['xor_hints']==3736
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_P4H3_OWN7_MIXED_RANKS_NEGATIVE_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'subject_certificates_sha256':CERT,
  'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,'fresh_compositions_per_class':8008,'complete_profile_census':[281,6,21],
  'own7_first_profiles':14,'FLAG5_exclusions':6,'mixed_profiles':8,'complete_ordered_cases':4704,
  'actual_inner_GL3_maps':168,'physical_low_contexts':84,'actual_transport_cells':cells,'full_pullback_checks':pullchecks,
  'counters':dict(stats),'different_pivot_affine_converses':True,'Boolean_polynomials_are_sets_of_variable_monomials':True,
  'no_subject_or_subject_actual_helper_import':True,'primary_bytes_preserved':True,'full_lifts_and_zero_repeats_preserved':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
