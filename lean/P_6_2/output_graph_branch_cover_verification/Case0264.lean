import P_6_2.output_graph_branch_cover_verification.Case0264Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0264

def nodeCount : Nat := 1092
def rootIndex : Nat := 1091
def caseKey : Nat := 4296371092

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,3,5,6,6,4,6,5,5,6,8,7,7,5,7,8,8,6,8,7,7,5,7,8,8,7,9,10,10,8,10,9,9,3,5,6,6,6,8,7,7,4,6,5,5,5,7,8,8,6,8,7,7,7,9,10,10,5,7,8,8,8,10,9,9,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,7,9,8,8,6,8,9,9,6,8,9,9,7,9,8,8,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,5,5,4,6,4,4,5,7,4,4,5,7,5,5,4,6,5,5,6,8,8,8,7,9,6,6,5,7,7,7,8,10,6,6,5,7,7,7,8,10,5,5,6,8,8,8,7,9,5,5,6,8,6,6,5,7,8,8,7,9,7,7,8,10,6,6,5,7,5,5,6,8,7,7,8,10,8,8,7,9,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,5,5,4,6,6,6,7,9,6,6,7,9,9,9,8,10]
def originalPoints : Array Nat := #[0,1,4,5,12,13,8,9,20,21,16,17,24,25,28,29,38,39,34,35,42,43,46,47,50,51,54,55,62,63,58,59,64,65,68,69,76,77,72,73,84,85,80,81,88,89,92,93,102,103,98,99,106,107,110,111,114,115,118,119,126,127,122,123,128,129,132,133,140,141,136,137,148,149,144,145,152,153,156,157,166,167,162,163,170,171,174,175,178,179,182,183,190,191,186,187,192,193,196,197,204,205,200,201,212,213,208,209,216,217,220,221,230,231,226,227,234,235,238,239,242,243,246,247,254,255,250,251,2,3,6,7,14,15,10,11,22,23,18,19,26,27,30,31,36,37,32,33,40,41,44,45,48,49,52,53,60,61,56,57,66,67,70,71,78,79,74,75,86,87,82,83,90,91,94,95,100,101,96,97,104,105,108,109,112,113,116,117,124,125,120,121,130,131,134,135,142,143,138,139,150,151,146,147,154,155,158,159,164,165,160,161,168,169,172,173,176,177,180,181,188,189,184,185,194,195,198,199,206,207,202,203,214,215,210,211,218,219,222,223,228,229,224,225,232,233,236,237,240,241,244,245,252,253,248,249]
def profileRows : Array Nat := #[31,1,106,178,2,60,4,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 18 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else (if b < 13 then (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)) else (if b < 15 then (if b < 14 then rowBlock00013 else rowBlock00014) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0264
