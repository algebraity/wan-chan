#!/usr/bin/env python3
"""Export the315 reviewed rep2 single-mode duals and28 live-capacity cases."""
from pathlib import Path
import argparse,json,hashlib
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep2_mode_reduction18');ns=ap.parse_args();out=ns.output;out.mkdir(parents=True,exist_ok=True)
p=R/'proofs/sl3_F_2/flag_middle_ten_rep2_mode_reduction18/data.json';assert hashlib.sha256(p.read_bytes()).hexdigest()=='64d7c51f6260d4d8bf879c044656b02959193d63f574d570f40c40a2d8348056';d=json.loads(p.read_text())
for name,digest in d['dependencies'].items():assert hashlib.sha256((R/name).read_bytes()).hexdigest()==digest,name
rows=d['all343_single_mode_choices'];masks=[r.get('separator196',0)for r in rows];assert len(masks)==343 and sum(bool(m)for m in masks)==315
vec=lambda xs:'!['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_middle_ten_rep2_mode_reduction18.DomainData
import sl3_F_2.flag_near5_exclusion18.OneModeSeparator
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionLive
namespace Sl3Rank.BinaryMinor.Rep2Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

def modeSeparators2 : Fin 343 → ℕ := '''+vec(masks)+'''
def literalTarget196 : Tensor3 (Fin 4) (Fin 7) (Fin 7) :=
  fun k i j => bitF target196 (49*k.val+7*i.val+j.val)

def modeSeparatorGood2 (c : Fin 343) : Prop :=
  tensorFunctional (modeSeparators2 c) literalTarget196=1 ∧
    ∀ t : Fin 13,∀ j : Fin 7,((domains2 (slotDomain2 c t)).basisMasks.all
      (fun b => decide (vec 7 b ⬝ᵥ separatorRow (modeSeparators2 c)
        (vec 4 (firstCodes 2 t).val) j=0)))=true
instance instDecidableRep2ModeGood (c : Fin 343) : Decidable (modeSeparatorGood2 c) := by
  unfold modeSeparatorGood2
  infer_instance

theorem residual_live_capacity2 : ∀ c : Fin 343,modeSeparators2 c=0 →
    basisLiveCapacity7 (fun t => (domains2 (slotDomain2 c t)).basisMasks)
      oppositeRadicalProjection≤10 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep2Domains
#print axioms Sl3Rank.BinaryMinor.Rep2Domains.residual_live_capacity2
''';(out/'ModeSeparatorData.lean').write_text(s)
for n in range(22):
 lo=16*n;hi=min(343,lo+16)
 (out/f'ModeSeparatorCheck{n:02d}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep2_mode_reduction18.ModeSeparatorData
namespace Sl3Rank.BinaryMinor.Rep2Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem mode_separator_good_{n:02d} : ∀ c : Fin 343,{lo}≤c.val → c.val<{hi} →
    modeSeparators2 c≠0 → modeSeparatorGood2 c := by decide +kernel
end Sl3Rank.BinaryMinor.Rep2Domains
#print axioms Sl3Rank.BinaryMinor.Rep2Domains.mode_separator_good_{n:02d}
''')
print('315 one-mode separators;28 live-capacity residuals;22 kernel chunks')
