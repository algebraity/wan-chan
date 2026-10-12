import P_6_2.output_graph_branch_cover_verification.Case0518Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0518

def nodeCount : Nat := 1249
def rootIndex : Nat := 1248
def caseKey : Nat := 4314453396

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,3,5,3,5,4,6,4,6,7,9,6,8,5,7,5,7,6,8,4,4,5,5,5,5,4,4,5,5,4,4,8,8,5,5,7,7,6,6,6,6,7,7,8,8,5,5,9,9,8,8,4,4,5,5,7,7,6,6,7,7,6,6,8,8,5,5,5,5,4,4,6,6,7,7,8,8,5,5,7,7,6,6,4,6,7,9,5,7,6,8,5,7,6,8,8,10,7,9,5,7,6,8,4,6,7,9,6,8,5,7,7,9,8,10,4,4,7,7,5,5,6,6,5,5,6,6,8,8,7,7,5,5,6,6,4,4,7,7,6,6,5,5,7,7,8,8,4,6,5,7,7,9,6,8,7,9,6,8,8,10,5,7,5,7,4,6,6,8,7,9,8,10,5,7,7,9,6,8,4,6,5,7,5,7,4,6,5,7,4,6,8,10,5,7,7,9,6,8,6,8,7,9,8,10,5,7,9,11,8,10,4,4,7,7,7,7,8,8,7,7,8,8,8,8,7,7,7,7,8,8,8,8,11,11,10,10,9,9,9,9,10,10]
def originalPoints : Array Nat := #[0,1,4,5,8,9,12,13,20,21,16,17,28,29,24,25,128,129,132,133,136,137,140,141,148,149,144,145,156,157,152,153,2,3,6,7,10,11,14,15,22,23,18,19,30,31,26,27,130,131,134,135,138,139,142,143,150,151,146,147,158,159,154,155,32,33,36,37,40,41,44,45,52,53,48,49,60,61,56,57,160,161,164,165,168,169,172,173,180,181,176,177,188,189,184,185,34,35,38,39,42,43,46,47,54,55,50,51,62,63,58,59,162,163,166,167,170,171,174,175,182,183,178,179,190,191,186,187,64,65,68,69,72,73,76,77,84,85,80,81,92,93,88,89,192,193,196,197,200,201,204,205,212,213,208,209,220,221,216,217,66,67,70,71,74,75,78,79,86,87,82,83,94,95,90,91,194,195,198,199,202,203,206,207,214,215,210,211,222,223,218,219,96,97,100,101,104,105,108,109,116,117,112,113,124,125,120,121,224,225,228,229,232,233,236,237,244,245,240,241,252,253,248,249,98,99,102,103,106,107,110,111,118,119,114,115,126,127,122,123,226,227,230,231,234,235,238,239,246,247,242,243,254,255,250,251]
def profileRows : Array Nat := #[99,1,54,90,2,156,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0518
