import P_6_2.output_graph_branch_cover_verification.Case0540Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0540

def nodeCount : Nat := 1249
def rootIndex : Nat := 1248
def caseKey : Nat := 4317341972

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,3,5,3,5,4,6,4,6,7,9,6,8,5,7,5,7,6,8,3,5,6,8,6,8,7,9,4,6,5,7,5,7,4,6,4,6,5,7,5,7,8,10,5,7,4,6,4,6,5,7,4,4,5,5,7,7,6,6,7,7,6,6,8,8,5,5,5,5,4,4,6,6,7,7,8,8,5,5,7,7,6,6,7,7,8,8,10,10,9,9,8,8,7,7,9,9,6,6,6,6,5,5,7,7,8,8,7,7,4,4,6,6,5,5,4,4,7,7,5,5,6,6,5,5,6,6,8,8,7,7,5,5,6,6,4,4,7,7,6,6,5,5,7,7,8,8,7,7,10,10,8,8,9,9,6,6,7,7,9,9,8,8,6,6,7,7,5,5,8,8,5,5,4,4,6,6,7,7,4,6,5,7,5,7,4,6,5,7,4,6,8,10,5,7,7,9,6,8,6,8,7,9,8,10,5,7,9,11,8,10,7,9,8,10,8,10,7,9,6,8,5,7,9,11,6,8,8,10,7,9,7,9,8,10,7,9,4,6,8,10,7,9]
def originalPoints : Array Nat := #[0,1,16,17,32,33,48,49,80,81,64,65,112,113,96,97,128,129,144,145,160,161,176,177,208,209,192,193,240,241,224,225,200,201,216,217,232,233,248,249,152,153,136,137,184,185,168,169,72,73,88,89,104,105,120,121,24,25,8,9,56,57,40,41,2,3,18,19,34,35,50,51,82,83,66,67,114,115,98,99,130,131,146,147,162,163,178,179,210,211,194,195,242,243,226,227,202,203,218,219,234,235,250,251,154,155,138,139,186,187,170,171,74,75,90,91,106,107,122,123,26,27,10,11,58,59,42,43,4,5,20,21,36,37,52,53,84,85,68,69,116,117,100,101,132,133,148,149,164,165,180,181,212,213,196,197,244,245,228,229,204,205,220,221,236,237,252,253,156,157,140,141,188,189,172,173,76,77,92,93,108,109,124,125,28,29,12,13,60,61,44,45,6,7,22,23,38,39,54,55,86,87,70,71,118,119,102,103,134,135,150,151,166,167,182,183,214,215,198,199,246,247,230,231,206,207,222,223,238,239,254,255,158,159,142,143,190,191,174,175,78,79,94,95,110,111,126,127,30,31,14,15,62,63,46,47]
def profileRows : Array Nat := #[7,1,90,108,142,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0540
