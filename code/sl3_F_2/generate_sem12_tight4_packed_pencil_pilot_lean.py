"""Export a pure computational packed-pencil checker and64 witness controls."""
import hashlib
import json
from pathlib import Path

ROOT = Path('/hdd/math/sl3_tensor_rank')
HERE = ROOT/'lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18'
INPUT = ROOT/'.work/agent3/sem12_tight4_residual_pencil_literal_preparation/preparation.json'
INPUT_SHA = 'ebe343a7219979591f2c5a061d805f40855a6d0242010445c2b2cbb4ed3dc4d0'
MOD = 'sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.'
NS = 'Sl3Rank.PackedPencilControls'


def array(rows):
    return '![' + ','.join(array(row) if isinstance(row, list) else str(row) for row in rows) + ']'


def export():
    assert hashlib.sha256(INPUT.read_bytes()).hexdigest() == INPUT_SHA
    data = json.loads(INPUT.read_text())
    products = [frame['original_pair_products'] for frame in data['frame_records']]
    low = [4096*row['frame']+256*row['Kbits'][0]+16*row['Kbits'][1]+row['Kbits'][2]
           for row in data['exact39_lowrank_pencils']]
    tags = data['stacked_rank4_minor_hex']
    assert len(low) == len(set(low)) == 39 and len(tags) == 241664*5
    texts = {}
    texts['PackedPencilControlCore'] = f'''import Sl3RankComp.Bits
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Fin

namespace {NS}
open Sl3Rank.Bits
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

def frameProducts : Fin 59 → Fin 4 → ℕ := {array(products)}
def targetSlices : Fin 3 → ℕ := ![576,4104,260]
def lowPencilCodes : Fin 39 → ℕ := {array(low)}

def frameIndex (code : ℕ) : Fin 59 := ⟨(code/4096)%59, Nat.mod_lt _ (by decide)⟩
def evaluationWord (code : ℕ) (u : Fin 3) : ℕ :=
  (code / (![256,16,1] u))%16
def residualCode (code : ℕ) (u : Fin 3) : ℕ :=
  targetSlices u ^^^ xorSel (evaluationWord code u)
    (fun t=>frameProducts (frameIndex code) ⟨t%4,Nat.mod_lt _ (by decide)⟩) 4

def stackRow (code axis row : ℕ) : ℕ :=
  let n:=residualCode code ⟨(row/4)%3,Nat.mod_lt _ (by decide)⟩
  if axis=0 then (n >>> (4*(row%4)))%16
  else packBits 4 (fun i=>n.testBit (4*i+row%4))
def witnessAxis (tag : ℕ) : ℕ := tag/65536
def witnessRow (tag : ℕ) (i : Fin 4) : ℕ := (tag >>> (4*i.val))%16

def PencilControl (code tag : ℕ) : Prop :=
  if tag=0 then
    (∃ i : Fin 39, code=lowPencilCodes i) ∧
      rankRows 4 (List.ofFn (fun i : Fin 12=>stackRow code 0 i.val))=3 ∧
      rankRows 4 (List.ofFn (fun i : Fin 12=>stackRow code 1 i.val))=3
  else
    witnessAxis tag<2 ∧ (∀ i : Fin 4,witnessRow tag i<12) ∧
      rankRows 4 (List.ofFn (fun i : Fin 4=>stackRow code (witnessAxis tag) (witnessRow tag i)))=4

instance (code tag : ℕ) : Decidable (PencilControl code tag) := by
  unfold PencilControl
  infer_instance

theorem packed_pencil_literal_tables_bounded :
    (∀ f : Fin 59,∀ t : Fin 4,frameProducts f t<65536) ∧
    (∀ i : Fin 39,lowPencilCodes i<241664) := by
  decide +kernel

end {NS}
#print axioms {NS}.packed_pencil_literal_tables_bounded
'''
    positives = []
    seen_tags = set()
    # Both axes are deliberately present among the positive controls.
    for axis in (0, 1):
        code = next(c for c in range(241664)
                    if (tag := int(tags[5*c:5*c+5], 16)) != 0 and tag//65536 == axis)
        positives.append(code)
        seen_tags.add(int(tags[5*code:5*code+5], 16))
    for code in range(241664):
        tag = int(tags[5*code:5*code+5], 16)
        if tag and tag not in seen_tags:
            positives.append(code)
            seen_tags.add(tag)
            if len(positives) == 25:
                break
    chosen = low+positives
    assert len(chosen) == len(set(chosen)) == 64
    witnesses = [int(tags[5*c:5*c+5], 16) for c in chosen]
    s = f'''import {MOD}PackedPencilControlCore
import Mathlib.Tactic.FinCases

namespace {NS}
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000

def pilotPencilCodes : Fin 64 → ℕ := {array(chosen)}
def pilotPencilTags : Fin 64 → ℕ := {array(witnesses)}

'''
    for i, (code, tag) in enumerate(zip(chosen, witnesses)):
        s += f'private theorem pencilCase_{i:03d} : PencilControl {code} {tag} := by\n  decide +kernel\n\n'
    s += 'theorem all64_packed_pencil_pilot_controls : ∀ i : Fin 64,\n    PencilControl (pilotPencilCodes i) (pilotPencilTags i) := by\n  intro i\n  fin_cases i\n'
    s += ''.join(f'  · exact pencilCase_{i:03d}\n' for i in range(64))
    s += f'\nend {NS}\n#print axioms {NS}.all64_packed_pencil_pilot_controls\n'
    texts['PackedPencilControlPilot'] = s
    hashes = {}
    for name, text in texts.items():
        p = HERE/(name+'.lean')
        assert not p.exists(), p
        p.write_text(text)
        hashes[str(p.relative_to(ROOT))] = hashlib.sha256(p.read_bytes()).hexdigest()
    return dict(status='UNCOMPILED_PACKED_PENCIL_CHECKER_AND64_PILOT_SOURCES',
                input_preparation_sha256=INPUT_SHA, formal_source_hashes=hashes,
                lowrank_controls=39, positive_controls=25, compiler_calls=0,
                finite_cover_claim=False, actual_pencil_field_soundness_claim=False)


if __name__ == '__main__':
    print(json.dumps(export(), indent=2))
