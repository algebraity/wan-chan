"""Independent original-support, physical full-lift and P5 context check."""
from pathlib import Path
from itertools import product,combinations,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='8e3f683827327e0e2f1888480f34c31e44bb3b2b2862524f7677e35daa1be8fb'
SOURCE='4b203273cdeacc5d2dc62c280a1c7cbb7f22222cd42f79b74fdb65ead8235a2b'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):return len(span(vs)).bit_length()-1
def dot(a,b):return(a&b).bit_count()&1
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def sigma(v):return sum(((v>>(3*i+i))&1)<<i for i in range(3))|sum((((v>>(3*i+j))^(v>>(3*j+i)))&1)<<(3+k)for k,(i,j)in enumerate(combinations(range(3),2)))
def det(rs,cs):return sum(all((rs[i]>>cs[p[i]])&1 for i in range(len(rs)))for p in permutations(range(len(rs))))&1
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE;d=json.loads((H/'data.json').read_text());before={n:sha(H/n)for n in('data.json','verify.py','verification.json')}
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('own6_support_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 codes=d['all256_four_slot_binary_plane_codes'];assert len(codes)==256 and{tuple(z['all4_original_R_restrictions_to_plane'])for z in codes}==set(product(range(4),repeat=4))
 for z in codes:
  ws=[sum(dot(r,u)for r in z['all4_original_R_restrictions_to_plane'])for u in range(1,4)]
  assert z['all3_nonzero_input_weights']==ws and sum(ws)<=8 and min(ws)<3
  assert ws[z['first_input_with_at_most_two_R_terms']-1]<=2
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]};phys=d['complete_physical_contexts'];assert len(phys)==28 and{z['SEM_input']for z in phys}==sem
 first=third=full=0
 for z in phys:
  x=z['SEM_input'];Q=z['quotient_input_basis'];W=span(z['W_basis']);assert W=={v for v in range(256)if not A.image(x,v)}and span([x]+Q)==W
  ctx=z['all7_line_plane_contexts'];assert len(ctx)==7 and{r['common_nonzero_line']for r in ctx}==set(range(1,8))
  groups={s:{c for c in range(256)if dot(c,x)and sum(dot(c,q)<<j for j,q in enumerate(Q))==s}for s in range(8)}
  assert all(len(v)==16 for v in groups.values())and set().union(*groups.values())=={c for c in range(256)if dot(c,x)}
  for r in ctx:
   alpha=r['common_nonzero_line'];plane=[u for u in range(1,8)if not dot(alpha,u)];assert r['all3_quotient_kernel_inputs']==plane
   ss=r['all8_common_point_one_covectors'];assert len(ss)==8 and{a['point_one_common_covector_quotient_part']for a in ss}==set(range(8))
   for a in ss:
    s=a['point_one_common_covector_quotient_part'];lifts=[A.lin(Q,u)^(x if dot(s,u)else 0)for u in plane]
    assert a['all3_zero_common_covector_physical_lifts']==lifts
    for u,v in zip(plane,lifts):
     assert v and v in W and all(not dot(c,v)for c in groups[s]);full+=16
     assert not dot(alpha,u);first+=1
     for l,m in product(range(2),repeat=2):assert not dot(l*alpha,u)and not dot((l^m)*alpha,u);third+=1
 assert first==4704 and third==18816 and full==75264
 positive=d['actual_nonzero_input_positive4minors'];assert len(positive)==255 and{z['nonzero_input']for z in positive}==set(range(1,256))
 for z in positive:
  rr=A.rows(z['nonzero_input']);assert det([rr[i]for i in z['positive4minor_rows']],z['positive4minor_columns'])==1
 r1={mat(a,c):(a,c)for a,c in product(range(1,8),repeat=2)};qs={frozenset((0,a,b,a^b))for a,b in combinations(range(1,64),2)}
 positives={q:{v for v in r1 if sigma(v)in q}for q in qs if rank(v for v in r1 if sigma(v)in q)==5};assert len(qs)==651 and len(positives)==7
 expected={(m,al,a,a^m,l,mu,al^m)for m in range(1,8)for al,a in product(range(1,8),repeat=2)if al!=a and al!=m and a!=m for l,mu in((0,al^m),(al^m,0),(al^m,al^m))}
 got=set()
 for z in d['conditional_P5_all630_H_K_contexts']:
  key=z['offset_m'],z['outside_first_alpha'],z['active_first_line'],z['active_third_line'],z['H_lambda'],z['H_mu'],z['nonzero_H_third_line_kappa'];assert key not in got;got.add(key)
  m,al,a,g,l,mu,k=key;assert rank([g,l,mu])==2
  assert any({mat(al,k),mat(a,g)}<vv for vv in positives.values())
 assert got==expected and len(got)==630 and before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_P4H3_OWN6_SUPPORT_PLANES_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,
  'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,'complete_binary_plane_codes':256,
  'physical_line_planes':196,'first_lift_checks':first,'third_lift_checks':third,'full_covector_preimages_checked':full,
  'actual_positive4minors':255,'complete_P5_contexts':630,'primary_bytes_preserved':True,'no_subject_import':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
