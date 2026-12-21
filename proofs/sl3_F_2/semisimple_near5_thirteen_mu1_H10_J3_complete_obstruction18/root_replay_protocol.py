"""Fresh complete replays after full mathematical/source/peer review."""
from pathlib import Path
from datetime import datetime, timezone
import argparse
import hashlib
import json
import os
import subprocess
import time

R = Path('/hdd/math/sl3_tensor_rank')
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def now(): return datetime.now(timezone.utc).isoformat()
ap = argparse.ArgumentParser(); ap.add_argument('config'); args = ap.parse_args()
c = json.loads(Path(args.config).read_text())
peer_receipt = c.get('peer_receipt', 'independent_audit.json')
assert peer_receipt in ('independent_audit.json', 'independent_verification.json')
assert c['full_primary_specification_source_helpers_and_peer_read']
assert c['full_mathematical_original_factor_scope_review_pass']
n = c['name']; h = R/'proofs/sl3_F_2'/n; o = R/'results/sl3_F_2'/n
o.mkdir(exist_ok=True)
assert not (o/'parent_audit.json').exists()
s = R/'.work/sl3_F_2'/('final_root_'+n+'_20261016')
s.mkdir(exist_ok=False)
for f, v in c['frozen_pins'].items(): assert sha(h/f) == v, f
old = {f:(h/f).read_bytes() for f in ['verification.json',peer_receipt]}
for f, b in old.items(): (s/('historical_'+f)).write_bytes(b)
started = now(); tick = time.monotonic(); runs = []
try:
    for source, receipt in [('verify.py','verification.json'),('independent_audit.py',peer_receipt)]:
        t0 = time.monotonic()
        p = subprocess.run(['taskset','-c',str(c.get('cpu',22)),'python',str(h/source)],
            cwd=R, env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'),
            capture_output=True,text=True,timeout=c.get('timeout_s',300))
        (s/(source+'.stdout')).write_text(p.stdout)
        (s/(source+'.stderr')).write_text(p.stderr)
        assert p.returncode == 0, (source,p.returncode,p.stderr)
        fresh = json.loads(p.stdout); historical = json.loads(old[receipt])
        assert {k:v for k,v in fresh.items() if k!='seconds'} == {
            k:v for k,v in historical.items() if k!='seconds'}, source
        runs.append(dict(source=source,status=fresh['status'],elapsed_s=time.monotonic()-t0,
            complete_semantic_receipt_match=True,stdout_sha256=sha(s/(source+'.stdout'))))
finally:
    for f,b in old.items(): (h/f).write_bytes(b)
for f,v in c['frozen_pins'].items(): assert sha(h/f) == v,f
out = dict(status='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING',
    started_utc=started,stopped_utc=now(),elapsed_s=time.monotonic()-tick,
    frozen_pins=c['frozen_pins'],runs=runs,
    root_replay_helper_sha256=sha(Path(__file__)),
    peer_receipt_filename=peer_receipt,
    full_primary_specification_source_helpers_and_peer_read=True,
    full_mathematical_original_factor_scope_review_pass=True,
    historical_frozen_bytes_and_receipts_preserved=True,
    scope=c['scope'],finite_census=c['finite_census'],
    scope_flags=c['scope_flags'],formal_pending=True,production_admitted=False,
    global_rank_claim=None,extension_field_rank_claim=None,certified_interval=[18,19])
out.update(c['scope_flags'])
(o/'parent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
(o/'ROOT_REPLAY.md').write_text(f'''# Final root mathematical and finite review

The [full specification](../../../proofs/sl3_F_2/{n}/README.md), complete primary source and helpers, [separate review](../../../proofs/sl3_F_2/{n}/INDEPENDENT_REVIEW.md), separate source and helpers were read in full before these fresh replays. The original-factor mathematical scope was reviewed separately from its finite counts.

Both complete implementations passed in {out['elapsed_s']:.6f} seconds total, with complete semantic receipts matching the historical receipts except timing. Every frozen pin and historical receipt was restored and authenticated. The [root receipt](parent_audit.json) records exact pins and individual runtimes.

Scope: {c['scope']}

{c['review_contribution_disclosure']}

Actual Lean assembly and production admission remain pending. No global or extension-field rank result follows. The certified ordinary binary interval remains18–19.
''')
print(json.dumps(out,indent=2))
