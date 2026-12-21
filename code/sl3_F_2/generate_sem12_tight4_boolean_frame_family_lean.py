"""Export all bounded Boolean frame controls, reusing the accepted64 controls."""
import hashlib
import json
from pathlib import Path

ROOT = Path('/hdd/math/sl3_tensor_rank')
HERE = ROOT/'lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18'
PREP = ROOT/'.work/agent3/sem12_tight4_positive_frame_catalogue_preparation/preparation.json'
PREP_SHA = 'd0e21796a1fd11b7a99535d7ae1c767baf191b435023c88d72bbe6e7df7663ef'
MOD = 'sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.'
NS = 'Sl3Rank.BooleanFrameControls'


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def export():
    assert digest(PREP) == PREP_SHA
    pilot = HERE/'BooleanFrameControlPilot.lean'
    assert digest(pilot) == '5568fa6a0f624510aee76aa4452152735920f98daed1752890e2132226d43fcd'
    assert digest(HERE/'BooleanFrameControlSound.lean') == \
        '11092e0b2ad18371bc158ab0c8af4fc64f107810d98e89f283be216962038791'
    data = json.loads(PREP.read_text())
    records = data['code_witness_records']
    assert len(records) == 65536
    chosen = [next(i for i, (k, c, w) in enumerate(records)
                   if k == 0 and (w-1)//576 == rep) for rep in range(59)]
    chosen += [0, 1]
    for predicate in [lambda k, c, w: k == 0 and ((w-1)//48)%12 != 0,
                      lambda k, c, w: k == 0 and ((w-1)//24)%2 == 1,
                      lambda k, c, w: k == 0 and (w-1)%24 != 0]:
        chosen.append(next(i for i, row in enumerate(records)
                           if i not in chosen and predicate(*row)))
    assert len(set(chosen)) == 64
    assert 'def pilotCodes : Fin 64 → ℕ := ![' + ','.join(map(str, chosen)) + ']' in pilot.read_text()
    old = {code: i for i, code in enumerate(chosen)}
    texts = {}
    texts['BooleanFrameFamilyTypes'] = f'''import {MOD}BooleanFrameControlPilot
import Lean.Elab.Tactic.Omega

namespace {NS}

def FrameBlockGood (block : ℕ) : Prop := ∀ i : Fin 256,
  ∃ kernel partner w, WitnessCheck (256*block+i.val) kernel partner w

theorem bounded_frame_code_block (code : Fin 65536) :
    ∃ block i : Fin 256, 256*block.val+i.val=code.val := by
  have h := code.isLt
  refine ⟨⟨code.val/256, by omega⟩, ⟨code.val%256, by omega⟩, ?_⟩
  omega

end {NS}
#print axioms {NS}.bounded_frame_code_block
'''
    for block in range(256):
        name = f'BooleanFrameCheck{block:03d}'
        s = f'''import {MOD}BooleanFrameFamilyTypes

namespace {NS}
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

'''
        for i in range(256):
            code = 256*block+i
            if code in old:
                continue
            k, p, w = records[code]
            s += f'private theorem frameControl_{i:03d} : WitnessCheck {code} {k} {p} {w} := by\n  decide +kernel\n\n'
        s += f'theorem boolean_frame_block_{block:03d} : FrameBlockGood {block} := by\n  intro i\n  fin_cases i\n'
        for i in range(256):
            code = 256*block+i
            k, p, w = records[code]
            proof = f'boolean_pilot64_control_checks ⟨{old[code]}, by decide⟩' if code in old else f'frameControl_{i:03d}'
            s += f'  · exact ⟨{k}, {p}, {w}, {proof}⟩\n'
        s += f'\nend {NS}\n#print axioms {NS}.boolean_frame_block_{block:03d}\n'
        texts[name] = s
    texts['BooleanFrameFamilyMain'] = ''.join(f'import {MOD}BooleanFrameCheck{b:03d}\n' for b in range(256)) + f'''
namespace {NS}
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

theorem all_boolean_frame_blocks : ∀ block : Fin 256, FrameBlockGood block.val := by
  intro block
  fin_cases block
''' + ''.join(f'  · exact boolean_frame_block_{b:03d}\n' for b in range(256)) + f'''
theorem all_65536_boolean_frame_controls : ∀ code : Fin 65536,
    ∃ kernel partner w, WitnessCheck code.val kernel partner w := by
  intro code
  obtain ⟨block, i, h⟩ := bounded_frame_code_block code
  obtain ⟨kernel, partner, w, hc⟩ := all_boolean_frame_blocks block i
  exact ⟨kernel, partner, w, h ▸ hc⟩

end {NS}
#print axioms {NS}.all_boolean_frame_blocks
#print axioms {NS}.all_65536_boolean_frame_controls
'''
    texts['ActualFrameCatalogue'] = f'''import {MOD}BooleanFrameControlSound
import {MOD}BooleanFrameFamilyMain

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames

theorem actual_canonical_tight4_frame_catalogue {{r : ℕ}}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4) :
    ∃ e : Fin 4 ≃ tightActive D, ∃ w : ℕ,
      NormalizesPair (fun t => D.a (e t)) (fun t => D.c (e t)) w := by
  exact BooleanSoundness.actual_canonical_tight4_frame_cover_of_boolean_cover
    D hD hw BooleanFrameControls.all_65536_boolean_frame_controls

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.actual_canonical_tight4_frame_catalogue
'''
    sources = {}
    for name, s in texts.items():
        p = HERE/(name+'.lean')
        assert not p.exists(), p
        p.write_text(s)
        sources[str(p.relative_to(ROOT))] = digest(p)
    publics = {name: [NS+'.bounded_frame_code_block'] if name == 'BooleanFrameFamilyTypes' else
               [NS+f'.boolean_frame_block_{name[-3:]}'] if name.startswith('BooleanFrameCheck') else
               [NS+'.all_boolean_frame_blocks', NS+'.all_65536_boolean_frame_controls'] if name == 'BooleanFrameFamilyMain' else
               ['Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.actual_canonical_tight4_frame_catalogue']
               for name in texts}
    manifest = HERE/'boolean_frame_family_source_manifest.json'
    assert not manifest.exists()
    manifest.write_text(json.dumps(dict(status='UNCOMPILED_COMPLETE_BOOLEAN_FRAME_FAMILY_SOURCES',
        generator_sha256=digest(Path(__file__)), preparation_sha256=PREP_SHA, formal_source_hashes=sources,
        public_theorems=publics, reused_accepted_pilot_codes=chosen,
        new_literal_kernel_decisions=65536-64, total_bounded_codes=65536,
        block_count=256, block_size=256, singular_controls=45376, nonsingular_controls=20160,
        compilation_order=['BooleanFrameFamilyTypes', 'BooleanFrameCheck018'] +
            [f'BooleanFrameCheck{b:03d}' for b in range(256) if b != 18] +
            ['BooleanFrameFamilyMain', 'ActualFrameCatalogue']), indent=2)+'\n')
    return dict(path=str(manifest.relative_to(ROOT)), sha256=digest(manifest), new_sources=len(sources))


if __name__ == '__main__':
    print(json.dumps(export(), indent=2))
