"""Audit frozen packet references against actual builder-returned counter rows."""
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/'code/sl3_F_2'))
import shared_capacity18_floor13 as variant

packet_path = ROOT/'.work/sl3_F_2/shared_capacity18_floor13_packet.json'
packet = json.loads(packet_path.read_text())
for name, digest in packet['source_sha256'].items():
    assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest() == digest, name
pencil = variant.stronger.original.pencil
thresholds = pencil.thresholds
captured = []


def record(enc, lits, k):
    row = thresholds(enc, lits, k)
    captured.append((list(lits), dict(row), k))
    return row


pencil.thresholds = record
try:
    enc, counts = variant.build()
finally:
    pencil.thresholds = thresholds
assert enc.n == packet['variables'] and enc.clauses == packet['clauses']
assert counts == packet['counts']
# The wrapper builds the old packet first, then replaces only its plane tail.
assert len(captured) == 765+24+24
planes = captured[-24:]
assert all(len(lits) == 18 and k == 13 for lits, row, k in planes)
assert enc.clauses[-96:-72] == [[row[13]] for lits, row, k in planes]
data = json.loads(variant.DATA.read_text())
assert enc.clauses[-72:] == [[captured[255*mode+x-1][1][8]]
                           for mode in range(3) for x in data['directions']]
old = json.loads((ROOT/'.work/sl3_F_2/shared_capacity18_stronger_packet.json').read_text())
prefix_length = sum(counts[k] for k in ('pencil_prefix', 'rank6_cluster_clauses',
                                      'rank4_clauses', 'mixed_clauses'))
assert prefix_length == 541809
assert old['clauses'][:prefix_length] == enc.clauses[:prefix_length]
assert all(1 <= abs(lit) <= 432 or 231829 < abs(lit) <= enc.n
           for clause in enc.clauses for lit in clause)
manifest = json.loads((ROOT/'.work/sl3_F_2/admitted_tau18.json').read_text())
report = dict(status='FROZEN_FLOOR13_PACKET_EMISSION_AUDIT_PASSED',
              packet_sha256=hashlib.sha256(packet_path.read_bytes()).hexdigest(),
              source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              variables=enc.n, new_clauses=len(enc.clauses),
              retained_stronger_prefix_clauses=prefix_length,
              actual_builder_returned_plane_counter_rows=24,
              actual_builder_returned_point_counter_rows=765,
              positive_live_units=24, positive_point_units=72,
              all_auxiliary_literals_new=True,
              admitted_manifest_sha256=hashlib.sha256((ROOT/'.work/sl3_F_2/admitted_tau18.json').read_bytes()).hexdigest(),
              packet_admitted=False, mathematical_Lean_composition='PENDING')
print(json.dumps(report, indent=2))
