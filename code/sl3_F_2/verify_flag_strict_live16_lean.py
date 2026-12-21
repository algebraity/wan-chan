#!/usr/bin/env python3
"""Fresh-source replay of the short actual FLAG (5,9,5) obstruction.

Frozen P5 leaf sources are hash checked; their already kernel-compiled artifacts
are imported. Every later generic/actual source is recompiled into an isolated
workspace overlay, followed by explicit full-premise public theorem aliases.
No solver, production metadata, or retained RAM holder is modified.
"""
import argparse, datetime, hashlib, json, os, pathlib, re, subprocess, time
ROOT = pathlib.Path(__file__).resolve().parents[2]
REL = pathlib.Path('lean/sl3_F_2/flag_near5_commuting_strict_live16_18')
LEAN = pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB = pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
STD = {'propext', 'Classical.choice', 'Quot.sound'}
ACTUAL = STD | {'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
def utc(): return datetime.datetime.now(datetime.timezone.utc).isoformat()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--output',default='.work/agent3/flag_strict_live16_fresh_source_replay')
    ns=ap.parse_args(); output=ROOT/ns.output; output.mkdir(parents=True,exist_ok=True)
    meta=json.loads((ROOT/REL/'verification.json').read_text())
    pins=meta['formal_source_hashes']
    for path,digest in pins.items():
        assert sha(ROOT/path)==digest, ('source hash mismatch',path)
    p5=json.loads((ROOT/'lean/sl3_F_2/flag_near5_six_double_quotient18/p5_verification.json').read_text())
    for path,digest in p5['formal_source_hashes'].items():
        assert sha(ROOT/path)==digest, ('frozen P5 mismatch',path)
    sources={pathlib.Path(path).stem:ROOT/path for path in pins if pathlib.Path(path).parent==REL and pathlib.Path(path).stem in meta['compile_sources']}
    ordered=[]; seen=set()
    def visit(name):
        if name in seen:return
        seen.add(name)
        for dep in re.findall(r'^import sl3_F_2\.flag_near5_commuting_strict_live16_18\.(\w+)$',sources[name].read_text(),re.M):
            if dep in sources:visit(dep)
        ordered.append(name)
    for name in sorted(sources):visit(name)
    cache=ROOT/'lean/.lake/build/lib/lean'
    lib=output/'lib'; lib.mkdir(parents=True,exist_ok=True)
    for child in cache.iterdir():
        target=lib/child.name
        if child.name!='sl3_F_2' and not target.exists():target.symlink_to(child,target_is_directory=child.is_dir())
    package=lib/'sl3_F_2'; package.mkdir(exist_ok=True)
    for child in (cache/'sl3_F_2').iterdir():
        target=package/child.name
        if child.name!=REL.name and not target.exists():target.symlink_to(child,target_is_directory=child.is_dir())
    local=package/REL.name; local.mkdir(exist_ok=True)
    for child in (cache/'sl3_F_2'/REL.name).iterdir():
        target=local/child.name
        if child.stem not in sources and not target.exists():target.symlink_to(child)
    paths=[output/'lib',ROOT/'lean/.lake/build/lib/lean',MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    started=utc(); tick=time.monotonic(); records=[]
    def compile_file(src,dest,label):
        dest.parent.mkdir(parents=True,exist_ok=True); begin=time.monotonic()
        cp=subprocess.run([str(LEAN),'-o',str(dest),str(src)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        (output/(label+'.log')).write_text(cp.stdout)
        assert cp.returncode==0 and 'sorryAx' not in cp.stdout and 'error:' not in cp.stdout,(label,cp.stdout[-4000:])
        for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S):
            assert {x.strip() for x in raw.split(',')}<=ACTUAL,(label,raw)
        records.append({'source':str(src.relative_to(ROOT)),'elapsed_seconds':time.monotonic()-begin,'returncode':cp.returncode})
        print(label,'PASS',flush=True)
        return cp.stdout
    for name in ordered:
        compile_file(sources[name],output/'lib/sl3_F_2/flag_near5_commuting_strict_live16_18'/f'{name}.olean',name)
    alias=output/'PublicAlias.lean'
    alias.write_text('import sl3_F_2.flag_near5_commuting_strict_live16_18.Main\nnamespace Sl3Rank.Sl3.FlagStrictReplay\nopen Matrix Finset Bits PC\n theorem actual_strict {r : ℕ} (hr : r≤18)\n  (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)\n  (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)\n  (y : Fin 8 → F2) (hy : y∈radical tau (vec 8 x)) (hy0 : y≠0) :\n  (tau.contract1 y).rank+1≤D.wt1 y := FlagStrict.five_commuting_strict hr D hD x hx ha y hy hy0\n theorem actual_live_sixteen {r : ℕ} (hr : r≤18)\n  (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)\n  (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) :\n  16≤subspaceLive D.a (radical tau (vec 8 x)) := FlagStrict.five_own_live_sixteen hr D hD x hx ha\nend Sl3Rank.Sl3.FlagStrictReplay\n#print axioms Sl3Rank.Sl3.FlagStrictReplay.actual_strict\n#print axioms Sl3Rank.Sl3.FlagStrictReplay.actual_live_sixteen\n#print axioms Sl3Rank.Sl3.FlagStrict.codeLive_ge_eleven\n')
    out=compile_file(alias,output/'PublicAlias.olean','PublicAlias')
    parsed=[set(x.strip() for x in raw.split(',')) for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',out,re.S)]
    assert parsed==[ACTUAL,ACTUAL,STD],parsed
    receipt={'status':'FRESH_SOURCE_ACTUAL_FLAG_STRICT_AND_LIVE16_REPLAY_PASS','started_utc':started,'stopped_utc':utc(),
      'elapsed_seconds':time.monotonic()-tick,'new_sources_compiled':len(sources),'frozen_p5_sources_checked':len(p5['formal_source_hashes']),
      'source_hashes_checked':len(pins),'qualified_actual_axioms':sorted(ACTUAL),'qualified_generic_axioms':sorted(STD),
      'records':records,'production_changed':False,'global_tensor_rank_claim':None}
    (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps({k:v for k,v in receipt.items() if k!='records'},indent=2))
if __name__=='__main__':main()
