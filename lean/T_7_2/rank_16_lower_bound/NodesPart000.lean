import T_7_2.rank_16_lower_bound.DataTypes

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def node000 : RawSupportNode := ⟨2,#[1,2],10,0,0,1,0,0,0,#[],0,#[]⟩

def node001 : RawSupportNode := ⟨2,#[1,4],10,0,0,2,0,0,0,#[],0,#[]⟩

def node002 : RawSupportNode := ⟨2,#[2,4],9,0,1,2,0,0,0,#[],0,#[]⟩

def node003 : RawSupportNode := ⟨2,#[3,4],10,0,0,2,0,0,0,#[],0,#[]⟩

def node004 : RawSupportNode := ⟨3,#[1,2,4],12,2,0,0,0,0,0,#[],0,#[⟨1,2,0⟩,⟨2,1,0⟩,⟨3,3,0⟩,⟨4,0,0⟩,⟨5,0,1⟩,⟨6,0,2⟩,⟨7,0,3⟩]⟩

def node005 : RawSupportNode := ⟨2,#[1,8],9,0,0,3,0,0,0,#[],0,#[]⟩

def node006 : RawSupportNode := ⟨2,#[2,8],8,0,1,3,0,0,0,#[],0,#[]⟩

def node007 : RawSupportNode := ⟨3,#[1,2,8],11,2,0,0,0,0,0,#[],0,#[⟨1,6,0⟩,⟨2,5,0⟩,⟨3,5,4⟩,⟨4,0,0⟩,⟨5,0,5⟩,⟨6,0,6⟩,⟨7,0,4⟩]⟩

def node008 : RawSupportNode := ⟨2,#[4,8],7,0,2,3,0,0,0,#[],0,#[]⟩

def node009 : RawSupportNode := ⟨2,#[11,12],10,0,0,2,0,0,0,#[],0,#[]⟩

def node010 : RawSupportNode := ⟨3,#[1,4,8],11,2,0,0,0,0,0,#[],0,#[⟨1,8,0⟩,⟨2,5,0⟩,⟨3,5,7⟩,⟨4,1,0⟩,⟨5,9,8⟩,⟨6,3,9⟩,⟨7,3,3⟩]⟩

def node011 : RawSupportNode := ⟨3,#[1,10,12],12,2,0,0,0,0,0,#[],0,#[⟨1,2,3⟩,⟨2,3,9⟩,⟨3,9,0⟩,⟨4,0,6⟩,⟨5,0,10⟩,⟨6,0,2⟩,⟨7,0,11⟩]⟩

def node012 : RawSupportNode := ⟨2,#[6,8],8,0,1,3,0,0,0,#[],0,#[]⟩

def node013 : RawSupportNode := ⟨3,#[2,4,8],10,2,0,0,0,0,0,#[],0,#[⟨1,8,0⟩,⟨2,6,0⟩,⟨3,12,0⟩,⟨4,2,0⟩,⟨5,2,12⟩,⟨6,2,13⟩,⟨7,2,3⟩]⟩

def node014 : RawSupportNode := ⟨3,#[5,6,8],11,2,0,0,0,0,0,#[],0,#[⟨1,12,0⟩,⟨2,5,7⟩,⟨3,5,4⟩,⟨4,0,3⟩,⟨5,0,11⟩,⟨6,0,14⟩,⟨7,0,15⟩]⟩

def node015 : RawSupportNode := ⟨3,#[1,6,8],11,2,0,0,0,0,0,#[],0,#[⟨1,12,0⟩,⟨2,5,0⟩,⟨3,5,16⟩,⟨4,0,2⟩,⟨5,0,17⟩,⟨6,0,18⟩,⟨7,0,19⟩]⟩

def node016 : RawSupportNode := ⟨3,#[1,10,4],12,2,0,0,0,0,0,#[],0,#[⟨1,2,12⟩,⟨2,1,0⟩,⟨3,3,20⟩,⟨4,0,6⟩,⟨5,0,21⟩,⟨6,0,18⟩,⟨7,0,14⟩]⟩

def node017 : RawSupportNode := ⟨4,#[1,2,4,8],13,2,0,0,0,0,0,#[],0,#[⟨1,13,0⟩,⟨2,10,0⟩,⟨3,10,22⟩,⟨4,7,0⟩,⟨5,7,1⟩,⟨6,15,0⟩,⟨7,14,0⟩,⟨8,4,0⟩,⟨9,11,22⟩,⟨10,16,0⟩,⟨11,11,23⟩,⟨12,16,24⟩,⟨13,11,25⟩,⟨14,11,0⟩,⟨15,4,3⟩]⟩

def node018 : RawSupportNode := ⟨2,#[1,16],10,1,0,4,1,1,16,#[1,2,4],0,#[]⟩

def node019 : RawSupportNode := ⟨2,#[2,16],9,1,1,4,1,1,8,#[1,2,4],0,#[]⟩

def node020 : RawSupportNode := ⟨2,#[3,16],10,1,0,4,3,127,112,#[3,6,4],0,#[]⟩

