import P_6_2.output_graph_branch_cover_verification.Case0262Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0262

def nodeCount : Nat := 1163
def rootIndex : Nat := 1162
def caseKey : Nat := 4296370644

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,4,4,7,7,3,5,4,6,4,4,7,7,4,6,7,9,7,7,8,8,3,5,4,6,6,6,5,5,6,8,5,7,7,7,8,8,6,8,5,7,7,7,8,8,7,9,8,10,10,10,9,9,3,5,4,6,6,6,5,5,6,8,5,7,7,7,8,8,6,8,5,7,7,7,8,8,7,9,8,10,10,10,9,9,4,6,3,5,7,7,4,4,7,9,4,6,8,8,7,7,7,9,4,6,8,8,7,7,8,10,7,9,11,11,8,8,4,4,5,5,5,7,4,6,5,5,4,4,4,6,5,7,5,5,4,4,4,6,5,7,4,4,5,5,5,7,4,6,5,5,8,8,6,8,7,9,6,6,7,7,5,7,8,10,6,6,7,7,5,7,8,10,5,5,8,8,6,8,7,9,7,7,6,6,8,10,5,7,8,8,5,5,7,9,6,8,8,8,5,5,7,9,6,8,7,7,6,6,8,10,5,7,6,6,7,7,7,9,6,8,7,7,6,6,6,8,7,9,7,7,6,6,6,8,7,9,6,6,7,7,7,9,6,8]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,26,27,24,25,28,29,30,31,34,35,32,33,36,37,38,39,56,57,58,59,62,63,60,61,64,65,66,67,70,71,68,69,90,91,88,89,92,93,94,95,98,99,96,97,100,101,102,103,120,121,122,123,126,127,124,125,128,129,130,131,134,135,132,133,154,155,152,153,156,157,158,159,162,163,160,161,164,165,166,167,184,185,186,187,190,191,188,189,192,193,194,195,198,199,196,197,218,219,216,217,220,221,222,223,226,227,224,225,228,229,230,231,248,249,250,251,254,255,252,253,8,9,10,11,14,15,12,13,18,19,16,17,20,21,22,23,42,43,40,41,44,45,46,47,48,49,50,51,54,55,52,53,72,73,74,75,78,79,76,77,82,83,80,81,84,85,86,87,106,107,104,105,108,109,110,111,112,113,114,115,118,119,116,117,136,137,138,139,142,143,140,141,146,147,144,145,148,149,150,151,170,171,168,169,172,173,174,175,176,177,178,179,182,183,180,181,200,201,202,203,206,207,204,205,210,211,208,209,212,213,214,215,234,235,232,233,236,237,238,239,240,241,242,243,246,247,244,245]
def profileRows : Array Nat := #[29,1,110,182,2,4,56,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else (if b < 14 then (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else (if b < 13 then rowBlock00012 else rowBlock00013))) else (if b < 16 then (if b < 15 then rowBlock00014 else rowBlock00015) else (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0262
