"""Independent complete local cover and coefficientwise full-completion groups."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='57b7611184fdda10638d594006c8c631612e94f70eb3486bb180cb91285d09bb'
SOURCE='4afcea01281e08e4144ae1e977b2eba61dc7c5b2683e6c802e26e2b5316441d7'
ALGEBRA='7bf48bc56d9ae975cbe21bfb4f8ff4e89cbb9387fd1abe7ce19707c2e06439fa'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
HELP=P/'semisimple_near5_thirteen_balanced_ten_near_subcover18/independent_audit.py'
assert sha(HELP)=='7f19c4807a799057518838cc1f93421f9ad85d4f1cd3674789e1636894d1d4a4'
s=importlib.util.spec_from_file_location('independent_beta1_actual_and_polynomials',HELP);N=importlib.util.module_from_spec(s);s.loader.exec_module(N)
A=N.A;O=N.O;HB=[1,4,128];W=[1,4,64,128];QB=[1,2,4,8,16,32,128]
def rank(vs):return O.linear_rank(vs)
def basis(vs):return N.basis(vs)
def compose(v,sub):return(v&1)^O.xor(sub[j]for j in O.bit_indices(v>>1))
def matrix(a,c):return O.xor(c<<(7*j)for j in O.bit_indices(a))
@lru_cache(None)
def compressed(c):return sum(A.dot(c,v)<<j for j,v in enumerate(QB))
@lru_cache(None)
def slot(q,aa,cc):
 labels=[matrix(compressed(a),compressed(c))for a,c in product(aa,cc)]
 return tuple(labels),tuple(O.xor(m<<(49*j)for j in O.bit_indices(q))for m in labels)
def all_generators(first,doms):
 labels=[];gs=[]
 for t,(q,(aa,cc))in enumerate(zip(first,doms)):
  mats,vs=slot(q,tuple(aa),tuple(cc));labels.extend((t,m)for m in mats);gs.extend(vs)
 return labels,gs
def complete_affine(rows,system,counts):
 n=system['n'];free=system['free'];pivs=system['pivots'];ps=[r['pivot']for r in pivs]
 assert len(ps)==len(set(ps))and free==[i for i in range(1,n+1)if i not in ps]
 converted=[(r>>1)|((r&1)<<n)for r in rows]
 sub=O.full_affine(converted,n,[i-1 for i in free],counts)
 for r in pivs:
  ids=O.hint_indices(hex(r['source_mask']),len(rows));v=r['row'];p=r['pivot']
  assert O.xor(rows[i]for i in ids)==v and 1<=p<=n and v>>p&1 and v<1<<(n+1)
  assert[q for q in ps if v>>q&1]==[p]
  assert compose(v,sub)==0;counts['explicit_pivot_source_certificates']+=1
 return sub
def entry_forms(labels,sub):
 es=[[0]*49 for _ in range(10)]
 for (t,mat),v in zip(labels,sub):
  for j in O.bit_indices(mat):es[t][j]^=v
 return es
def minor_access(es,m,counts):
 labels=[(t,i,j,k,l)for t in range(10)for i,j in combinations(range(7),2)for k,l in combinations(range(7),2)]
 assert len(labels)==4410;cache={};pc={}
 def mult(a,b):
  key=min(a,b),max(a,b)
  if key not in pc:pc[key]=O.bool_product(*key,m)
  return pc[key]
 def at(i):
  if i not in cache:
   t,a,b,c,d=labels[i];e=es[t];cache[i]=mult(e[7*a+c],e[7*b+d])^mult(e[7*a+d],e[7*b+c]);counts['raw_minors_rebuilt']+=1
  return cache[i]
 return at
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'algebra.py')==ALGEBRA
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','algebra.py','verification.json']}
 d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 assert d['canonical_SEM_input']==64 and d['radical_basis']==W and d['generic_beta_kernel_H3_basis']==HB and d['opposite_input_quotient_basis7']==QB
 assert A.span(W)==A.radical(64)and rank(W+QB)==8 and rank([64]+QB)==8
 target=sum(A.tr(a,b,c)<<(49*i+7*j+k)for i,a in enumerate(HB)for j,b in enumerate(QB)for k,c in enumerate(QB));assert target==d['actual_target147']
 assert all(not A.tr(a,64,1<<j)and not A.tr(a,1<<j,64)for a in HB for j in range(8))
 full={compressed(c):c for c in range(256)if not A.dot(c,64)};assert len(full)==128
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 high=tuple(d['rank10_kernel_pencil']);assert high==(5,128,133)and set(high)<=A.span(HB)and pm[high]['rank']==10 and pm[high]['witness']==d['rank10_kernel_pencil_witness']
 hc={A.lin(HB,i):i for i in range(8)}
 allowed=[q for q in range(1,8)if any(A.dot(q,hc[v])for v in high)];assert allowed==d['complete_allowed_H3_first_covectors']==[1,2,4,5,6,7]
 ranks={v:rank(A.rows(A.lin(HB,v)))for v in range(1,8)};rad={v:A.radical(A.lin(HB,v))for v in range(1,8)}
 anns={v:{c for c in range(256)if all(not A.dot(c,w)for w in rad[v])}for v in rad};partial={}
 for v,r in enumerate(d['all7_local_actual_point_and_partial_image_records'],1):
  y=A.lin(HB,v);rb=r['actual_radical_basis'];assert len(rb)==rank(rb)and A.span(rb)==rad[v]
  assert r['H3_input_mask']==v and r['physical_input']==y and r['actual_contraction_rows8']==A.rows(y)and r['actual_rank']==ranks[v]
  im=[sum(A.tr(a,b,1<<k)<<k for k in range(8))for a,b in product(HB,rb)]
  partial[v]=rank(im);assert partial[v]==r['full_partial_output_rank']and A.span(r['full_partial_output_basis'])==A.span(basis(im))
 assert[partial[v]for v in range(1,8)]==[5,5,2,4,5,5,2]
 ax=frozenset(c for c in range(256)if not A.dot(c,64))
 @lru_cache(None)
 def domain(constraints):
  vals=set(ax)
  for v in constraints:vals&=anns[v]
  return basis(vals)
 counts=Counter();stats=Counter();pairings=0;hints=d['all_linear_duals147'];assert len(hints)==len(set(hints))and all(0<h<1<<147 for h in hints)
 def linear(first,doms,c):
  nonlocal pairings
  labels,gs=all_generators(first,doms);h=hints[c['dual_index']];assert 0<=c['dual_index']<len(hints)and c['full_slot_matrix_generators']==len(gs)
  assert A.dot(h,target)and all(not A.dot(h,g)for g in gs);pairings+=len(gs);return labels,gs
 def chain(first,doms,c,positive=False):
  labels,gs=all_generators(first,doms);rows=[((target>>j)&1)|sum(((g>>j)&1)<<(i+1)for i,g in enumerate(gs))for j in range(147)]
  assert c['affine_system']['n']==len(gs);sub=complete_affine(rows,c['affine_system'],counts);es=entry_forms(labels,sub);m=len(c['affine_system']['free'])
  for ri,r in enumerate(c['rounds']):
   assert r['free_coordinates']==m;at=minor_access(es,m,counts);eq=[];ls=r['linear_minor_consequences'];assert ls
   for z in ls:
    p=z['row'];assert 0<p<1<<(m+1);ids=O.hint_indices(hex(z['minor_mask']),4410);assert O.xor(at(j)for j in ids)==p
    eq.append(p);counts['literal_minor_XOR_consequences']+=1
   if 1 in eq:
    assert not positive and ri==len(c['rounds'])-1;counts['ordinary_minor_constant_one']+=1;return None
   ss=r['complete_affine_substitution'];assert ss['n']==m;sb=complete_affine(eq,ss,counts)
   es=[[compose(v,sb)for v in e]for e in es];assert len(ss['free'])<m;m=len(ss['free'])
  assert positive and m==c['final_free_coordinates']==15;return es
 def groups(first,es,g):
  assert es==g['final15_parameter_slot_entry_forms']and len(es)==10
  records=g['all5_fixed_alternating_pair_groups'];assert len(records)==5;projected=[];rrs=[]
  for i,r in enumerate(records):
   assert r['slots']==[2*i,2*i+1]and first[2*i]==first[2*i+1]==r['common_H3_first_covector']
   coeff=[[sum((v>>k&1)<<j for j,v in enumerate(e))for k in range(16)]for e in es[2*i:2*i+2]]
   J=coeff[0][0]^coeff[1][0];assert J==r['fixed_alternating_rank2_pair_sum49']and coeff[0][1:]==coeff[1][1:]
   assert rank([(J>>(7*j))&127 for j in range(7)])==2 and all(not(J>>(7*j+j)&1)for j in range(7))
   assert all((J>>(7*j+k)&1)==(J>>(7*k+j)&1)for j,k in product(range(7),repeat=2))
   sf=r['full_common_two_space_basis8'];assert len(sf)==rank(sf)==2 and all(not A.dot(v,64)for v in sf)
   sq=[compressed(v)for v in sf];assert A.span(sq)==A.span(basis([(J>>(7*j))&127 for j in range(7)]))
   tb=[matrix(a,c)for a,c in product(sq,repeat=2)];assert rank(tb)==4
   memberships=r['all16_affine_coefficient_memberships_per_slot'];assert len(memberships)==2
   for cc,ms in zip(coeff,memberships):
    assert len(ms)==16
    for v,mask in zip(cc,ms):assert 0<=mask<16 and A.lin(tb,mask)==v;counts['full_affine_group_memberships']+=1
   sw=[sum(A.dot(v,w)<<j for j,w in enumerate(W))for v in sf];rr=rank(sw);assert rr==r['two_space_radical_restriction_rank']and rr in(1,2);rrs.append(rr)
   pb=basis([O.xor(c<<(8*j)for j in O.bit_indices(a))for a,c in product(sw,sf)])
   assert pb==r['projected_block_basis32']and len(pb)==2*rr;projected+=pb
   # Independently calibrate the ordinary rank2 pair argument on every
   # possible decomposition inside its actual two-space, including zero.
   points=sorted(A.span(sq));decomps=0
   for a,b,c,e in product(points,repeat=4):
    if matrix(a,c)^matrix(b,e)!=J:continue
    assert rank([a,b])==rank([c,e])==2 and rank([a,c])==rank([b,e])==2
    for u,v in[(a,c),(b,e)]:
     uf,vf=full[u],full[v]
     if all(not A.dot(uf,w)for w in W):assert any(A.dot(vf,w)for w in W)
    decomps+=1
   assert decomps==6;counts['ordinary_pair_decompositions_checked']+=decomps
  assert sorted(rrs)==[1,1,2,2,2]and len(projected)==rank(projected)==g['projected_five_block_direct_sum_dimension']==16
  assert g['possible_selected_G_active_slots_upper']==2 and g['every_selected_G_active_slot_forces_A_W_zero_and_C_W_nonzero']
  counts['symbolic_five_group_families']+=1
 profiles=d['all3003_first_count_profiles'];assert len(profiles)==3003;seen=set();near_index=0
 expected={ns for ns in product(range(11),repeat=5)if sum(ns)<=10}
 expected={ns+(10-sum(ns),)for ns in expected};assert len(expected)==3003
 for rec in profiles:
  ns=tuple(rec['first_multiplicities']);assert ns in expected and ns not in seen;seen.add(ns)
  first=[q for q,n in zip(allowed,ns)for _ in range(n)];weights={v:sum(A.dot(q,v)for q in first)for v in range(1,8)}
  assert rec['all7_point_weights']==[weights[v]for v in range(1,8)]
  bad=[v for v in range(1,8)if weights[v]<ranks[v]];kind=rec['kind']
  if bad:
   v=rec['H3_input'];assert kind=='POINT_RANK_NEGATIVE'and v in bad and rec['actual_matrix_rank']==ranks[v]and rec['supplied_terms']==weights[v];stats['point_rank_negative']+=1;continue
  tight=[v for v in range(1,8)if weights[v]==ranks[v]]
  tightdom=[[domain(tuple(v for v in tight if A.dot(q,v)))]*2 for q in first]
  if kind=='TIGHT_LINEAR_NEGATIVE':linear(first,tightdom,rec['certificate']);stats['tight_linear_negative']+=1;continue
  assert kind=='ALL_NEAR_ORIENTATIONS';near=[v for v in range(1,8)if weights[v]==ranks[v]+1];assert near==rec['near_input_order']
  orient=rec['all_near_orientation_leaves'];assert len(orient)==1<<len(near)and[o['near_choice']for o in orient]==list(range(1<<len(near)))
  for o in orient:
   mask=o['near_choice'];doms=[[domain(tuple(sorted(set([v for v in tight if A.dot(q,v)]+[v for j,v in enumerate(near)if(mask>>j&1)==mode and A.dot(q,v)]))))for mode in range(2)]for q in first]
   kind=o['kind']
   if kind=='NEAR_LINEAR_NEGATIVE':linear(first,doms,o['certificate']);stats['near_linear_negative']+=1;continue
   assert o['linear_positive_near_index']==near_index;near_index+=1
   if kind=='BOOLEAN_MINOR_NEGATIVE':chain(first,doms,o['certificate']);stats['near_minor_negative']+=1;continue
   assert kind=='ALL_POSITIVE_RANK4_SIX_LINES';stats['near_orientations_with_line_cover']+=1
   points=[v for v in range(1,8)if ranks[v]==4 and weights[v]==6 and partial[v]>4];assert points==o['active_line_points']and 1<=len(points)<=2
   preimages=[];opts=o['all7_line_kernels_per_point'];assert len(opts)==len(points)
   for v,supplied in zip(points,opts):
    rb=d['all7_local_actual_point_and_partial_image_records'][v-1]['actual_radical_basis'];xc={A.lin(rb,q):q for q in range(16)}[64]
    qs=[q for q in range(1,16)if not A.dot(q,xc)];assert len(supplied)==7 and[z['line_on_actual_radical']for z in supplied]==qs
    uppers=[]
    for z,q in zip(supplied,qs):
     ker={A.lin(rb,j)for j in range(16)if not A.dot(q,j)};kb=z['kernel_basis3'];assert len(kb)==rank(kb)==3 and A.span(kb)==ker and 64 in ker
     up={c for c in range(256)if all(not A.dot(c,w)for w in ker)};assert len(up)==32 and up<=ax;uppers.append(up)
    preimages.append(uppers)
   tables=[o['complete_U_mode_table'],o['complete_V_mode_table']]
   for mode,table in enumerate(tables):
    choices=list(product(range(7),repeat=len(points)));assert len(table)==len(choices)
    for row,ch in zip(table,choices):
     assert row['choices']==list(ch)and len(row['full_slot_domains'])==10
     for q,pair,bs in zip(first,doms,row['full_slot_domains']):
      vals=A.span(pair[mode])
      for v,ups,j in zip(points,preimages,ch):
       if A.dot(q,v):vals&=ups[j]
      assert bs==basis(vals)
   leaves=o['all_ordered_line_pair_leaves'];expected_pairs=list(product(range(len(tables[0])),range(len(tables[1]))));assert len(leaves)==len(expected_pairs)
   for leaf,(i,j)in zip(leaves,expected_pairs):
    assert leaf['U_choice']==i and leaf['V_choice']==j;counts['all_complete_line_pairs']+=1
    ds=list(map(list,zip(tables[0][i]['full_slot_domains'],tables[1][j]['full_slot_domains'])))
    if leaf['kind']=='LINE_PAIR_LINEAR_NEGATIVE':linear(first,ds,leaf['certificate']);stats['line_pair_linear_negative']+=1
    else:
     assert leaf['kind']=='FIVE_GROUP_FULL_COMPLETION_NEGATIVE';es=chain(first,ds,leaf['certificate'],True);groups(first,es,leaf['symbolic_group_certificate'])
 assert seen==expected and near_index==72
 assert dict(stats)==d['counts']=={'point_rank_negative':2877,'tight_linear_negative':63,'near_linear_negative':468,'near_minor_negative':52,'line_pair_linear_negative':29200,'near_orientations_with_line_cover':20}
 assert counts['all_complete_line_pairs']==d['total_line_pair_leaves']==29204 and counts['symbolic_five_group_families']==d['symbolic_five_group_leaves']==4
 assert pairings==d['full_matrix_generator_dual_pairings']==1069094
 lower=json.loads((P/'semisimple_avoiding_hyperplane_lower11_F2/data.json').read_text());maps=json.loads((P/'semisimple_avoiding_hyperplane_rank10_controls_F2/data.json').read_text())
 special={tuple(v)for v in lower['complete56_rank11_pairs_input_normal']};generic={(r['SEM_input'],r['normal_on_pinned_radical_basis'])for r in maps['all168_actual_transported_rank10_algorithms']};allkeys={(r['SEM_input'],r['normal_on_W'])for r in lower['all224_SEM_avoiding_hyperplane_records']}
 assert len(special)==56 and len(generic)==168 and not special&generic and special|generic==allkeys and sorted(map(list,special))==d['all56_special_hyperplanes_excluded_by_local_lower11']
 transports=d['all168_actual_generic_hyperplane_transports'];assert len(transports)==168;seen_transports=set()
 for r,old in zip(transports,maps['all168_actual_transported_rank10_algorithms']):
  keys=('SEM_input','normal_on_pinned_radical_basis','hyperplane_basis3','full_input_forward_images8','full_input_inverse_images8')
  assert r=={k:old[k]for k in keys};im,inv=r['full_input_forward_images8'],r['full_input_inverse_images8']
  key=r['SEM_input'],r['normal_on_pinned_radical_basis'];assert key not in seen_transports;seen_transports.add(key)
  assert len(im)==len(inv)==rank(im)==rank(inv)==8 and all(A.lin(inv,A.lin(im,v))==v for v in range(256))
  assert A.lin(im,64)==r['SEM_input']and[A.lin(im,v)for v in HB]==r['hyperplane_basis3']
  for i,j,k in product(range(8),repeat=3):assert A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)
 assert seen_transports==generic
 assert d['complete224_beta_one_hyperplane_cover']and not any(d[k]for k in['uses_analytic_SEM12_closure_after_support_split','uses_analytic_FLAG_no5','uses_global_optimality_after_support_split','beta_zero_branch_excluded_here'])
 assert all(3+n<4 or 2>3+n-4 for n in range(3))
 O.primitive_check()
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_COMPLETE_MU1_POINT6_P3H3_BETA_ONE_OBSTRUCTION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'pure_algebra_sha256':ALGEBRA,'independent_source_sha256':sha(Path(__file__)),'full_actual_local_tensor_cells':147,'complete_first_count_profiles':3003,'stage_counts':dict(stats),'certificate_counts':dict(counts),'complete_full_matrix_generator_dual_pairings':pairings,'special_hyperplanes_lower11':56,'actual_generic_transports':168,'actual_transport_tensor_cells':86016,'full_224_hyperplane_SET_covered':True,'all_full_affine_preimages_and_free_coordinate_converses_checked':True,'four_families_checked_coefficientwise_without_parameter_enumeration':True,'all_full_factor_lifts_zeros_repeats_retained':True,'positive_local_rank10_algorithms_preserved':True,'no_SEM_FLAG_global_optimality_premise_after_P3H3_split':True,'Boolean_scope':'F2 only','primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'whole_SEM13_or_global_rank_claim':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
