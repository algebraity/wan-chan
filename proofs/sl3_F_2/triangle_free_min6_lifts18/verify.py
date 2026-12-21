"""Reproduce the complete lift search and verify every codeword of its336 cases."""
from pathlib import Path
import collections,hashlib,json,subprocess,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
WORK=ROOT/'.work/analytic/triangle_free_min6_lifts18'
SOURCE=ROOT/'proofs/sl3_F_2/triangle_free_min6_residual18/data.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(B):
 S={0}
 for b in B:S|={x^b for x in list(S)}
 return S
def main():
 start=time.monotonic();WORK.mkdir(exist_ok=True)
 residual=json.loads(SOURCE.read_text())['residual_codes']
 inp=WORK/'inputs.txt';raw=WORK/'raw.txt';binary=WORK/'audit'
 inp.write_text(''.join(' '.join(map(str,[r['representative_index'],*r['generator_rows']]))+'\n' for r in residual))
 subprocess.run(['g++','-std=c++20','-O3',str(HERE/'audit.cpp'),'-o',str(binary)],check=True)
 result=subprocess.run([str(binary),str(inp),str(raw)],check=True,text=True,capture_output=True)
 lines=result.stdout.strip().splitlines();assert len(lines)==2
 rows=[];signature=collections.Counter()
 for line in raw.read_text().splitlines():
  typ,*q=map(int,line.split());forms=q[:5];n6=q[5];G=residual[typ]['generator_rows']
  assert len(forms)==5 and forms==sorted(set(forms)) and min(forms)>0 and max(forms)<128
  full=[63]+[sum((f>>i&1)<<j for j,f in enumerate(forms))|(g<<6) for i,g in enumerate(G)]
  W=span(full);assert len(W)==256 and min(w.bit_count() for w in W if w)==6
  lows={w for w in W if w.bit_count()==6};assert len(lows)==n6 and n6 in (19,20)
  assert not any(a^b in lows for a in lows for b in lows if a!=b)
  assert any(w.bit_count()%2 for w in W)
  cols=[sum((row>>j&1)<<i for i,row in enumerate(full)) for j in range(18)]
  assert len(set(cols))==18 and 0 not in cols
  hist=dict(sorted(collections.Counter(w.bit_count() for w in W).items()))
  rows.append({'residual_type':typ,'ordered_forms':forms,'generator_rows':full,'factor_columns':cols,'weight_histogram':hist,'weight6_words':sorted(lows)})
  signature[(typ,n6)]+=1
 assert len(rows)==336 and signature=={(0,19):96,(0,20):72,(1,19):144,(1,20):24}
 expected=[(10009125,479376,100680,168,168),(10009125,587160,119184,168,168)]
 for typ,line in enumerate(lines):
  fields=line.split();assert fields[:2]==['TYPE',str(typ)]
  counts=tuple(int(fields[k]) for k in (3,5,7,9,11));assert counts==expected[typ]
 data={'scope':'Complete normalized code cover, physicalGL8 orientation unproved','residual_source_sha256':sha(SOURCE),'enumerator_sha256':sha(HERE/'audit.cpp'),'code_cases':rows,'counts_by_residual_and_A6':{str(k):v for k,v in signature.items()},'enumeration_counts':[{'residual_type':t,'prefixes':c[0],'covered_prefixes':c[1],'minimum6':c[2],'odd_A6_at_most24':c[3],'triangle_free':c[4]} for t,c in enumerate(expected)],'formal_coverage_pending':True}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'COMPLETE_336_LIFT_COVER_REPLAYED_AND_ALL_CODES_VERIFIED','residual_types':2,'four_form_prefixes_per_type':10009125,'minimum6_candidates':[100680,119184],'triangle_free_candidates':[168,168],'codeword_checks':336*256,'counts_by_residual_and_A6':{str(k):v for k,v in signature.items()},'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'elapsed_seconds':time.monotonic()-start,'physical_orientation_unproved':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
