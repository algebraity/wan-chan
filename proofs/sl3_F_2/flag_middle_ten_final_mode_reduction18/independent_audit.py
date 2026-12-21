"""Independent raw-domain catalogue, compact mode cover, and retained minors."""
from pathlib import Path
from itertools import product
from collections import Counter
from functools import lru_cache
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='d9aa88a8b48b65cc0970d0068ac704583e871f0ac5aa17552d5f88de72c130d6';SOURCE='9af44cb067a9a93f7651068ea4adab73e46f1a3a76221733c809aebd4cc0b52a'
CAT='a398eabc5a503f14441c12901b791ce5baa5f94f3059d6d2d35186f2c802ff63';INPUT='7b62c1c150f153310556d634e9c2d7eeb30ed44d49fa318d7e7ae6845e629eff'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
AP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(AP)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
A=mod('independent_compact_final_actual',AP)
MP=P/'flag_middle_ten_minor_obstruction18/independent_audit.py';assert sha(MP)=='00b40af389a31cd12810a029dad75322b9d2a09eceb1195b1c0f0983d4ac9449'
M=mod('reviewed_independent_FLAG_affine_minor',MP)
W=[1,2,32,64];Q=[2,4,8,16,32,64,128];FLOORS=[6,6,7,5,5,5,5]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'domain_catalogue.json')==CAT and sha(HERE/'certificate_inputs.json')==INPUT
 keep={n:sha(HERE/n)for n in['data.json','verify.py','domain_catalogue.json','certificate_inputs.json','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 assert not any('flag_near5_exclusion18/'in rel for rel in d['immutable_dependencies'])
 cat=json.loads((HERE/'domain_catalogue.json').read_text());assert len(cat)==2226
 target=sum(A.tr(b,w,c)<<(49*k+7*i+j)for k,w in enumerate(W)for i,b in enumerate(Q)for j,c in enumerate(Q))
 assert A.span(W)==A.radical(1)and not any(A.mul(A.mat(1),A.mat(1)))
 for y in(2,3,32,33):assert not any(A.mul(A.mat(y),A.mat(y)))and 1 in A.radical(y)
 byeq={};sets=[];bases=[];stats=[];used=set();counts=Counter();pairings=0
 activity_rad=[[1,2,8,192],[1,2,72,168],[1,32,80,130]]
 for i,r in enumerate(cat):
  eq,bs=r['equations'],r['basis'];assert eq==sorted(set(eq))and all(0<=b<128 for b in eq+bs)and A.rank(bs)==len(bs)
  key=tuple(eq);assert key not in byeq;byeq[key]=i
  expected={b for b in range(128)if all(not A.dot(b,w)for w in eq)};assert A.span(bs)==expected
  full=[b<<1 for b in bs];bases.append(full);sets.append({b<<1 for b in expected})
  bits=[any(A.dot(b,A.lin([2,32,64],v))for b in full)for v in range(1,8)]
  bits.append(any(A.dot(b,w)for b in full for w in W))
  bits.extend(any(A.dot(b,w)for b in full for w in rad)for rad in activity_rad)
  stats.append(sum(int(b)<<j for j,b in enumerate(bits)))
 assert len(byeq)==2226 and stats==d['catalogue_statistic_codes']and d['statistic_bit_order']==['point1','point2','point3','point4','point5','point6','point7','live','activity2','activity3','activity5']
 def did(raw,expect):
  key=tuple(sorted({v>>1 for v in raw}));i=byeq[key];assert sets[i]==expect;used.add(i);return i
 def simple(first,ids,w):
  assert w is not None;kind=w['kind']
  if kind=='LIVE':cap=sum(any(A.dot(b,v)for b in bases[i]for v in W)for i in ids);assert cap==w['cap']<11
  elif kind=='POINT':
   v=w['v'];assert 1<=v<=7;cap=sum(any(A.dot(b,A.lin([2,32,64],v))for b in bases[i])for i in ids);assert cap==w['cap']<w['floor']==FLOORS[v-1]
  else:
   assert kind=='ACTIVITY';f=w['input'];assert f in(2,3,5);rad=activity_rad[(2,3,5).index(f)]
   cap=sum(any(A.dot(b,v)for b in bases[i]for v in rad)for q,i in zip(first,ids)if A.dot(q,f));assert cap==w['cap']<2
  counts['simple_'+kind]+=1
 @lru_cache(None)
 def outer(a,c):return sum((c>>1)<<(7*j)for j in range(7)if a>>(j+1)&1)
 def dual(first,aa,cc,h,n):
  nonlocal pairings
  assert 0<h<1<<196 and A.dot(h,target);parts=[(h>>(49*j))&((1<<49)-1)for j in range(4)];ng=0
  for q,bi,ci in zip(first,aa,cc):
   loc=A.lin(parts,q)
   for a,c in product(bases[bi],bases[ci]):assert not A.dot(loc,outer(a,c));ng+=1
  assert ng==n;pairings+=ng
 pairs=d['actual_paired_point_records7'];assert len(pairs)==7 and d['uniform_inside_point_floors']==FLOORS
 for v,r in enumerate(pairs,1):
  y=A.lin([2,32,64],v);assert r=={'quotient_input':v,'physical_pair':[y,y^1],'actual_matrix_ranks':[A.rank(A.rows(y)),A.rank(A.rows(y^1))],'uniform_inside_floor':FLOORS[v-1]}
 scalar=d['all196_paired_scalar_floor_cases'];assert len(scalar)==196
 for r,(v,j,e)in zip(scalar,product(range(1,8),range(14),range(2))):
  y=A.lin([2,32,64],v);ranks=[A.rank(A.rows(y)),A.rank(A.rows(y^1))];ws=[j+5*e,j+5*(1-e)]
  valid=all(a>b for a,b in zip(ws,ranks))and(v not in(1,2)or all(a!=5 for a in ws))
  assert r=={'quotient_input':v,'inside_count':j,'outside_common_bit':e,'paired_full_weights':ws,'necessary_strict_and_neighbor_no5_conditions':valid}
  if valid:assert j>=FLOORS[v-1]
 cases=d['all128_near_orientation_cases'];assert[r['first_code_index']for r in cases]==[0,10]
 cover=json.loads((P/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());old=json.loads((P/'flag_middle_ten_final_near_lines18/data.json').read_text());tables=d['all28_complete343_mode_tables'];assert len(tables)==28;usedtables=set();basehist=Counter();modehist=Counter();pairhist=Counter();mode_simple=Counter();minor_ids=[]
 for case in cases:
  index=case['first_code_index'];first=case['fixed_first'];assert first==cover['survivors'][index]['fixed_first']
  previous=next(c for c in old['cases']if c['index']==index);assert previous['fixed_first']==first
  tight=case['tight_inputs'];near=case['near_inputs'];flags=case['FLAG_six_inputs'];assert len(near)==6 and[g['local']for g in near]==previous['near']and[g['local']for g in flags]==[2,3,5]
  weights={v:sum(A.dot(q,v)for q in first)for v in range(1,16)}
  assert[g['local']for g in tight]==[v for v in range(1,16)if weights[v]==A.rank(A.rows(A.lin(W,v)))]
  assert[g['local']for g in near]==[v for v in range(1,16)if weights[v]==A.rank(A.rows(A.lin(W,v)))+1]
  for g in tight+near+flags:
   y=A.lin(W,g['local']);rad=g['radical_basis'];assert g['physical']==y and g['rank']==A.rank(A.rows(y))and len(rad)==A.rank(rad)and A.span(rad)==A.radical(y)
  for f,rad in zip(flags,activity_rad):assert f['radical_basis']==rad and weights[f['local']]==6 and not any(A.mul(A.mat(f['physical']),A.mat(f['physical'])))
  opts=[]
  for f in flags:
   rad=f['radical_basis'];xc=next(i for i in range(16)if A.lin(rad,i)==1);ms=[q for q in range(1,16)if not A.dot(q,xc)];assert ms==[2,4,6,8,10,12,14];opts.append(ms)
  records=case['all64_near_orientations'];assert[r['near_choice']for r in records]==list(range(64));bc=Counter();mc=Counter()
  for r in records:
   choice=r['near_choice'];raws={m:[]for m in('U','V')};ds={}
   for m in('U','V'):
    ids=[]
    for q in first:
     raw=[w for g in tight if A.dot(q,g['local'])for w in g['radical_basis']]
     raw +=[w for j,g in enumerate(near)if bool(choice>>j&1)==(m=='U')and A.dot(q,g['local'])for w in g['radical_basis']]
     allowed={c for c in range(0,256,2)if all(not A.dot(c,w)for w in raw)};raws[m].append(raw);ids.append(did(raw,allowed))
    assert ids==r[m+'_base_domains'];ds[m]=ids
   kind=r['kind'];bc[kind]+=1;basehist[kind]+=1
   if kind=='BASE_LINEAR':dual(first,ds['U'],ds['V'],r['separator196'],r['generator_count']);continue
   if kind=='BASE_SIMPLE':simple(first,ds[r['mode']],r['witness']);continue
   assert kind=='MODE_TABLES';local={}
   for ti in r['mode_table_indices']:
    assert 0<=ti<len(tables)and ti not in usedtables;usedtables.add(ti);table=tables[ti];m=table['mode'];assert m in('U','V')and m not in local and table['index']==index and table['near_choice']==choice
    leaves=table['all343_line_choices'];assert[e['line_choice']for e in leaves]==list(range(343));ret=[];tc=Counter()
    for e,ch in zip(leaves,product(range(7),repeat=3)):
     masks=[opts[j][a]for j,a in enumerate(ch)];assert masks==e['line_masks'];ids=[]
     kernels=[{A.lin(f['radical_basis'],z)for z in range(16)if not A.dot(mask,z)}for f,mask in zip(flags,masks)]
     for t,q in enumerate(first):
      # Use the exact raw kernel BASIS supplied by the frozen seven-line
      # convention, independently reconstructed from the full kernel set.
      extra=[]
      for f,ker in zip(flags,kernels):
       if not A.dot(q,f['local']):continue
       piv={}
       for v in sorted(ker):
        z=v
        while z:
         bit=z.bit_length()-1
         if bit in piv:z^=piv[bit]
         else:piv[bit]=z;break
       extra +=[piv[j]for j in sorted(piv)]
      allowed={c for c in sets[ds[m][t]]if all(not A.dot(c,w)for w in extra)};ids.append(did(raws[m][t]+extra,allowed))
     assert ids==e['full_domain_ids'];ek=e['kind'];tc[ek]+=1;mc[ek]+=1;modehist[ek]+=1
     if ek=='SIMPLE':simple(first,ids,e['witness']);mode_simple[index,e['witness']['kind']]+=1
     elif ek=='LINEAR':dual(first,ids if m=='U'else ds['U'],ids if m=='V'else ds['V'],e['separator196'],e['generator_count'])
     else:assert ek=='RETAIN';ret.append(e['line_choice'])
    assert ret==table['retained_line_choices']and dict(tc)==table['counts'];local[m]=table
   if r['outcome']=='ONE_MODE_EXCLUDES_ORIENTATION':assert len(local)==1 and not next(iter(local.values()))['retained_line_choices'];continue
   assert r['outcome']=='ORIGINAL_EXACT_PAIR_LEAVES'and set(local)=={'U','V'}
   us,vs=local['U']['retained_line_choices'],local['V']['retained_line_choices'];prev=previous['orientations'][choice]
   assert prev['kind']=='PAIRS'and us==r['U_retained']==prev['U_survivors']and vs==r['V_retained']==prev['V_survivors']
   assert r['retained_pair_leaves']==prev['pair_leaves']and[(e['U'],e['V'])for e in r['retained_pair_leaves']]==list(product(us,vs))
   for e in r['retained_pair_leaves']:
    ai,ci=e['U'],e['V'];aa=local['U']['all343_line_choices'][ai]['full_domain_ids'];cc=local['V']['all343_line_choices'][ci]['full_domain_ids']
    if e['kind']=='LINEAR_SEPARATOR':
     n=sum(len(bases[a])*len(bases[c])for a,c in zip(aa,cc));dual(first,aa,cc,e['separator196'],n);pairhist[index,'LINEAR']+=1
    else:
     assert e['kind']=='MINOR_CONTRADICTION';dom={m:[{'basis_covectors8':bases[j]}for j in ids]for m,ids in[('U',aa),('V',cc)]}
     labels,gs=M.generators(first,dom);M.minor_proof(labels,gs,target,e['certificate']);pairhist[index,'MINOR']+=1;minor_ids.append((index,choice,ai,ci))
  assert dict(bc)==case['base_counts']and dict(mc)==case['mode_counts']
 assert used==set(range(2226))and usedtables==set(range(28))
 assert dict(basehist)==d['combined_base_counts']=={'BASE_LINEAR':40,'BASE_SIMPLE':64,'MODE_TABLES':24}
 assert dict(modehist)==d['combined_mode_counts']=={'SIMPLE':9412,'LINEAR':120,'RETAIN':72}
 assert pairhist=={(0,'LINEAR'):96,(0,'MINOR'):32,(10,'LINEAR'):128}and len(minor_ids)==32
 assert pairings==d['dual_generator_pairings']==44412 and d['retained_pair_linear_duals']==224 and d['retained_original_single_minor_leaves']==32
 assert mode_simple[10,'ACTIVITY']==16 and mode_simple[0,'ACTIVITY']==0
 assert {str(k):v for k,v in sorted(mode_simple.items())}==d['mode_simple_kind_counts']
 assert not any(d[k]for k in['uses_old_generic_capacity_predicate','uses_common_I_eight_way_case_split','uses_global_FLAG_no5_master'])and d['all2_representatives_excluded']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_COMPACT_FINAL_FLAG0_10_MODE_REDUCTION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'catalogue_sha256':CAT,'certificate_input_sha256':INPUT,'independent_source_sha256':sha(Path(__file__)),'complete_raw_domain_catalogue':2226,'all128_covectors_checked_per_catalogue_record':True,'complete_near_orientations':128,'complete343_mode_tables':28,'all196_paired_scalar_floor_cases':196,'combined_base_counts':dict(basehist),'combined_mode_counts':dict(modehist),'all_simple_leaf_counts_including_base':dict(counts),'pair_leaf_counts':str(dict(pairhist)),'all_exact_retained_minor_leaf_ids':minor_ids,'literal_full_generator_dual_pairings':pairings,'full_preimage_converses_and_Boolean_minors_replayed_for_old32':True,'all_catalogue_IDs_used':True,'no_old_capacity_or_common_I_split_or_FLAG_master_used':True,'all_full_lifts_zeros_repeats_retained':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
