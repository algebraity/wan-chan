import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceData
import sl3_F_2.flag_near5_exclusion18.LinearDomains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
namespace Sl3Rank.BinaryMinor.Rep3Chain
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
structure TightInput3 where
  input : Fin 16
  physical : ℕ
  rank : ℕ
  kernelInputs : List ℕ

def tightInputs3 : List TightInput3 := [⟨8,64,4,[1,4,64,128]⟩,⟨11,67,6,[1,66]⟩,⟨13,97,6,[1,96]⟩,⟨15,99,4,[1,62,92,130]⟩]
def rawConstraints3 (t : Fin 13) : List ℕ := tightInputs3.flatMap (fun p =>
  if incidenceFlags p.input (firstCodes 3 t)=true then p.kernelInputs else [])
def domains3 : Fin 13 → LinearDomain7 := ![⟨[0,31,33,46,48,65],[6,10]⟩,⟨[0,48],[1,2,4,8,48,64]⟩,⟨[0,48],[1,2,4,8,48,64]⟩,⟨[0,31,46,48,65],[6,10,50]⟩,⟨[0,33],[2,4,8,16,33,64]⟩,⟨[0,33],[2,4,8,16,33,64]⟩,⟨[0,33],[2,4,8,16,33,64]⟩,⟨[0,31,46,65],[6,10,50,81]⟩,⟨[0,31,46,65],[6,10,50,81]⟩,⟨[0,2,32,64],[1,4,8,16]⟩,⟨[0,2,32,48,64],[1,4,8]⟩,⟨[0,2,32,33,64],[4,8,16]⟩,⟨[0,2,32,33,48,64],[4,8]⟩]
def basis3 (t : Fin 13) : List ℕ := (domains3 t).basisMasks

theorem tightGeometry3 : ∀ p∈tightInputs3,p.physical=physical p.input ∧
    codeWeight 3 p.input=p.rank ∧ rankRows 8 (List.ofFn (contrRows p.physical))=p.rank ∧
    ∀ z∈p.kernelInputs,z<256 ∧ kernel8 p.physical z=true := by decide +kernel

theorem all_domains_good3 : ∀ t : Fin 13,(domains3 t).good := by decide +kernel

theorem all_domain_equations3 : ∀ t : Fin 13,((domains3 t).equations.all
    (fun z => decide (z∈(rawConstraints3 t).map (fun w => w/2))))=true := by decide +kernel

theorem raw_constraints_bounded3 : ∀ t : Fin 13,(rawConstraints3 t).all
    (fun z => decide (z<256))=true := by decide +kernel

theorem source_generator_coverage3 : ∀ t : Fin 13,(basis3 t).all (fun u =>
    (basis3 t).all (fun v => decide (∃ p,(generators3 p).slot=t ∧
      (generators3 p).left=u ∧ (generators3 p).right=v)))=true := by decide +kernel
end Sl3Rank.BinaryMinor.Rep3Chain
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.source_generator_coverage3
