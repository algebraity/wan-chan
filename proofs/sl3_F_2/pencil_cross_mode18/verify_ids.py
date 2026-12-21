"""Compare calculated IDs with actual return values of the frozen emitter."""
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/sl3_F_2'))
import pencil_cross_mode18 as combined
import pencil_capacity18 as pencil

data = json.loads(pencil.DATA.read_text())
original = pencil.thresholds
rows = []


def recorded(*args):
    result = original(*args)
    rows.append(result)
    return result


pencil.thresholds = recorded
try:
    enc = pencil.build(18, 231829, data)
finally:
    pencil.thresholds = original
end_var, table = combined.threshold_seven_ids(231829, data)
assert len(rows) == 765 and end_var == enc.n == 373837
directions = json.loads(combined.DIRECTIONS.read_text())['witnesses']
count = 0
for mode in range(3):
    for witness in directions:
        x = witness['x']
        assert table[mode][x] == rows[255 * mode + x - 1][7]
        count += 1
print(json.dumps(dict(status='ALL618_THRESHOLD_LITERAL_IDS_MATCH_FROZEN_EMITTER',
                      count=count, variables=end_var,
                      source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())))
