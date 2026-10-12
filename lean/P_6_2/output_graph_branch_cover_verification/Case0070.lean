import P_6_2.output_graph_branch_cover_verification.Case0070Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0070

def nodeCount : Nat := 1066
def rootIndex : Nat := 1065
def caseKey : Nat := 1792854

def weights : Array Nat := #[0,3,3,6,3,4,4,5,3,4,4,5,6,5,5,4,3,4,4,5,6,5,5,4,4,3,7,6,7,4,8,5,3,6,4,7,6,7,5,6,6,7,5,6,9,8,6,5,6,7,5,6,9,8,6,5,7,6,8,7,10,7,9,6,3,4,6,7,4,7,5,8,6,5,7,6,7,8,6,7,6,5,7,6,7,8,6,7,7,4,10,7,8,7,9,8,4,5,5,6,5,8,4,7,7,6,6,5,8,9,5,6,7,6,6,5,8,9,5,6,8,5,9,6,9,8,8,7,3,4,6,7,6,5,7,6,4,7,5,8,7,8,6,7,6,5,7,6,9,6,8,5,5,6,8,9,8,7,9,8,4,5,5,6,7,6,6,5,5,8,4,7,8,9,5,6,7,6,6,5,10,7,7,4,6,7,7,8,9,8,8,7,6,5,9,8,7,8,8,9,7,8,8,9,8,11,7,10,9,6,10,7,10,9,9,8,8,7,11,10,9,10,10,11,5,4,6,5,6,7,5,6,6,7,5,6,7,10,4,7,8,5,7,4,9,8,6,5,7,6,8,7,8,9,7,8]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,17,16,19,18,23,22,21,20,25,24,27,26,31,30,29,28,32,33,34,35,38,39,36,37,40,41,42,43,46,47,44,45,49,48,51,50,55,54,53,52,57,56,59,58,63,62,61,60,96,97,98,99,102,103,100,101,104,105,106,107,110,111,108,109,113,112,115,114,119,118,117,116,121,120,123,122,127,126,125,124,64,65,66,67,70,71,68,69,72,73,74,75,78,79,76,77,81,80,83,82,87,86,85,84,89,88,91,90,95,94,93,92,128,129,130,131,134,135,132,133,136,137,138,139,142,143,140,141,145,144,147,146,151,150,149,148,153,152,155,154,159,158,157,156,160,161,162,163,166,167,164,165,168,169,170,171,174,175,172,173,177,176,179,178,183,182,181,180,185,184,187,186,191,190,189,188,224,225,226,227,230,231,228,229,232,233,234,235,238,239,236,237,241,240,243,242,247,246,245,244,249,248,251,250,255,254,253,252,192,193,194,195,198,199,196,197,200,201,202,203,206,207,204,205,209,208,211,210,215,214,213,212,217,216,219,218,223,222,221,220]
def profileRows : Array Nat := #[102,85,153,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0070
