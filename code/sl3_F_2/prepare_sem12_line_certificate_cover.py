"""Prepare the complete small viable-mode pair cover and395-leaf references."""
import argparse,hashlib,json
from pathlib import Path
from generate_sem12_seven_eight_literal_collection_lean import ROOT,NAME,records

INPUT=Path('.work/agent3/sem12_full_line_mode_bridge_preparation/preparation.json')
INPUT_SHA='7a26bee2b7271650a8290004014a2bd1558b02ded7edf566e01614f133ce41a3'
DATA=Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def prepare():
    assert sha(ROOT/INPUT)==INPUT_SHA and sha(ROOT/DATA)==DATA_SHA
    prep=json.loads((ROOT/INPUT).read_text());data=json.loads((ROOT/DATA).read_text())
    old=records();old_lookup={(r['kind'],tuple(r['case'])):r for r in old}
    byside=[[[]for _ in range(2)]for _ in range(15)]
    for n,m in enumerate(prep['modes']):
        if m['kind']==2:byside[m['case']][m['side']].append(n)
    assert sum(len(s)for c in byside for s in c)==174
    assert max(len(s)for c in byside for s in c)==13
    positions=[0]*5670
    for c in byside:
        for side in c:
            for j,n in enumerate(side):positions[n]=j
    applications=[];dispatch=[[[266]*13 for _ in range(13)]for _ in range(15)]
    for leaf in prep['exact_one_free_actual_leaf_subset']:
        k=leaf['case'];case=prep['cases'][k];ci,ch=case['profile'],case['choice']
        original=data['cases'][ci]['orientations'][ch]
        indices=[i for i,r in enumerate(original['leaves'])if r['modes']==leaf['modes']]
        assert len(indices)==1
        oldcase=(ci,ch,indices[0]);r=old_lookup[leaf['kind'].lower(),oldcase]
        ma,mc=leaf['modes'];na=case['offset']+ma;nc=case['offset']+case['mode_count']+mc
        a,c=prep['modes'][na],prep['modes'][nc]
        assert a['kind']==c['kind']==2 and a['case']==c['case']==k
        left,right=[[prep['factorizations'][i]['basis']for i in m['domain_ids']]for m in [a,c]]
        assert left==r['left']and right==r['right']
        assert r['profiles']==data['cases'][ci]['first']
        ja,jc=positions[na],positions[nc];index=len(applications)
        assert dispatch[k][ja][jc]==266;dispatch[k][ja][jc]=index
        applications.append(dict(index=index,case=k,profile=ci,choice=ch,
            modeA=na,modeC=nc,positionA=ja,positionC=jc,
            certificate_index=r['index'],certificate_key=r['case'],
            certificate_kind=r['kind'],old_source=r['source'],old_source_sha256=r['source_sha256'],
            profiles=r['profiles'],left=left,right=right))
    valid=0
    for k,case in enumerate(prep['cases']):
        for ja,na in enumerate(byside[k][0]):
            for jc,nc in enumerate(byside[k][1]):
                a,c=prep['modes'][na],prep['modes'][nc]
                compatible=all((x!=0 and y!=0)if f['weight']==6 else
                    ((x!=0 and y==0)or(x==0 and y!=0))
                    for f,x,y in zip(case['flags'],a['lines'],c['lines']))
                if compatible:
                    valid+=1;assert dispatch[k][ja][jc]<266
                    r=applications[dispatch[k][ja][jc]]
                    assert(r['case'],r['modeA'],r['modeC'])==(k,na,nc)
                else:assert dispatch[k][ja][jc]==266
    assert valid==len(applications)==266
    return dict(status='PREPARATION_ONLY_EXACT266_ORIGINAL_VIABLE_LINE_MODE_PAIRS_AND395_CERTIFICATE_REFERENCES_PASS',
        input_hashes={str(INPUT):INPUT_SHA,str(DATA):DATA_SHA},
        case_side_viable_modes=byside,mode_positions=positions,pair_dispatch=dispatch,
        applications=applications,full_original_basis_metadata_matched=True,
        all_finite_Lean_pair_cover_and_application_gates_pending=True,
        whole_point7_8_proved=False,production_changed=False,solver_calls=0,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    dest=ROOT/a.output;assert not dest.exists();dest.mkdir(parents=True)
    result=prepare();result['preparation_source_sha256']=sha(__file__)
    path=dest/'preparation.json';path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(dict(path=str(path.relative_to(ROOT)),sha256=sha(path),applications=266,
        exact_full_original_basis_matches=True,all_finite_Lean_gates_pending=True)))
