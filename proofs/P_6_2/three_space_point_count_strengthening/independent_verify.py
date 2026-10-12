"""Read-only independent small-witness and refined-sum audit."""
from pathlib import Path
import collections,datetime,hashlib,json,time
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
SOURCE=ROOT/'proofs/P_6_2/support_averaging_lower_bound/certificate.json'
CERT=ROOT/'proofs/P_6_2/three_space_point_count_strengthening/certificate.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bits(word,n):return [(word//2**i)%2 for i in range(n)]
def mm(a,b):return [[sum(x*y for x,y in zip(row,col))%2 for col in zip(*b)] for row in a]
def ident(n):return [[int(i==j) for j in range(n)] for i in range(n)]

if __name__=='__main__':
 start=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();before=sha(CERT);d=json.loads(CERT.read_text());old=json.loads(SOURCE.read_text());assert d['field']==2 and d['format']==[6,6,11];assert d['source_certificate_sha256']==sha(SOURCE)=='5ea47bb02400e63c423392133ba63a2a220ad246e583ba4dfc51c68b3db85e49';three=old['levels']['3'];new=list(t['lower'] for t in three);indices=set();kinds=collections.Counter();identity_entries=point_cases=critical_cases=0
 for z in d['three_improvements']:
  i=z['source_index'];assert type(i)is int and 0<=i<1395 and i not in indices;indices.add(i);t=three[i];assert z['basis']==t['basis'] and z['old_lower']==t['lower'] and z['lower']==t['lower']+1;assert z['original_member_references']==[m['reference'] for m in t['members']];assert [m['coordinate_row'] for m in t['members']]==list(range(1,8));bounds=[old['levels']['2'][m['reference']]['lower'] for m in t['members']];assert bounds==z['plane_bounds'];R=z['lower']-1;caps=[R-b for b in bounds];assert caps==z['caps'] and all(c>=0 for c in caps);pc=[sum(caps[h-1] for h in range(1,8) if sum(x*y for x,y in zip(bits(h,3),bits(p,3)))%2) for p in range(1,8)];assert pc==z['point_caps'];irs=z['input_rows'];assert len(irs)==len(set(irs))==3 and all(0<=r<6 for r in irs);matrix=[[bits(t['basis'][j],6)[r] for j in range(3)] for r in irs];inverse=[bits(r,3) for r in z['input_inverse_rows']];assert len(inverse)==3;assert mm(matrix,inverse)==ident(3) and mm(inverse,matrix)==ident(3);identity_entries+=18
  # Directly check every nonzero coordinate point has a nonzero actual image.
  for p in range(1,8):
   c=bits(p,3);image=[sum(c[j]*bits(t['basis'][j],6)[k] for j in range(3))%2 for k in range(6)];assert any(image);point_cases+=1
  if z['kind']=='point_cap':
   p=z['coordinate_point'];assert 1<=p<=7 and pc[p-1]<6
  elif z['kind']=='critical_deficit_cover':
   critical=z['critical_points'];assert critical and len(set(critical))==len(critical);assert all(1<=p<=7 and pc[p-1]==6 for p in critical);assert z['deficit']==sum(caps)-R>0
   for h in range(1,8):
    assert any(sum(x*y for x,y in zip(bits(h,3),bits(p,3)))%2 for p in critical);critical_cases+=1
  else:raise AssertionError('unknown witness')
  new[i]=z['lower'];kinds[z['kind']]+=1
 assert len(indices)==258 and d['threes_lower']==new
 refined={}
 for n,key,previous in [(4,'fours',new),(5,'fives',None)]:
  assert len(d[key])==len(old['levels'][str(n)]);assert [z['original_index'] for z in d[key]]==list(range(len(d[key])));out=[]
  if previous is None:previous=refined[4]
  for z,t in zip(d[key],old['levels'][str(n)]):
   total=sum(previous[m['reference']] for m in t['members']);cap=2**n-2;bound=(total+cap-1)//cap;assert z['sum_bounds']==total and z['lower']==bound and cap*(bound-1)<total and bound>=t['lower'];out.append(bound)
  refined[n]=out
 assert [z['word'] for z in d['hyperplanes']]==list(range(1,64))
 for z,h in zip(d['hyperplanes'],old['hyperplanes']):assert z['original_reference']==h['reference'] and z['lower']==refined[5][h['reference']]
 assert [z['word'] for z in d['hyperplanes'] if z['lower']==14]==[1,32,63];assert all(z['lower']==(14 if z['word'] in [1,32,63] else 15) for z in d['hyperplanes']);assert sum(z['lower'] for z in d['hyperplanes'])==942;assert sha(CERT)==before
 result={'status':'INDEPENDENT_SMALL_FIELD_AND_INTEGER_STRENGTHENING_WITNESSES_PASSED_PENDING_LEAN','reviewer':'Agent 4','started_utc':start,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'certificate':str(CERT.relative_to(ROOT)),'certificate_sha256':before,'original_source_sha256':sha(SOURCE),'reviewer_sha256':sha(Path(__file__)),'improvement_count':258,'kind_counts':dict(kinds),'actual_input_minor_inverse_entries':identity_entries,'actual_nonzero_point_cases':point_cases,'critical_point_cover_cases':critical_cases,'finite_domains':{'threes':1395,'fours':651,'fives':63,'hyperplanes':63},'refined_distributions':{'3':dict(collections.Counter(new)),'4':dict(collections.Counter(refined[4])),'5':dict(collections.Counter(refined[5]))},'weak_hyperplanes':[1,32,63],'hyperplane_lower_sum':942,'all_original_source_indices_and_member_references_preserved':True,'source_unchanged_during_check':True,'scope':'Actual 3×3 input inverses, every nonzero coordinate point image, direct point caps and complete critical-point coverage, unchanged original member references and all refined strict sums. No generator, rankfinder, author bound, compiler or solver invoked.'}
 (HERE/'agent4_review.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
