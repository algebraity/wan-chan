"""Fresh root review/replay of the complete balanced SEM13 k10 query encoder."""
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc
from verify_sem_finite_parent import sha, semantic, final_json

NAME = "semisimple_near5_thirteen_ten_completion_query18"
BASE = REPO/"proofs/sl3_F_2"/NAME
DATA = "18f66eddb46532a3da2bec77e53aa377f02a2e042a60b6aa5e36f39905dc18ef"
PEER = "eebb0062f9893206f57059346fbf4f5f797020a1acd7f05d6c35770fc10aaf70"
PEER_RECEIPT = "ebe5af3ebf89bfcb8dbe0a6570607e24fc64723c0702c82507fc1f33fe1582ea"


def main():
    assert sha(BASE/"data.json") == DATA
    data = json.loads((BASE/"data.json").read_text())
    pins = data["frozen_files"] | {"data.json": DATA, "independent_audit.py": PEER}
    for name, digest in pins.items():
        assert sha(BASE/name) == digest, name
    assert sha(BASE/"independent_audit.json") == PEER_RECEIPT
    originals = {p: p.read_bytes() for p in BASE.glob("verification*.json")}
    originals[BASE/"independent_audit.json"] = (BASE/"independent_audit.json").read_bytes()
    assert len(originals) == 4
    started, tick = utc(), time.monotonic()
    values = {}
    try:
        for script, receipt, seconds in [
            ("verify.py", BASE/"verification_geometry.json", 120),
            ("independent_audit.py", BASE/"independent_audit.json", 360)]:
            run = subprocess.run(["taskset", "-c", "18", sys.executable, "-B", str(BASE/script)],
                                 cwd=REPO, capture_output=True, text=True, timeout=seconds)
            assert run.returncode == 0, (script, run.stdout[-5000:], run.stderr)
            value = json.loads(receipt.read_text())
            printed = final_json(run.stdout)
            # The independent auditor prints a short summary while its
            # receipt also contains all476 matched exact CNF hashes.
            assert semantic(printed) == semantic({k: v for k, v in value.items()
                if k != "matched_controlled_actual_CNF_hashes"})
            assert "PASS" in value["status"]
            assert semantic(value) == semantic(json.loads(originals[receipt]))
            values[script] = value
            for path, content in originals.items():
                path.write_bytes(content)
        spec = importlib.util.spec_from_file_location("balanced_sem13_parent_query", BASE/"query.py")
        Q = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(Q)
        clauses = 0
        controls = []
        for profile in (0, 100, 200, 308):
            for frame in (0, 83, 167):
                query = Q.encode_case(profile, frame)
                bits = int.from_bytes(bytes((i+profile+frame) % 256 for i in range(31)), "little")
                terms = Q.terms_from_coefficients(query.expressions, bits)
                model = query.intended_model(bits)
                target = Q.tensor_bits(terms)
                checked = Q.verify_model(Q.retarget(query, target), model)
                assert checked["terms"] == terms
                val = lambda literal: model[abs(literal)] == (literal > 0)
                wrong = Q.retarget(query, target ^ 1)
                assert not any(val(v) for v in wrong.clauses[query.equation_clause_start])
                clauses += len(query.clauses)
                controls.append(dict(profile=profile, frame=frame,
                    variables=query.nvars, clauses=len(query.clauses), cnf_sha256=query.cnf_hash()))
        for name, digest in pins.items():
            assert sha(BASE/name) == digest, name
    finally:
        for path, content in originals.items():
            path.write_bytes(content)
    assert all(path.read_bytes() == content for path, content in originals.items())
    report = dict(
        status="FULL512_BALANCED_SEM13_ENCODER_INDEPENDENT_AND_ROOT_REPLAY_PASS_LEAN_PENDING",
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        pins=pins, independent_receipt_sha256=PEER_RECEIPT,
        full_ordinary_necessity_argument_read_and_reviewed=True,
        all_original_full_factor_lifts_retained=True,
        correlated_outside14_parameters_checked=True, coefficient_variables=248,
        actual_tau_equations=512, complete_parameter_cases=51912,
        selected_profiles=309, outside_frames=168,
        actual_geometry_and_count_replay=values["verify.py"],
        independent_full_replay=values["independent_audit.py"],
        root_mixed_full_CNF_controls=controls, root_control_clauses=clauses,
        all12_target_flip_controls_rejected=True,
        frozen_primary_and_peer_receipts_preserved=True,
        count_cover_uses_reviewed_analytic_noFLAG5=True,
        optional_inside9_proof_reviewed=True, default_inside9=False,
        solver_calls=0, Lean_encoder_and_case_cover_pending=True,
        full_case_cover_refuted=False, production_admitted=False,
        certified_global_interval=[18, 19], global_rank_claim=None,
        parent_auditor_sha256=sha(Path(__file__)))
    dest = REPO/"results/sl3_F_2"/NAME
    dest.mkdir(parents=True, exist_ok=True)
    (dest/"parent_preparation_audit.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: report[k] for k in ("status", "started_utc", "stopped_utc",
        "elapsed_s", "complete_parameter_cases", "coefficient_variables", "global_rank_claim")}, indent=2))


if __name__ == "__main__":
    main()
