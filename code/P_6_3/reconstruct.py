#!/usr/bin/env python3
"""Authenticate and reproduce the exact recorded full-polynomial F3 clauses."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from constraints import ROOT, encode, projective_normalization_packet
from four_evaluations import four_evaluation_packet
from tail_sorting import tail_sorting_packet
from monomial_input_tail_support import monomial_input_tail_support_packet
from endpoint_plane_tail_support import endpoint_plane_tail_support_packet
from adjacent_tail_distinctness import adjacent_tail_distinctness_packet
from factor_class_capacity import factor_class_capacity_packet


def digest(contents):
    return hashlib.sha256(contents).hexdigest()


def authenticate(hashes):
    if not hashes:
        raise ValueError("missing recorded artifact hashes")
    for name, expected in hashes.items():
        path = ROOT / name
        if not path.resolve().is_relative_to(ROOT) or digest(path.read_bytes()) != expected:
            raise ValueError(f"recorded artifact differs: {name}")


def reconstruct(manifest, packet_directory=None):
    if (manifest.get("algebra"), manifest.get("tensor"), manifest.get("field"),
            manifest.get("dimension"), manifest.get("output_dimension"),
            manifest.get("rank"), manifest.get("tensor_dimensions")) != (
            "P_6_3", "full_polynomial", 3, 6, 11, 14, [6, 6, 11]):
        raise ValueError("manifest does not describe ordinary full P6/r14 over F3")
    authenticate(manifest["baseline_artifact_sha256"])
    authenticate(manifest["implementation_sha256"])
    cnf, _ = encode(6, 14)
    base_hash = digest(cnf.dimacs().encode())
    if base_hash != manifest["cnf_sha256"] or manifest["primary_variables"] != 966:
        raise ValueError("recorded baseline differs from the actual target")
    reports, packets = [], []
    for epoch, entry in enumerate(manifest["constraint_packets"], 1):
        if entry["epoch"] != epoch or Path(entry["file"]).name != entry["file"]:
            raise ValueError("invalid packet epoch or filename")
        artifacts = entry["lean_artifacts"]
        if entry["file"] == "0001_projective_normalization.json":
            expected = projective_normalization_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0002_four_evaluation_shape.json":
            if not packets or packets[0][0] != "0001_projective_normalization.json":
                raise ValueError("four-evaluation joint bridge requires packet1")
            expected = four_evaluation_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0003_tail_sorting.json":
            if "0002_four_evaluation_shape.json" not in {name for name, _ in packets}:
                raise ValueError("ten-tail sorting requires the four selected products")
            expected = tail_sorting_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0004_monomial_input_tail_support.json":
            if "0003_tail_sorting.json" not in {name for name, _ in packets}:
                raise ValueError("recorded monomial joint bridge includes the preceding ordering packet")
            expected = monomial_input_tail_support_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0005_endpoint_plane_tail_support.json":
            if "0004_monomial_input_tail_support.json" not in {name for name, _ in packets}:
                raise ValueError("recorded endpoint joint bridge includes all four earlier packets")
            expected = endpoint_plane_tail_support_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0006_adjacent_tail_distinctness.json":
            if "0005_endpoint_plane_tail_support.json" not in {name for name, _ in packets}:
                raise ValueError("adjacent-tail joint bridge includes all five earlier packets")
            expected = adjacent_tail_distinctness_packet(cnf.variables, artifacts, approved=True)
        elif entry["file"] == "0007_factor_class_capacity.json":
            if "0006_adjacent_tail_distinctness.json" not in {name for name, _ in packets}:
                raise ValueError("class-label joint bridge includes all six earlier packets")
            expected = factor_class_capacity_packet(cnf.variables, artifacts, approved=True)
        else:
            raise ValueError(f"no reviewed applied generator for {entry['file']}")
        contents = (json.dumps(expected) + "\n").encode()
        if digest(contents) != entry["sha256"]:
            raise ValueError(f"packet reproduction mismatch: {entry['file']}")
        if packet_directory is not None and (packet_directory / entry["file"]).read_bytes() != contents:
            raise ValueError(f"retained packet differs: {entry['file']}")
        if expected["input_variables"] != cnf.variables:
            raise ValueError("packet starts at another allocation")
        if len(expected["clauses"]) != entry["clauses"]:
            raise ValueError("packet clause count differs")
        if any(type(lit) is not int or not lit or abs(lit) > expected["variables"]
               for clause in expected["clauses"] for lit in clause):
            raise ValueError("invalid literal in generated packet")
        cnf.variables = expected["variables"]
        cnf.clauses.extend(expected["clauses"])
        reports.append({"file": entry["file"], "epoch": epoch,
                        "sha256": digest(contents), "clauses": len(expected["clauses"]),
                        "lean_artifact_sha256": expected["lean_artifact_sha256"]})
        packets.append((entry["file"], contents))
    if (cnf.variables, len(cnf.clauses)) != (manifest["variables"], manifest["clauses"]):
        raise ValueError("reconstructed CNF differs from recorded counts")
    return cnf, {"status": "EXACT_RECONSTRUCTION_CHECKED", "algebra": "P_6_3",
        "dimension": 6, "output_dimension": 11, "rank": 14, "field": 3,
        "tensor": "full_polynomial", "variables": cnf.variables,
        "clauses": len(cnf.clauses), "base_cnf_sha256": base_hash,
        "cnf_sha256": digest(cnf.dimacs().encode()), "constraint_packets": reports,
        "scope": "Exact target, ordered original clauses and artifact hashes; no SAT/UNSAT conclusion"}, packets


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--manifest", type=Path, default=ROOT / "results/P_6_3/rank14/status.json")
    p.add_argument("--packets", type=Path)
    p.add_argument("--write-packets", type=Path)
    p.add_argument("--output", type=Path)
    args = p.parse_args()
    cnf, report, packets = reconstruct(json.loads(args.manifest.read_text()), args.packets)
    if args.write_packets:
        destination = args.write_packets.resolve()
        if not destination.is_relative_to(ROOT / ".work"):
            p.error("generated inputs belong under this repository's ignored .work")
        destination.mkdir(parents=True, exist_ok=True)
        for name, contents in packets:
            (destination / name).write_bytes(contents)
    report["artifact_sha256"] = {
        name: digest((ROOT / name).read_bytes()) for name in
        ["code/P_6_3/encode.py", "code/P_6_3/constraints.py", "code/P_6_3/four_evaluations.py",
         "code/P_6_3/tail_sorting.py", "code/P_6_3/reconstruct.py"]}
    report["artifact_sha256"]["code/P_6_3/monomial_input_tail_support.py"] = digest(
        (ROOT / "code/P_6_3/monomial_input_tail_support.py").read_bytes())
    report["artifact_sha256"]["code/P_6_3/endpoint_plane_tail_support.py"] = digest(
        (ROOT / "code/P_6_3/endpoint_plane_tail_support.py").read_bytes())
    report["artifact_sha256"]["code/P_6_3/adjacent_tail_distinctness.py"] = digest(
        (ROOT / "code/P_6_3/adjacent_tail_distinctness.py").read_bytes())
    report["artifact_sha256"]["code/P_6_3/factor_class_capacity.py"] = digest(
        (ROOT / "code/P_6_3/factor_class_capacity.py").read_bytes())
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix(".tmp")
        temporary.write_text(json.dumps(report, indent=2) + "\n")
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
