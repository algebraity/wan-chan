import P_6_2.output_graph_branch_cover_verification.Case0047Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0047

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1518966

def weights : Array Nat := #[0,3,3,4,3,6,4,5,3,4,6,5,4,5,5,4,3,4,6,5,4,5,5,4,6,5,9,6,5,4,6,3,3,4,6,5,6,7,7,6,4,7,7,8,5,8,6,7,6,5,9,6,7,6,8,5,7,8,10,9,6,7,7,6,3,6,4,5,4,7,7,8,6,7,7,6,5,6,8,7,6,7,7,6,5,6,8,7,9,8,10,7,6,5,9,6,4,5,5,4,5,6,8,7,5,8,6,7,4,7,7,8,7,6,8,5,6,5,9,6,8,9,9,8,5,6,8,7,3,4,4,7,6,7,5,8,6,5,7,8,7,6,6,7,6,5,7,8,7,6,6,7,9,6,10,9,8,5,7,6,4,3,5,6,7,6,6,7,5,6,6,9,6,7,5,8,7,4,8,7,8,5,7,6,8,7,9,10,7,6,6,7,4,5,3,6,5,6,6,9,7,6,6,7,6,5,7,8,7,6,6,7,6,5,7,8,10,7,9,8,7,4,8,7,7,6,6,7,8,7,9,10,8,9,7,10,7,8,8,11,10,7,9,8,9,6,10,9,11,10,10,11,8,7,9,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,12,13,14,15,8,9,10,11,17,16,19,18,21,20,23,22,29,28,31,30,25,24,27,26,32,33,34,35,36,37,38,39,44,45,46,47,40,41,42,43,49,48,51,50,53,52,55,54,61,60,63,62,57,56,59,58,64,65,66,67,68,69,70,71,76,77,78,79,72,73,74,75,81,80,83,82,85,84,87,86,93,92,95,94,89,88,91,90,96,97,98,99,100,101,102,103,108,109,110,111,104,105,106,107,113,112,115,114,117,116,119,118,125,124,127,126,121,120,123,122,128,129,130,131,132,133,134,135,140,141,142,143,136,137,138,139,145,144,147,146,149,148,151,150,157,156,159,158,153,152,155,154,160,161,162,163,164,165,166,167,172,173,174,175,168,169,170,171,177,176,179,178,181,180,183,182,189,188,191,190,185,184,187,186,192,193,194,195,196,197,198,199,204,205,206,207,200,201,202,203,209,208,211,210,213,212,215,214,221,220,223,222,217,216,219,218,224,225,226,227,228,229,230,231,236,237,238,239,232,233,234,235,241,240,243,242,245,244,247,246,253,252,255,254,249,248,251,250]
def profileRows : Array Nat := #[57,78,147,1,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else #[]

def getRow (i : Nat) : RawCachedBranchRow :=
  (rowBlock (i / 64)).getD (i % 64) default

def getNode (i : Nat) : RawBranchNode := (getRow i).node
def getSpanIndex (i : Nat) : Nat := (getRow i).spanIndex
def getStabilizerMask (i : Nat) : Nat := (getRow i).stabilizerMask
def getTransitionRefs (i : Nat) : Array Nat := (getRow i).transitionRefs
def getDescriptorRef (i : Nat) : Nat := (getRow i).descriptorRef
def getWeight (i : Nat) : Nat := weights.getD i 0
def getOriginalPoint (i : Nat) : Nat := originalPoints.getD i 0
def getProfileRow (i : Nat) : Nat := profileRows.getD i 0

end TanukiP62.OutputGraphBranchCover.Case0047
