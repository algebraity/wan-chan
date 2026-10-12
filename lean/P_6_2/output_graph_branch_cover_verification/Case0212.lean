import P_6_2.output_graph_branch_cover_verification.Case0212Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0212

def nodeCount : Nat := 1249
def rootIndex : Nat := 1248
def caseKey : Nat := 4295972180

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,3,5,3,5,4,6,4,6,3,5,4,6,3,5,7,9,4,6,3,3,6,6,6,6,7,7,6,6,7,7,7,7,6,6,6,6,7,7,7,7,6,6,7,7,6,6,10,10,7,7,3,5,4,6,4,6,7,9,6,8,5,7,5,7,6,8,6,8,5,7,5,7,6,8,7,9,4,6,8,10,7,9,4,4,5,5,5,5,8,8,7,7,6,6,6,6,7,7,7,7,6,6,6,6,7,7,8,8,5,5,9,9,8,8,3,5,4,6,4,6,7,9,6,8,5,7,5,7,6,8,6,8,5,7,5,7,6,8,7,9,4,6,8,10,7,9,4,4,5,5,5,5,8,8,7,7,6,6,6,6,7,7,7,7,6,6,6,6,7,7,8,8,5,5,9,9,8,8,4,6,7,9,7,9,8,10,7,9,8,10,8,10,7,9,7,9,8,10,8,10,7,9,8,10,7,9,11,13,8,10,3,3,6,6,6,6,7,7,6,6,7,7,7,7,6,6,6,6,7,7,7,7,6,6,7,7,6,6,10,10,7,7]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,18,19,16,17,22,23,20,21,26,27,24,25,30,31,28,29,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,50,51,48,49,54,55,52,53,58,59,56,57,62,63,60,61,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,82,83,80,81,86,87,84,85,90,91,88,89,94,95,92,93,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,114,115,112,113,118,119,116,117,122,123,120,121,126,127,124,125,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,178,179,176,177,182,183,180,181,186,187,184,185,190,191,188,189,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,146,147,144,145,150,151,148,149,154,155,152,153,158,159,156,157,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,242,243,240,241,246,247,244,245,250,251,248,249,254,255,252,253,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,210,211,208,209,214,215,212,213,218,219,216,217,222,223,220,221]
def profileRows : Array Nat := #[161,1,214,26,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 20 then (if b < 10 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 7 then (if b < 6 then rowBlock00005 else rowBlock00006) else (if b < 8 then rowBlock00007 else (if b < 9 then rowBlock00008 else rowBlock00009)))) else (if b < 15 then (if b < 12 then (if b < 11 then rowBlock00010 else rowBlock00011) else (if b < 13 then rowBlock00012 else (if b < 14 then rowBlock00013 else rowBlock00014))) else (if b < 17 then (if b < 16 then rowBlock00015 else rowBlock00016) else (if b < 18 then rowBlock00017 else (if b < 19 then rowBlock00018 else rowBlock00019))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0212
