import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep27Domains
set_option maxHeartbeats 32000000
set_option maxRecDepth 100000
theorem domain_good_01 : ∀ d : Fin 26,24≤d.val → d.val<26 → (domains27 d).good := by decide +kernel
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.domain_good_01
