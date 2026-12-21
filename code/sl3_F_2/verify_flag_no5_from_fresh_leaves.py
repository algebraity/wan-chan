"""Replay the actual no-five composition against the three fresh leaf libraries.

The frozen original reproducer and inventories remain unchanged. This stronger
composition check loads reps26/1/5 from their isolated, independently rebuilt
libraries; the other seven cases retain their separately recorded root audits.
"""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

ROOT = Path(__file__).resolve().parents[2]
REL = Path("lean/sl3_F_2/flag_near5_exclusion18")
LEAN = Path("/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean")
MATHLIB = Path("/tmp/sl3rank-mathlib-4.34.1")


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--base", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--cpu", type=int, default=56)
    args = parser.parse_args()
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/"lib").exists(), "Fresh composition library required"
    meta_path = ROOT/REL/"actual_verification.json"
    original = meta_path.read_bytes()
    meta = json.loads(original)

    def pins():
        for key in ["formal_source_hashes", "input_hashes", "leaf_receipt_hashes"]:
            for path, expected in meta[key].items():
                assert sha(ROOT/path) == expected, (key, path)

    pins()
    allowed = set(meta["qualified_axioms"])
    assert len(allowed) == 74
    cache = ROOT/"lean/.lake/build/lib/lean"
    leaf_libraries = {}
    leaf_receipts = {}
    earlier_audits = [
        "flag_middle_ten_final_mode_reduction18/actual_parent_audit.json",
        "flag_middle_ten_rep2_mode_reduction18/actual_parent_audit.json",
        "flag_middle_ten_minor_obstruction18/rep3_parent_audit.json",
        "flag_middle_ten_rep4_mode_reduction18/actual_parent_audit.json",
        "flag_middle_ten_static_ram_replacements18/actual_parent_audit.json",
        "flag_middle_ten_rep27_mode_reduction18/actual_parent_audit.json",
    ]
    earlier_receipts = {}
    for relative in earlier_audits:
        path = ROOT/"results/sl3_F_2"/relative
        audit = json.loads(path.read_text())
        assert "PASS" in audit["status"] and audit["new_native_premises"] == 0
        earlier_receipts[str(path.relative_to(ROOT))] = sha(path)
    for number in [26, 1, 5]:
        name = f"flag_middle_ten_rep{number}_mode_reduction18"
        folder = ROOT/args.base/f"rep{number}"
        replay = json.loads((folder/"replay.json").read_text())
        assert replay["status"] == f"FRESH_SOURCE_ACTUAL_REP{number}_ORDINARY_COMPLETION_IMPOSSIBLE_REPLAY_PASS"
        audit_path = ROOT/"results/sl3_F_2"/name/"actual_parent_audit.json"
        audit = json.loads(audit_path.read_text())
        assert audit["status"] == replay["status"]
        assert audit["all_inventoried_compile_objects_fresh_regular_files"] is True
        assert audit["original_primary_receipt_preserved"] is True
        leaf_libraries[name] = folder/"lib/sl3_F_2"/name
        leaf_receipts[str(audit_path.relative_to(ROOT))] = sha(audit_path)
        assert (leaf_libraries[name]/"Main.olean").is_file()
        assert not (leaf_libraries[name]/"Main.olean").is_symlink()
    lib = output/"lib"
    lib.mkdir()
    for p in cache.iterdir():
        if p.name != "sl3_F_2":
            (lib/p.name).symlink_to(p, target_is_directory=p.is_dir())
    package = lib/"sl3_F_2"
    package.mkdir()
    for p in (cache/"sl3_F_2").iterdir():
        if p.name == REL.name:
            continue
        target = leaf_libraries.get(p.name, p)
        (package/p.name).symlink_to(target, target_is_directory=True)
    local = package/REL.name
    local.mkdir()
    for p in (cache/"sl3_F_2"/REL.name).iterdir():
        if p.stem in {"Cases", "FlagTransport", "Main"}:
            continue
        target = p
        for number in [26, 1, 5]:
            candidate = ROOT/args.base/f"rep{number}/lib/sl3_F_2"/REL.name/p.name
            if candidate.is_file() and not candidate.is_symlink():
                target = candidate
                break
        (local/p.name).symlink_to(target)
    paths = [lib, cache, MATHLIB/".lake/build/lib/lean"]
    paths += sorted((MATHLIB/".lake/packages").glob("*/.lake/build/lib/lean"))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
    records = []
    start = utc()
    tick = time.monotonic()

    def compile(source, target):
        began = time.monotonic()
        cp = subprocess.run(["taskset", "-c", str(args.cpu), str(LEAN), "-o", str(target), str(source)],
                            cwd=ROOT, env=env, capture_output=True, text=True)
        text = cp.stdout+cp.stderr
        (output/(source.stem+".log")).write_text(text)
        assert cp.returncode == 0 and "error:" not in text and "sorryAx" not in text, text[-8000:]
        parsed = [{x.strip() for x in raw.split(",")} for raw in
                  re.findall(r"depends on axioms:\s*\[([^]]*)\]", text, re.S)]
        assert parsed and all(values == allowed for values in parsed), parsed
        records.append(dict(source=str(source), source_sha256=sha(source),
                            rebuilt_olean_sha256=sha(target), seconds=time.monotonic()-began))
        print(source.name, "PASS", records[-1]["seconds"], flush=True)

    for name in ["Cases", "FlagTransport", "Main"]:
        compile(ROOT/REL/(name+".lean"), local/(name+".olean"))
    alias = output/"PublicAlias.lean"
    alias.write_text(meta["public_alias_source"])
    compile(alias, output/"PublicAlias.olean")
    pins()
    assert meta_path.read_bytes() == original
    for path, expected in leaf_receipts.items():
        assert sha(ROOT/path) == expected
    for path, expected in earlier_receipts.items():
        assert sha(ROOT/path) == expected
    result = dict(status="ACTUAL_NO_FLAG_FIVE_LIVE14_COMPOSITION_USING_THREE_FRESH_LEAF_LIBRARIES_PASS",
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  records=records, formal_pins=len(meta["formal_source_hashes"]),
                  input_pins=len(meta["input_hashes"]), leaf_receipt_pins=len(meta["leaf_receipt_hashes"]),
                  independent_fresh_leaf_audit_hashes=leaf_receipts,
                  earlier_seven_representative_root_audit_hashes=earlier_receipts,
                  three_new_leaf_imports_use_independently_rebuilt_objects=True,
                  other_seven_actual_cases_have_separate_root_replays=True,
                  actual_no_FLAG_five_complete=True, qualified_axioms=sorted(allowed),
                  new_native_premises=0, original_frozen_composition_receipt_preserved=True,
                  frozen_composition_receipt_sha256=sha(meta_path),
                  reproducer=str(Path(__file__).relative_to(ROOT)), reproducer_sha256=sha(__file__),
                  production_changed=False, intrinsic_restriction_rank_claim=False,
                  global_tensor_rank_claim=None)
    (output/"replay.json").write_text(json.dumps(result, indent=2)+"\n")
    target = ROOT/"results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json"
    assert not target.exists(), ("Preserve existing root audit", target)
    target.write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps({k: v for k, v in result.items() if k not in ["records", "qualified_axioms"]}, indent=2))


if __name__ == "__main__":
    main()
