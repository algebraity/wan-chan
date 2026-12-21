"""Compact complete FLAG0/10 cover with literal cached-domain statistics.
No old capacity predicate is called; every dual is a static196-bit witness.
"""
from pathlib import Path
from itertools import product
from collections import Counter
from functools import lru_cache
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PARENT=P/'flag_middle_ten_final_near_lines18/verify.py'
FLOORS=[6,6,7,5,5,5,5]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 sp=importlib.util.spec_from_file_location('frozen_original_final_near_domains',PARENT)
 M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);V=M.V
 old=read(PARENT.parent/'data.json');assert old['verifier_sha256']==sha(PARENT)
 inputs=read(HERE/'certificate_inputs.json');cat=read(HERE/'domain_catalogue.json')
 assert len(cat)==2226
 ids={(tuple(d['equations']),tuple(d['basis'])):i for i,d in enumerate(cat)};assert len(ids)==2226
 by_equations={tuple(d['equations']):i for i,d in enumerate(cat)};assert len(by_equations)==2226
 used=set();pairings=0;stats_cache=[]
 def parity(a,b):return(a&b).bit_count()&1
 def lin(bs,v):return V.D.B.lin(bs,v)
 # Independently verify each literal annihilator preimage in all128 masks.
 for rec in cat:
  eq,bs=rec['equations'],rec['basis']
  assert eq==sorted(set(eq)) and all(0<=x<128 for x in eq+bs)
  actual={b for b in range(128)if all(not parity(b,z)for z in eq)}
  assert V.D.span(bs)==actual and len(bs)==len(V.D.basis(bs))
  full=[b<<1 for b in bs]
  bits=[any(parity(b,lin([2,32,64],v))for b in full)for v in range(1,8)]
  bits+=[any(b&98 for b in full)]
  for rad in [[1,2,8,192],[1,2,72,168],[1,32,80,130]]:
   bits.append(any(any(parity(b,w)for w in rad)for b in full))
  assert len(bits)==11;stats_cache.append(sum(int(b)<<i for i,b in enumerate(bits)))
 def did(raw,full):
  key=tuple(sorted(set(w>>1 for w in raw)))
  z=by_equations[key];assert V.D.span(cat[z]['basis'])==V.D.span([b>>1 for b in full])
  used.add(z);return z
 def fullbasis(z):return[b<<1 for b in cat[z]['basis']]
 def basis_slots(ds):return[fullbasis(z)for z in ds]
 def dom(U,VV):return{'U':[{'basis_covectors8':b}for b in basis_slots(U)],'V':[{'basis_covectors8':b}for b in basis_slots(VV)]}
 def checkdual(first,U,VV,h):
  nonlocal pairings
  assert 0<h<1<<196 and parity(h,V.target())
  _,gs=V.generators(first,dom(U,VV));assert all(not parity(h,g)for g in gs)
  pairings+=len(gs);return len(gs)
 def simple(first,ds,flags):
  codes=[stats_cache[z]for z in ds]
  live=sum(bool(z>>7&1)for z in codes)
  if live<11:return{'kind':'LIVE','cap':live}
  for j,floor in enumerate(FLOORS):
   cap=sum(bool(z>>j&1)for z in codes)
   if cap<floor:return{'kind':'POINT','v':j+1,'cap':cap,'floor':floor}
  for j,f in enumerate(flags):
   cap=sum(bool(z>>(8+j)&1)for q,z in zip(first,codes)if parity(q,f['local']))
   if cap<2:return{'kind':'ACTIVITY','input':f['local'],'cap':cap}
  return None
 @lru_cache(None)
 def fullspan(bs):return frozenset(V.D.span(bs))
 point_pairs=[];scalar_floor_cases=[]
 geo={r['physical']:r for r in V.D.GEOMETRY}
 ranks_expected=[(4,4),(4,4),(6,6),(4,6),(4,6),(4,6),(6,4)]
 for v,(rank0,rank1)in enumerate(ranks_expected,1):
  y=lin([2,32,64],v);assert geo[y]['rank']==rank0 and geo[y^1]['rank']==rank1
  point_pairs.append({'quotient_input':v,'physical_pair':[y,y^1],'actual_matrix_ranks':[rank0,rank1],'uniform_inside_floor':FLOORS[v-1]})
  for j,e in product(range(14),range(2)):
   weights=[j+5*e,j+5*(1-e)]
   valid=weights[0]>=rank0+1 and weights[1]>=rank1+1
   if v in [1,2]:valid=valid and all(w!=5 for w in weights)
   if valid:assert j>=FLOORS[v-1]
   scalar_floor_cases.append({'quotient_input':v,'inside_count':j,'outside_common_bit':e,'paired_full_weights':weights,'necessary_strict_and_neighbor_no5_conditions':valid})
 cases=[];tables=[];overall=Counter();domainstats=Counter();nearcounts=Counter()
 pair_leaf_counts=Counter()
 for index in [0,10]:
  first=M.select(index);oc=next(c for c in old['cases']if c['index']==index)
  assert first==oc['fixed_first']
  flags=M.S.flags();assert [r['local']for r in flags]==[2,3,5]
  assert [r['radical_basis']for r in flags]==[[1,2,8,192],[1,2,72,168],[1,32,80,130]]
  opts=[M.S.options(f['radical_basis'])for f in flags]
  assert all([r['mask']for r in oo]==[2,4,6,8,10,12,14]for oo in opts)
  bz=V.D.branch_domains(first,0)
  tight=[g for g in V.D.GEOMETRY if g['local']in bz['tight']]
  near=[g for g in V.D.GEOMETRY if g['local']in bz['near']]
  assert len(near)==6 and [g['local']for g in near]==oc['near']
  def raw(choice,side,t):
   return [w for g in tight if parity(first[t],g['local'])for w in g['radical_basis']]+[w for j,g in enumerate(near)if bool(choice>>j&1)==(side=='U')and parity(first[t],g['local'])for w in g['radical_basis']]
  duals={r['choice']:r['separator196']for r in inputs['base_linear_duals'][str(index)]}
  chosen=[r for r in inputs['selected_mode_tables']if r['index']==index]
  assert len(chosen)==14
  bynear={}
  for r in chosen:bynear.setdefault(r['near'],[]).append(r)
  orientations=[];counts=Counter();mc=Counter()
  for choice in range(64):
   base=V.D.branch_domains(first,choice)
   ds={side:[did(raw(choice,side,t),r['basis_covectors8'])for t,r in enumerate(base[side])]for side in ['U','V']}
   r={'near_choice':choice,'U_base_domains':ds['U'],'V_base_domains':ds['V']}
   if choice in duals:
    h=duals[choice];r.update(kind='BASE_LINEAR',separator196=h,generator_count=checkdual(first,ds['U'],ds['V'],h))
   else:
    ss=[(side,simple(first,ds[side],flags))for side in ['U','V']]
    bad=next(((side,w)for side,w in ss if w is not None),None)
    if bad is not None:
     side,w=bad;assert w['kind']!='ACTIVITY';r.update(kind='BASE_SIMPLE',mode=side,witness=w)
    else:
     assert choice in bynear;r.update(kind='MODE_TABLES',mode_table_indices=[])
     local={}
     for draft in bynear[choice]:
      side=draft['mode'];assert side in ['U','V']and side not in local
      assert [e['choice']for e in draft['leaves']]==list(range(343))
      records=[];retained=[];tc=Counter()
      for ch,e in zip(product(range(7),repeat=3),draft['leaves']):
       ks=[o[j]['kernel_inputs']for o,j in zip(opts,ch)]
       slot=[]
       for t,q in enumerate(first):
        extra=[w for f,kk in zip(flags,ks)if parity(q,f['local'])for w in kk]
        full=V.D.basis([b for b in fullspan(tuple(base[side][t]['basis_covectors8']))if all(not parity(b,w)for w in extra)])
        slot.append(did(raw(choice,side,t)+extra,full))
       z={'line_choice':e['choice'],'line_masks':[opts[j][c]['mask']for j,c in enumerate(ch)],'full_domain_ids':slot}
       w=simple(first,slot,flags)
       if w is not None:
        assert e['kind']=='SIMPLE'and e['witness']==w;z.update(kind='SIMPLE',witness=w);domainstats[(index,w['kind'])]+=1
       elif e['kind']=='LINEAR':
        h=e['separator'];us=slot if side=='U'else ds['U'];vs=slot if side=='V'else ds['V']
        z.update(kind='LINEAR',separator196=h,generator_count=checkdual(first,us,vs,h))
       else:
        assert e['kind']=='RETAIN';z.update(kind='RETAIN');retained.append(e['choice'])
       tc[z['kind']]+=1;records.append(z)
      entry={'index':index,'near_choice':choice,'mode':side,'all343_line_choices':records,'retained_line_choices':retained,'counts':dict(tc)}
      ti=len(tables);tables.append(entry);r['mode_table_indices'].append(ti);local[side]=entry;mc.update(tc)
     if any(not e['retained_line_choices']for e in local.values()):
      assert len(local)==1;r['outcome']='ONE_MODE_EXCLUDES_ORIENTATION'
     else:
      assert set(local)=={'U','V'};prev=oc['orientations'][choice];assert prev['kind']=='PAIRS'
      us=local['U']['retained_line_choices'];vs=local['V']['retained_line_choices']
      assert us==prev['U_survivors']and vs==prev['V_survivors']
      assert [(e['U'],e['V'])for e in prev['pair_leaves']]==list(product(us,vs))
      leaves=[]
      for e in prev['pair_leaves']:
       a,b=e['U'],e['V'];ud=local['U']['all343_line_choices'][a]['full_domain_ids'];vd=local['V']['all343_line_choices'][b]['full_domain_ids']
       if e['kind']=='LINEAR_SEPARATOR':
        n=checkdual(first,ud,vd,e['separator196']);pair_leaf_counts[(index,'LINEAR')]+=1
       else:
        assert e['kind']=='MINOR_CONTRADICTION';M.S.FIRST=first
        M.S.check_leaf(dom(ud,vd),e['certificate']);n=None;pair_leaf_counts[(index,'MINOR')]+=1
       leaves.append(e)
      r.update(outcome='ORIGINAL_EXACT_PAIR_LEAVES',U_retained=us,V_retained=vs,retained_pair_leaves=leaves)
   counts[r['kind']]+=1;orientations.append(r)
  assert dict(counts)=={0:{'BASE_LINEAR':8,'BASE_SIMPLE':44,'MODE_TABLES':12},10:{'BASE_LINEAR':32,'BASE_SIMPLE':20,'MODE_TABLES':12}}[index]
  assert dict(mc)=={0:{'SIMPLE':4666,'LINEAR':104,'RETAIN':32},10:{'SIMPLE':4746,'LINEAR':16,'RETAIN':40}}[index]
  cases.append({'first_code_index':index,'fixed_first':first,'tight_inputs':tight,'near_inputs':near,'FLAG_six_inputs':flags,'all64_near_orientations':orientations,'base_counts':dict(counts),'mode_counts':dict(mc)})
  overall.update(counts);nearcounts.update(mc)
 assert len(tables)==28 and used==set(range(2226))
 assert pair_leaf_counts=={(0,'LINEAR'):96,(0,'MINOR'):32,(10,'LINEAR'):128}
 assert domainstats[(10,'ACTIVITY')]==16 and domainstats[(0,'ACTIVITY')]==0
 deps=M.deps()
 for path in [PARENT,PARENT.parent/'data.json',HERE/'domain_catalogue.json',HERE/'certificate_inputs.json']:
  deps[str(path.relative_to(ROOT))]=sha(path)
 for name in ['flag_near5_commuting_strict_live16_18','flag_commuting_any_near5_pair18','flag_slack_lines18']:
  for filename in ['data.json','verify.py']:
   f=P/name/filename
   if f.exists():deps[str(f.relative_to(ROOT))]=sha(f)
 return {'scope':'Complete compact ordinary FLAG middle-ten representative0/10 obstruction overF2; no globalrank claim','source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'case_indices':[0,10],'full_domain_catalogue_count':2226,'catalogue_coordinates':'7bit masks b encode full covector2b; all equations are raw physicalinputs dividedby2','catalogue_statistic_codes':stats_cache,'statistic_bit_order':['point1','point2','point3','point4','point5','point6','point7','live','activity2','activity3','activity5'],'uniform_inside_point_floors':FLOORS,'actual_paired_point_records7':point_pairs,'all196_paired_scalar_floor_cases':scalar_floor_cases,'inside_live_floor':11,'FLAG_six_active_activity_floor':2,'all128_near_orientation_cases':cases,'all28_complete343_mode_tables':tables,'combined_base_counts':dict(overall),'combined_mode_counts':dict(nearcounts),'mode_simple_kind_counts':{str(k):v for k,v in sorted(domainstats.items())},'retained_pair_linear_duals':224,'retained_original_single_minor_leaves':32,'dual_generator_pairings':pairings,'all_original_full_factor_lifts_retained':True,'zero_and_repeated_full_factors_allowed':True,'other_mode_for_line_dual_is_base_near_domain':True,'uses_old_generic_capacity_predicate':False,'uses_common_I_eight_way_case_split':False,'uses_global_FLAG_no5_master':False,'uses_earlier_commuting_trigger_exclusion':True,'all2_representatives_excluded':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
 else:assert d==read(HERE/'data.json')
 out={'status':'COMPACT_COMPLETE_FINAL0_10_MODE_REDUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'catalogue_sha256':sha(HERE/'domain_catalogue.json'),'certificate_input_sha256':sha(HERE/'certificate_inputs.json'),'domain_catalogue':2226,'complete_mode_tables':28,**{k:d[k]for k in ['combined_base_counts','combined_mode_counts','mode_simple_kind_counts','retained_pair_linear_duals','retained_original_single_minor_leaves','dual_generator_pairings']},'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
