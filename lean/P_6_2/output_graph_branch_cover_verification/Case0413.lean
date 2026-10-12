import P_6_2.output_graph_branch_cover_verification.Case0413Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0413

def nodeCount : Nat := 1249
def rootIndex : Nat := 1248
def caseKey : Nat := 4300564884

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,3,5,4,4,5,5,5,5,4,4,5,5,4,4,8,8,5,5,4,4,5,5,7,7,6,6,7,7,6,6,8,8,5,5,4,6,7,9,5,7,6,8,5,7,6,8,8,10,7,9,4,4,7,7,5,5,6,6,5,5,6,6,8,8,7,7,4,6,5,7,7,9,6,8,7,9,6,8,8,10,5,7,4,6,5,7,5,7,4,6,5,7,4,6,8,10,5,7,4,4,7,7,7,7,8,8,7,7,8,8,8,8,7,7,4,6,5,7,5,7,4,6,5,7,4,6,8,10,5,7,4,4,7,7,7,7,8,8,7,7,8,8,8,8,7,7,4,4,7,7,5,5,6,6,5,5,6,6,8,8,7,7,4,6,5,7,7,9,6,8,7,9,6,8,8,10,5,7,4,4,5,5,7,7,6,6,7,7,6,6,8,8,5,5,4,6,7,9,5,7,6,8,5,7,6,8,8,10,7,9,4,6,7,9,7,9,8,10,7,9,8,10,8,10,7,9,8,8,9,9,9,9,8,8,9,9,8,8,12,12,9,9]
def originalPoints : Array Nat := #[0,1,32,33,64,65,96,97,160,161,128,129,224,225,192,193,2,3,34,35,66,67,98,99,162,163,130,131,226,227,194,195,4,5,36,37,68,69,100,101,164,165,132,133,228,229,196,197,6,7,38,39,70,71,102,103,166,167,134,135,230,231,198,199,8,9,40,41,72,73,104,105,168,169,136,137,232,233,200,201,10,11,42,43,74,75,106,107,170,171,138,139,234,235,202,203,12,13,44,45,76,77,108,109,172,173,140,141,236,237,204,205,14,15,46,47,78,79,110,111,174,175,142,143,238,239,206,207,16,17,48,49,80,81,112,113,176,177,144,145,240,241,208,209,18,19,50,51,82,83,114,115,178,179,146,147,242,243,210,211,20,21,52,53,84,85,116,117,180,181,148,149,244,245,212,213,22,23,54,55,86,87,118,119,182,183,150,151,246,247,214,215,24,25,56,57,88,89,120,121,184,185,152,153,248,249,216,217,26,27,58,59,90,91,122,123,186,187,154,155,250,251,218,219,28,29,60,61,92,93,124,125,188,189,156,157,252,253,220,221,30,31,62,63,94,95,126,127,190,191,158,159,254,255,222,223]
def profileRows : Array Nat := #[15,1,182,218,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0413
