import P_6_2.output_graph_branch_cover_verification.Case0069Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0069

def nodeCount : Nat := 1066
def rootIndex : Nat := 1065
def caseKey : Nat := 1791830

def weights : Array Nat := #[0,3,3,6,3,4,4,5,3,4,4,5,4,3,7,6,3,4,4,5,4,3,7,6,4,3,7,6,7,4,8,5,3,6,4,7,6,7,5,6,6,7,5,6,7,6,8,7,6,7,5,6,7,6,8,7,7,6,8,7,10,7,9,6,3,4,6,7,4,7,5,8,6,5,7,6,5,6,8,9,6,5,7,6,5,6,8,9,7,4,10,7,8,7,9,8,4,5,5,6,5,8,4,7,7,6,6,5,6,7,7,8,7,6,6,5,6,7,7,8,8,5,9,6,9,8,8,7,3,4,6,7,6,5,7,6,4,7,5,8,5,6,8,9,6,5,7,6,7,4,10,7,5,6,8,9,8,7,9,8,4,5,5,6,7,6,6,5,5,8,4,7,6,7,7,8,7,6,6,5,8,5,9,6,6,7,7,8,9,8,8,7,6,5,9,8,7,8,8,9,7,8,8,9,6,9,9,12,9,6,10,7,8,7,11,10,8,7,11,10,9,10,10,11,5,4,6,5,6,7,5,6,6,7,5,6,5,8,6,9,8,5,7,4,7,6,8,7,7,6,8,7,8,9,7,8]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16,19,18,21,20,23,22,25,24,27,26,29,28,31,30,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,49,48,51,50,53,52,55,54,57,56,59,58,61,60,63,62,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,113,112,115,114,117,116,119,118,121,120,123,122,125,124,127,126,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,81,80,83,82,85,84,87,86,89,88,91,90,93,92,95,94,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,145,144,147,146,149,148,151,150,153,152,155,154,157,156,159,158,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,177,176,179,178,181,180,183,182,185,184,187,186,189,188,191,190,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,241,240,243,242,245,244,247,246,249,248,251,250,253,252,255,254,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,209,208,211,210,213,212,215,214,217,216,219,218,221,220,223,222]
def profileRows : Array Nat := #[98,85,153,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0069
