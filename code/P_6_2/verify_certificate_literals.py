"""Independent restricted-literal parsing and full saved-JSON comparison."""
from pathlib import Path
import datetime,hashlib,json,re,time
ROOT=Path(__file__).resolve().parents[2]
HERE=Path(__file__).resolve().parent
ARITY={'makePlane':8,'makeMember':3,'makeList':4,'makeHyperplane':4,'makeOutputMinor':6,'makeOutputBound':4,'makeThreeStrengthening':14,'makeRefinedBound':3,'makeRefinedHyperplane':3}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def constructor(n,*args):return [n,list(args)]
def body(text,name):
 m=re.search(r'^def '+re.escape(name)+r' : [^\n]* := #\[',text,re.M);assert m,name
 start=m.end()-2;pos=start+1;depth=0
 while pos<len(text):
  if text[pos]=='[':depth+=1
  if text[pos]==']':
   depth-=1
   if not depth:return text[start:pos+1]
  pos+=1
 raise AssertionError('unclosed array')
def parse(text,name):
 b=body(text,name);tokens=[];pos=0
 for m in re.finditer(r'#\[|\[|\]|,|[0-9]+|[A-Za-z][A-Za-z0-9]*',b):
  assert b[pos:m.start()].strip()=='';tokens.append(m.group());pos=m.end()
 assert b[pos:].strip()=='';cursor=0
 def value():
  nonlocal cursor
  t=tokens[cursor];cursor+=1
  if t in ['#[','[']:
   vals=[]
   if tokens[cursor]==']':cursor+=1;return vals
   while True:
    vals.append(value())
    if tokens[cursor]==']':cursor+=1;return vals
    assert tokens[cursor]==',';cursor+=1
    if tokens[cursor]==']':cursor+=1;return vals
  if t.isdigit():return int(t)
  assert t in ARITY,t
  return [t,[value() for _ in range(ARITY[t])]]
 result=value();assert cursor==len(tokens);return result

def atomic_count(x):
 if isinstance(x,list):return sum(atomic_count(y) for y in x)
 return int(isinstance(x,int))

def run(export,cert,expected,mappings):
 p=ROOT/'lean/P_6_2'/cert/'Data.lean';q=ROOT/'proofs/P_6_2'/cert/'certificate.json';before=sha(p);raw=p.read_text();assert sha(q) in raw
 compact=re.sub(r'\s+','',raw)
 for mapping in mappings:assert re.sub(r'\s+','',mapping) in compact
 arrays={};scalars=0
 for name,source in expected.items():
  actual=parse(raw,name);assert actual==source,name;count=atomic_count(actual);scalars+=count;arrays[name]={'records':len(actual),'integer_fields':count,'literal_values_sha256':hashlib.sha256(json.dumps(actual,separators=(',',':')).encode()).hexdigest()}
 assert sha(p)==before
 return {'literal_export':str(p.relative_to(ROOT)),'literal_export_sha256':before,'certificate':str(q.relative_to(ROOT)),'certificate_sha256':sha(q),'arrays':arrays,'all_integer_fields':scalars,'constructor_field_orders_checked':True,'exact_positional_equality':True}

if __name__=='__main__':
 start=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();old=json.loads((ROOT/'proofs/P_6_2/support_averaging_lower_bound/certificate.json').read_text());strong=json.loads((ROOT/'proofs/P_6_2/three_space_point_count_strengthening/certificate.json').read_text());output=json.loads((ROOT/'proofs/P_6_2/output_quotient_tail_support/certificate.json').read_text());reports=[]
 expected={'planeArray':[constructor('makePlane',r['basis'],r['minor_size'],r['minor_rows'],r['minor_columns'],r['output_inverse_rows'],r['input_rows'],r['input_inverse_rows'],r['lower']) for r in old['levels']['2']]}
 for n,name in [(3,'threeArray'),(4,'fourArray'),(5,'fiveArray')]:expected[name]=[constructor('makeList',r['basis'],[constructor('makeMember',m['coordinate_row'],m['reference'],m['inclusion_rows']) for m in r['members']],r['lower'],r['sum_bounds']) for r in old['levels'][str(n)]]
 expected['hyperplaneArray']=[constructor('makeHyperplane',r['word'],r['reference'],r['kernel_inclusion_rows'],r['lower']) for r in old['hyperplanes']]
 reports.append(run('SupportCertificateData.lean','support_averaging_lower_bound',expected,['⟨b.toArray,q,rs.toArray,cs.toArray,inv.toArray,irs.toArray,iinv.toArray,lb⟩','⟨h,ref,inc.toArray⟩','⟨b.toArray,members.toArray,lb,total⟩','⟨h,ref,inc.toArray,lb⟩']))
 expected={'threeStrengtheningArray':[constructor('makeThreeStrengthening',r['source_index'],r['basis'],r['input_rows'],r['input_inverse_rows'],r['old_lower'],r['lower'],r['original_member_references'],r['plane_bounds'],r['caps'],r['point_caps'],0 if r['kind']=='point_cap' else 1,r.get('coordinate_point',0),r.get('critical_points',[]),r.get('deficit',0)) for r in strong['three_improvements']],'strengthenedThreeLowerArray':strong['threes_lower']}
 for key,name in [('fours','refinedFourArray'),('fives','refinedFiveArray')]:expected[name]=[constructor('makeRefinedBound',r['original_index'],r['lower'],r['sum_bounds']) for r in strong[key]]
 expected['refinedHyperplaneArray']=[constructor('makeRefinedHyperplane',r['word'],r['original_reference'],r['lower']) for r in strong['hyperplanes']]
 reports.append(run('ThreeStrengtheningData.lean','three_space_point_count_strengthening',expected,['⟨i,b.toArray,irs.toArray,inv.toArray,old,lb,refs.toArray,bounds.toArray,caps.toArray,pointcaps.toArray,kind,point,critical.toArray,deficit⟩','⟨i,lb,total⟩','⟨h,i,lb⟩']))
 expected={'boundArray':[constructor('makeOutputBound',r['coordinate_word'],r['representative_output_word'],r['lower'],[constructor('makeOutputMinor',m['evaluation_span_word'],m['actual_output_word'],m['minor_input_rows'],m['minor_input_columns'],m['minor_rows'],m['inverse_rows']) for m in r['members']]) for r in output['all_nonzero_quotient_words']]}
 reports.append(run('OutputQuotientData.lean','output_quotient_tail_support',expected,['⟨e,q,rs.toArray,cs.toArray,mat.toArray,inv.toArray⟩','⟨m,q,lb,members.toArray⟩']))
 record={'status':'INDEPENDENT_LITERAL_EXPORT_BINDINGS_PASSED','started_utc':start,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'reviewer_sha256':sha(Path(__file__)),'reports':reports,'scope':'Restricted exact literal constructor parser, every positional field compared to saved JSON and constructor return-field order checked. No Lean compilation or theorem claim.'}
 (ROOT/'results/P_6_2/certificate_literal_binding/verification.json').write_text(json.dumps(record,indent=2)+'\n');print(json.dumps(record,indent=2))
