import P_6_2.output_graph_branch_cover_verification.Case0856Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0856

def nodeCount : Nat := 1001
def rootIndex : Nat := 1000
def caseKey : Nat := 8593692944

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,5,3,5,4,6,4,6,3,5,5,7,4,6,6,8,6,8,6,8,5,7,5,7,3,3,5,5,6,6,8,8,6,6,6,6,7,7,7,7,4,4,6,6,5,5,7,7,7,7,7,7,6,6,6,6,4,4,4,4,5,5,5,5,5,5,7,7,4,4,6,6,7,7,7,7,6,6,6,6,8,8,10,10,5,5,7,7,5,7,5,7,6,8,6,8,6,8,8,10,5,7,7,9,6,8,6,8,5,7,5,7,7,9,9,11,4,6,6,8,4,4,4,4,7,7,7,7,5,5,7,7,6,6,8,8,5,5,5,5,6,6,6,6,6,6,8,8,5,5,7,7,5,7,5,7,8,10,8,10,6,8,8,10,7,9,9,11,4,6,4,6,5,7,5,7,5,7,7,9,4,6,6,8,4,6,6,8,5,7,7,9,7,9,7,9,6,8,6,8,5,7,7,9,4,6,6,8,8,10,8,10,5,7,5,7,7,7,9,9,8,8,10,10,10,10,10,10,9,9,9,9,6,6,8,8,5,5,7,7,9,9,9,9,6,6,6,6]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,24,25,26,27,16,17,18,19,64,65,66,67,72,73,74,75,88,89,90,91,80,81,82,83,192,193,194,195,200,201,202,203,216,217,218,219,208,209,210,211,128,129,130,131,136,137,138,139,152,153,154,155,144,145,146,147,4,5,6,7,12,13,14,15,28,29,30,31,20,21,22,23,68,69,70,71,76,77,78,79,92,93,94,95,84,85,86,87,196,197,198,199,204,205,206,207,220,221,222,223,212,213,214,215,132,133,134,135,140,141,142,143,156,157,158,159,148,149,150,151,32,33,34,35,40,41,42,43,56,57,58,59,48,49,50,51,96,97,98,99,104,105,106,107,120,121,122,123,112,113,114,115,224,225,226,227,232,233,234,235,248,249,250,251,240,241,242,243,160,161,162,163,168,169,170,171,184,185,186,187,176,177,178,179,36,37,38,39,44,45,46,47,60,61,62,63,52,53,54,55,100,101,102,103,108,109,110,111,124,125,126,127,116,117,118,119,228,229,230,231,236,237,238,239,252,253,254,255,244,245,246,247,164,165,166,167,172,173,174,175,188,189,190,191,180,181,182,183]
def profileRows : Array Nat := #[165,1,54,2,216,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else (if b < 12 then (if b < 10 then (if b < 9 then rowBlock00008 else rowBlock00009) else (if b < 11 then rowBlock00010 else rowBlock00011)) else (if b < 14 then (if b < 13 then rowBlock00012 else rowBlock00013) else (if b < 15 then rowBlock00014 else rowBlock00015)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0856
