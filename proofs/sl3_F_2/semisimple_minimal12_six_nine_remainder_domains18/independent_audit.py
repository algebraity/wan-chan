"""Agent4 exact actual nine-domain and opposite-line/full-kernel preimage audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='06620f5acd611f1159ccccc796d46d871971df3bab9544e1551c9f9397557102'
SOURCE='724812166120a4c0f7e95f8f0e3edb1957cd732602d8db5d394d57f21f2e01f5'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def cov(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
def main():
 st=time.monotonic()
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HELPER_PIN
 d=json.loads((HERE/'data.json').read_text())
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 assert d['source_sha256']==SOURCE and d['exact_full_remainder_rank_each']==5 and d['domains_each']==9
 assert d['coupled_line_opposite_domain_choices_each']==27
 assert d['uses_noFLAG5'] is d['uses_global_lower18'] is d['global_minimum_six_assumed'] is False
 parents={r['SEM_input']:r for r in json.loads((P/'semisimple_minimal12_six_remainder_domains18/data.json').read_text())['all28_actual_SEM_records']}
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 rs=d['all28_actual_SEM_records'];assert len(rs)==28 and {r['SEM_input']for r in rs}==sems
 total_domains=total_coupled=total_preimages=0;point_types=Counter()
 for r in rs:
  x,W=r['SEM_input'],r['W_basis'];ws=A.span(W)
  assert len(W)==A.rank(W)==4 and ws==A.radical(x)
  coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  D=A.span([cov(a,b)for a,b in product(W,repeat=2)])
  N={q for q in range(256)if all(not A.dot(q,w)for w in W)}
  assert len(D)==8 and A.span(r['fixed_D3_basis'])==D and len(N)==16
  ys={y for y in ws-{0,x}if A.rank(A.rows(y))==4};assert len(ys)==9
  domains=r['all9_exact_remainder_spans'];assert len(domains)==9 and {z['kernel_point_y']for z in domains}==ys
  expected_domains={};by_y={}
  for z in domains:
   y=z['kernel_point_y'];Wy=A.radical(y);AnnY=A.span(A.rows(y))
   assert len(Wy)==len(AnnY)==16 and len(ws&Wy)==4
   assert A.span(z['W_y_basis'])==Wy and len(z['W_y_basis'])==A.rank(z['W_y_basis'])==4
   assert A.span(z['Ann_W_y_basis'])==AnnY and len(z['Ann_W_y_basis'])==A.rank(z['Ann_W_y_basis'])==4
   E=N&AnnY;S={a^b for a,b in product(D,AnnY)}
   assert len(E)==4 and len(S)==32 and S=={a^b for a,b in product(D,E)}
   assert S&N==E and AnnY=={q for q in S if not A.dot(q,y)}
   assert A.span(z['E_common_annihilator_basis'])==E and len(z['E_common_annihilator_basis'])==2
   assert A.span(z['exact_full_R_span_basis'])==S and len(z['exact_full_R_span_basis'])==5
   i=z['parent35_domain_index'];old=parents[x]['all35_full_remainder_domains']
   assert 0<=i<35 and set(old[i]['full_five_space_vectors'])==S
   assert sum(set(q['full_five_space_vectors'])==S for q in old)==1
   lines={a for a in range(1,16)if not A.dot(a,xc)and not A.dot(a,coord[y])}
   assert len(lines)==3 and z['all3_compatible_opposite_active_lines_W4']==sorted(lines)
   expected_domains[y]=(S,i,lines);by_y[y]=z
   point_types['FLAG'if not any(A.mul(A.mat(y),A.mat(y)))else'SEM']+=1
   total_domains+=1
  assert len({frozenset(v[0])for v in expected_domains.values()})==9
  planes={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(ws-{0}),2)if x not in(a,b,a^b)}
  assert len(planes)==28
  complete={(alpha,y)for y,(S,i,lines)in expected_domains.items()for alpha in lines}
  cs=r['all27_coupled_source_line_opposite_span_choices'];assert len(cs)==27
  keys=[(z['source_active_line_W4'],z['opposite_R_kernel_point_y'])for z in cs]
  assert len(set(keys))==27 and set(keys)==complete
  projected=set()
  for z,(alpha,y)in zip(cs,keys):
   assert z['opposite_R_parent35_domain_index']==expected_domains[y][1]
   expected={p for p in planes if y in p and any(A.dot(alpha,coord[u])for u in p)}
   assert len(expected)==4
   hs=z['all4_source_outside_kernel_planes']
   assert len(hs)==4 and {tuple(h)for h in hs}==expected
   for h in hs:
    assert [u for u in h if not A.dot(alpha,coord[u])]==[y]
    projected.add((tuple(h),alpha));total_preimages+=1
   total_coupled+=1
  direct={(p,alpha)for p in planes for alpha in range(1,16)
          if not A.dot(alpha,xc)and any(A.dot(alpha,coord[u])for u in p)
          and A.rank(A.rows(next(u for u in p if not A.dot(alpha,coord[u]))))==4}
  assert len(projected)==108 and projected==direct
 assert total_domains==252 and total_coupled==756 and total_preimages==3024
 assert point_types=={'FLAG':84,'SEM':168}
 out={'status':'INDEPENDENT_SEM12_NINE_EXACT_FULL_REMAINDER_DOMAINS_PASS',
      'data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':HELPER_PIN,'actual_SEM_inputs':28,'exact_full_domain_records':total_domains,
      'full_domain_point_types':dict(point_types),'exact_opposite_source_line_domain_pairs':total_coupled,
      'complete_full_outside_kernel_preimages':total_preimages,'distinct_domains_each':9,
      'coupled_line_opposite_domain_choices_each':27,'domain_index_is_OPPOSITE_to_source_line':True,
      'opposite_mode_choices_identified':False,'all_full_lifts_retained':True,
      'mathematical_exact_image_span_proof_review':'PASS','uses_noFLAG5':False,'uses_global_lower18':False,
      'global_minimum_six_assumed':False,'solver_calls':0,'whole_point6_branch_excluded':False,
      'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
