#!/usr/bin/env python3
"""Export complete literal tight-factor domains for representative3."""
from pathlib import Path
import hashlib,json,importlib.util,argparse
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_minor_obstruction18';ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_minor_obstruction18');a=ap.parse_args();out=a.output;out.mkdir(parents=True,exist_ok=True)
d=json.loads((P/'data.json').read_text());assert hashlib.sha256((P/'verify.py').read_bytes()).hexdigest()==d['verifier_sha256']=='91a2945ce51d6f06e8c5b7242ca2ed83e259afef536db245f4301a6800988c36'
for p,h in d['dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
sp=importlib.util.spec_from_file_location('rep3_domain_helper',P/'verify.py');V=importlib.util.module_from_spec(sp);sp.loader.exec_module(V);first=V.C['survivors'][3]['fixed_first'];dom=V.D.branch_domains(first,0);tight=[p for p in V.D.GEOMETRY if p['local']in dom['tight']];assert not dom['near'] and dom['U']==dom['V'];domains=[]
for t,q in enumerate(first):
 raw=[z for p in tight if V.parity(q,p['local']) for z in p['radical_basis']];eq=sorted(set(z>>1 for z in raw));basis=[b>>1 for b in dom['U'][t]['basis_covectors8']];assert set(V.D.span(basis))=={b for b in range(128)if all(not V.parity(b,z)for z in eq)};domains.append((eq,basis))
ln=lambda xs:'['+','.join(map(str,xs))+']';vec=lambda xs:'!['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceData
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

def tightInputs3 : List TightInput3 := ['''+','.join('⟨'+','.join(map(str,[p['local'],p['physical'],p['rank']]))+','+ln(p['radical_basis'])+'⟩'for p in tight)+''']
def rawConstraints3 (t : Fin 13) : List ℕ := tightInputs3.flatMap (fun p =>
  if incidenceFlags p.input (firstCodes 3 t)=true then p.kernelInputs else [])
def domains3 : Fin 13 → LinearDomain7 := '''+vec(['⟨'+ln(eq)+','+ln(bs)+'⟩'for eq,bs in domains])+'''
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
''';(out/'DomainData.lean').write_text(s)
(out/'OriginalRows.lean').write_text('''import sl3_F_2.flag_middle_ten_minor_obstruction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep3Chain
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem original_rows_good3 : GeneratorRowsGood generators3
    (fun t => vec 4 (firstCodes 3 t).val) literalTarget196 originalRows3 originalRhs3 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep3Chain
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.original_rows_good3
''');print('13 complete ordinary domains;263 generators;196 originalrows')
