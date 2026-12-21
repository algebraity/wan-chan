"""Reconstruct the proposed clause-only stage18 formula in RAM."""
import hashlib
import json
import sys
import time
from pathlib import Path

from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = utc()
    tick = time.monotonic()
    manifest_path = REPO/".work/sl3_F_2/admitted_tau18.json"
    before = manifest_path.read_bytes()
    manifest = json.loads(before)
    assert len(manifest) == 17 and manifest[-1]["name"] == "flag_near5_live16_capacity18"
    packet_path = REPO/".work/sl3_F_2/flag_commuting_no5_packet18.json"
    assert sha(packet_path) == "2e2058756a27fd482a120ce7c0b5fc69e22c17639594af3d211ef2e9b86dbe3d"
    packet = json.loads(packet_path.read_text())
    for name, digest in packet["source_sha256"].items():
        assert sha(REPO/name) == digest
    sys.path.insert(0, str(REPO/"code/sat"))
    sys.path.insert(0, str(REPO/"code/verification"))
    import check_centralizer as cc
    from sl3 import TAU
    import flag_commuting_no5_capacity18 as stage
    cc.TERMS = 18
    enc = cc.encode(TAU)
    assert (enc.n, len(enc.clauses)) == (225133, 667195)
    for entry in manifest:
        path = Path(entry["clauses_file"])
        assert sha(path) == entry["clauses_sha256"]
        tail = json.loads(path.read_text())
        assert tail["start_var"] == enc.n
        enc.n = tail["variables"]
        enc.clauses.extend(tail["clauses"])
    assert (enc.n, len(enc.clauses)) == (1143112, 3185989)
    clauses, pairs, cached = stage.build()
    assert cached.n == enc.n == packet["start_var"] == packet["variables"]
    assert packet["clauses"] == clauses and packet["commuting_pairs"] == [list(p) for p in pairs]
    assert len(clauses) == 378 and len(pairs) == 42
    assert all(1106752 < lit <= enc.n for c in clauses for lit in c)
    enc.clauses.extend(clauses)
    data = (f"p cnf {enc.n} {len(enc.clauses)}\n" + "".join(
        " ".join(map(str, clause))+" 0\n" for clause in enc.clauses)).encode()
    assert (enc.n, len(enc.clauses)) == (1143112, 3186367)
    assert manifest_path.read_bytes() == before
    report = dict(status="FULL_PROSPECTIVE_STAGE18_RAM_RECONSTRUCTION_PASS_NOT_ADMITTED",
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        variables=enc.n, clauses=len(enc.clauses), full_cnf_sha256=hashlib.sha256(data).hexdigest(),
        DIMACS_bytes_in_RAM=len(data), packet_sha256=sha(packet_path), tail_counts=packet["counts"],
        manifest_before_sha256=hashlib.sha256(before).hexdigest(),
        same_decomposition_cached_counters_required=True, full_Lean_model_bridge_pending=True,
        byte_identical_Lean_dump_pending=True, production_admitted=False,
        global_rank_claim=None, reproducer_sha256=sha(Path(__file__)))
    dest = REPO/"results/sl3_F_2/flag_commuting_no5_capacity18/prepared_formula.json"
    dest.write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
