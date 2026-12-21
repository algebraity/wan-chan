"""Rep14 one-mode315 duals and twelve single FLAG-neighbor capacity failures."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
SOURCE=P/'flag_middle_ten_static_ram_replacements18/verify.py';PIN='095bb9be57d634f5a5ff97301347bc81930da7de803d3f21506d89a61b2898a2'
s=importlib.util.spec_from_file_location('F',SOURCE);F=importlib.util.module_from_spec(s);s.loader.exec_module(F)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def compute():
 assert sha(SOURCE)==PIN
 first=F.select(14);base=F.V.D.branch_domains(first,0);table=F.mode_table(first,base,'U');full=[{'basis_covectors8':[2,4,8,16,32,64,128]}for _ in first];rows=[];counts={'LINEAR_SEPARATOR':0,'SINGLE_POINT_CAPACITY':0,'RETAINED':0}
 for r in table:
  out={'mode_choice':r['index'],'line_masks':r['line_masks'],'chosen_mode_full_domains':r['domains']}
  if r['capacity_failure']is None:out['kind']='RETAINED'
  else:
   dom={'U':[{'basis_covectors8':bs}for bs in r['domains']],'V':full};_,gs=F.V.generators(first,dom);h=F.V.membership(gs,F.TARGET)
   if h is not None:
    assert F.V.parity(h,F.TARGET)and all(not F.V.parity(h,g)for g in gs);out.update(kind='LINEAR_SEPARATOR',separator196=h)
   else:
    cap=sum(any(F.V.parity(b,2)for b in bs)for bs in r['domains']);assert cap==5
    failures=[{'common_I_line':ell,'quotient_input':1,'physical_input':2,'capacity':cap,'required_inside_floor':F.V.floor(1,ell)}for ell in range(8)]
    assert all(z['required_inside_floor']==6 for z in failures);out.update(kind='SINGLE_POINT_CAPACITY',quotient_input=1,physical_input=2,paired_physical_input=3,capacity=cap,required_inside_floor=6,all8_common_line_failures=failures)
  counts[out['kind']]+=1;rows.append(out)
 assert counts=={'LINEAR_SEPARATOR':315,'SINGLE_POINT_CAPACITY':12,'RETAINED':16}
 assert[r['mode_choice']for r in rows if r['kind']=='SINGLE_POINT_CAPACITY']==[7,9,21,23,35,37,105,107,119,121,133,135]
 deps={str(SOURCE.relative_to(ROOT)):PIN,str((SOURCE.parent/'data.json').relative_to(ROOT)):sha(SOURCE.parent/'data.json')}
 for n,h in F.deps().items():deps[n]=h
 return {'scope':'onlyrep14 single opposite-mode343 choices:315one-mode196linearnegatives+12one-pointinsidefloorfailures,16retained; not fullrep14 obstruction','source_sha256':sha(HERE/'verify.py'),'dependencies':deps,'first_code_index':14,'fixed_first':first,'tight_inputs':base['tight'],'near_inputs':base['near'],'unrestricted_other_full_basis':[2,4,8,16,32,64,128],'all343_single_mode_choices':rows,'counts':counts,'needs_FLAG_activity_capacity':False,'needs_live11_capacity':False,'needs_pencil_capacity':False,'residual_common_line_split_needed':False,'solver_calls':0,'whole_rep14_excluded':False}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'REP14_SINGLE_MODE315_LINEAR12_POINT_CAPACITY_REDUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'single_mode_choices':343,**d['counts'],'only_residual_point_floor':{'physical_pair':[2,3],'inside_required':6,'capacity':5},'other_mode_unrestricted_Annx7':True,'whole_rep14_excluded':False,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
