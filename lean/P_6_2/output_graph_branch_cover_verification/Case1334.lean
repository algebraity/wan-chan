import P_6_2.output_graph_branch_cover_verification.Case1334Part000
import P_6_2.output_graph_branch_cover_verification.Case1334Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1334

def nodeCount : Nat := 2699
def rootIndex : Nat := 2698
def caseKey : Nat := 12901788032

def weights : Array Nat := #[0,2,2,4,2,4,4,6,3,5,5,7,5,7,7,9,3,5,5,7,3,5,5,7,4,6,6,8,4,6,6,8,3,5,3,5,5,7,5,7,4,6,4,6,6,8,6,8,4,6,4,6,4,6,4,6,7,9,7,9,7,9,7,9,3,5,5,7,5,7,7,9,4,6,6,8,6,8,8,10,6,8,8,10,6,8,8,10,5,7,7,9,5,7,7,9,6,8,6,8,8,10,8,10,5,7,5,7,7,9,7,9,7,9,7,9,7,9,7,9,8,10,8,10,8,10,8,10,4,4,4,4,4,4,4,4,5,5,5,5,5,5,5,5,5,5,5,5,7,7,7,7,4,4,4,4,6,6,6,6,5,5,7,7,5,5,7,7,4,4,6,6,4,4,6,6,4,4,6,6,6,6,8,8,5,5,7,7,7,7,9,9,7,7,7,7,7,7,7,7,6,6,6,6,6,6,6,6,8,8,8,8,10,10,10,10,5,5,5,5,7,7,7,7,8,8,10,10,8,8,10,10,5,5,7,7,5,5,7,7,7,7,9,9,9,9,11,11,6,6,8,8,8,8,10,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,24,25,26,27,28,29,30,31,96,97,98,99,100,101,102,103,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,152,153,154,155,156,157,158,159,224,225,226,227,228,229,230,231,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,248,249,250,251,252,253,254,255,8,9,10,11,12,13,14,15,64,65,66,67,68,69,70,71,88,89,90,91,92,93,94,95,16,17,18,19,20,21,22,23,104,105,106,107,108,109,110,111,32,33,34,35,36,37,38,39,56,57,58,59,60,61,62,63,112,113,114,115,116,117,118,119,136,137,138,139,140,141,142,143,192,193,194,195,196,197,198,199,216,217,218,219,220,221,222,223,144,145,146,147,148,149,150,151,232,233,234,235,236,237,238,239,160,161,162,163,164,165,166,167,184,185,186,187,188,189,190,191,240,241,242,243,244,245,246,247]
def profileRows : Array Nat := #[121,1,90,2,108,4,8,240,16,32,64,128,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 43 then (if b < 21 then (if b < 10 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 7 then (if b < 6 then rowBlock00005 else rowBlock00006) else (if b < 8 then rowBlock00007 else (if b < 9 then rowBlock00008 else rowBlock00009)))) else (if b < 15 then (if b < 12 then (if b < 11 then rowBlock00010 else rowBlock00011) else (if b < 13 then rowBlock00012 else (if b < 14 then rowBlock00013 else rowBlock00014))) else (if b < 18 then (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017)) else (if b < 19 then rowBlock00018 else (if b < 20 then rowBlock00019 else rowBlock00020))))) else (if b < 32 then (if b < 26 then (if b < 23 then (if b < 22 then rowBlock00021 else rowBlock00022) else (if b < 24 then rowBlock00023 else (if b < 25 then rowBlock00024 else rowBlock00025))) else (if b < 29 then (if b < 27 then rowBlock00026 else (if b < 28 then rowBlock00027 else rowBlock00028)) else (if b < 30 then rowBlock00029 else (if b < 31 then rowBlock00030 else rowBlock00031)))) else (if b < 37 then (if b < 34 then (if b < 33 then rowBlock00032 else rowBlock00033) else (if b < 35 then rowBlock00034 else (if b < 36 then rowBlock00035 else rowBlock00036))) else (if b < 40 then (if b < 38 then rowBlock00037 else (if b < 39 then rowBlock00038 else rowBlock00039)) else (if b < 41 then rowBlock00040 else (if b < 42 then rowBlock00041 else rowBlock00042)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1334
