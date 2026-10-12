import P_6_2.output_graph_branch_cover_verification.Case0062Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0062

def nodeCount : Nat := 1066
def rootIndex : Nat := 1065
def caseKey : Nat := 1654614

def weights : Array Nat := #[0,3,3,6,3,4,4,5,3,4,4,5,4,7,3,6,3,4,4,5,4,3,7,6,6,5,5,4,5,6,6,7,3,4,4,5,6,5,5,4,4,3,7,6,5,6,6,7,4,7,3,6,5,6,6,7,5,6,6,7,4,7,7,10,3,4,6,7,6,5,7,6,6,5,7,6,7,8,6,7,4,7,5,8,5,6,8,9,7,8,6,7,6,9,7,10,4,7,5,8,7,8,6,7,5,6,8,9,6,9,7,10,7,8,6,7,8,7,9,8,8,7,9,8,7,8,10,11,4,5,5,6,5,8,4,7,5,8,4,7,8,9,5,6,7,6,6,5,6,7,7,8,8,9,5,6,9,8,8,7,7,6,6,5,8,9,5,6,6,7,7,8,9,8,8,7,8,9,5,6,7,10,6,9,7,10,6,9,8,9,9,10,5,4,6,5,6,7,5,6,6,7,5,6,9,8,6,5,6,7,5,6,5,8,6,9,7,10,4,7,8,9,7,8,6,7,5,6,7,10,4,7,5,8,6,9,8,9,7,8,9,8,6,5,8,9,7,8,8,9,7,8,9,8,10,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,10,11,8,9,14,15,12,13,16,17,18,19,20,21,22,23,26,27,24,25,30,31,28,29,34,35,32,33,38,39,36,37,40,41,42,43,44,45,46,47,50,51,48,49,54,55,52,53,56,57,58,59,60,61,62,63,128,129,130,131,132,133,134,135,138,139,136,137,142,143,140,141,144,145,146,147,148,149,150,151,154,155,152,153,158,159,156,157,162,163,160,161,166,167,164,165,168,169,170,171,172,173,174,175,178,179,176,177,182,183,180,181,184,185,186,187,188,189,190,191,64,65,66,67,68,69,70,71,74,75,72,73,78,79,76,77,80,81,82,83,84,85,86,87,90,91,88,89,94,95,92,93,98,99,96,97,102,103,100,101,104,105,106,107,108,109,110,111,114,115,112,113,118,119,116,117,120,121,122,123,124,125,126,127,192,193,194,195,196,197,198,199,202,203,200,201,206,207,204,205,208,209,210,211,212,213,214,215,218,219,216,217,222,223,220,221,226,227,224,225,230,231,228,229,232,233,234,235,236,237,238,239,242,243,240,241,246,247,244,245,248,249,250,251,252,253,254,255]
def profileRows : Array Nat := #[106,77,177,1,62,2,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0062
