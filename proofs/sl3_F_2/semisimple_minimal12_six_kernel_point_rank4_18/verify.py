"""Actual kernel-point regular-tight rejection, all full factor lifts retained."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=P.parents[1]
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in tuple(s)}
 return s
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return (a&273).bit_count()%2
def build():
 ns=['semisimple_minimal12_outside_active_span18/data.json','semisimple_minimal12_outside_active_span18/verify.py','cross_mode_directions18/directions.json','cross_mode_directions18/verify.py','cross_mode_directions19/input.json']
 deps={str((P/n).relative_to(ROOT)):sha(P/n)for n in ns}
 assert deps['proofs/sl3_F_2/semisimple_minimal12_outside_active_span18/data.json']=='6e606b91f3f5d5dd9130a8baa332ce019d69f040a3b8f9516a71ef2d9e825f0a'
 tau=[[[tr(mul(mul(a,b)^mul(b,a),c))for c in BS]for b in BS]for a in BS]
 rows={x:[sum((sum(tau[i][j][k]for i in range(8)if x>>i&1)%2)<<k for k in range(8))for j in range(8)]for x in range(1,256)}
 ranks={x:len(span(rs)).bit_length()-1 for x,rs in rows.items()};assert Counter(ranks.values())=={4:49,6:206}
 ws={r['x']:r for r in json.loads((P/'cross_mode_directions18/directions.json').read_text())['witnesses']};assert set(ws)=={x for x in ranks if ranks[x]==6}
 for x,w in ws.items():
  y,z=w['y'],w['z'];assert x^y==z and len({0,x,y,z})==4 and all(not dot(y,r)and not dot(x,r)for r in rows[x]);assert ranks[y]>=4 and ranks[z]>=4
 src=json.loads((P/'semisimple_minimal12_outside_active_span18/data.json').read_text());records=[];tot=Counter()
 for r in src['all28_actual_SEM_records']:
  x=r['SEM_input'];wb=r['W_basis'];W=span(wb);assert len(W)==16 and x in W
  opts=r['all168_kernel_line_choices'];assert len(opts)==168
  ok=[];no=[];groups={}
  for o in opts:
   H=tuple(o['H_points']);ell=o['active_line_W4'];z=o['common_kernel_point'];coord={lin(wb,i):i for i in range(16)}
   assert z in H and [v for v in H if not dot(ell,coord[v])]==[z]
   rank=ranks[z];assert rank==o['point_matrix_rank'];key=(o['H_pencil_floor'],tuple(sorted(ranks[v]for v in H)));groups.setdefault(H,{'type':key,'retained':0,'total':0});groups[H]['total']+=1
   rec={'H_points':list(H),'active_line_W4':ell,'common_kernel_point':z}
   if rank==4:ok.append(rec);groups[H]['retained']+=1
   else:rec['regular_cross_mode_witness']=ws[z];no.append(rec)
  assert len(ok)==108 and len(no)==60 and all(g['total']==6 for g in groups.values())
  hh=Counter((g['type'][0],g['type'][1],g['retained'])for g in groups.values());assert hh=={(10,(6,6,6),0):1,(10,(4,6,6),2):6,(8,(4,4,6),4):15,(8,(4,4,4),6):6}
  records.append({'SEM_input':x,'W_basis':wb,'all108_allowed_kernel_line_pairs':ok,'all60_rejected_regular_kernel_line_pairs':no,'plane_profile_retained_counts':[{'pencil_floor':k[0],'point_rank_profile':list(k[1]),'retained_lines':k[2],'plane_count':v}for k,v in sorted(hh.items())]});tot['retained']+=len(ok);tot['rejected']+=len(no)
 assert tot=={'retained':3024,'rejected':1680}
 return {'scope':'SEM12ownpoint6eachoppositeoutsidekernelandactivelinecommonpointmustactualrank4;notwholebranchnegative','dependencies':deps,'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':records,'retained_pairs':3024,'rejected_pairs':1680,'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0}
def main():
 st=time.monotonic();d=build()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT6_COMMON_KERNEL_POINT_RANK4_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'actual_SEM_inputs':28,'all_kernel_line_pairs':4704,'remaining_kernel_line_pairs':3024,'remaining_each_SEM':108,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
