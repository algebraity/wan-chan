"""Separate S5 symmetry removal for generic centralizer13+5 completion."""
from pathlib import Path
import importlib.util,json
R=Path(__file__).resolve().parents[2];p=R/'code/sl3_F_2/centralizer13_completion.py';s=importlib.util.spec_from_file_location('completion',p);F=importlib.util.module_from_spec(s);s.loader.exec_module(F)
def build(target=None):
 e,f,a,d,P,C,meta=F.build(target)
 for x,y in zip(P,P[1:]):e.lex_le(x,y)
 meta=dict(meta,added_first_columns_sorted=True,variables=e.n,clauses=len(e.clauses))
 return e,f,a,d,P,C,meta

def positive_control():
 old,of,oa,od,oP,oC,om,target,oldraw=F.positive_control()
 e,f,a,d,P,C,meta=build(target);raw=dict(oldraw)
 perm=sorted(range(5),key=lambda t:tuple(oldraw[v] for v in oP[t]))
 for t,j in enumerate(perm):
  for v,w in zip(P[t],oP[j]):raw[v]=oldraw[w]
  for v,w in zip(C[t][1:],oC[j][1:]):raw[v]=oldraw[w]
 e.clauses.extend([[v if raw[v] else -v] for v in raw]);terms=F.decode(raw,f,a,d,P,C)
 assert F.verify(terms,target) and all(tuple(raw[v] for v in x)<tuple(raw[v] for v in y) for x,y in zip(P,P[1:]))
 return e,f,a,d,P,C,meta,target,raw

decode=F.decode
verify=F.verify
if __name__=='__main__':
 e,*rest,m=build();print(json.dumps(m));ce,*rest,cm,target,raw=positive_control();print('control',json.dumps(dict(cm,clauses=len(ce.clauses),raw_fixed_bits=len(raw))))
