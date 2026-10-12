import P_6_2.output_graph_branch_cover_verification.Case0064Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0064

def nodeCount : Nat := 1066
def rootIndex : Nat := 1065
def caseKey : Nat := 1669974

def weights : Array Nat := #[0,3,3,6,3,4,4,5,3,4,4,5,6,5,5,4,3,4,4,5,4,3,7,6,4,7,3,6,5,6,6,7,3,4,4,5,6,5,5,4,4,3,7,6,7,4,8,5,6,5,5,4,7,4,8,5,5,6,6,7,6,5,9,8,3,4,6,7,6,5,7,6,4,7,5,8,7,8,6,7,4,7,5,8,5,6,8,9,7,8,6,7,8,7,9,8,6,5,7,6,9,6,8,5,5,6,8,9,8,7,9,8,7,8,6,7,8,7,9,8,8,7,9,8,9,6,12,9,4,5,5,6,5,8,4,7,7,6,6,5,8,9,5,6,7,6,6,5,6,7,7,8,8,9,5,6,7,10,6,9,7,6,6,5,8,9,5,6,8,5,9,6,9,8,8,7,10,7,7,4,9,8,8,7,9,8,8,7,8,9,9,10,5,4,6,5,6,7,5,6,6,7,5,6,7,10,4,7,6,7,5,6,5,8,6,9,9,8,6,5,8,9,7,8,8,5,7,4,9,8,6,5,7,6,8,7,8,9,7,8,9,8,6,5,8,9,7,8,10,7,9,6,9,8,10,9]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,18,19,16,17,20,21,22,23,26,27,24,25,28,29,30,31,33,32,35,34,39,38,37,36,41,40,43,42,47,46,45,44,51,50,49,48,53,52,55,54,59,58,57,56,61,60,63,62,128,129,130,131,134,135,132,133,136,137,138,139,142,143,140,141,146,147,144,145,148,149,150,151,154,155,152,153,156,157,158,159,161,160,163,162,167,166,165,164,169,168,171,170,175,174,173,172,179,178,177,176,181,180,183,182,187,186,185,184,189,188,191,190,64,65,66,67,70,71,68,69,72,73,74,75,78,79,76,77,82,83,80,81,84,85,86,87,90,91,88,89,92,93,94,95,97,96,99,98,103,102,101,100,105,104,107,106,111,110,109,108,115,114,113,112,117,116,119,118,123,122,121,120,125,124,127,126,192,193,194,195,198,199,196,197,200,201,202,203,206,207,204,205,210,211,208,209,212,213,214,215,218,219,216,217,220,221,222,223,225,224,227,226,231,230,229,228,233,232,235,234,239,238,237,236,243,242,241,240,245,244,247,246,251,250,249,248,253,252,255,254]
def profileRows : Array Nat := #[86,101,185,1,62,2,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0064
