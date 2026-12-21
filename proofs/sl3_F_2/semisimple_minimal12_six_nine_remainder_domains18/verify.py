"""All actual exact nine-spans and coupled active-line/opposite-span choices."""
from pathlib import Path
from itertools import product
import json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=P.parents[1]
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(vs):
  if v not in s:b.append(v);s|={z^v for z in tuple(s)}
 return b
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def tau(a,b,c):
 a,b,c=(lin(BS,u)for u in(a,b,c));return tr(mul(mul(a,b)^mul(b,a),c))
def build():
 names=['semisimple_minimal12_six_remainder_domains18/data.json','semisimple_minimal12_six_remainder_domains18/verify.py','semisimple_minimal12_six_remainders_exact5_18/data.json','semisimple_minimal12_six_remainders_exact5_18/verify.py','semisimple_minimal12_outside_active_span18/data.json'];deps={str((P/n).relative_to(ROOT)):sha(P/n)for n in names}
 src=json.loads((P/'semisimple_minimal12_six_remainder_domains18/data.json').read_text());old={r['SEM_input']:r for r in json.loads((P/'semisimple_minimal12_outside_active_span18/data.json').read_text())['all28_actual_SEM_records']};rows={y:[sum(tau(y,1<<i,1<<j)<<j for j in range(8))for i in range(8)]for y in range(1,256)};rad={y:{v for v in range(256)if all(not dot(v,z)for z in rr)}for y,rr in rows.items()};rs=[]
 for r in src['all28_actual_SEM_records']:
  x=r['SEM_input'];wb=r['W_basis'];W=span(wb);D=span(r['fixed_actual_D3_basis']);N=span(r['AnnW_basis']);ys=sorted(y for y in W-{0,x}if len(span(rows[y]))==16);assert len(ys)==9
  coord={lin(wb,v):v for v in range(16)};xc=coord[x];opts=[];domainkeys=[];coupled=[]
  for y in ys:
   Wy=rad[y];Ay={q for q in range(256)if all(not dot(q,v)for v in Wy)};assert len(W&Wy)==4 and len(Ay)==16
   E=N&Ay;S=span(basis(D)+basis(Ay));assert len(E)==4 and len(S)==32 and S==span(basis(D)+basis(E))and S&N==E
   assert len({d for d in D if not dot(d,y)})==4 and Ay=={s for s in S if not dot(s,y)}
   idx=next(i for i,z in enumerate(r['all35_full_remainder_domains'])if set(z['full_five_space_vectors'])==S)
   alpha=[a for a in range(1,16)if not dot(a,xc)and not dot(a,coord[y])];assert len(alpha)==3
   rec={'kernel_point_y':y,'W_y_basis':basis(Wy),'Ann_W_y_basis':basis(Ay),'E_common_annihilator_basis':basis(E),'exact_full_R_span_basis':basis(S),'parent35_domain_index':idx,'all3_compatible_opposite_active_lines_W4':alpha};opts.append(rec);domainkeys.append(tuple(sorted(S)))
   for a in alpha:
    hs=[z['H_points']for z in old[x]['all168_kernel_line_choices']if z['active_line_W4']==a and z['common_kernel_point']==y];assert len(hs)==4
    coupled.append({'source_active_line_W4':a,'opposite_R_kernel_point_y':y,'opposite_R_parent35_domain_index':idx,'all4_source_outside_kernel_planes':hs})
  assert len(set(domainkeys))==9 and len(coupled)==27
  projected={(c['source_active_line_W4'],tuple(h))for c in coupled for h in c['all4_source_outside_kernel_planes']};expect={(z['active_line_W4'],tuple(z['H_points']))for z in old[x]['all168_kernel_line_choices']if z['point_matrix_rank']==4};assert projected==expect and len(projected)==108
  rs.append({'SEM_input':x,'W_basis':wb,'fixed_D3_basis':r['fixed_actual_D3_basis'],'all9_exact_remainder_spans':opts,'all27_coupled_source_line_opposite_span_choices':coupled})
 assert len(rs)==28
 return {'scope':'SEM12own6bothfullRrank5spansoneof9actualfive-spaces,coupledtoOPPOSITEactiveline;notbranchnegative','dependencies':deps,'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':rs,'exact_full_remainder_rank_each':5,'domains_each':9,'coupled_line_opposite_domain_choices_each':27,'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0}
def main():
 st=time.monotonic();d=build()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT6_NINE_EXACT_FULL_REMAINDER_SPANS_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'actual_SEM_inputs':28,'exact_full_five_spans':252,'coupled_line_opposite_span_records':756,'full_outside_kernel_preimages':3024,'domains_each':9,'exact_R_rank_each':5,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
