"""Separate literal matrix and complete activity audit; imports no subject code."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import hashlib,json,time

H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FROZEN={'verify.py':'f7ec75860194299e741bb964d1a8bb1569fed6cd82d9a29c8e850f78428a58c4','README.md':'29d978ed9c829e047866a1f00d4564a22ad238497e4db5a6c3ed9e09e4eb7c6a','data.json':'075535e711125b85a68af548f6c8231ad3dfd2545d364cccfac7f952dcf487ae','verification.json':'545904441e5eaf97c118ea1f985599bd9b19e7c13ab7a09887a0f49bd49c79dd'}
U=[1<<i for i in range(8)];W=[128,64,4,1];N=[32,16,8,2];X=64
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def lin(bs,v):return xor(b for j,b in enumerate(bs)if v>>j&1)
def span(bs):return{lin(bs,w)for w in range(1<<len(bs))}
def rank(rows):
 piv={}
 for v in rows:
  while v:
   p=(v&-v).bit_length()-1
   if p in piv:v^=piv[p]
   else:piv[p]=v;break
 return len(piv)
def descending(space,start=()):
 bs=list(start)
 for v in sorted(space,reverse=True):
  if rank(bs+[v])>len(bs):bs.append(v)
 assert span(bs)==set(space)
 return bs
def mul(a,b):return tuple(sum(a[3*i+k]*b[3*k+j]for k in range(3))%2 for i in range(3)for j in range(3))
B=[tuple(int((i,j)==p)for i in range(3)for j in range(3))for p in[(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]]+[tuple([1,0,0,0,1,0,0,0,0]),tuple([0,0,0,0,1,0,0,0,1])]
M=[tuple(xor(B[j][k]for j in range(8)if v>>j&1)for k in range(9))for v in range(256)]
def coord(m):
 assert m[0]^m[4]^m[8]==0
 return sum(m[p]<<j for j,p in enumerate([1,2,3,5,6,7,0,8]))
def comm(a,b):return tuple(x^y for x,y in zip(mul(a,b),mul(b,a)))
def trace(a,b):return sum(mul(a,b)[k]for k in[0,4,8])%2
UNIT=[[sum(trace(comm(M[a],M[b]),M[c])<<k for k,c in enumerate(U))for b in U]for a in U]
def tau(a,b,c):return dot(xor(UNIT[i][j]for i in range(8)if a>>i&1 for j in range(8)if b>>j&1),c)
def actual_rows(a,bs,cs):return[sum(tau(a,b,c)<<j for j,c in enumerate(cs))for b in bs]
def det2(m):return(m[0]*m[3])^(m[1]*m[2])
def verify_minor(rows,rec,r):
 ri=rec['original_middle_N_basis_row_indices'];ci=rec['original_third_N_basis_column_indices']
 assert len(ri)==len(ci)==r and len(set(ri))==len(set(ci))==r
 assert all(0<=j<4 for j in ri+ci)
 literal=[rows[j]for j in ri];square=[sum((v>>j&1)<<k for k,j in enumerate(ci))for v in literal]
 assert literal==rec['literal_full_rows']and square==rec['literal_square_rows']and rank(square)==r and rec['determinant_F2']==1
def main():
 tick=time.monotonic();own=sha(__file__);pins={}
 for p,h in FROZEN.items():assert sha(H/p)==h;pins[str((H/p).relative_to(ROOT))]=h
 d=json.loads((H/'data.json').read_text());primary=json.loads((H/'verification.json').read_text())
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h;pins[p]=h
 assert d['negative_mathematical_predecessors']==[]and not d['imported_negative_core_or_main_called']
 assert primary['source_sha256']==FROZEN['verify.py']and primary['data_sha256']==FROZEN['data.json']and primary['mathematical_specification_sha256']==FROZEN['README.md']
 assert all(coord(M[v])==v for v in range(256));ws=span(W);ns=span(N)
 assert len(ws)==len(ns)==16 and ws&ns=={0}
 assert ws=={v for v in range(256)if all(not dot(v,n)for n in N)}
 assert ns=={v for v in range(256)if all(not dot(v,w)for w in W)}
 assert{v for v in range(256)if all(not tau(X,v,c)for c in U)}==ws
 NB=d['actual_offblock_N_input_basis'];assert NB==list(reversed(N))
 records={r['actual_physical_W_point']:r for r in d['all16_actual_W_Mat2_block_rank_calibrations']};assert set(records)==ws
 actual_ranks={};minors=commchecks=coeffchecks=0;block_census=Counter()
 for w in sorted(ws,reverse=True):
  m=M[w];a=(m[0],m[1],m[3],m[4]);adj=(a[3],a[1],a[2],a[0]);code=sum(v<<j for j,v in enumerate(a));adcode=sum(v<<j for j,v in enumerate(adj))
  assert not any(m[j]for j in[2,5,6,7])and m[8]==m[0]^m[4]
  rows=actual_rows(w,NB,NB);r=rank(rows);ra=rank([a[0]|a[1]<<1,a[2]|a[3]<<1]);actual_ranks[w]=r;block_census[r]+=1
  rec=records[w]
  assert rec['Mat2_code']==code and rec['actual_adjugate_Mat2_code']==adcode
  assert rec['full_trace_zero_3x3_matrix']==list(m)and rec['Mat2_trace']==a[0]^a[3]and rec['Mat2_determinant']==det2(a)
  assert rec['Mat2_rank']==ra and rec['all4_actual_N_by_N_matrix_rows']==rows and rec['actual_N_by_N_rank']==r==2*ra
  assert r in([0]if w==0 else[2,4])
  if r:verify_minor(rows,rec['positive_literal_rank_minor'],r);minors+=1
  else:assert rec['positive_literal_rank_minor']is None
  ap=(a[0]^1,a[1],a[2],a[3]^1);assert det2(ap)==det2(a)^a[0]^a[3]^1
  for n in ns:
   v=(M[n][2],M[n][5]);rr=(M[n][6],M[n][7])
   av=(adj[0]*v[0]^adj[1]*v[1],adj[2]*v[0]^adj[3]*v[1]);wa=(rr[0]*adj[0]^rr[1]*adj[2],rr[0]*adj[1]^rr[1]*adj[3])
   expect=(0,0,av[0],0,0,av[1],wa[0],wa[1],0);assert comm(m,M[n])==expect;commchecks+=1
   for z in ns:
    vp=(M[z][2],M[z][5]);rp=(M[z][6],M[z][7]);expected=rp[0]*av[0]^rp[1]*av[1]^rr[0]*(adj[0]*vp[0]^adj[1]*vp[1])^rr[1]*(adj[2]*vp[0]^adj[3]*vp[1])
    assert tau(w,n,z)==expected;coeffchecks+=1
 assert actual_ranks[X]==4 and(commchecks,coeffchecks)==(256,4096)
 for a,b in product(range(16),repeat=2):
  adj=lambda v:((v>>3&1)|(v>>1&1)<<1|(v>>2&1)<<2|(v&1)<<3)
  assert adj(a^b)==adj(a)^adj(b)and adj(adj(a))==a
 # Enumerate all E physically by two complements, rather than the primary hyperplane-word order.
 spaces={frozenset(span([X,a,b]))for a,b in combinations(sorted(ws-{0,X},reverse=True),2)if rank([X,a,b])==3};assert len(spaces)==7
 Es=d['all7_physical_E3_and_invertibility_parity_interfaces'];by_E={};rank_sums=Counter();independent_patterns=set()
 def coords(bs,v):return next(w for w in range(1<<len(bs))if lin(bs,w)==v)
 def form_signature(bs,f):return sum(dot(f,coords(bs,v))<<v for v in span(bs))
 for rec in Es:
  eb=rec['physical_E3_basis_with_x_first'];space=frozenset(span(eb));assert space in spaces and len(eb)==3 and eb[0]==X and space not in by_E;by_E[space]=rec
  basis=descending(space,[X]);ranks=[actual_ranks[lin(eb,w)]for w in range(8)];rs=sum(ranks);rank_sums[rs]+=1
  assert ranks==rec['all8_actual_point_ranks_in_E_basis']and rs==rec['actual_seven_point_rank_sum']and rs>=18
  assert rec['all7_nonzero_physical_E_points']==[lin(eb,v)for v in range(1,8)]
  trzero={v for v in space if M[v][0]^M[v][4]==0};assert span(rec['physical_tracezero_subspace_basis'])==trzero and len(trzero)>=4
  a=rec['chosen_tracezero_non_I_point_D'];b=rec['other_pair_point_D_plus_I'];assert a in trzero-{0,X}and b==a^X
  determinant=lambda v:det2((M[v][0],M[v][1],M[v][3],M[v][4]))
  assert rec['determinant_D']==determinant(a)and rec['determinant_D_plus_I']==determinant(b)and determinant(a)^determinant(b)==1
  inv={v for v in space if determinant(v)};assert set(rec['all_nonzero_invertible_E_points'])==inv and len(inv)>=2 and X in inv
  assert rec['extra_invertible_point_distinct_from_I']in inv-{X}
  S=span(rec['corresponding_full_first_annihilator_S5_basis']);assert len(S)==32 and ns<=S and S=={v for v in range(256)if all(not dot(v,u)for u in basis)}
  assert rec['parity_strengthened_required_activity_sum']==rs+4 and rec['complete_ordered_original_activity_controls']==1024
  for forms in product([7,5,3,1],repeat=5):
   weights=[sum(dot(f,v)for f in forms)for v in range(8)];L=xor(forms)
   assert sum(weights)==20 and dot(L,1)==1 and sum(dot(L,v)for v in range(8))==4
   assert all((weights[v]&1)==dot(L,v)for v in range(8))and rs+4>20
   assert any(weights[v]<actual_ranks[lin(basis,v)]for v in range(1,8))
   independent_patterns.add((space,tuple(form_signature(basis,f)for f in forms)))
 assert set(by_E)==spaces and len(independent_patterns)==7168
 published=set();failures=Counter();point_witness_checks=0
 for rec in d['all7168_ordered_original_five_active_first_form_controls']:
  er=Es[rec['actual_E3_index']];eb=er['physical_E3_basis_with_x_first'];space=frozenset(span(eb));forms=rec['original_five_labeled_first_form_words']
  assert len(forms)==5 and all(f in[1,3,5,7]for f in forms)and rec['original_source_active_slot_labels']==list(range(5))
  key=space,tuple(form_signature(eb,f)for f in forms);assert key in independent_patterns and key not in published;published.add(key)
  w=rec['literal_failure_E_point_word'];v=lin(eb,w);weights=[sum(dot(f,j)for f in forms)for j in range(8)];r=actual_ranks[v]
  assert rec['sum_first_form_word']==xor(forms)and rec['all8_integer_activity_weights']==weights and rec['literal_failure_physical_point']==v
  assert 1<=w<8 and rec['original_active_term_count_at_witness']==weights[w]<r==rec['actual_N_by_N_rank']
  verify_minor(actual_rows(v,NB,NB),rec['positive_actual_rank_minor'],r);point_witness_checks+=1;failures[str(weights[w])+'<'+str(r)]+=1
 assert published==independent_patterns and dict(failures)==d['exact_activity_failure_count_census']
 # Full physical input maps and inverse-dual covector maps; no GL3 list or primary routine reused.
 centers={x for x in range(1,256)if mul(M[x],M[x])==M[x]and rank(actual_rows(x,U,U))==4};transported=set();tc=dc=bc=ec=0
 for tr in d['all28_actual_simultaneous_input_inverse_and_full_covector_transports']:
  x=tr['actual_semisimple_center'];assert x in centers and x not in transported;transported.add(x)
  images=tr['full_input_images_to_canonical'];back=tr['full_inverse_input_images_from_canonical'];dual=tr['full_original_covector_images_to_canonical']
  assert len(images)==len(back)==len(dual)==8 and rank(images)==rank(back)==rank(dual)==8 and lin(images,x)==X
  assert all(lin(back,lin(images,v))==lin(images,lin(back,v))==v for v in range(256))
  wx=tr['transported_physical_W_basis'];nx=tr['transported_offblock_input_N_basis'];assert wx==[lin(back,w)for w in d['actual_W_input_basis']]and nx==[lin(back,n)for n in NB]
  assert span(wx)=={v for v in range(256)if all(not tau(x,v,a)for a in U)}and span(wx)&span(nx)=={0}
  assert all(comm(M[x],M[n])==M[n]for n in nx)
  for i,j,k in product(range(8),repeat=3):assert tau(images[i],images[j],images[k])==tau(U[i],U[j],U[k]);tc+=1
  for c,i in product(range(256),range(8)):assert dot(lin(dual,c),images[i])==dot(c,U[i]);dc+=1
  for w in ws:
   physical=lin(back,w);assert actual_rows(physical,nx,nx)==actual_rows(w,NB,NB);bc+=16
  for er,eb in zip(Es,tr['all7_transported_E3_physical_bases']):
   assert len(eb)==3 and x in span(eb)and span(eb)<=span(wx)
   for v in range(1,8):assert lin(images,lin(eb,v))==lin(er['physical_E3_basis_with_x_first'],v);ec+=1
 assert transported==centers and len(centers)==28 and(tc,dc,bc,ec)==(14336,57344,7168,1372)
 sym=0
 for perm in permutations(range(3)):
  for args in product(U,repeat=3):assert tau(*args)==tau(*(args[p]for p in perm));sym+=1
 assert sym==3072
 app=d['same_original_factor_application'];assert app['every_original_nonzero_P_word_retained']==list(range(1,32))and app['original_C_G_annihilate_physical_N_is_a_required_hypothesis']and app['H9_prefix_independent_readout_not_assumed_or_proved_here']
 assert not d['unrestricted_five_term_or_intrinsic_rank10_claim']and not d['H9_or_whole_mu1_or_global_exclusion_claim']and not d['extension_field_rank_claim']and not d['production_admitted']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='SEPARATE_BINARY_E3_NN_FIVE_ORIGINAL_SOURCE_ACTIVE_PARITY_OBSTRUCTION_REVIEW_PASS',audit_source_sha256=own,subject_hashes=FROZEN,authenticated_frozen_file_pins=len(pins),subject_code_or_helper_imported=False,self_contained_explicit_3x3_matrix_trace_implementation=True,all16_W_Mat2_block_ranks_checked=True,actual_block_rank_census=dict(block_census),all256_block_commutator_identities=commchecks,actual_offblock_coefficients=coeffchecks,all256_adjugate_linearity_checks=True,all7_physical_E_spaces_independently_enumerated=True,seven_point_rank_sum_census=dict(rank_sums),positive_W_point_minors=minors,all7168_ordered_original_activity_patterns_bijectively_compared=True,all7168_published_positive_failure_minors_checked=point_witness_checks,activity_failure_count_census=dict(failures),exact_integer_total_activity=20,parity_required_total_at_least=22,all_original_zero_repeated_opposite_factors_and_repeated_first_forms_retained=True,all28_actual_centers_and_full_input_inverse_covector_maps_checked=True,trace_transport_coefficients=tc,full_original_dual_pairings=dc,transported_N_coefficients=bc,transported_E_points=ec,whole_mode_symmetry_coefficients=sym,same_original_application_requires_S5_contains_N_and_CG_kills_N=True,all31_original_nonzero_P_words_retained=True,no_unrestricted_five_term_or_intrinsic_rank10_claim=True,no_H9_mu1_global_or_extension_field_claim=True,ordinary_replay_not_reexecuted=True,no_primary_exporter_verifier_compiler_or_solver_run=True,all_frozen_subject_bytes_preserved=True,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
