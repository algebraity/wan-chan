"""Finite viable-side addresses, compatible-pair dispatch and full old-certificate metadata."""
import hashlib,json
from pathlib import Path
ROOT=Path('/hdd/math/sl3_tensor_rank')
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
PREP=Path('.work/agent3/sem12_line_certificate_cover_preparation/preparation.json')
PREP_SHA='e0d509fba2a790f20a4f32451349469bb6124ee12571fa6ac593f1895ceeba96'
NS='Sl3Rank.Sl3.Sem12SevenEightLineModes'
def packed(values,width):
 return hex(sum(v<<(width*i)for i,v in enumerate(values)))
def export():
 assert hashlib.sha256((ROOT/PREP).read_bytes()).hexdigest()==PREP_SHA
 d=json.loads((ROOT/PREP).read_text());apps=d['applications'];assert len(apps)==266
 at=[v for case in d['case_side_viable_modes']for side in case for v in side+[5670]*(13-len(side))]
 assert len(at)==390
 s=f'import sl3_F_2.{NAME}.ActualLineModeChoices\nimport sl3_F_2.{NAME}.LineCertificateApplication\n\nnamespace {NS}\nopen Matrix Finset Bits\nset_option maxHeartbeats 60000000\nset_option maxRecDepth 200000\n\n'
 for name,width,values in [('viablePositionData',4,d['mode_positions']),('viableSideAddressData',13,at),('pairDispatchData',9,[v for case in d['pair_dispatch']for row in case for v in row]),('applicationCaseData',4,[a['case']for a in apps]),('applicationModeAData',13,[a['modeA']for a in apps]),('applicationModeCData',13,[a['modeC']for a in apps])]:
  s+=f'def {name} : ℕ := {packed(values,width)}\n'
 s+="""
def viablePosition (n : Fin 5670) : ℕ := packedEntry 4 viablePositionData n.val
def viableSideAddress (k : Fin 15) (side : Bool) (p : ℕ) : ℕ :=
  packedEntry 13 viableSideAddressData ((2*k.val+(if side then 0 else 1))*13+p)
def pairDispatchIndex (k : Fin 15) (a c : Fin 13) : ℕ :=
  packedEntry 9 pairDispatchData ((k.val*13+a.val)*13+c.val)
def lineApplicationCase (i : Fin 266) : Fin 15 :=
  ⟨packedEntry 4 applicationCaseData i.val%15,by omega⟩
def lineApplicationModeA (i : Fin 266) : Fin 5670 :=
  ⟨packedEntry 13 applicationModeAData i.val%5670,by omega⟩
def lineApplicationModeC (i : Fin 266) : Fin 5670 :=
  ⟨packedEntry 13 applicationModeCData i.val%5670,by omega⟩
abbrev ViableSideAddressCheck (n : Fin 5670) : Prop :=
  modeKind n=2 → viablePosition n<13 ∧
    viableSideAddress (modeCase n) (modeSide n) (viablePosition n)=n.val
abbrev ViablePairDispatchCheck (k : Fin 15) (a c : Fin 13) : Prop :=
  let na : Fin 5670:=⟨viableSideAddress k true a.val%5670,by omega⟩
  let nc : Fin 5670:=⟨viableSideAddress k false c.val%5670,by omega⟩
  viableSideAddress k true a.val<5670 → viableSideAddress k false c.val<5670 →
  (∀ j,OriginalCodePairAt k j (modeCode na j) (modeCode nc j)) →
  pairDispatchIndex k a c<266 ∧
    lineApplicationCase ⟨pairDispatchIndex k a c%266,by omega⟩=k ∧
    lineApplicationModeA ⟨pairDispatchIndex k a c%266,by omega⟩=na ∧
    lineApplicationModeC ⟨pairDispatchIndex k a c%266,by omega⟩=nc
abbrev VerifiedLineApplication (i : Fin 266) : Prop :=
  ∃ cert : Sem12SevenEightSlots.LiteralFamily.Certificate,
    FullLineMetadataMatches (lineApplicationCase i) (lineApplicationModeA i)
      (lineApplicationModeC i) cert.metadata
"""
 s+=f'\nend {NS}\n'
 files={'LineViablePairDefs.lean':s}
 for b in range(89):
  size=min(64,5670-64*b)
  s=f'import sl3_F_2.{NAME}.LineViablePairDefs\n\nnamespace {NS}\nopen Matrix Finset Bits\nset_option maxHeartbeats 60000000\nset_option maxRecDepth 200000\n\n'
  s+=f'theorem viable_side_addresses_{b:03d} : ∀ i : Fin {size}, ViableSideAddressCheck ⟨{64*b}+i.val,by omega⟩ := by decide +kernel\n'
  s+=f'\nend {NS}\n#print axioms {NS}.viable_side_addresses_{b:03d}\n'
  files[f'LineViableAddresses{b:03d}.lean']=s
 for k in range(15):
  s=f'import sl3_F_2.{NAME}.LineViablePairDefs\n\nnamespace {NS}\nopen Matrix Finset Bits\nset_option maxHeartbeats 60000000\nset_option maxRecDepth 200000\n\n'
  s+=f'theorem viable_pair_dispatch_{k:02d} : ∀ a c : Fin 13, ViablePairDispatchCheck {k} a c := by decide +kernel\n'
  s+=f'\nend {NS}\n#print axioms {NS}.viable_pair_dispatch_{k:02d}\n'
  files[f'LineViablePairCase{k:02d}.lean']=s
 for b in range(34):
  rr=apps[8*b:8*(b+1)]
  s=f'import sl3_F_2.{NAME}.LineViablePairDefs\n\nnamespace {NS}\nopen Matrix Finset Bits\nset_option maxHeartbeats 60000000\nset_option maxRecDepth 200000\n\n'
  s+=f'theorem verified_line_applications_{b:02d} (i : Fin {len(rr)}) : VerifiedLineApplication ⟨{8*b}+i.val,by omega⟩ := by\n  fin_cases i\n'
  for a in rr:
   s+=f'  · exact ⟨Sem12SevenEightSlots.LiteralFamily.Collection.certificate{a["certificate_index"]:03d},by decide +kernel⟩\n'
  s+=f'\nend {NS}\n#print axioms {NS}.verified_line_applications_{b:02d}\n'
  files[f'LineVerifiedApplications{b:02d}.lean']=s
 return files
if __name__=='__main__':
 for name,body in export().items():
  p=ROOT/'lean/sl3_F_2'/NAME/name;assert not p.exists()or p.read_text()==body;p.write_text(body)
 print('WROTE',len(export()),'finite and metadata sources; no accepted gate implied')
