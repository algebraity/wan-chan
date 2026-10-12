import P_6_2.output_graph_branch_cover_verification.Case1168Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1168

def nodeCount : Nat := 1033
def rootIndex : Nat := 1032
def caseKey : Nat := 8877359504

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,3,5,5,4,4,6,6,3,5,5,7,4,6,6,8,6,6,8,8,5,5,7,7,3,5,5,7,6,8,8,10,6,6,8,8,7,7,9,9,4,6,6,8,5,7,7,9,7,7,9,9,6,6,8,8,4,4,4,4,5,5,5,5,5,7,5,7,4,6,4,6,7,7,7,7,6,6,6,6,8,10,8,10,5,7,5,7,5,5,5,5,6,6,6,6,6,8,6,8,5,7,5,7,6,6,6,6,5,5,5,5,7,9,7,9,4,6,4,6,4,4,6,6,7,7,9,9,5,7,7,9,6,8,8,10,5,5,7,7,6,6,8,8,6,8,8,10,5,7,7,9,5,5,7,7,8,8,10,10,6,8,8,10,7,9,9,11,4,4,6,6,5,5,7,7,5,7,7,9,4,6,6,8,4,6,4,6,5,7,5,7,7,7,7,7,6,6,6,6,5,7,5,7,4,6,4,6,8,8,8,8,5,5,5,5,7,9,7,9,8,10,8,10,10,10,10,10,9,9,9,9,6,8,6,8,5,7,5,7,9,9,9,9,6,6,6,6]
def originalPoints : Array Nat := #[0,1,2,3,20,21,22,23,24,25,26,27,12,13,14,15,64,65,66,67,84,85,86,87,88,89,90,91,76,77,78,79,192,193,194,195,212,213,214,215,216,217,218,219,204,205,206,207,128,129,130,131,148,149,150,151,152,153,154,155,140,141,142,143,4,5,6,7,16,17,18,19,28,29,30,31,8,9,10,11,68,69,70,71,80,81,82,83,92,93,94,95,72,73,74,75,196,197,198,199,208,209,210,211,220,221,222,223,200,201,202,203,132,133,134,135,144,145,146,147,156,157,158,159,136,137,138,139,32,33,34,35,52,53,54,55,56,57,58,59,44,45,46,47,96,97,98,99,116,117,118,119,120,121,122,123,108,109,110,111,224,225,226,227,244,245,246,247,248,249,250,251,236,237,238,239,160,161,162,163,180,181,182,183,184,185,186,187,172,173,174,175,36,37,38,39,48,49,50,51,60,61,62,63,40,41,42,43,100,101,102,103,112,113,114,115,124,125,126,127,104,105,106,107,228,229,230,231,240,241,242,243,252,253,254,255,232,233,234,235,164,165,166,167,176,177,178,179,188,189,190,191,168,169,170,171]
def profileRows : Array Nat := #[53,1,30,2,188,4,216,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 17 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else (if b < 12 then (if b < 10 then (if b < 9 then rowBlock00008 else rowBlock00009) else (if b < 11 then rowBlock00010 else rowBlock00011)) else (if b < 14 then (if b < 13 then rowBlock00012 else rowBlock00013) else (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1168
