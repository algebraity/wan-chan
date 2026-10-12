import P_6_2.output_graph_branch_cover_verification.Case0100Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0100

def nodeCount : Nat := 1551
def rootIndex : Nat := 1550
def caseKey : Nat := 18319254

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,6,5,7,8,3,6,4,5,6,7,5,8,4,5,5,4,7,6,6,7,3,6,6,7,6,7,7,10,4,5,7,6,7,6,8,9,4,7,5,6,7,8,6,9,7,8,8,7,10,9,9,10,3,4,4,7,4,7,7,8,4,3,5,6,5,6,8,7,4,5,3,6,5,8,6,7,7,6,6,7,8,9,9,8,4,5,5,8,5,8,8,9,7,6,8,9,8,9,11,10,7,8,6,9,8,11,9,10,8,7,7,8,9,10,10,9,4,5,5,4,5,4,4,5,5,8,6,7,6,7,5,8,5,6,8,7,6,5,7,8,4,7,7,8,5,6,6,9,5,6,6,5,6,5,5,6,4,7,5,6,5,6,4,7,4,5,7,6,5,4,6,7,5,8,8,9,6,7,7,10,7,6,6,7,6,7,7,6,6,7,5,8,5,8,6,7,6,5,7,8,5,6,8,7,7,8,8,11,6,9,9,10,6,5,5,6,5,6,6,5,7,8,6,9,6,9,7,8,7,6,8,9,6,7,9,8,6,7,7,10,5,8,8,9]
def originalPoints : Array Nat := #[0,2,4,6,9,11,13,15,16,18,20,22,25,27,29,31,32,34,36,38,41,43,45,47,48,50,52,54,57,59,61,63,64,66,68,70,73,75,77,79,80,82,84,86,89,91,93,95,96,98,100,102,105,107,109,111,112,114,116,118,121,123,125,127,128,130,132,134,137,139,141,143,144,146,148,150,153,155,157,159,160,162,164,166,169,171,173,175,176,178,180,182,185,187,189,191,192,194,196,198,201,203,205,207,208,210,212,214,217,219,221,223,224,226,228,230,233,235,237,239,240,242,244,246,249,251,253,255,1,3,5,7,8,10,12,14,17,19,21,23,24,26,28,30,33,35,37,39,40,42,44,46,49,51,53,55,56,58,60,62,65,67,69,71,72,74,76,78,81,83,85,87,88,90,92,94,97,99,101,103,104,106,108,110,113,115,117,119,120,122,124,126,129,131,133,135,136,138,140,142,145,147,149,151,152,154,156,158,161,163,165,167,168,170,172,174,177,179,181,183,184,186,188,190,193,195,197,199,200,202,204,206,209,211,213,215,216,218,220,222,225,227,229,231,232,234,236,238,241,243,245,247,248,250,252,254]
def profileRows : Array Nat := #[27,45,73,1,142,2,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 10 then rowBlock00009 else (if b < 11 then rowBlock00010 else rowBlock00011)))) else (if b < 18 then (if b < 15 then (if b < 13 then rowBlock00012 else (if b < 14 then rowBlock00013 else rowBlock00014)) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))) else (if b < 21 then (if b < 19 then rowBlock00018 else (if b < 20 then rowBlock00019 else rowBlock00020)) else (if b < 23 then (if b < 22 then rowBlock00021 else rowBlock00022) else (if b < 24 then rowBlock00023 else rowBlock00024))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0100
