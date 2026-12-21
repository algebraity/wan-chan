"""Positive17-original-row XOR witnesses; preparation only, no Lean claim."""
import argparse,hashlib,json
from pathlib import Path
from prepare_sem12_full_line_mode_bridge import ROOT,NAME

INPUT=Path('.work/agent3/sem12_full_line_mode_bridge_preparation/preparation.json')
INPUT_SHA='7a26bee2b7271650a8290004014a2bd1558b02ded7edf566e01614f133ce41a3'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def solver(rows):
    piv={}
    for i,row in enumerate(rows):
        value,mask=row,1<<i
        while value:
            p=value.bit_length()-1
            if p not in piv:piv[p]=(value,mask);break
            r,m=piv[p];value^=r;mask^=m
    def solve(target):
        value,mask=target,0
        while value:
            p=value.bit_length()-1;row,m=piv[p];value^=row;mask^=m
        assert mask<1<<17
        check=0
        for i,r in enumerate(rows):
            if mask>>i&1:check^=r
        assert check==target
        return mask
    return solve

def prepare():
    assert sha(ROOT/INPUT)==INPUT_SHA
    prep=json.loads((ROOT/INPUT).read_text());controls=[];counts=[0,0,0]
    for n,m in enumerate(prep['modes']):
        masks=[[0]*8 for _ in range(12)]
        if m['kind']==0:
            t=m['zero_slot'];solve=solver(m['raw_rows'][t])
            for j in range(8):masks[t][j]=solve(1<<j);counts[0]+=1
        elif m['kind']==1:
            rows=prep['cut_sources'][m['cut']]['basis'];assert len(rows)<=8
            for t in m['dead_slots']:
                solve=solver(m['raw_rows'][t])
                for j in range(8):masks[t][j]=solve(rows[j]if j<len(rows)else 0);counts[1]+=1
        else:
            for t in range(12):
                solve=solver(m['raw_rows'][t]);f=prep['factorizations'][m['domain_ids'][t]]
                for j in range(8):masks[t][j]=solve(f['constraints'][j]);counts[2]+=1
        controls.append(masks)
    assert len(controls)==5670 and counts[0]==40576 and counts[2]==16704
    return dict(status='PREPARATION_ONLY_COMPLETE_POSITIVE17_ORIGINAL_RAW_ROW_XOR_CONTROLS_PASS',
        input_hashes={str(INPUT):INPUT_SHA},controls=controls,
        positive_identity_counts=dict(zero_factor=counts[0],full_live_capacity=counts[1],viable_full_domain=counts[2]),
        all_finite_Lean_XOR_identity_checks_and_actual_composition_pending=True,
        whole_point7_8_proved=False,production_changed=False,solver_calls=0,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    out=ROOT/a.output;assert not out.exists();out.mkdir(parents=True)
    result=prepare();result['preparation_source_sha256']=sha(__file__)
    path=out/'preparation.json';path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(dict(path=str(path.relative_to(ROOT)),sha256=sha(path),counts=result['positive_identity_counts'],all_finite_Lean_gates_pending=True)))
