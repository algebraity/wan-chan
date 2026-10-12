import P_6_2.output_graph_branch_cover_verification.Case0358Part000
import P_6_2.output_graph_branch_cover_verification.Case0358Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0358

def nodeCount : Nat := 3204
def rootIndex : Nat := 3203
def caseKey : Nat := 4296907060

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,6,6,6,8,7,7,6,8,7,7,7,9,10,10,3,3,4,6,6,6,5,7,6,6,5,7,7,7,8,10,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,4,6,5,5,5,7,8,8,5,7,8,8,8,10,9,9,6,6,5,7,7,7,8,10,7,7,8,10,10,10,9,11,5,5,4,6,6,6,7,9,6,6,7,9,9,9,8,10,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,5,5,6,8,6,6,5,7,6,6,5,7,5,5,6,8,5,7,8,8,6,8,7,7,6,8,7,7,5,7,8,8,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,7,7,6,8,6,6,7,9,6,6,7,9,7,7,6,8,6,6,5,7,5,5,6,8,5,5,6,8,6,6,5,7,8,10,9,9,7,9,10,10,7,9,10,10,8,10,9,9,5,7,6,6,4,6,7,7,4,6,7,7,5,7,6,6]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,20,21,22,23,28,29,30,31,32,33,34,35,40,41,42,43,52,53,54,55,60,61,62,63,96,97,98,99,104,105,106,107,116,117,118,119,124,125,126,127,64,65,66,67,72,73,74,75,84,85,86,87,92,93,94,95,128,129,130,131,136,137,138,139,148,149,150,151,156,157,158,159,160,161,162,163,168,169,170,171,180,181,182,183,188,189,190,191,224,225,226,227,232,233,234,235,244,245,246,247,252,253,254,255,192,193,194,195,200,201,202,203,212,213,214,215,220,221,222,223,4,5,6,7,12,13,14,15,16,17,18,19,24,25,26,27,36,37,38,39,44,45,46,47,48,49,50,51,56,57,58,59,100,101,102,103,108,109,110,111,112,113,114,115,120,121,122,123,68,69,70,71,76,77,78,79,80,81,82,83,88,89,90,91,132,133,134,135,140,141,142,143,144,145,146,147,152,153,154,155,164,165,166,167,172,173,174,175,176,177,178,179,184,185,186,187,228,229,230,231,236,237,238,239,240,241,242,243,248,249,250,251,196,197,198,199,204,205,206,207,208,209,210,211,216,217,218,219]
def profileRows : Array Nat := #[87,1,116,154,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 51 then (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 10 then rowBlock00009 else (if b < 11 then rowBlock00010 else rowBlock00011)))) else (if b < 18 then (if b < 15 then (if b < 13 then rowBlock00012 else (if b < 14 then rowBlock00013 else rowBlock00014)) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))) else (if b < 21 then (if b < 19 then rowBlock00018 else (if b < 20 then rowBlock00019 else rowBlock00020)) else (if b < 23 then (if b < 22 then rowBlock00021 else rowBlock00022) else (if b < 24 then rowBlock00023 else rowBlock00024))))) else (if b < 38 then (if b < 31 then (if b < 28 then (if b < 26 then rowBlock00025 else (if b < 27 then rowBlock00026 else rowBlock00027)) else (if b < 29 then rowBlock00028 else (if b < 30 then rowBlock00029 else rowBlock00030))) else (if b < 34 then (if b < 32 then rowBlock00031 else (if b < 33 then rowBlock00032 else rowBlock00033)) else (if b < 36 then (if b < 35 then rowBlock00034 else rowBlock00035) else (if b < 37 then rowBlock00036 else rowBlock00037)))) else (if b < 44 then (if b < 41 then (if b < 39 then rowBlock00038 else (if b < 40 then rowBlock00039 else rowBlock00040)) else (if b < 42 then rowBlock00041 else (if b < 43 then rowBlock00042 else rowBlock00043))) else (if b < 47 then (if b < 45 then rowBlock00044 else (if b < 46 then rowBlock00045 else rowBlock00046)) else (if b < 49 then (if b < 48 then rowBlock00047 else rowBlock00048) else (if b < 50 then rowBlock00049 else rowBlock00050)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0358
