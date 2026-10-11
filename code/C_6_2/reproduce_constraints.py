#!/usr/bin/env python3
"""Regenerate exactly the approved packets recorded for the C6/r11 run.

The retained status manifest authenticates each packet's exact bytes. Scratch
packet files are not needed to reproduce them. No packet is written to the
active search directory by this script.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from constraints import sorting_packet, pure_input_packet, pure_output_packet
from cardinality import support_cardinality_packet

ROOT = Path(__file__).resolve().parents[2]


def regenerate(manifest, destination):
    if destination.resolve() == (ROOT / ".work/agent1/packets").resolve():
        raise ValueError("reproduction must use a separate scratch packet directory")
    destination.mkdir(parents=True, exist_ok=True)
    generators = {"0001_sorting.json": sorting_packet,
                  "0002_pure_inputs.json": pure_input_packet,
                  "0003_pure_outputs.json": pure_output_packet}
    output = []
    recorded = manifest["constraint_packets"]
    unexpected = {p.name for p in destination.glob("*.json")} - {p["file"] for p in recorded}
    if unexpected:
        raise ValueError(f"reproduction directory contains unrelated packets: {sorted(unexpected)}")
    for record in recorded:
        name = record["file"]
        if name == "0004_cardinality.json":
            packet = support_cardinality_packet(record["lean_artifacts"], approved=True)
        elif name in generators:
            packet = generators[name]()
        else:
            raise ValueError(f"no reviewed generator for recorded packet {name}")
        contents = (json.dumps(packet) + "\n").encode()
        digest = hashlib.sha256(contents).hexdigest()
        if digest != record["sha256"] and name == "0001_sorting.json":
            # Reproduce the original packet's metadata schema exactly; its
            # clauses and variables equal the current C6/r11 generator.
            for key in ("dimension", "rank", "tensor"):
                packet.pop(key)
            contents = (json.dumps(packet) + "\n").encode()
            digest = hashlib.sha256(contents).hexdigest()
        if digest != record["sha256"] or len(packet["clauses"]) != record["clauses"]:
            raise ValueError(f"regenerated packet does not match recorded inputs: {name}")
        temporary = destination / (name + ".tmp")
        temporary.write_bytes(contents)
        temporary.replace(destination / name)
        output.append({"file": name, "sha256": digest, "clauses": len(packet["clauses"])})
    return output


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--manifest", type=Path, default=ROOT / "results/C_6_2/rank11/status.json")
    parser.add_argument("--output", type=Path, default=ROOT / ".work/agent1/reproduced_packets")
    args = parser.parse_args()
    print(json.dumps(regenerate(json.loads(args.manifest.read_text()), args.output), indent=2))
