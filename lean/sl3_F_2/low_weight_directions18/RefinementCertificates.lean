import sl3_F_2.low_weight_directions18.Main

namespace Sl3Rank.LowWeightDirections
open Matrix Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def evenUbC (r i : ℕ) : ℤ :=
  if r=0 then -Kr 18 2 i else if r=1 then -Kr 18 3 i else
  if r=2 then (if i≤5 then 1 else 0) else if r=3 then (if i≤6 then 1 else 0) else
  if i%2=1 then 1 else 0
def evenUbR (r : ℕ) : ℤ := if r=2 then 1 else if r=3 then 36 else 0
def evenLambda : List ℤ := [2,1,1216,64,20]
def evenMu : List ℤ := [-14,-8]

theorem even_certificate : farkasOK 19 5 2 evenUbC evenUbR (domainEqC 18) (domainEqR 8)
    (fun r => evenLambda.getD r 0) (fun e => evenMu.getD e 0)=true := by decide +kernel

def repeatedMoments : List ℕ := [2,3,4,15,17,18]
def repeatedUbC (r i : ℕ) : ℤ :=
  if r<6 then -Kr 18 (repeatedMoments.getD r 0) i else
  if r=6 then (if i≤5 then 1 else 0) else if i≤6 then 1 else 0
def repeatedUbR (r : ℕ) : ℤ := if r=0 then -256 else if r=6 then 1 else if r=7 then 27 else 0
def repeatedLambda : List ℤ := [272,95,16,1,102,496,178176,6144]
def repeatedMu : List ℤ := [-1088,-666]

theorem repeated_certificate : farkasOK 19 8 2 repeatedUbC repeatedUbR (domainEqC 18) (domainEqR 8)
    (fun r => repeatedLambda.getD r 0) (fun e => repeatedMu.getD e 0)=true := by decide +kernel

end Sl3Rank.LowWeightDirections
#print axioms Sl3Rank.LowWeightDirections.even_certificate
#print axioms Sl3Rank.LowWeightDirections.repeated_certificate
