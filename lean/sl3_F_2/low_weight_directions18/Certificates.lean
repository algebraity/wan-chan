import sl3_F_2.domain_macwilliams.Main

namespace Sl3Rank.LowWeightDirections
open Matrix Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def lowPrefix (d ceiling k : ℕ) : ℤ := if k<d then 1 else if k≤6 then ceiling+1 else 256

def lambda4 : List ℤ := [0,379,129,21,0,0,0,0,0,0,0,0,0,0,0,0,145,685,0,0,0,209408,0,0,39424,0,0,0,0,0,0,0,0,0,0,0,0]
def mu4 : List ℤ := [-1484,-919]
theorem certificate4 : farkasOK 19 37 2 (domainUbC 18)
    (domainUbR 18 0 (lowPrefix 4 3)) (domainEqC 18) (domainEqR 8)
    (fun i => lambda4.getD i 0) (fun i => mu4.getD i 0)=true := by decide +kernel

def lambda5 : List ℤ := [0,12,5,1,0,0,0,0,0,0,0,0,0,0,1,5,12,36,0,0,0,0,11136,0,384,0,0,0,0,0,0,0,0,0,0,0,0]
def mu5 : List ℤ := [-63,-36]
theorem certificate5 : farkasOK 19 37 2 (domainUbC 18)
    (domainUbR 18 0 (lowPrefix 5 11)) (domainEqC 18) (domainEqR 8)
    (fun i => lambda5.getD i 0) (fun i => mu5.getD i 0)=true := by decide +kernel

def lambda6 : List ℤ := [0,272,95,16,0,0,0,0,0,0,0,0,0,0,1,0,102,496,0,0,0,0,0,178176,6144,0,0,0,0,0,0,0,0,0,0,0,0]
def mu6 : List ℤ := [-1088,-666]
theorem certificate6 : farkasOK 19 37 2 (domainUbC 18)
    (domainUbR 18 0 (lowPrefix 6 15)) (domainEqC 18) (domainEqR 8)
    (fun i => lambda6.getD i 0) (fun i => mu6.getD i 0)=true := by decide +kernel

end Sl3Rank.LowWeightDirections
#print axioms Sl3Rank.LowWeightDirections.certificate6