def node021 : RawSupportNode := ⟨3,#[1,2,16],12,2,0,0,0,0,0,#[],0,#[⟨1,19,0⟩,⟨2,18,0⟩,⟨3,20,0⟩,⟨4,0,0⟩,⟨5,0,26⟩,⟨6,0,27⟩,⟨7,0,28⟩]⟩

def node022 : RawSupportNode := ⟨2,#[4,16],7,0,2,4,0,0,0,#[],0,#[]⟩

def node023 : RawSupportNode := ⟨2,#[5,16],10,1,0,4,5,85,80,#[5,2,4],0,#[]⟩

def node024 : RawSupportNode := ⟨3,#[1,4,16],12,2,0,0,0,0,0,#[],0,#[⟨1,22,0⟩,⟨2,18,0⟩,⟨3,23,0⟩,⟨4,1,0⟩,⟨5,1,29⟩,⟨6,1,2⟩,⟨7,1,21⟩]⟩

def node025 : RawSupportNode := ⟨3,#[2,4,16],11,2,0,0,0,0,0,#[],0,#[⟨1,22,0⟩,⟨2,19,0⟩,⟨3,19,2⟩,⟨4,2,0⟩,⟨5,2,27⟩,⟨6,2,30⟩,⟨7,2,2⟩]⟩

def node026 : RawSupportNode := ⟨3,#[5,6,16],12,2,0,0,0,0,0,#[],0,#[⟨1,19,2⟩,⟨2,23,0⟩,⟨3,20,0⟩,⟨4,0,3⟩,⟨5,0,31⟩,⟨6,0,32⟩,⟨7,0,33⟩]⟩

def node027 : RawSupportNode := ⟨3,#[3,4,16],12,2,0,0,0,0,0,#[],0,#[⟨1,22,0⟩,⟨2,20,0⟩,⟨3,20,2⟩,⟨4,3,0⟩,⟨5,3,27⟩,⟨6,3,30⟩,⟨7,3,2⟩]⟩

def node028 : RawSupportNode := ⟨4,#[1,2,4,16],13,2,0,0,0,0,0,#[],0,#[⟨1,25,0⟩,⟨2,24,0⟩,⟨3,27,0⟩,⟨4,21,0⟩,⟨5,26,2⟩,⟨6,21,2⟩,⟨7,26,0⟩,⟨8,4,0⟩,⟨9,16,34⟩,⟨10,4,27⟩,⟨11,16,35⟩,⟨12,4,30⟩,⟨13,16,36⟩,⟨14,4,2⟩,⟨15,16,37⟩]⟩

def node029 : RawSupportNode := ⟨2,#[8,16],6,0,3,4,0,0,0,#[],0,#[]⟩

def node030 : RawSupportNode := ⟨2,#[22,24],8,0,1,3,0,0,0,#[],0,#[]⟩

def node031 : RawSupportNode := ⟨3,#[1,8,16],11,2,0,0,0,0,0,#[],0,#[⟨1,29,0⟩,⟨2,18,0⟩,⟨3,18,38⟩,⟨4,5,0⟩,⟨5,5,39⟩,⟨6,5,40⟩,⟨7,5,41⟩]⟩

def getNodePart000 (i : Nat) : RawSupportNode :=
  if i < 16 then (if i < 8 then (if i < 4 then (if i < 2 then (if i < 1 then (if i == 0 then node000 else default) else (if i == 1 then node001 else default)) else (if i < 3 then (if i == 2 then node002 else default) else (if i == 3 then node003 else default))) else (if i < 6 then (if i < 5 then (if i == 4 then node004 else default) else (if i == 5 then node005 else default)) else (if i < 7 then (if i == 6 then node006 else default) else (if i == 7 then node007 else default)))) else (if i < 12 then (if i < 10 then (if i < 9 then (if i == 8 then node008 else default) else (if i == 9 then node009 else default)) else (if i < 11 then (if i == 10 then node010 else default) else (if i == 11 then node011 else default))) else (if i < 14 then (if i < 13 then (if i == 12 then node012 else default) else (if i == 13 then node013 else default)) else (if i < 15 then (if i == 14 then node014 else default) else (if i == 15 then node015 else default))))) else (if i < 24 then (if i < 20 then (if i < 18 then (if i < 17 then (if i == 16 then node016 else default) else (if i == 17 then node017 else default)) else (if i < 19 then (if i == 18 then node018 else default) else (if i == 19 then node019 else default))) else (if i < 22 then (if i < 21 then (if i == 20 then node020 else default) else (if i == 21 then node021 else default)) else (if i < 23 then (if i == 22 then node022 else default) else (if i == 23 then node023 else default)))) else (if i < 28 then (if i < 26 then (if i < 25 then (if i == 24 then node024 else default) else (if i == 25 then node025 else default)) else (if i < 27 then (if i == 26 then node026 else default) else (if i == 27 then node027 else default))) else (if i < 30 then (if i < 29 then (if i == 28 then node028 else default) else (if i == 29 then node029 else default)) else (if i < 31 then (if i == 30 then node030 else default) else (if i == 31 then node031 else default)))))

end TanukiT72.InternalRank16Data
