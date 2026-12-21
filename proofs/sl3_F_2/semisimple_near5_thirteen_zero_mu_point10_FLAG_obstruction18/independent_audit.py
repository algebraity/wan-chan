"""Agent4 direct actual matrices and quotient-kernel partition audit.

No subject or predecessor verifier imports. All31 spaces per FLAG plane are
enumerated afresh; retained matrices use independently chosen input bases.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='bbcf4f3ac1804efb18d1cd1d6926add235b73552fcc5e2198cb4b906602e9c74'
SOURCE='7fd668bc247efda562348c827321ca47305076f59ae66df2503c203878386161'
ACTUAL='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
ANCESTORS={
 'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json':'774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57',
 'semisimple_near5_thirteen_zero_mu_point10_domains18/verify.py':'813e2b25194f07511ec2d6addb67029a4d807b60401c78414a70af1cfdd986a7',
 'semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18/data.json':'c6ea7b475c2b4f200446d1c47ae79cbd9666c755544c6e80b95bc96f39ab0d89',
 'semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18/verify.py':'4cdd61956b05414d488401336a18716a7ab3b031997f2a23a2b243383406b3ac'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACTUAL
sp=importlib.util.spec_from_file_location('agent4_actual_FLAG10_partition',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def basis(vs):
 out=[];s={0}
 for v in sorted(vs):
  if v not in s:out.append(v);s|={u^v for u in s}
 return out
def matrix(u,O,L):return [sum(A.tr(u,b,c)<<j for j,c in enumerate(L))for b in O]
def columns(rows):return [sum(((r>>j)&1)<<i for i,r in enumerate(rows))for j in range(4)]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json')
 d=json.loads((HERE/'data.json').read_text())
 assert d['source_sha256']==SOURCE
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 for rel,pin in ANCESTORS.items():assert sha(P/rel)==pin
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 rs=d['all28_actual_SEM_records'];assert len(rs)==28 and {r['SEM_input']for r in rs}==sem
 census=Counter();fresh=Counter();cells=0;iso=0;positive=0;allspaces=0
 for r in rs:
  x=r['SEM_input'];W=r['W_basis'];O=r['middle_input_basis4']
  assert len(W)==len(O)==4 and A.span(W)==A.radical(x) and A.rank(W+O)==8
  ann={c for c in range(256)if all(not A.dot(c,w)for w in W)}
  restriction={sum(A.dot(c,o)<<i for i,o in enumerate(O))for c in ann}
  assert len(ann)==len(restriction)==16;iso+=1
  flag={f for f in A.span(W)-{0,x}if not any(A.mul(A.mat(f),A.mat(f)))}
  planes=r['FLAG_kernel_planes3'];assert len(flag)==len(planes)==3
  assert {p['FLAG_input']for p in planes}==flag
  for pr in planes:
   f,z=pr['FLAG_input'],pr['REG_input'];assert z==x^f
   assert A.rank(A.rows(f))==4 and A.rank(A.rows(z))==6 and A.radical(z)=={0,x,f,z}
   DE=basis(sum(A.tr(e,w,1<<j)<<j for j in range(8))for e in(x,f)for w in W)
   assert len(DE)==2
   ax={c for c in range(256)if not A.dot(c,x)}
   spaces={frozenset(A.span(DE+[c]))for c in ax-A.span(DE)}
   assert len(spaces)==31
   retained={s for s in spaces if all(not A.dot(c,f)for c in s)}
   assert len(retained)==15
   stored=pr['actual_full_CG_domains15'];assert len(stored)==15
   assert {frozenset(A.span(v['full_CG_three_space_basis']))for v in stored}==retained
   # All31 superspaces are checked again using a fresh complement of x in
   # kerS. Addition of x to L cannot affect either actual matrix since
   # x is in both contraction radicals, so no chosen complement is hidden.
   for S in spaces:
    K={v for v in range(256)if all(not A.dot(c,v)for c in S)}
    assert len(S)==8 and len(K)==32 and x in K
    L=[];current={0,x}
    for v in sorted(K):
     if v not in current:L.append(v);current|={u^v for u in current}
    assert len(L)==4 and A.span([x]+L)==K
    mf,mz=matrix(f,O,L),matrix(z,O,L);cf,cz=columns(mf),columns(mz)
    rf,rz,joint=A.rank(cf),A.rank(cz),A.rank(cf+cz);allspaces+=1;cells+=32
    if S in retained:
     assert len(A.span(cf)&A.span(cz))==2
     fresh[rf,rz,joint]+=1
    else:assert rf+rz>5
   for v in stored:
    S=v['full_CG_three_space_basis'];L=v['third_input_basis4']
    assert A.rank(S)==3 and all(not A.dot(c,u)for c,u in product(S,[x,f]))
    assert len(L)==4 and A.rank([x]+L)==5 and all(not A.dot(c,u)for c,u in product(S,L))
    assert f in A.span([x]+L)
    mf,mz=matrix(f,O,L),matrix(z,O,L);assert [mf,mz]==v['matrix_rows4_at_FLAG_REG']
    cf,cz=columns(mf),columns(mz)
    w=v['common_nonzero_column_image_vector'];af=v['FLAG_column_combination'];az=v['REG_column_combination']
    assert 0<w<16 and 0<af<16 and 0<az<16
    assert A.lin(cf,af)==A.lin(cz,az)==w
    assert A.span(cf)&A.span(cz)=={0,w}
    census[A.rank(cf),A.rank(cz),A.rank(cf+cz)]+=1;positive+=1;cells+=32
 assert allspaces==2604 and positive==1260 and iso==28
 assert census==fresh==Counter({(1,3,3):252,(2,3,4):1008})
 expected_census=[{'FLAG_rank':a,'REG_rank':b,'joint_rank':c,'cases':n}for(a,b,c),n in sorted(census.items())]
 assert expected_census==d['image_rank_census']
 # A direct model of F2^5/<P>: delete the pivot coordinate by its unique
 # relation. This is not a chosen representative for an actual B_I map;
 # every actual map with this kernel factors through an injective quotient.
 markers={};assignments=0
 for p in range(1,32):
  bit=p&-p
  bs=[(1<<j)^p if (1<<j)&bit else 1<<j for j in range(5)]
  assert A.rank(bs)==4 and {t for t in range(32)if A.lin(bs,t)==0}=={0,p}
  for mask in range(32):
   left=A.span([b for j,b in enumerate(bs)if mask>>j&1])
   right=A.span([b for j,b in enumerate(bs)if not(mask>>j&1)])
   uniform=(mask&p)in(0,p)
   assert (left&right=={0})==uniform;assignments+=1
   if uniform:markers[p,mask]=(A.rank(left),A.rank(right))
 assert assignments==992 and len(markers)==422
 stored=d['universal_kernel_partition_marker_cases422']
 assert len(stored)==422 and {(r['kernel'],r['support'])for r in stored}==set(markers)
 for r in stored:assert r['disjoint_image_dimensions']==list(markers[r['kernel'],r['support']])
 assert d['canonical_newly_excluded_domains']==45 and d['canonical_retained_SEM_domains']==93
 assert d['actual_FLAG_kernel_planes']==84 and d['newly_excluded_full_domains']==1260
 assert d['zero_products_repeats_and_unit_kernels_retained'] is True
 assert d['global_optimality_used'] is False and d['global_minimum_six_used'] is False
 assert d['whole_zero_mu_h10_excluded'] is False
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_ZERO_MU_H10_ALL_FLAG_KERNELS_PASS','data_sha256':DATA,
      'primary_source_sha256':SOURCE,'independent_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':ACTUAL,'actual_SEM_inputs':28,'actual_FLAG_REG_planes':84,
      'fresh_full_S_superspaces':allspaces,'fresh_retained_S_spaces':1260,
      'original_stored_positive_intersection_witnesses':positive,'direct_actual_tensor_cells':cells,
      'AnnW_to_O_restriction_isomorphisms':iso,'all_kernel_marker_assignments':assignments,
      'admissible_disjoint_kernel_partitions':len(markers),'image_rank_census':expected_census,
      'newly_removed_domains_per_SEM':45,'SEM_SEM_domains_remaining_per_SEM':93,
      'full_lifts_zeros_repeats_unit_kernels_retained':True,'subject_or_predecessor_verifiers_imported':False,
      'frozen_primary_and_receipt_bytes_unchanged':True,'formal_pending':True,
      'whole_zero_mu_h10_excluded':False,'global_certified_interval':[18,19],
      'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
