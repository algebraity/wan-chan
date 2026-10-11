"""Independent columnspace audit of all seven hyperplane firstform profiles."""
from itertools import product
from collections import Counter
import json
from pathlib import Path
RESULT_DIR = Path(__file__).resolve().parent

def binary_rank(vectors):
 pivots={}
 for v in vectors:
  while v:
   p=v.bit_length()-1
   if p in pivots:v^=pivots[p]
   else:pivots[p]=v;break
 return len(pivots)

def span(vectors):
 out={0}
 for v in vectors:out|={x^v for x in out}
 return out


results=[]
for j in range(1,8):
 data=json.loads((RESULT_DIR / f'pattern_{j}.json').read_text())
 forms=data['first_forms']
 allcases=[]
 for free in product(range(16),repeat=3):
  cols=[0]*7
  for i,pos in enumerate(data['normalized_indices']):cols[pos]=1<<i
  for c,pos in zip(free,data['free_indices']):cols[pos]=c
  if any(binary_rank([cols[k] for k,h in enumerate(forms) if (a&h).bit_count()%2])<4 for a in data['basis_units']):continue
  allcases.append((free,cols))
 assert {x[0] for x in allcases}=={tuple(c['free_columns']) for c in data['cases']}
 profile=Counter()
 for free,cols in allcases:
  K=[(v if h&1 else 0) | ((v if h&2 else 0)<<4) | ((v if h&4 else 0)<<8) for h,v in zip(forms,cols)]
  Kspace=span(K)
  sols=[]
  for m2,m3 in product(range(16),repeat=2):
   if (m2|(m3<<4)) not in Kspace or (m3|((m2^m3)<<4)) not in Kspace:continue
   for m0,m1 in product(range(16),repeat=2):
    if (m0|(m1<<4)|(m3<<8)) not in Kspace:continue
    if (m1|((m0^m1)<<4)|((m2^m3)<<8)) not in Kspace:continue
    sols.append([m0,m1,m2,m3])
  assert all(m[2]==m[3]==0 for m in sols)
  assert all(binary_rank(m)<4 for m in sols)
  profile[len(sols)]+=1
 results.append({'extra_input':j,'normalized_cases':len(allcases),'solution_count_histogram':dict(profile)})
 print(j,len(allcases),dict(profile))
assert sum(x['normalized_cases'] for x in results)==904
(RESULT_DIR / 'agent2_columnspace_audit.json').write_text(json.dumps(results,indent=2)+'\n')
print('Independent direct-columnspace audit confirms all 904 cases kill both radical columns.')
