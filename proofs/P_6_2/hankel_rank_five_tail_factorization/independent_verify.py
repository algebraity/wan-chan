"""Native actual quotient-coordinate and gate-count corroboration."""
from pathlib import Path
import datetime,hashlib,itertools,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(ROOT/'code/P_6_2'))
from encode import encode

def base(k):return (0,k) if k<=5 else (5,k-5)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def andclauses(x,y,z):return [[not z,x],[not z,y],[z,not x,not y]]
def xorclauses(x,y,z):return [[x,y,not z],[x,not y,z],[not x,y,z],[not x,not y,not z]]
start=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic()
bases=[base(k) for k in range(11)];nonbases=[(i,j) for i in range(1,5) for j in range(6)]+[(5,0)];assert len(set(bases))==11 and len(set(nonbases))==25;assert set(bases).isdisjoint(nonbases);assert set(bases+nonbases)==set(itertools.product(range(6),repeat=2));assert all(i+j==k and 0<=i<6 and 0<=j<6 for k,(i,j) in enumerate(bases))
Q=[]
for i,j in nonbases:
 a,b=base(i+j);Q.append([(int((x,y)==(i,j))+int((x,y)==(a,b)))%2 for x,y in itertools.product(range(6),repeat=2)])
assert [[row[6*i+j] for i,j in nonbases] for row in Q]==[[int(a==b) for b in range(25)] for a in range(25)]
for row in Q:
 for k in range(11):assert sum(row[6*i+j]*int(i+j==k) for i,j in itertools.product(range(6),repeat=2))%2==0
wedge_checks=0
for i,j in itertools.combinations(range(6),2):
 involved=[nonbases.index(pair) for pair in [(i,j),(j,i)] if pair in nonbases]
 for a,b in itertools.product(range(6),repeat=2):assert sum(Q[r][6*a+b] for r in involved)%2==(int((a,b)==(i,j))+int((a,b)==(j,i)))%2;wedge_checks+=1
for p in [1,32,63]:
 for i,j in nonbases:
  a,b=base(i+j);assert (((p>>i)&1)*((p>>j)&1)+((p>>a)&1)*((p>>b)&1))%2==0
cnf,factors,gates=encode(6,16,retain_gates=True);assert cnf.primary_variables==368
for s,i,j in itertools.product(range(16),range(6),range(6)):
 assert gates[36*s+6*i+j]==(factors[0][s][i],factors[1][s][j],369+36*s+6*i+j,'and')
for x,y,z in itertools.product([False,True],repeat=3):
 assert all(any(c) for c in andclauses(x,y,z))==(z==(x and y));assert all(any(c) for c in xorclauses(x,y,z))==(z==(x!=y))
for vals in itertools.product([False,True],repeat=7):
 a,b,*terms=vals;previous=a!=b
 for term in terms[:4]:previous=previous!=term
 assert (previous==terms[4])==((a!=b)==(sum(terms)%2==1))
entries=25*13;factors_count=25*5+5*13;products=entries*5;states=entries*5;clauses=products*3+states*4+entries*2;variables=factors_count+products+states;literals=products*7+states*12+entries*4;assert (variables,clauses,literals)==(3440,12025,32175)
out={'status':'NATIVE_ACTUAL_QUOTIENT_COORDINATES_AND_GATE_COUNTS_PASSED','started_utc':start,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'reviewer_sha256':sha(Path(__file__)),'baseline_encoder_sha256':sha(ROOT/'code/P_6_2/encode.py'),'actual_base_pairs':[list(p) for p in bases],'actual_nonbase_pairs':[list(p) for p in nonbases],'nonbase_identity_entries':625,'actual_degree_basis_annihilations':275,'wedge_linear_image_entries':wedge_checks,'prefix_quotient_zero_entries':75,'actual_baseline_pair_gate_bindings':576,'boolean_gate_assignments':16,'seven_bit_parity_assignments':128,'field_format':[25,13],'rank_factor_format':[[25,5],[5,13]],'fresh_variables':variables,'clauses':clauses,'signed_literals':literals,'scope':'Actual coordinates, quotient row independence, Hankel basis annihilation, wedge linear-image equality, unchanged baseline pair-gate indexing and stated five-XOR/equality convention only. No generic rank theorem or concrete emitted packet approval.'}
(HERE/'agent4_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
