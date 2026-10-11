#!/usr/bin/env python3
"""Authenticate and reproduce the exact recorded T6/r13 clause stream."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from constraints import ROOT, encode, normalization_packet, coupled_support_packet, monomial_weights_packet, socle_split_packet, ker_a2_exclusion_packet, tail_subspace_pair_packet, bilateral_socle_packet, all_nonzero_contraction_packet, truncated_tensor


def digest(contents):
    return hashlib.sha256(contents).hexdigest()


def reconstruct(manifest, packet_directory=None):
    if (manifest.get("algebra"), manifest.get("tensor"),
            manifest.get("dimension"), manifest.get("rank")) != (
            "T_6_2", "truncated", 6, 13):
        raise ValueError("manifest does not describe ordinary truncated T6/r13")
    cnf, _ = encode(6, 13, truncated_tensor())
    base_hash = digest(cnf.dimacs().encode())
    if base_hash != manifest["cnf_sha256"]:
        raise ValueError("recorded base CNF hash does not match the target")
    reports, packets = [], []
    for epoch, entry in enumerate(manifest["constraint_packets"], 1):
        if entry["epoch"] != epoch or Path(entry["file"]).name != entry["file"]:
            raise ValueError("invalid packet epoch or filename")
        artifacts = entry["lean_artifacts"]
        if entry["file"] == "0001_normalization.json":
            expected = normalization_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0002_coupled_support.json":
            if not packets or packets[0][0] != "0001_normalization.json":
                raise ValueError("tail support requires selected-first normalization")
            expected = coupled_support_packet(cnf.variables, artifacts,
                                              approved=True, tail_only=True)
        elif entry["file"] == "0003_monomial_weights.json":
            expected = monomial_weights_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0004_canonical_socle_normalization.json":
            if not packets or packets[0][0] != "0001_normalization.json":
                raise ValueError("canonical socle packet requires selected-first normalization")
            expected = socle_split_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0005_ker_a2_exclusions.json":
            expected = ker_a2_exclusion_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0006_tail_subspace_pairs.json":
            if "0004_canonical_socle_normalization.json" not in {
                    name for name, _ in packets}:
                raise ValueError("tail pairs require canonical first socle normalization")
            expected = tail_subspace_pair_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0007_bilateral_socle_normalization.json":
            if "0004_canonical_socle_normalization.json" not in {
                    name for name, _ in packets}:
                raise ValueError("bilateral packet requires canonical first socle normalization")
            expected = bilateral_socle_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0008_all_nonzero_contraction_weights.json":
            if "0003_monomial_weights.json" not in {name for name, _ in packets}:
                raise ValueError("all nonzero contractions omit already-present singleton counts")
            expected = all_nonzero_contraction_packet(cnf.variables, artifacts, approved=True)
        else:
            raise ValueError(f"no reviewed generator for {entry['file']}")
        contents = (json.dumps(expected) + "\n").encode()
        if digest(contents) != entry["sha256"]:
            raise ValueError(f"packet reproduction hash mismatch: {entry['file']}")
        if packet_directory is not None:
            original = (packet_directory / entry["file"]).read_bytes()
            if original != contents:
                raise ValueError(f"packet differs from its reviewed generator: {entry['file']}")
        if expected["input_variables"] != cnf.variables:
            raise ValueError("packet starts at another variable allocation")
        if len(expected["clauses"]) != entry["clauses"]:
            raise ValueError("recorded packet clause count mismatch")
        for clause in expected["clauses"]:
            if any(type(lit) is not int or not lit or
                   abs(lit) > expected["variables"] for lit in clause):
                raise ValueError("invalid generated literal")
        cnf.variables = expected["variables"]
        cnf.clauses.extend(expected["clauses"])
        reports.append({"file": entry["file"], "epoch": epoch,
                        "sha256": digest(contents),
                        "clauses": len(expected["clauses"]),
                        "lean_artifact_sha256": expected["lean_artifact_sha256"]})
        packets.append((entry["file"], contents))
    if (cnf.variables, len(cnf.clauses)) != (manifest["variables"], manifest["clauses"]):
        raise ValueError("reconstructed CNF does not match recorded final counts")
    return cnf, {"status": "EXACT_RECONSTRUCTION_CHECKED", "algebra": "T_6_2",
                 "dimension": 6, "rank": 13, "tensor": "truncated",
                 "variables": cnf.variables, "clauses": len(cnf.clauses),
                 "base_cnf_sha256": base_hash,
                 "cnf_sha256": digest(cnf.dimacs().encode()),
                 "constraint_packets": reports,
                 "scope": "Target, literal stream and artifact hashes; no SAT/UNSAT conclusion"}, packets


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--manifest", type=Path, default=ROOT / "results/T_6_2/rank13/status.json")
    p.add_argument("--packets", type=Path, help="Also compare retained packets byte for byte")
    p.add_argument("--write-packets", type=Path, help="Reproduce packets in an ignored .work directory")
    p.add_argument("--output", type=Path)
    args = p.parse_args()
    cnf, report, packets = reconstruct(json.loads(args.manifest.read_text()), args.packets)
    if args.write_packets:
        destination = args.write_packets.resolve()
        if not destination.is_relative_to(ROOT / ".work"):
            p.error("generated packet files belong in this repository's .work directory")
        destination.mkdir(parents=True, exist_ok=True)
        for name, contents in packets:
            (destination / name).write_bytes(contents)
    report["artifact_sha256"] = {
        str(path.relative_to(ROOT)): digest(path.read_bytes()) for path in (
            ROOT / "code/C_6_2/encode.py", ROOT / "code/C_6_2/constraints.py",
            ROOT / "code/T_6_2/constraints.py", Path(__file__).resolve())}
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix(".tmp")
        temporary.write_text(json.dumps(report, indent=2) + "\n")
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
