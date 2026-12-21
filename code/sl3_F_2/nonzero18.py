"""Prepare raw nonzero-factor clauses; admission needs minimality in Lean."""
import argparse
import hashlib
import json
import sys
from pathlib import Path

from ram_cdcl import REPO
sys.path.insert(0, str(REPO/'code/verification'))


def clauses(rank):
    return [list(range(24*t+8*m+1, 24*t+8*m+9))
            for t in range(rank) for m in range(3)]


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--start-var', type=int, default=231829)
    a = p.parse_args()
    assert a.start_var >= 432
    controls = []
    for name in ('D19_F2.json', 'D20_F2.json'):
        from sl3 import GRAM
        terms = json.loads((REPO/'data'/name).read_text())['terms']
        raw = []
        for t in terms:
            c = [sum(GRAM[i][j]*t['c'][j] for j in range(8)) % 2 for i in range(8)]
            raw.extend(t['a']+t['b']+c)
        assert all(any(raw[v-1] for v in c) for c in clauses(len(terms)))
        controls.append(dict(witness=name, slots=len(terms),
                             clauses_checked=3*len(terms), status='ALL_RAW_NONZERO_CLAUSES_SATISFIED'))
    packet = dict(rank=18, start_var=a.start_var, variables=a.start_var,
                  clauses=clauses(18), status='PREPARED_NOT_ADMITTED',
                  premise='Requires unconditional tensor rank at least18 and exact18 minimality in Lean',
                  source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    out = Path(a.out)
    out.write_text(json.dumps(packet, separators=(',', ':'))+'\n')
    print(json.dumps(dict(status=packet['status'], clauses=54, new_variables=0,
                         packet_sha256=hashlib.sha256(out.read_bytes()).hexdigest(), controls=controls)), flush=True)


if __name__ == '__main__':
    main()
