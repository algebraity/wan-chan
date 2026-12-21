"""Agent2 replay: exhaustive spans, raw grouped lists, and direct six-bit duals."""
from pathlib import Path
import json,itertools,collections,time,hashlib,importlib.util
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def xor(xs):
 v=0
 for x in xs:v^=x
 return v
def dot(a,b):return (a&b).bit_count()%2
def app(h,x):return xor(v for i,v in enumerate(h) if x>>i&1)
def matrix(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2))
def sigma(m):return sum((m>>(3*i+i)&1)<<i for i in range(3))|sum(((m>>(3*i+j)&1)^(m>>(3*j+i)&1))<<(3+k) for k,(i,j) in enumerate(itertools.combinations(range(3),2)))
def paired(b,u):return sum((b>>i&1)*(u>>j&1)<<(2*i+j) for i,j in itertools.product(range(3),range(2)))
def quotient(u,line):return u>>1 if line==1 else (u&1)|((u>>2&1)<<1)
def projection(line):return [paired(1<<i,quotient(1<<j,line))^paired(1<<j,quotient(1<<i,line)) for i,j in ((0,1),(0,2),(1,2))]
def main():
 st=time.monotonic();files=[P/'data.json',P/'verify.py'];pins=[sha(p) for p in files];D=json.loads(files[0].read_text());S=span([10,68,160]);assert {m for m in range(512) if sigma(m)==0}==S
 # Independent quotient-space cover using unordered closed spans.
 planes={tuple(sorted(span(t))) for t in itertools.combinations(range(1,64),2)};assert len(planes)==651
 points=[(a,c,matrix(a,c)) for a,c in itertools.product(range(1,8),repeat=2)];positive={}
 for plane in planes:
  inside=[p for p in points if sigma(p[2]) in plane]
  if len(span(m for a,c,m in inside))==32:
   assert len(inside)==6;missing=set(range(1,8))-{a for a,c,m in inside};assert len(missing)==1;m=missing.pop();assert all(c==a^m for a,c,_ in inside);assert xor(x for a,c,x in inside)==0
   assert all(len(span(inside[i][2] for i in ids))==32 for ids in itertools.combinations(range(6),5));positive[m]=inside
 assert len(positive)==7
 GL=[list(t) for t in itertools.product(range(1,8),repeat=3) if len(span(t))==8];assert D['GL3_basis_images']==GL
 for h in GL:assert span(matrix(app(h,1<<i),app(h,1<<j))^matrix(app(h,1<<j),app(h,1<<i)) for i,j in ((0,1),(0,2),(1,2)))==S
 trans=D['ordered_line_pair_transports'];assert len(trans)==42 and {(r['alpha'],r['gamma']) for r in trans}=={(a,c) for a,c in itertools.product(range(1,8),repeat=2) if a!=c}
 for r in trans:
  h=r['basis_images'];assert h in GL and app(h,1)==r['alpha'] and app(h,2)==r['gamma'];assert {(app(h,a),app(h,c)) for a,c,_ in positive[3]}=={(a,a^r['alpha']^r['gamma']) for a in range(1,8) if a!=r['alpha']^r['gamma']}
 # Assemble the complete seven-slot cover, keeping every zero AC type.
 mandatory=[(a,a^3) for a in range(1,8) if a not in (1,3)];zeros=[(a,c) for a,c in itertools.product(range(8),repeat=2) if not a or not c];zero_terms=[(a,b,c) for a,c in zeros for b in range(1,8)];assert len(zeros)==15
 assert D['canonical_mandatory_AC_pairs']==[list(p) for p in mandatory] and D['zero_AC_pairs']==[list(p) for p in zeros]
 sources=[];keys=set();shape=collections.Counter()
 for h in range(1,8):
  group={n:[b for b in itertools.combinations_with_replacement(range(1,8),n) if xor(b)==h] for n in (1,2,3)}
  for ns in itertools.product(range(1,4),repeat=5):
   n=sum(ns)
   if n>7:continue
   for ne in range(8-n):
    nz=7-n-ne
    for bs in itertools.product(*(group[z] for z in ns)):
     first=[(a,b,c) for (a,c),terms in zip(mandatory,bs) for b in terms]
     for es in itertools.combinations_with_replacement(range(1,8),ne):
      for zs in itertools.combinations_with_replacement(zero_terms,nz):
       terms=first+[(1,b,2) for b in es]+list(zs);key=tuple(sorted(terms));assert key not in keys;keys.add(key);sources.append(terms);shape[(ne,nz)]+=1
 assert len(sources)==57071==len(D['candidate_separators'])
 A,C=projection(1),projection(2);assert D['projected_Alt3_after_A_line_quotient']==A and D['projected_Alt3_after_C_line_quotient']==C
 counts=collections.Counter()
 for terms,(mode,h,which) in zip(sources,D['candidate_separators']):
  assert mode in (0,1) and 0<h<64 and which in range(3)
  pp=[paired(b,quotient(a if mode==0 else c,1 if mode==0 else 2)) for a,b,c in terms];target=(A if mode==0 else C)[which]
  assert all(not dot(h,p) for p in pp) and dot(h,target)==1
  if mode==1:assert set(A)<=span(paired(b,quotient(a,1)) for a,b,c in terms)
  counts['AB_separators' if mode==0 else 'BC_separators']+=1
 assert counts=={'AB_separators':56975,'BC_separators':96}
 assert [{'e_slots':a,'zero_AC_slots':b,'candidates':n} for (a,b),n in sorted(shape.items())]==D['shape_counts']
 # Reconstruct physical coefficients with the independent packed3x3 helper.
 ap=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',ap);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);U=[2,32,64];W=[1,2,32,64]
 assert all(sum((a>>i&1)*(b>>j&1)*(c>>k&1)*G.T[i][j][k] for i,j,k in itertools.product(range(8),repeat=3))%2==0 for a,b,c in itertools.product(W,repeat=3))
 cov=[sum(sum((a>>i&1)*(b>>j&1)*G.T[i][j][k] for i,j in itertools.product(range(8),repeat=2))%2<<k for k in range(8)) for a,b in ((U[0],U[1]),(U[0],U[2]),(U[1],U[2]))];assert cov==D['pairwise_bracket_covectors']==[4,16,8]
 assert pins==[sha(p) for p in files]
 report={'status':'ANALYTIC_INDEPENDENT_FLAG_NEAR5_SIX_PASS','primary_data_sha256':pins[0],'primary_source_sha256':pins[1],'dimension5_superspace_cover':651,'positive_six_point_spaces':7,'line_transports':42,'congruences':168,'complete_distinct_grouped_lists':len(sources),'zero_AC_types':15,'AB_negatives':counts['AB_separators'],'complete_AB_partial_controls_excluded_by_BC':counts['BC_separators'],'direct_dual_scalar_checks':8*len(sources),'mathematical_full_lift_cover_reviewed':True,'primary_artifacts_unchanged':True,'global_rank19_claim':False,'seconds':time.monotonic()-st};(P/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
