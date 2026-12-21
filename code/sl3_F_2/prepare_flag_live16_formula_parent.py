"""Reconstruct the proposed stage17 formula in RAM, without admission."""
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
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    assert len(manifest) == 16 and manifest[-1]["name"] == "flag_near5_lower10_capacity18"
    packet_path = REPO/".work/sl3_F_2/flag_near5_live16_packet18.json"
    assert sha(packet_path) == "bd730420adf7b1ed232aebfebd669ba2b5e9828cb13aa6a381955d9b55a3cb6a"
    packet = json.loads(packet_path.read_text())
    for name, digest in packet["source_sha256"].items():
        assert sha(REPO/name) == digest
    sys.path.insert(0, str(REPO/"code/sat"))
    sys.path.insert(0, str(REPO/"code/verification"))
    import check_centralizer as cc
    from sl3 import TAU
    import flag_near5_live16_capacity18 as stage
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
    assert (enc.n, len(enc.clauses)) == (1106752, 3100462)
    tail, counts, _ = stage.build(enc.n)
    assert packet["start_var"] == enc.n and packet["variables"] == tail.n
    assert packet["clauses"] == tail.clauses and packet["counts"] == counts
    assert all(1 <= abs(lit) <= 432 or enc.n < abs(lit) <= tail.n
               for clause in tail.clauses for lit in clause)
    enc.n = tail.n
    enc.clauses.extend(tail.clauses)
    data = (f"p cnf {enc.n} {len(enc.clauses)}\n" + "".join(
        " ".join(map(str, clause))+" 0\n" for clause in enc.clauses)).encode()
    assert (enc.n, len(enc.clauses)) == (1143112, 3185989)
    assert manifest_path.read_bytes() == manifest_bytes
    report = dict(status="FULL_PROSPECTIVE_STAGE17_RAM_RECONSTRUCTION_PASS_NOT_ADMITTED",
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        variables=enc.n, clauses=len(enc.clauses), full_cnf_sha256=hashlib.sha256(data).hexdigest(),
        DIMACS_bytes_in_RAM=len(data), packet_sha256=sha(packet_path), tail_counts=counts,
        manifest_before_sha256=hashlib.sha256(manifest_bytes).hexdigest(),
        raw_plus_fresh_only=True, full_Lean_model_bridge_pending=True,
        byte_identical_Lean_dump_pending=True, independent_review_pending=True,
        production_admitted=False, global_rank_claim=None,
        reproducer_sha256=sha(Path(__file__)))
    out = REPO/"results/sl3_F_2/flag_near5_live16_capacity18/prepared_formula.json"
    out.write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
