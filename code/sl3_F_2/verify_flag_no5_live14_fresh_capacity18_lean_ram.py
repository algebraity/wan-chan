"""Fresh actual-to-CNF no-five/live-fourteen verification; all CNF bytes in RAM.

The retained unconditional lower18/cap/lift objects are read only. Four new
sources are rebuilt in an isolated library. The complete Lean CNF is dumped
only to a new owned tmpfs directory, compared byte for byte with the admitted
eighteen-packet prefix plus the new in-memory emitter, and then removed.
"""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[2]
REL = Path("lean/sl3_F_2/flag_no5_live14_fresh_capacity18")
LEAN = Path("/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean")
MATHLIB = Path("/tmp/sl3rank-mathlib-4.34.1")
PREFIX_SHA = "a5ce52bc14c505a9e70712a5ef35678e4e64952b1594d2b1d2503f688fd0ac0c"


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def source_closure(initial):
    todo = list(initial)
    result = {}
    while todo:
        path = todo.pop()
        key = str(path.relative_to(ROOT))
        if key in result:
            continue
        result[key] = sha(path)
        for name in re.findall(r"^import ([\w.]+)$", path.read_text(), re.M):
            dep = ROOT/"lean"/Path(*name.split(".")).with_suffix(".lean")
            if dep.exists():
                todo.append(dep)
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--ram", type=Path, required=True)
    parser.add_argument("--work-out", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--cpu", type=int, default=56)
    args = parser.parse_args()
    args.work_out.mkdir(parents=True, exist_ok=True)
    assert not (args.work_out/"lib").exists(), "Fresh isolated output library required"
    prefix_path = ROOT/".work/sl3_F_2/admitted_tau18.json"
    active_manifest_bytes = prefix_path.read_bytes()
    active_manifest = json.loads(active_manifest_bytes)
    assert len(active_manifest) >= 18
    prefix_bytes = (json.dumps(active_manifest[:18], indent=2)+"\n").encode()
    assert hashlib.sha256(prefix_bytes).hexdigest() == PREFIX_SHA
    assert (args.ram/"Final.olean").is_file() and (args.ram/"BlockedLiftsFinal.olean").is_file()
    ram_pins = {str(args.ram/n): sha(args.ram/n) for n in ["Final.olean", "BlockedLiftsFinal.olean"]}
    reproducer_sha = sha(__file__)
    allowed = set(json.loads((ROOT/"lean/sl3_F_2/flag_commuting_no5_capacity18/verification.json").read_text())["qualified_axioms"])
    assert len(allowed) == 127
    new_sources = [ROOT/REL/(n+".lean") for n in ["CNF", "Points", "Semantics", "Main"]]
    pins = source_closure(new_sources)
    original_no5 = (ROOT/"lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json").read_bytes()
    records = []
    start = utc()
    tick = time.monotonic()
    cache = ROOT/"lean/.lake/build/lib/lean"
    lib = args.work_out/"lib"
    lib.mkdir()
    for p in cache.iterdir():
        if p.name != "sl3_F_2":
            (lib/p.name).symlink_to(p, target_is_directory=p.is_dir())
    package = lib/"sl3_F_2"
    package.mkdir()
    for p in (cache/"sl3_F_2").iterdir():
        if p.name != REL.name:
            (package/p.name).symlink_to(p, target_is_directory=p.is_dir())
    local = package/REL.name
    local.mkdir()
    paths = [args.ram, lib, cache, MATHLIB/".lake/build/lib/lean"]
    paths += sorted((MATHLIB/".lake/packages").glob("*/.lake/build/lib/lean"))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))

    def compile(source, target, name, exact=None):
        began = time.monotonic()
        command = ["taskset", "-c", str(args.cpu), str(LEAN)]
        if not source.is_relative_to(ROOT):
            command += ["-R", str(source.parent)]
        cp = subprocess.run(command+["-o", str(target), str(source)],
                            cwd=ROOT, env=env, capture_output=True, text=True)
        text = cp.stdout+cp.stderr
        (args.work_out/(name+".log")).write_text(text)
        assert cp.returncode == 0 and "error:" not in text and "sorryAx" not in text, text[-8000:]
        parsed = [{v.strip() for v in raw.split(",")} for raw in
                  re.findall(r"depends on axioms:\s*\[([^]]*)\]", text, re.S)]
        assert all(values <= allowed for values in parsed), parsed
        if exact is not None:
            assert parsed and all(values == exact for values in parsed), parsed
        records.append(dict(source=str(source), seconds=time.monotonic()-began,
                            source_sha256=sha(source), output_olean_sha256=sha(target),
                            printed_axiom_counts=[len(values) for values in parsed]))
        print(name, "PASS", records[-1]["seconds"], flush=True)

    for source in new_sources:
        compile(source, local/(source.stem+".olean"), source.stem)
    with tempfile.TemporaryDirectory(prefix="sl3-no5-live14-", dir="/dev/shm") as temporary:
        ram = Path(temporary)
        dump = ram/"full.cnf"
        source = ram/"NoFiveLive14FreshFinal.lean"
        source.write_text(f'''import Final
import BlockedLiftsFinal
import sl3_F_2.flag_no5_live14_fresh_capacity18.Main
namespace Sl3Rank.Sl3.RamNoFiveLive14FreshCapacity18
set_option pp.fullNames true
theorem model_unconditional
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ σ : ℕ → Bool,(Sat.toCNF Sat.FlagNoFiveLive14FreshCapacity.encode).eval σ=true :=
  Sat.FlagNoFiveLive14FreshCapacity.encode_sat RamAffineCap12.unsat
    RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#eval show IO Unit from do
  let s := Sat.FlagNoFiveLive14FreshCapacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
end Sl3Rank.Sl3.RamNoFiveLive14FreshCapacity18
''')
        compile(source, ram/"NoFiveLive14FreshFinal.olean", "UnconditionalFinal", exact=allowed)
        sys.path.insert(0, str(ROOT/"code/sat"))
        sys.path.insert(0, str(ROOT/"code/verification"))
        import check_centralizer as cc
        from sl3 import TAU
        import flag_no5_live14_fresh_capacity18 as suffix
        cc.TERMS = 18
        enc = cc.encode(TAU)
        assert (enc.n, len(enc.clauses)) == (225133, 667195)
        prefix = json.loads(prefix_bytes)
        assert len(prefix) == 18 and prefix[-1]["name"] == "flag_commuting_no5_capacity18"
        packet_pins = {}
        for row in prefix:
            packet_path = Path(row["clauses_file"])
            assert sha(packet_path) == row["clauses_sha256"]
            packet_pins[str(packet_path)] = sha(packet_path)
            packet = json.loads(packet_path.read_text())
            assert packet["start_var"] == enc.n
            enc.n = packet["variables"]
            enc.clauses.extend(packet["clauses"])
        assert (enc.n, len(enc.clauses)) == (1143112, 3186367)
        tail, counts, origins = suffix.build()
        enc.n = tail.n
        enc.clauses.extend(tail.clauses)
        expected = (f"p cnf {enc.n} {len(enc.clauses)}\n"+
                    "".join(" ".join(map(str, c))+" 0\n" for c in enc.clauses)).encode()
        actual = dump.read_bytes()
        assert actual == expected, dict(actual=hashlib.sha256(actual).hexdigest(),
                                        expected=hashlib.sha256(expected).hexdigest())
        final_cnf_sha256 = hashlib.sha256(actual).hexdigest()
    assert prefix_path.read_bytes() == active_manifest_bytes
    assert sha(__file__) == reproducer_sha, "Reproducer changed during audit"
    for path, expected in ram_pins.items():
        assert sha(path) == expected, ("Existing RAM object changed", path)
    assert (ROOT/"lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json").read_bytes() == original_no5
    for key, value in pins.items():
        assert sha(ROOT/key) == value, key
    inputs = [Path(__file__), ROOT/"code/sl3_F_2/flag_no5_live14_fresh_capacity18.py",
              ROOT/"code/sl3_F_2/pencil_capacity18.py",
              ROOT/"code/sl3_F_2/flag_six_common_lines_capacity18.py",
              ROOT/"code/sat/check_centralizer.py", ROOT/"code/verification/sl3.py",
              ROOT/"proofs/sl3_F_2/flag_slack_lines18/data.json",
              ROOT/"lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json"]
    result = dict(status="UNCONDITIONAL_RAW_ONLY_NO_FLAG_FIVE_AND_FLAG_LIVE14_MODEL_EXACT_FULL_CNF_LEAN_PASS",
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  records=records, qualified_axioms=sorted(allowed), axiom_count=127,
                  new_native_premises=0, fresh_sources_compiled=4, formal_source_hashes=pins,
                  input_hashes={str(p.relative_to(ROOT)): sha(p) for p in inputs},
                  existing_RAM_object_hashes=ram_pins,
                  admitted_prefix_manifest_sha256=PREFIX_SHA, admitted_packet_pins=packet_pins,
                  counts=counts, full_variables=enc.n, full_clauses=len(enc.clauses),
                  full_CNF_sha256=final_cnf_sha256, lean_python_byte_identical=True,
                  all_CNF_bytes_tmpfs_only=True, owned_tmpfs_dump_removed=True,
                  existing_RAM_sources_and_holders_unchanged=True, production_admitted=False,
                  actual_representative_fresh_source_audits_separate=True, global_rank_claim=None)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps({k: v for k, v in result.items()
                      if k not in ["records", "qualified_axioms", "formal_source_hashes", "input_hashes", "admitted_packet_pins"]}, indent=2))


if __name__ == "__main__":
    main()
