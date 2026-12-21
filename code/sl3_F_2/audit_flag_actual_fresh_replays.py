"""Authenticate completed isolated fresh actual FLAG-case Lean replays.

This post-audit does not substitute for compilation. It requires the successful
reproducer receipts, every separately rebuilt object and log, and unchanged
frozen source/input/reproducer bytes. It preserves all original primary receipts.
"""
import argparse
import datetime
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[2]
STD = {"propext", "Classical.choice", "Quot.sound"}
ACTUAL = STD | {"Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1"}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def check_pins(meta, keys):
    total = 0
    for key in keys:
        for relative, expected in meta[key].items():
            assert sha(ROOT/relative) == expected, (key, relative)
            total += 1
    return total


def case(base, number):
    name = f"flag_middle_ten_rep{number}_mode_reduction18"
    folder = ROOT/"lean/sl3_F_2"/name
    meta_path = folder/"verification.json"
    original = meta_path.read_bytes()
    meta = json.loads(original)
    pins = check_pins(meta, ["formal_source_hashes", "input_hashes"])
    reproducer = ROOT/meta["reproducer"]
    assert sha(reproducer) == meta["reproducer_sha256"]
    output = base/f"rep{number}"
    receipt_path = output/"replay.json"
    replay = json.loads(receipt_path.read_text())
    assert replay["status"] == f"FRESH_SOURCE_ACTUAL_REP{number}_ORDINARY_COMPLETION_IMPOSSIBLE_REPLAY_PASS"
    assert replay["new_sources_compiled"] == len(meta["compile_sources"])
    assert replay["source_hashes_checked"] == len(meta["formal_source_hashes"])
    assert replay["generated_exports_byte_checked"] == meta["generated_exports_byte_count"]
    assert set(replay["qualified_actual_axioms"]) == ACTUAL
    assert set(replay["qualified_generic_axioms"]) == STD
    assert replay["new_native_premises"] == 0
    assert replay["production_changed"] is False
    assert replay["global_tensor_rank_claim"] is None
    assert len(replay["records"]) == len(meta["compile_sources"])+1
    rebuilt = []
    for source in meta["compile_sources"]:
        relative = Path(source).relative_to("lean")
        obj = output/"lib"/relative.with_suffix(".olean")
        assert obj.is_file() and not obj.is_symlink(), obj
        module = str(relative.with_suffix("")).replace("/", ".")
        log = output/(module.replace(".", "_")+".log")
        text = log.read_text()
        assert "error:" not in text and "sorryAx" not in text
        for raw in re.findall(r"depends on axioms:\s*\[([^]]*)\]", text, re.S):
            assert {x.strip() for x in raw.split(",")} <= ACTUAL, (source, raw)
        rebuilt.append(dict(source=source, rebuilt_olean_sha256=sha(obj), compile_log_sha256=sha(log)))
    for exported in (output/"generated").glob("*.lean"):
        assert exported.read_bytes() == (folder/exported.name).read_bytes()
    alias = (output/"PublicAlias.log").read_text()
    parsed = [{x.strip() for x in raw.split(",")} for raw in
              re.findall(r"depends on axioms:\s*\[([^]]*)\]", alias, re.S)]
    assert parsed == [ACTUAL, ACTUAL, STD, STD, STD]
    assert meta_path.read_bytes() == original
    result = dict(replay, independent_audit_completed_utc=utc(),
                  independent_post_auditor=str(Path(__file__).relative_to(ROOT)),
                  independent_post_auditor_sha256=sha(__file__),
                  reproducer_sha256=sha(reproducer), frozen_primary_receipt_sha256=sha(meta_path),
                  source_and_input_pins_rechecked_after_replay=pins,
                  all_inventoried_compile_objects_fresh_regular_files=True,
                  exact_export_bytes_rechecked=True, original_primary_receipt_preserved=True,
                  rebuilt_objects=rebuilt, actual_no_FLAG_five_complete=False)
    dest = ROOT/"results/sl3_F_2"/name/"actual_parent_audit.json"
    assert not dest.exists(), ("preserve existing audit", dest)
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(json.dumps(result, indent=2)+"\n")
    return dict(representative=number, audit=str(dest.relative_to(ROOT)), sha256=sha(dest),
                status=result["status"], elapsed_seconds=replay["elapsed_seconds"],
                modules=len(meta["compile_sources"]), exports=meta["generated_exports_byte_count"],
                frozen_pins=pins)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--base", required=True)
    parser.add_argument("--cases", nargs="+", type=int, choices=[26, 1, 5], default=[26, 1, 5])
    args = parser.parse_args()
    for number in args.cases:
        print(json.dumps(case(ROOT/args.base, number), indent=2), flush=True)


if __name__ == "__main__":
    main()
