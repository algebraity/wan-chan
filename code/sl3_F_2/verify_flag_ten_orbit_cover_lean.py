#!/usr/bin/env python3
"""Fresh-source replay of the complete actual canonical ten-representative cover.

All nine local sorting, restricted-map and actual-origin sources
are hash checked and recompiled into an isolated
workspace overlay, followed by explicit full-premise public theorem aliases.
No solver, production metadata, or retained RAM holder is modified.
"""
import argparse, datetime, hashlib, json, os, pathlib, re, subprocess, time
ROOT = pathlib.Path(__file__).resolve().parents[2]
REL = pathlib.Path('lean/sl3_F_2/flag_minimal_live13_middle_ten_codes18')
LEAN = pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB = pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
STD = {'propext', 'Classical.choice', 'Quot.sound'}
ACTUAL = STD | {'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'} | {f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
def utc(): return datetime.datetime.now(datetime.timezone.utc).isoformat()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--output',default='.work/agent3/flag_ten_orbit_cover_replay')
    ns=ap.parse_args(); output=ROOT/ns.output; output.mkdir(parents=True,exist_ok=True)
    meta=json.loads((ROOT/REL/'orbit_verification.json').read_text())
    pins=meta['formal_source_hashes']
    for path,digest in meta['input_hashes'].items():
        assert sha(ROOT/path)==digest, ('input hash mismatch',path)
    data=json.loads((ROOT/'proofs/sl3_F_2/flag_minimal_live13_middle_ten_codes18/data.json').read_text())
    vec=lambda xs:'!['+','.join(map(str,xs))+']'
    fc='!['+','.join(vec(r['fixed_first']) for r in data['survivors'])+']'
    assert 'def firstCodes : Fin 64 → Fin 13 → Fin 16 := '+fc in (ROOT/REL/'FirstCodes.lean').read_text()
    od=(ROOT/REL/'OrbitData.lean').read_text();rs=data['all64_case_transports']
    expected={'orbitAut':('Fin 16',vec([r['inverse_automorphism_index'] for r in rs])),
      'orbitRep':('Fin 64',vec([r['representative'] for r in rs])),
      'orbitOrderFn':('Fin 13 → Fin 13','!['+','.join(vec([r['whole_term_permutation'].index(t) for t in range(13)]) for r in rs)+']'),
      'orbitOrderInvFn':('Fin 13 → Fin 13','!['+','.join(vec(r['whole_term_permutation']) for r in rs)+']')}
    for name,(typ,lit) in expected.items():assert f'def {name} : Fin 64 → {typ} := '+lit in od,name
    maps='!['+','.join('⟨'+vec(r['W_coordinate_images'])+','+vec(r['quotient_input_images'])+'⟩' for r in data['stabilizer'])+']'
    assert 'def stabilizerMaps : Fin 16 → StabilizerMap := '+maps in od
    inv=vec([r['inverse_automorphism_index'] for r in data['stabilizer']])
    assert 'def stabilizerInverse : Fin 16 → Fin 16 := '+inv in (ROOT/REL/'StabilizerOrigin.lean').read_text()
    for path,digest in pins.items():
        assert sha(ROOT/path)==digest, ('source hash mismatch',path)
    sources={pathlib.Path(path).stem:ROOT/path for path in pins if pathlib.Path(path).parent==REL and pathlib.Path(path).stem in meta['compile_sources']}
    ordered=[]; seen=set()
    def visit(name):
        if name in seen:return
        seen.add(name)
        for dep in re.findall(r'^import sl3_F_2\.flag_minimal_live13_middle_ten_codes18\.(\w+)$',sources[name].read_text(),re.M):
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
        compile_file(sources[name],output/'lib/sl3_F_2/flag_minimal_live13_middle_ten_codes18'/f'{name}.olean',name)
    alias=output/'PublicAlias.lean'
    alias.write_text('import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ActualTen\nnamespace Sl3Rank.Sl3.FlagTenOrbitReplay\nopen Matrix Finset Bits FlagTenCodes\ntheorem actual_full_premise_ten_cover\n    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)\n    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :\n    ∃ (j : Fin 64),j∈([0,1,2,3,4,5,10,14,26,27] : List (Fin 64)) ∧\n    ∃ (s : Fin 16) (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)\n      (F : Decomp (Fin 4) (Fin 7) (Fin 7) 13),\n      T=D.map (stabilizerG s) (stabilizerG s) (stabilizerG s) ∧ T.eval=tau ∧\n      subspaceLive T.b (radical tau (vec 8 1))=13 ∧\n      F.eval=tau.map R Q Q ∧ (∀ t,F.a t=vec 4 (firstCodes j t).val) ∧\n      selected T=selected D ∧ ∃ e : Fin 13 ≃ selected D,∀ t,\n        F.a t=R*ᵥ T.b (e t) ∧ F.b t=Q*ᵥ T.a (e t) ∧ F.c t=Q*ᵥ T.c (e t) ∧\n        T.a (e t) ⬝ᵥ vec 8 1=0 ∧ T.c (e t) ⬝ᵥ vec 8 1=0 := actual_ten_representatives D hD hl\nend Sl3Rank.Sl3.FlagTenOrbitReplay\n#print axioms Sl3Rank.Sl3.FlagTenOrbitReplay.actual_full_premise_ten_cover\n#print axioms Sl3Rank.Sl3.FlagTenCodes.whole_term_permutation_of_histogram\n#print axioms Sl3Rank.Sl3.FlagTenCodes.stabilizer_target\n')
    out=compile_file(alias,output/'PublicAlias.olean','PublicAlias')
    parsed=[set(x.strip() for x in raw.split(',')) for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',out,re.S)]
    assert parsed==[ACTUAL,STD,STD],parsed
    receipt={'status':'FRESH_SOURCE_ACTUAL_CANONICAL_TEN_REPRESENTATIVE_COVER_REPLAY_PASS','started_utc':started,'stopped_utc':utc(),
      'elapsed_seconds':time.monotonic()-tick,'new_sources_compiled':len(sources),'source_hashes_checked':len(pins),'qualified_actual_axioms':sorted(ACTUAL),'qualified_generic_axioms':sorted(STD),
      'records':records,'new_native_premises':0,'actual_no_FLAG_five_complete':False,'production_changed':False,'global_tensor_rank_claim':None}
    (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps({k:v for k,v in receipt.items() if k!='records'},indent=2))
if __name__=='__main__':main()
