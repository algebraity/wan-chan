"""Agent2 independent full actual-matrix, Cartan and support audit; no primary import."""
from pathlib import Path
from itertools import product,combinations
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
sp=importlib.util.spec_from_file_location('M',HERE.parent/'semisimple_minimal12_rank7_common_remainder_span18/analytic_independent_audit.py');M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();pd='0667a135a318881d35d4f1f2545b75f187550868dd6ce4ecd5ed137f78f617a3';ps='a267cdefdc7fd06a226556dce5b5984a5def3969400ce06258d23190a0717694';assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps;d=json.loads((HERE/'data.json').read_text())
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 mats=[M.lin(M.BS,u)for u in range(256)];bc=[[sum(M.tr(M.mul(M.mul(a,b)^M.mul(b,a),c))<<k for k,c in enumerate(M.BS))for b in M.BS]for a in M.BS];rows=[]
 for x in range(256):
  rr=[]
  for j in range(8):
   q=0
   for i in range(8):
    if x>>i&1:q^=bc[i][j]
   rr.append(q)
  rows.append(rr)
 rank=lambda bs:len(M.span(bs)).bit_length()-1
 ranks=list(map(rank,rows));rad={x:{w for w in range(256)if all(not M.dot(q,w)for q in rows[x])}for x in range(1,256)};sem={x for x in rad if ranks[x]==4 and M.mul(mats[x],mats[x])==mats[x]};recs=d['all28_actual_SEM_records'];assert len(recs)==28 and{r['SEM_input']for r in recs}==sem
 ct={'regular':0,'FLAG':0,'Cartan':0};pc=cc=mc=0
 for r in recs:
  x=r['SEM_input'];W=rad[x];wb=r['W_basis'];assert M.span(wb)==W;co={M.lin(wb,u):u for u in range(16)};xc=co[x];ys={y for y in W-{0,x}if ranks[y]==4};pr=r['all9_rank4_point_records'];assert len(pr)==9 and{p['point_y']for p in pr}==ys
  assert len({frozenset(M.span(rows[y]))for y in ys})==9
  for p in pr:
   y=p['point_y'];flag=not M.mul(mats[y],mats[y]);assert p['type']==('FLAG'if flag else'SEM')and p['paired_point_z']==x^y and p['paired_point_rank']==ranks[x^y]==(6 if flag else 4)
   assert M.span(p['W_y_basis'])==rad[y]and M.span(p['Ann_W_y_basis'])==M.span(rows[y]);pc+=1
  cart=r['all6_ordered_Cartan_pair_records'];expected={(y,x^y)for y in ys if M.mul(mats[y],mats[y])};assert len(cart)==6 and{(p['point_y'],p['point_z'])for p in cart}==expected
  for p in cart:
   y,z=p['point_y'],p['point_z'];Ny,Nz=M.span(rows[y]),M.span(rows[z]);union={a^b for a,b in product(Ny,Nz)};assert len(union)==64 and len(rad[y]&rad[z])==4 and y in rad[z]and z in rad[y]and x in rad[y]&rad[z]
   assert M.mul(mats[y],mats[z])==M.mul(mats[z],mats[y]);assert M.span(p['common_radical_basis'])==rad[y]&rad[z]and M.span(p['W_z_basis'])==rad[z]
   assert M.span(p['Ann_W_y_basis'])==Ny and M.span(p['Ann_W_z_basis'])==Nz and len(p['six_independent_union_covectors'])==6 and M.span(p['six_independent_union_covectors'])==union
   rr=[sum(M.dot(a,w)<<j for j,w in enumerate(p['W_z_basis']))for a in p['Ann_W_y_basis']];assert rr==p['Ann_W_y_restriction_to_W_z']and rank(rr)==2;cc+=1
  normals={n for n in range(1,16)if M.dot(n,xc)};an={n for n in range(1,16)if not M.dot(n,xc)};planes={tuple(sorted(M.span([a,b])-{0}))for a,b in combinations(an,2)};modes=r['all56_rank2_source_mode_choices'];assert len(modes)==56 and{(p['outside_H_normal_W4'],tuple(p['active_plane_nonzero_W4']))for p in modes}==set(product(normals,planes))
  for p in modes:
   H={w for w in W if not M.dot(p['outside_H_normal_W4'],co[w])};K={w for w in W if all(not M.dot(a,co[w])for a in p['active_plane_nonzero_W4'])};yy=(H&K)-{0};assert yy=={p['kernel_point_y']};y=p['kernel_point_y']
   if ranks[y]==6:reason='FOUR_REMAINDER_TERMS_BELOW_RANK6';ct['regular']+=1
   elif ranks[x^y]==6:reason='PAIRED_POINT_FLOORS_SUM10_ABOVE9';ct['FLAG']+=1
   else:reason='SEM_CARTAN_RANK2_SIDE';ct['Cartan']+=1
   assert p['classification']==reason;mc+=1
 assert(pc,cc,mc)==(252,168,1568)and ct=={'regular':560,'FLAG':336,'Cartan':672}
 for p in d['all_active_rank_refinements_8_to13']:
  k=p['selected_point_weight'];before=[[a,c]for a,c in product([2,3],repeat=2)if a+c<=k-4];after=before if k==8 else[[2,3],[3,2]]if k==9 else[[3,3]];assert p['defect_allowed_active_ranks']==before and p['after_rank_and_shared_tight_support_refinements']==after
 assert d['all_near5_full_active_rank_pairs']==[[a,c]for a,c in product([4,5],repeat=2)if a+c-5<=4]and d['forced_G5_full_ranks_A_C']==[4,5]
 ds=d['all2_full_support_delta_cases'];assert len(ds)==2 and{p['outside_C_line_delta_y']for p in ds}=={0,1}
 for p in ds:
  e=p['outside_C_line_delta_y'];X=p['point_x_rows'];Y=p['point_y_rows'];Z=p['point_z_rows'];assert all(len(v)==18 for rs in[X,Y,Z]for v in rs)
  assert X==[[1]*5+[0]*13,[0]*5+[1]*9+[0]*4,[1]*5+[0]*13]and Y==[[0]*14+[1]*4,[0]*5+[1]*5+[0]*8,[e]*5+[1]*5+[0]*8]
  assert Z==[[a^b for a,b in zip(xx,yy)]for xx,yy in zip(X,Y)]and list(map(sum,Y))==[4,5,5+5*e]and list(map(sum,Z))==[9,4,10-5*e]
 out={'status':'AGENT2_INDEPENDENT_BALANCED_SEM13_POINT9_OBSTRUCTION_PASS','primary_data_sha256':pd,'primary_source_sha256':ps,'audit_source_sha256':sha(Path(__file__)),'actual_rank4_point_images':pc,'ordered_Cartan_pairs':cc,'complete_rank2_source_modes':mc,'source_mode_counts':ct,'delta_support_cases':2,'uses_new_SEM12_point6':False,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
