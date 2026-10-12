import P_6_2.output_graph_branch_cover_verification.Case0105Part000
import P_6_2.output_graph_branch_cover_verification.Case0105Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0105

def nodeCount : Nat := 3339
def rootIndex : Nat := 3338
def caseKey : Nat := 19502998

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,3,4,4,7,4,7,7,8,4,7,7,8,7,8,8,11,4,5,5,4,5,4,4,5,5,4,4,5,4,5,5,4,7,6,6,7,6,7,7,6,6,7,7,6,7,6,6,7,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,5,4,4,5,6,7,7,6,6,7,7,6,9,8,8,9,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,5,6,6,9,4,7,7,8,4,7,7,8,5,6,6,9,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,5,4,6,7,4,5,7,6,6,7,9,8,7,6,8,9,4,7,5,6,7,8,6,9,5,6,4,7,6,9,7,8,5,6,4,7,6,9,7,8,4,7,5,6,7,8,6,9,4,7,5,6,5,6,4,7,7,8,6,9,6,9,7,8,7,8,6,9,6,9,7,8,8,11,9,10,9,10,8,11,4,5,7,6,7,6,8,9,5,4,6,7,6,7,9,8,7,6,8,9,8,9,11,10,6,7,9,8,9,8,10,11]
def originalPoints : Array Nat := #[0,2,4,6,8,10,12,14,17,19,21,23,25,27,29,31,128,130,132,134,136,138,140,142,145,147,149,151,153,155,157,159,1,3,5,7,9,11,13,15,16,18,20,22,24,26,28,30,129,131,133,135,137,139,141,143,144,146,148,150,152,154,156,158,32,34,36,38,40,42,44,46,49,51,53,55,57,59,61,63,160,162,164,166,168,170,172,174,177,179,181,183,185,187,189,191,33,35,37,39,41,43,45,47,48,50,52,54,56,58,60,62,161,163,165,167,169,171,173,175,176,178,180,182,184,186,188,190,64,66,68,70,72,74,76,78,81,83,85,87,89,91,93,95,192,194,196,198,200,202,204,206,209,211,213,215,217,219,221,223,65,67,69,71,73,75,77,79,80,82,84,86,88,90,92,94,193,195,197,199,201,203,205,207,208,210,212,214,216,218,220,222,96,98,100,102,104,106,108,110,113,115,117,119,121,123,125,127,224,226,228,230,232,234,236,238,241,243,245,247,249,251,253,255,97,99,101,103,105,107,109,111,112,114,116,118,120,122,124,126,225,227,229,231,233,235,237,239,240,242,244,246,248,250,252,254]
def profileRows : Array Nat := #[115,53,89,1,158,2,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 53 then (if b < 26 then (if b < 13 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)))) else (if b < 19 then (if b < 16 then (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015)) else (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018))) else (if b < 22 then (if b < 20 then rowBlock00019 else (if b < 21 then rowBlock00020 else rowBlock00021)) else (if b < 24 then (if b < 23 then rowBlock00022 else rowBlock00023) else (if b < 25 then rowBlock00024 else rowBlock00025))))) else (if b < 39 then (if b < 32 then (if b < 29 then (if b < 27 then rowBlock00026 else (if b < 28 then rowBlock00027 else rowBlock00028)) else (if b < 30 then rowBlock00029 else (if b < 31 then rowBlock00030 else rowBlock00031))) else (if b < 35 then (if b < 33 then rowBlock00032 else (if b < 34 then rowBlock00033 else rowBlock00034)) else (if b < 37 then (if b < 36 then rowBlock00035 else rowBlock00036) else (if b < 38 then rowBlock00037 else rowBlock00038)))) else (if b < 46 then (if b < 42 then (if b < 40 then rowBlock00039 else (if b < 41 then rowBlock00040 else rowBlock00041)) else (if b < 44 then (if b < 43 then rowBlock00042 else rowBlock00043) else (if b < 45 then rowBlock00044 else rowBlock00045))) else (if b < 49 then (if b < 47 then rowBlock00046 else (if b < 48 then rowBlock00047 else rowBlock00048)) else (if b < 51 then (if b < 50 then rowBlock00049 else rowBlock00050) else (if b < 52 then rowBlock00051 else rowBlock00052)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0105
