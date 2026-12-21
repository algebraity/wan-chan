"""Compare calculated shared IDs with actual frozen builder return values."""
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'code/sl3_F_2'))
import shared_capacity18 as shared
import pencil_capacity18 as pencil

data = json.loads(pencil.DATA.read_text())
for name,h in data['source_sha256'].items():
    assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==h,name
audits = []
for rank,start in ((18,231829),(19,456)):
    original = pencil.thresholds
    captured = []
    def record(enc,lits,k):
        row = original(enc,lits,k)
        captured.append((list(lits),dict(row)))
        return row
    pencil.thresholds = record
    try:
        enc = pencil.build(rank,start,data)
    finally:
        pencil.thresholds = original
    n,evaluations,thresholds = shared.layout(rank,start,data)
    assert len(captured)==765 and n==enc.n
    for m in range(3):
        for x in range(1,256):
            lits,row = captured[255*m+x-1]
            assert evaluations[m,x]==lits
            assert thresholds[m,x]==row
    if rank==18:
        frozen=json.loads((ROOT/'.work/sl3_F_2/pencil_packet18.json').read_text())
        combined=json.loads((ROOT/'.work/sl3_F_2/shared_capacity18_packet.json').read_text())
        assert enc.clauses==frozen['clauses']==combined['clauses'][:len(enc.clauses)]
    audits.append(dict(rank=rank,start=start,variables=n,direction_tables=765,
                       evaluation_literals=765*rank,
                       final_threshold_literals=sum(len(row) for lits,row in captured)))
print(json.dumps(dict(status='ALL_SHARED_EVALUATION_AND_THRESHOLD_IDS_MATCH_FROZEN_EMITTER',
                      cases=audits,source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())))
