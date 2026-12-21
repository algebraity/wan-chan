"""Generate finite Lean data from the frozen10795-plane shared-counter packet."""
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
p=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json'
d=json.loads(p.read_text())
assert len(d['pencils'])==10795
for f,h in d['source_sha256'].items():assert hashlib.sha256((ROOT/f).read_bytes()).hexdigest()==h
s='import sl3_F_2.pencil_capacity18.Records\nnamespace Sl3Rank.Sat.SharedCounters\nset_option maxRecDepth 100000\nset_option maxHeartbeats 8000000\n'
s+='def directionFloors : List ℕ := '+str(d['direction_floors']).replace(' ','')+'\n'
s+='def thresholdLimits : List ℕ := '+str(d['threshold_limits']).replace(' ','')+'\n'
for i in range(43):
    s+=f'def pencils18Chunk{i:02} : List PencilRec := [\n'
    for a in d['pencils'][i*256:(i+1)*256]:
        x,y,z=a['points'];s+=f'⟨{x},{y},{z},{a["rank"]},{a["witness"]}⟩,\n'
    s+=']\n'
s+='def pencils18 : List PencilRec := ['+','.join(f'pencils18Chunk{i:02}' for i in range(43))+'].flatten\n'
s+='end Sl3Rank.Sat.SharedCounters\n'
out=ROOT/'lean/sl3_F_2/pencil_capacity18/Data.lean';out.write_text(s)
print(json.dumps(dict(records=len(d['pencils']),data_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),lean_sha256=hashlib.sha256(s.encode()).hexdigest())))
