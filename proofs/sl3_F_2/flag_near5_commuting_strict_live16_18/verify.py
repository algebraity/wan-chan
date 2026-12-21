"""Finite supports of the corrected commuting support count and own-live16 proof."""
from pathlib import Path
import json,hashlib,time,itertools,importlib.util
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def dot(a,b):return (a&b).bit_count()%2
def app(H,v):
 y=0
 for i,h in enumerate(H):
  if v>>i&1:y^=h
 return y
def compositions(n,k):
 if k==1:yield[n];return
 for a in range(n+1):
  for xs in compositions(n-a,k-1):yield[a]+xs

def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']}
 AP=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',AP);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 flags=json.loads((B/'flag_near5_live_profile18/data.json').read_text())['flag_records'];records=D['actual_FLAG_commuting_records'];assert [r['x'] for r in records]==[r['x'] for r in flags];points=0;rankhist={4:0,6:0}
 for r,f in zip(records,flags):
  x=r['x'];W=span(f['radical_basis']);assert r['radical_basis']==f['radical_basis'];ys=r['all_nonzero_commuting_inputs'];assert [p['y'] for p in ys]==sorted(W-{0})
  for p in ys:
   y=p['y'];M=[sum(sum((y>>i&1)*A.T[i][j][k] for i in range(8))%2<<k for k in range(8)) for j in range(8)];d=len(span(M)).bit_length()-1;assert d in (4,6) and d==p['contraction_rank'] and p['strict_point_threshold']==d+1 and all(not dot(m,x) for m in M);points+=1;rankhist[d]+=1
 assert points==315
 pairs=json.loads((B/'flag_near5_nine_obstruction18/data.json').read_text())['actual_point_pairs'];assert D['canonical_quotient_pairs']==pairs and [r['quotient_input'] for r in pairs]==list(range(1,8));d0=[r['zero_shift']['contraction_rank'] for r in pairs];d1=[r['x_shift']['contraction_rank'] for r in pairs]
 baseline=D['N10_weight_baseline'];assert baseline==[5,5,7,5,5,5,5] and sum(baseline)==37 and all(v%2 for v in baseline)
 # All 84 nonnegative excess patterns with sum3: only parity4 can survive,
 # and none has any common line meeting the strict actual point floors.
 budget_patterns=0;parity_survivors=0;linefailures=0
 for extra in compositions(3,7):
  budget_patterns+=1;w=[a+b for a,b in zip(baseline,extra)];parity=[v%2 for v in w];possible=[p for p in range(8) if [dot(p,v) for v in range(1,8)]==parity]
  if not possible:continue
  parity_survivors+=1;assert all(x in (0,1) for x in extra) and all(w[v-1]<=6 for v in (4,5,6,7))
  for ell in range(8):assert any(w[v-1]+5*dot(ell,v)<d0[v-1]+1 or w[v-1]+5*(1-dot(ell,v))<d1[v-1]+1 for v in range(1,8));linefailures+=1
 assert budget_patterns==84 and parity_survivors==7 and linefailures==56
 assert D['mixed_line_impossibility_relation']==[4,5,6,7] and 4^5^6==7 and not any(not dot(e,4) and not dot(e,5) and not dot(e,6) and dot(e,7) for e in range(8))
 C=D['partial_live16_covector_code_control'];m=C['multiplicities'];assert len(m)==7 and sum(m)==11;w=[sum(m[q-1]*dot(q,v) for q in range(1,8)) for v in range(1,8)];assert w==C['inside_weights'];ell=C['common_I_line'];assert all(w[v-1]+5*dot(ell,v)>=d0[v-1]+1 and w[v-1]+5*(1-dot(ell,v))>=d1[v-1]+1 for v in range(1,8))
 assert D['prospective_nontrivial_strict_guards']==21*14*3==882 and D['prospective_own_live16_guards']==21*3==63
 out={'status':'FLAG_NEAR5_COMMUTING_STRICT_AND_OWN_LIVE16_SUPPORT_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'actual_FLAG_radicals':21,'nonzero_commuting_inputs':points,'contraction_rank_histogram':rankhist,'N10_excess_patterns':budget_patterns,'linear_parity_patterns':parity_survivors,'all_common_line_failures':linefailures,'partial_N11_strict_code_control':True,'radical_intersection_dimension_not_used':True,'prospective_strict_guards':882,'prospective_own_live16_guards':63,'global_rank19_claim':False,'formal_pending':True,'production_admitted':False,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
