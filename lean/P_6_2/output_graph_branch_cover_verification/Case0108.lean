import P_6_2.output_graph_branch_cover_verification.Case0108Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0108

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 23698198

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,6,5,4,7,7,8,6,7,7,6,5,8,6,7,3,6,4,5,6,7,7,6,4,7,7,8,5,6,8,7,4,5,5,4,5,8,6,7,5,6,8,7,4,7,7,8,4,5,7,6,5,4,8,5,5,6,6,5,8,7,9,6,5,4,8,5,4,5,7,6,6,5,7,4,7,8,8,7,7,8,8,7,8,7,9,6,6,7,9,8,9,8,12,9,6,5,7,4,5,6,6,5,5,4,8,5,6,7,9,8,4,7,5,6,5,6,6,5,5,8,4,5,8,9,7,6,5,6,6,5,4,7,5,6,6,7,5,4,7,10,6,7,7,10,6,7,8,9,7,6,6,9,7,8,9,10,10,9,6,7,5,4,5,8,4,5,5,6,6,5,6,9,7,8,4,5,5,4,7,6,8,5,7,8,6,5,8,7,7,4,7,6,8,5,8,9,9,8,10,9,9,6,9,10,8,7,7,8,6,5,10,9,9,6,8,9,9,8,9,8,10,7,8,7,7,4,9,10,8,7,9,8,10,7,8,9,9,8]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,10,11,9,8,14,15,13,12,128,129,131,130,132,133,135,134,138,139,137,136,142,143,141,140,146,147,145,144,150,151,149,148,152,153,155,154,156,157,159,158,18,19,17,16,22,23,21,20,24,25,27,26,28,29,31,30,32,33,35,34,36,37,39,38,42,43,41,40,46,47,45,44,160,161,163,162,164,165,167,166,170,171,169,168,174,175,173,172,178,179,177,176,182,183,181,180,184,185,187,186,188,189,191,190,50,51,49,48,54,55,53,52,56,57,59,58,60,61,63,62,64,65,67,66,68,69,71,70,74,75,73,72,78,79,77,76,192,193,195,194,196,197,199,198,202,203,201,200,206,207,205,204,210,211,209,208,214,215,213,212,216,217,219,218,220,221,223,222,82,83,81,80,86,87,85,84,88,89,91,90,92,93,95,94,96,97,99,98,100,101,103,102,106,107,105,104,110,111,109,108,224,225,227,226,228,229,231,230,234,235,233,232,238,239,237,236,242,243,241,240,246,247,245,244,248,249,251,250,252,253,255,254,114,115,113,112,118,119,117,116,120,121,123,122,124,125,127,126]
def profileRows : Array Nat := #[59,90,108,143,1,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0108
