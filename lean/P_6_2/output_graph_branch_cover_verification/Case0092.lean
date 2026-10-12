import P_6_2.output_graph_branch_cover_verification.Case0092Part000
import P_6_2.output_graph_branch_cover_verification.Case0092Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0092

def nodeCount : Nat := 3339
def rootIndex : Nat := 3338
def caseKey : Nat := 6908318

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,3,4,4,7,4,7,7,8,4,7,7,8,7,8,8,11,3,4,4,7,4,7,7,8,4,7,7,8,7,8,8,11,4,7,7,8,7,8,8,11,7,8,8,11,8,11,11,12,4,5,5,4,5,4,4,5,5,4,4,5,4,5,5,4,7,6,6,7,6,7,7,6,6,7,7,6,7,6,6,7,7,6,6,7,6,7,7,6,6,7,7,6,7,6,6,7,8,9,9,8,9,8,8,9,9,8,8,9,8,9,9,8,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,5,4,4,5,6,7,7,6,6,7,7,6,9,8,8,9,5,4,4,5,6,7,7,6,6,7,7,6,9,8,8,9,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,5,6,6,9,4,7,7,8,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,4,7,7,8,5,6,6,9,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8]
def originalPoints : Array Nat := #[0,1,3,2,5,4,6,7,25,24,26,27,28,29,31,30,33,32,34,35,36,37,39,38,56,57,59,58,61,60,62,63,193,192,194,195,196,197,199,198,216,217,219,218,221,220,222,223,224,225,227,226,229,228,230,231,249,248,250,251,252,253,255,254,8,9,11,10,13,12,14,15,17,16,18,19,20,21,23,22,41,40,42,43,44,45,47,46,48,49,51,50,53,52,54,55,201,200,202,203,204,205,207,206,208,209,211,210,213,212,214,215,232,233,235,234,237,236,238,239,241,240,242,243,244,245,247,246,64,65,67,66,69,68,70,71,89,88,90,91,92,93,95,94,97,96,98,99,100,101,103,102,120,121,123,122,125,124,126,127,129,128,130,131,132,133,135,134,152,153,155,154,157,156,158,159,160,161,163,162,165,164,166,167,185,184,186,187,188,189,191,190,72,73,75,74,77,76,78,79,81,80,82,83,84,85,87,86,105,104,106,107,108,109,111,110,112,113,115,114,117,116,118,119,137,136,138,139,140,141,143,142,144,145,147,146,149,148,150,151,168,169,171,170,173,172,174,175,177,176,178,179,180,181,183,182]
def profileRows : Array Nat := #[111,183,1,218,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0092
