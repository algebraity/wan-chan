"""Complete original-support obstruction for precise P4/H3 own-six."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18':('1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa','2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18':('8e3f683827327e0e2f1888480f34c31e44bb3b2b2862524f7677e35daa1be8fb','4b203273cdeacc5d2dc62c280a1c7cbb7f22222cd42f79b74fdb65ead8235a2b'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_pair_rank6_middle_domain18':('6eaf2f3952b5804392dc5b7d86b280eb234e4c8788c50b6dbef4b4bb9dd67bad','8c08765bbd9b3bb682150f3889d39abccbec64751a23420962391cf0cba4f3d4'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_nonzero_compressed_products18':('76184d3495868b9e1c25ce6a06599f46f60c1043adca271f896cc177e5f4a0fc','0444c2a49a2b2c9a318a38c606004f36b1696feb2e2e4342841688ed53e0d169'),
 'alternating_three_rankone_superspaces_F2':('06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc','003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260')}
HPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def rank(vs):
 out={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in out:v^=out[j]
   else:out[j]=v;break
 return len(out)
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j)for i,j in product(range(3),repeat=2))
def sigma(v):return(v&1)|((v>>4&1)<<1)|((v>>8&1)<<2)|(((v>>1^v>>3)&1)<<3)|(((v>>2^v>>6)&1)<<4)|(((v>>5^v>>7)&1)<<5)
def possible_point(count,left_flag,right_flag):
 if count<4:return False
 if count==4:return not(left_flag or right_flag)
 if count==5:return not(left_flag and right_flag)
 return True
def catalog():
 qs={frozenset(span([a,b,c]))for a,b,c in combinations(range(1,64),3)if a^b!=c};assert len(qs)==1395
 points={outer(a,c):(a,c)for a,c in product(range(1,8),repeat=2)};positive=[]
 for q in sorted(qs,key=lambda z:tuple(sorted(z))):
  pp=sorted(m for m in points if sigma(m)in q)
  if rank(pp)==6:positive.append(dict(quotient_space_points=sorted(q),rankone_points=[dict(matrix=m,first=points[m][0],third=points[m][1])for m in pp]))
 assert len(positive)==218 and Counter(len(z['rankone_points'])for z in positive)=={6:56,7:8,8:84,9:42,12:28}
 old=read(P/'alternating_three_rankone_superspaces_F2/data.json')
 assert{frozenset(z['quotient_space_points'])for z in positive}=={frozenset(span(z['quotient_basis']))for z in old['space_records']if z['dimension']==6 and z['rankone_spanned']}
 for z in positive:
  ps=z['rankone_points'];fib={a:[i for i,p in enumerate(ps)if p['first']==a]for a in range(1,8)}
  assert all(len(v)in(0,1,3)for v in fib.values());z['first_factor_fibres']=[dict(first=a,point_indices=fib[a])for a in range(1,8)]
 return positive
def contexts(spaces,stats):
 for ei,z in enumerate(spaces):
  pts=z['rankone_points'];fib={r['first']:r['point_indices']for r in z['first_factor_fibres']}
  if not any(len(v)==3 for v in fib.values()):continue
  for ids in combinations(range(len(pts)),6):
   ps=[pts[i]for i in ids];ms=[p['matrix']for p in ps]
   if rank(ms)!=6:continue
   inv={lin(ms,u):u for u in range(64)};assert len(inv)==64 and all(t in inv for t in(160,68,10))
   masks=[inv[t]for t in(160,68,10)];qs=[sum((w>>j&1)<<i for i,w in enumerate(masks))for j in range(6)]
   if not all(qs):stats['six_bases_with_zero_middle_coefficient']+=1;continue
   stats['six_bases_with_all_middle_coefficients_nonzero']+=1
   for hi,h in enumerate(ps):
    alpha=h['first'];mu=h['third']
    if len(fib[alpha])!=3:continue
    for fi in fib[alpha]:
     lam=pts[fi]['third']
     if lam==mu:continue
     assert rank([lam,mu])==2
     eta=inv[pts[fi]['matrix']];beta=qs[hi]
     for ki,k in enumerate(ps):
      a,gamma=k['first'],k['third']
      if a==alpha:continue
      R=[i for i in range(6)if i not in(hi,ki)];u=next(v for v in range(1,8)if not dot(alpha,v)and not dot(a,v))
      weight=sum(dot(ps[i]['first'],u)for i in R)
      bf=any(dot(ps[i]['first'],u)*dot(qs[i],u)for i in R)
      cf=any(dot(ps[i]['first'],u)*dot(ps[i]['third'],u)for i in R)
      first_bad=not any(possible_point(weight+e,bf,cf)for e in range(2))
      failures=[]
      if not first_bad:
       plane=[v for v in range(1,8)if not dot(gamma,v)]
       for t in range(8):
        fail=[]
        for pi,v in enumerate(plane):
         hh=[dot(lam,v),dot(lam^mu,v)];h0=dot(t,v)
         w=sum(dot(ps[i]['third'],v)for i in R)+sum(hh)+h0
         af=any(dot(ps[i]['third'],v)*dot(ps[i]['first'],v)for i in R)or(bool(any(hh))and dot(alpha,v))
         bf=any(dot(ps[i]['third'],v)*dot(qs[i],v)for i in R)or(bool(any(hh)or h0)and dot(beta,v))
         if not possible_point(w,af,bf):fail.append(pi)
        assert fail,('unresolved',ei,ids,hi,ki,lam,t)
        failures.append(fail)
      yield(ei,ids,hi,ki,lam,eta,qs,first_bad,failures)
def actual_geometry():
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HPIN
 sp=importlib.util.spec_from_file_location('own6_P6_flat_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 census=Counter()
 for v in range(1,256):
  rs=A.rows(v);assert all(not dot(r,v)for r in rs)
  assert all(not(rs[i]>>i&1)for i in range(8))and all((rs[i]>>j&1)==(rs[j]>>i&1)for i,j in product(range(8),repeat=2))
  census[rank(rs)]+=1
 assert census=={4:49,6:206}
 old=read(P/'semisimple_near5_thirteen_mu1_P4H3_point6_nonzero_compressed_products18/data.json')['all28_actual_volume_records'];out=[];cells=0
 for z in old:
  x=z['SEM_input'];Q=z['common_quotient_basis'];assert rank(Q+[x])==4 and span(Q+[x])==A.radical(x)
  vals=[A.tr(Q[i],Q[j],Q[k])for i,j,k in product(range(3),repeat=3)]
  assert vals==[int(len({i,j,k})==3)for i,j,k in product(range(3),repeat=3)];cells+=27
  out.append(dict(SEM_input=x,quotient_input_basis=Q,volume_coefficients=vals))
 assert len(out)==28 and cells==756
 return dict(nonzero_matrix_rank_census={str(k):v for k,v in census.items()},all28_actual_volume_records=out,actual_volume_cells=cells)
def main():
 start=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 pins={f'proofs/sl3_F_2/{n}/{f}':h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 pins['proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py']=HPIN
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 pair=read(P/'semisimple_near5_thirteen_mu1_P4H3_point6_pair_rank6_middle_domain18/data.json');live=read(P/'semisimple_near5_thirteen_mu1_P4H3_point6_nonzero_compressed_products18/data.json')
 assert pair['supplied_pairspan_rank']==6 and pair['full_middle_span_rank']==4 and pair['nonzero_mu_with_collinear_lambda_impossible']
 assert live['mu_NONZERO']and live['weighted_full_Q_W_NONZERO']
 spaces=catalog();actual=actual_geometry();stats=Counter();digest=hashlib.sha256();events=bytearray();position=0
 if not args.freeze:events=bytearray((H/'point_witnesses.bin').read_bytes())
 for ei,ids,hi,ki,lam,eta,qs,bad,failures in contexts(spaces,stats):
  key=bytes([ei,*ids,hi,ki,lam]);digest.update(key);stats['contexts']+=1
  if bad:
   stats['first_kernel']+=1
   if args.freeze:events.append(0)
   else:assert events[position]==0
   position+=1
  else:
   stats['third_plane']+=1
   if args.freeze:
    word=sum(v[0]<<(2*t)for t,v in enumerate(failures));events.extend(bytes([1])+word.to_bytes(2,'little'))
   else:
    assert events[position]==1;word=int.from_bytes(events[position+1:position+3],'little')
    assert all((word>>(2*t)&3)in fs for t,fs in enumerate(failures))
   position+=3
 assert stats['contexts']==328020 and stats['first_kernel']==318276 and stats['third_plane']==9744
 assert position==len(events)==347508
 if args.freeze:
  assert not(H/'data.json').exists()and not(H/'point_witnesses.bin').exists();(H/'point_witnesses.bin').write_bytes(events)
 d=dict(scope='Complete original-support obstruction to precise P4/H3 own B(x)=6 overF2, under explicit nonzero active-line necessities; no global rank claim.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,complete_quotient_three_spaces=1395,all218_rankone_generated_P6_spaces=spaces,
  actual_geometry=actual,certificate_sha256=sha(H/'point_witnesses.bin'),certificate_bytes=len(events),statistics=dict(stats),
  ordered_context_digest=digest.hexdigest(),all_full_original_N_lifts_zero_repeats_retained=True,
  original_R_term_order_preserved_by_unique_projected_product_sort=True,individual_B_K_lifts_unrestricted=True,
  direct_point_witnesses_only_no_solver_or_slot_minor_elimination=True,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P4H3_OWN6_PROJECTED_SUPPORT_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),certificate_sha256=sha(H/'point_witnesses.bin'),
  **dict(stats),formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
