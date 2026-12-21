"""Independent actual-frame, full-lift and ordinary two-slot transfer review."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='ccdbc8474348180d5e87ab2f5539e7996655b9d3b0cf6660aa7ba5444ed8f498'
SOURCE='fd928dc9cf1f6622fdf25e6be22b69dcdbd400e29d484caa2b61fb6dd11646a3'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('h10_middle_pair_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 # Mode-specific ordinary coefficient expansion: all five scalar symbols are
 # independent; the cancelling extra term is retained twice before reduction.
 expanded=[(0,0,0),(1,0,0),(1,0,0),(1,0,1)]
 parity=Counter(expanded);assert{m for m,n in parity.items()if n%2}=={(0,0,0),(1,0,1)}
 for z in d['ordinary_two_slot_identity_cases']:
  i,j=z['repeated_pair'];assert i<j
  new=[1,1,1];new[i]^=new[j];assert z['new_E_first_values']==new and sum(new)==2
  cs=[1,2,4];cs[j]^=cs[i];assert z['full_C_change_images']==cs and rank(cs)==3
 assert{tuple(z['repeated_pair'])for z in d['ordinary_two_slot_identity_cases']}==set(combinations(range(3),2))
 liftrecords={(z['restricted_relation'],z['section_offset4']):z for z in d['all64_complete_four_bit_lift_equations']}
 assert len(liftrecords)==64;liftchecks=0
 for k,offset in product((3,5,6,7),range(16)):
  count=sum(xx(ns[j]for j in range(3)if k>>j&1)==offset for ns in product(range(16),repeat=3))
  assert count==256 and liftrecords[k,offset]['all_rank2_lifts']==count and liftrecords[k,offset]['all_rank3_lifts']==4096-count;liftchecks+=4096
 sems={x for x in range(1,256)if rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 rows=d['all28_actual_frame_covers'];assert len(rows)==28 and{r['SEM_input']for r in rows}==sems
 kept=discarded=domains=coeffcells=0;relations=Counter();percenter={}
 for r in rows:
  x=r['SEM_input'];wb=r['W_basis4'];W={v for v in range(256)if not A.image(x,v)};assert span(wb)==W and rank(wb)==4
  N={f for f in range(256)if all(not dot(f,w)for w in W)};nb=r['all_full_middle_lift_basis4'];assert span(nb)==N and len(N)==16
  nc={xx(nb[j]for j in range(4)if k>>j&1):k for k in range(16)}
  # The other SEM points in W determine all three Cartan planes through x.
  Esets={frozenset({0,x,u,x^u})for u in sems&W if u!=x and x^u in sems};assert len(Esets)==3
  expected=set()
  for E in Esets:
   u=min(E-{0,x});D=span(A.image(u,w)for w in W);AnnE={f for f in range(256)if all(not dot(f,e)for e in E)}
   assert len(D)==4 and D<=AnnE and len(AnnE)==64
   Ss={frozenset(D|{z^c for z in D})for c in AnnE-D};assert len(Ss)==15
   expected|={(E,S)for S in Ss}
  got=set();local=Counter()
  for g in r['all45_centered_domain_frames']:
   E=frozenset(g['E_points']+[0]);S=frozenset(span(g['full_output_S_basis3']));key=E,S;assert key in expected and key not in got;got.add(key);domains+=1
   u=min(E-{0,x});D=span(A.image(u,w)for w in W)
   allbases={tuple(cs)for cs in combinations(sorted(S-{0}),3)if rank(cs)==3};assert len(allbases)==28
   retained={tuple(z['full_C_basis3']):z for z in g['all16_full_C_bases_and_middle_restrictions']};rejected=set(map(tuple,g['all12_excluded_zero_middle_bases']))
   assert len(retained)==16 and len(rejected)==12 and not set(retained)&rejected and set(retained)|rejected==allbases
   for cs in allbases:
    coordinate={xx(cs[j]for j in range(3)if k>>j&1):k for k in range(8)}
    vals=[coordinate[A.image(u,w)]for w in wb]
    codes=[sum(((v>>j)&1)<<i for i,v in enumerate(vals))for j in range(3)]
    assert rank(codes)==2
    if not all(codes):assert cs in rejected;discarded+=1;continue
    assert cs in retained;z=retained[cs];assert z['forced_middle_W_codes3']==codes
    full=z['full_middle_sections3'];assert all(sum(dot(b,w)<<i for i,w in enumerate(wb))==q for b,q in zip(full,codes))
    assert all(not dot(b,e)for b in full for e in E)
    kernel=[k for k in range(1,8)if not xx(codes[j]for j in range(3)if k>>j&1)];assert len(kernel)==1;k=kernel[0]
    assert k in(3,5,6,7)and z['relation_word']==k and z['rank2_lifts_transfer_to_mu1']==(k.bit_count()==2)
    off=xx(full[j]for j in range(3)if k>>j&1);assert off in N and z['full_lift_relation_offset4']==nc[off]
    for w in W:
     assert xx(c for c,b in zip(cs,full)if dot(b,w))==A.image(u,w);coeffcells+=8
    relations[k.bit_count()]+=1;local[k.bit_count()]+=1;kept+=1
  assert got==expected and len(got)==45 and local=={2:540,3:180};percenter[x]=dict(local)
 assert domains==1260 and kept==20160 and discarded==15120 and relations=={2:15120,3:5040}and coeffcells==2580480
 assert d['canonical_full_middle_triples_transferred_to_mu1']==540*256==138240
 assert d['canonical_remaining_rank3_middle_triples']==720*3840==2764800
 assert d['canonical_remaining_rank2_circuit_triples']==180*256==46080
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_ZERO_MU_H10_FULL_MIDDLE_PAIR_TRANSFER_AND_FRAME_CENSUS_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  ordinary_two_slot_extra_terms_cancelled=2,all_original_repeated_pairs=3,complete_four_bit_lift_checks=liftchecks,
  actual_SEM_inputs=28,actual_centered_domains=domains,all_C_bases=kept+discarded,retained_C_frames=kept,
  zero_middle_bases=discarded,actual_full_contraction_cells=coeffcells,canonical_frame_census={2:540,3:180},
  canonical_full_middle_triples_transferred=138240,canonical_remaining_rank3_triples=2764800,canonical_remaining_rank2_circuit_triples=46080,
  pure_tensor_rewrite_uses_full_middle_equality=True,mu1_targets_remain_open=True,forty_five_domains_not_reduced=True,
  primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
