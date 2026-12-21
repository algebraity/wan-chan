"""Agent4 semantic/data audit of the actual Lean64 histogram bridge; no compilation."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,ast,re,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
LEAN=ROOT/'lean/sl3_F_2/flag_minimal_live13_middle_ten_codes18'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
s=importlib.util.spec_from_file_location('actual_trace',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def declaration(text,name):return next(l.split(' := ',1)[1]for l in text.splitlines()if l.startswith('def '+name+' :'))
def main():
 st=time.monotonic();assert sha(HELPER)==HP
 meta=json.loads((LEAN/'histogram_verification.json').read_text())
 for n,h in (meta['formal_source_hashes']|meta['input_hashes']).items():assert sha(ROOT/n)==h
 assert len(meta['formal_source_hashes'])==46 and len(meta['compile_sources'])==42
 assert sha(HERE/'data.json')=='08bd58af9e92bd8232427b3621e82750dbe8d099d2a2ebddbda04ed76cab5861'
 d=json.loads((HERE/'data.json').read_text());txt=(LEAN/'CoverData.lean').read_text()
 survivors=json.loads(declaration(txt,'survivors').replace('!',''));assert len(survivors)==64 and len(set(map(tuple,survivors)))==64
 assert survivors==[[0]+r['multiplicities']for r in d['survivors']]
 certs=ast.literal_eval(declaration(txt,'exclusionCertificates'));assert len(certs)==11520
 pts=[list(map(int,r.split(',')))for r in re.findall('⟨([^⟩]+)⟩',declaration(txt,'coverPoints'))]
 assert pts==[[r['local'],r['physical'],r['floor']]for r in d['points']]
 pencils=[]
 for raw in re.findall('⟨([^⟩]+)⟩',declaration(txt,'coverPencils')):
  prefix,zeros=raw.split('[',1);pencils.append((list(map(int,prefix.rstrip(',').split(','))),json.loads('['+zeros)))
 assert len(pencils)==35
 assert pencils==[(r['local_points']+r['physical_points']+[r['floor'],r['witness']],r['zero_covectors'])for r in d['planes']]
 W=[1,2,32,64];assert A.span(W)==A.radical(1)
 for u,v,rank in pts:assert v==A.lin(W,u)and A.rank(A.rows(v))==rank
 pc=json.loads((P/'pencil_capacity18/data.json').read_text());ptable={tuple(sorted(r['points'])):r for r in pc['pencils']}
 pset={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)}
 assert {tuple(p[0][:3])for p in pencils}==pset
 for p,zeros in pencils:
  u,v,w,a,b,c,bound,witness=p
  assert u^v==w and [a,b,c]==[A.lin(W,t)for t in(u,v,w)]
  assert zeros==[q for q in range(1,16)if not A.dot(q,u)and not A.dot(q,v)]
  row=ptable[tuple(sorted((a,b,c)))];assert row['rank']==bound and row['witness']==witness
  for q in range(1,16):assert A.dot(q,u)+A.dot(q,v)+A.dot(q,w)+2*int(q in zeros)==2
 # Reconstruct Lean's parameter list separately from the exporter.
 par=(LEAN/'Parameters.lean').read_text()
 even=ast.literal_eval(declaration(par,'evenCounts'));totals=ast.literal_eval(declaration(par,'totalPatterns'))
 assert len(even)==20 and set(even)=={t for t in product(range(4),repeat=4)if sum(t)==3}
 assert len(totals)==4 and set(totals)=={t for t in product((2,3),repeat=4)if t[0]+t[3]==t[1]+t[2]==5}
 sources=[];hist=Counter()
 for t in totals:
  for split in product(*(range(v+1)for v in t)):
   for ev in even:
    count=[0]*16
    for (q,r),n,m in zip(((1,7),(3,13),(5,11),(9,15)),split,t):count[q]=n;count[r]=m-n
    for q,n in zip((2,4,10,12),ev):count[q]=n
    sources.append(count)
 assert len(sources)==len(set(map(tuple,sources)))==11520
 assert [c[1:]for c in sources]==[r['multiplicities']for r in d['all11520_records']]
 incidence=lambda c,u:sum(n for q,n in enumerate(c)if A.dot(q,u))
 for count,(kind,index)in zip(sources,certs):
  assert sum(count)==13 and count[0]==0
  assert [incidence(count,u)for u in(1,6,7)]==[10,8,8]
  if kind==0:
   assert 0<=index<len(pts);u,_,bound=pts[index];assert incidence(count,u)<bound
  elif kind==1:
   assert 0<=index<35;p,zeros=pencils[index];assert sum(count[q]for q in zeros)>13-p[6]
  elif kind==2:assert index in(2,3,4,5)and incidence(count,index)==5
  else:assert kind==3 and 0<=index<64 and count==survivors[index]
  hist[kind]+=1
 assert hist[3]==64
 for c in survivors:
  assert all(incidence(c,u)>=r for u,v,r in pts)
  assert all(sum(c[q]for q in zeros)<=13-p[6]for p,zeros in pencils)
  assert all(incidence(c,u)!=5 for u in(2,3,4,5))
 # Physical maps are complete coordinate maps, without a hidden code equivalence.
 assert all(A.lin(W,u)==v for u,v in enumerate([0,1,2,3,32,33,34,35,64,65,66,67,96,97,98,99]))
 annx={c for c in range(256)if not(c&1)}
 assert {sum(((u>>i)&1)<<(i+1)for i in range(7))for u in range(128)}==annx
 std={'propext','Classical.choice','Quot.sound'}
 inherited=std|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
 assert set(meta['qualified_actual_axioms'])==inherited and len(inherited)==74
 assert set(meta['qualified_generic_axioms'])==std and meta['new_native_premises']==0
 assert meta['full_actual_ten_orbit_cover_complete']is False and meta['actual_no_FLAG_five_complete']is False
 out={'status':'INDEPENDENT_ACTUAL_64_HISTOGRAM_SEMANTIC_AND_LITERAL_DATA_REVIEW_PASS','audit_source_sha256':sha(Path(__file__)),'histogram_metadata_sha256':sha(LEAN/'histogram_verification.json'),'reviewed_formal_source_hashes':meta['formal_source_hashes'],'input_hashes':meta['input_hashes'],'reproducer_sha256':sha(ROOT/'code/sl3_F_2/verify_flag_ten_count_cover_lean.py'),'actual_helper_sha256':HP,'whole_histograms_checked':11520,'unique_survivors_checked':64,'complete_parameter_even_counts':20,'complete_parameter_total_patterns':4,'certificate_kind_counts':dict(hist),'actual_points_checked':15,'actual_pencil_records_checked':35,'individual_pencil_incidence_identities':525,'all_opposite_Ann_FLAG_coordinates_retained':True,'same_original_selected_whole_term_correspondence':True,'qualified_actual_axioms':74,'qualified_generic_axioms':3,'new_native_premises':0,'review_includes_fresh_Lean_compilation':False,'root_and_formal_fresh_compilation_reproductions_separate':True,'complete_ten_orbit_transport_claim':False,'actual_no_FLAG_five_claim':False,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'actual_histogram_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items()if k!='reviewed_formal_source_hashes'},indent=2))
if __name__=='__main__':main()
