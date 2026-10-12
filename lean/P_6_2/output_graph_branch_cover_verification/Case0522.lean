import P_6_2.output_graph_branch_cover_verification.Case0522Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0522

def nodeCount : Nat := 1225
def rootIndex : Nat := 1224
def caseKey : Nat := 4314483092

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,3,4,4,4,4,7,7,3,5,4,6,6,8,5,7,6,6,5,5,7,7,8,8,3,5,6,8,4,6,5,7,6,6,7,7,5,5,8,8,4,6,5,7,5,7,4,6,7,7,6,6,6,6,7,7,4,4,5,5,5,5,4,4,5,7,4,6,4,6,5,7,7,7,6,6,8,8,5,5,8,10,5,7,7,9,6,8,7,7,8,8,6,6,5,5,8,10,7,9,5,7,6,8,8,8,7,7,7,7,4,4,9,11,6,8,6,8,5,7,4,4,7,7,5,5,6,6,5,7,6,8,4,6,7,9,5,5,6,6,6,6,5,5,6,8,5,7,5,7,6,8,7,7,10,10,6,6,7,7,8,10,9,11,5,7,8,10,6,6,7,7,5,5,4,4,7,9,6,8,4,6,5,7,4,6,5,7,7,9,6,8,7,7,6,6,8,8,9,9,5,7,4,6,8,10,5,7,8,8,5,5,9,9,8,8,7,9,8,10,8,10,7,9,10,10,9,9,9,9,10,10,6,8,5,7,7,9,4,6,9,9,6,6,8,8,7,7]
def originalPoints : Array Nat := #[0,1,18,19,20,21,6,7,24,25,10,11,12,13,30,31,128,129,146,147,148,149,134,135,152,153,138,139,140,141,158,159,164,165,182,183,176,177,162,163,188,189,174,175,168,169,186,187,36,37,54,55,48,49,34,35,60,61,46,47,40,41,58,59,2,3,16,17,22,23,4,5,26,27,8,9,14,15,28,29,130,131,144,145,150,151,132,133,154,155,136,137,142,143,156,157,166,167,180,181,178,179,160,161,190,191,172,173,170,171,184,185,38,39,52,53,50,51,32,33,62,63,44,45,42,43,56,57,64,65,82,83,84,85,70,71,88,89,74,75,76,77,94,95,192,193,210,211,212,213,198,199,216,217,202,203,204,205,222,223,228,229,246,247,240,241,226,227,252,253,238,239,232,233,250,251,100,101,118,119,112,113,98,99,124,125,110,111,104,105,122,123,66,67,80,81,86,87,68,69,90,91,72,73,78,79,92,93,194,195,208,209,214,215,196,197,218,219,200,201,206,207,220,221,230,231,244,245,242,243,224,225,254,255,236,237,234,235,248,249,102,103,116,117,114,115,96,97,126,127,108,109,106,107,120,121]
def profileRows : Array Nat := #[119,1,62,90,2,156,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0522
