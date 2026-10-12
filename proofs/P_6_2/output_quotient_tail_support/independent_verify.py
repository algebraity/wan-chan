"""Independent read-only audit of actual quotient-output lower-rank minors."""
from pathlib import Path
import collections,datetime,hashlib,json,time
HERE=Path(__file__).resolve().parent
P=HERE/'certificate.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bits(w,n):return [(w//2**j)%2 for j in range(n)]
def mm(a,b):return [[sum(x*y for x,y in zip(row,col))%2 for col in zip(*b)] for row in a]
start=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();before=sha(P);d=json.loads(P.read_text());assert d['field']==2 and d['tensor_format']==[6,6,11]
E=[a^(b*1024)^(2047*c) for a in [0,1] for b in [0,1] for c in [0,1]];assert d['evaluation_span_words']==E and len(set(E))==8
# Exact quotient representatives cover all actual eleven-bit output covectors.
assert len({(2*w)^e for w in range(256) for e in E})==2048
for q in range(2048):
 canonical=q^(2047 if bits(q,11)[9] else 0)
 canonical^=bits(canonical,11)[0]
 canonical^=1024*bits(canonical,11)[10]
 assert bits(canonical,11)[0]==bits(canonical,11)[9]==bits(canonical,11)[10]==0
 assert 0<=canonical//2<256 and (q^canonical) in E
records=d['all_nonzero_quotient_words'];assert [r['coordinate_word'] for r in records]==list(range(1,256));entries=0
for r in records:
 w=r['coordinate_word'];q0=2*w;assert r['representative_output_word']==q0;L=r['lower'];assert type(L)is int and 2<=L<=6;assert [m['evaluation_span_word'] for m in r['members']]==E
 for m in r['members']:
  q=q0^m['evaluation_span_word'];assert m['actual_output_word']==q and 0<q<2048;irs=m['minor_input_rows'];ics=m['minor_input_columns'];assert len(irs)==len(set(irs))==len(ics)==len(set(ics))==L;assert all(type(j)is int and 0<=j<6 for j in irs+ics);actual=[[bits(q,11)[i+j] for j in ics] for i in irs];assert m['minor_rows']==[sum(x*2**j for j,x in enumerate(row)) for row in actual];inv=m['inverse_rows'];assert len(inv)==L and all(type(x)is int and 0<=x<2**L for x in inv);inverse=[bits(x,L) for x in inv];I=[[int(i==j) for j in range(L)] for i in range(L)];assert mm(actual,inverse)==I and mm(inverse,actual)==I;entries+=2*L*L
assert entries==d['checked_inverse_entries']==83376 and sha(P)==before
out={'status':'INDEPENDENT_ACTUAL_OUTPUT_QUOTIENT_LOWER_MINORS_PASSED_PENDING_LEAN','started_utc':start,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'certificate_sha256':before,'reviewer_sha256':sha(Path(__file__)),'all_2048_actual_output_covectors_have_unique_quotient_representative':True,'quotient_words':255,'actual_contractions':2040,'inverse_entries':entries,'lower_bound_distribution':dict(collections.Counter(r['lower'] for r in records)),'scope':'Complete actual contraction and invertible lower-minor guards only. Neither claimed exact ranks nor a discovery/rank routine is a correctness premise.'}
(HERE/'agent4_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
