import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part055
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part054
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1760_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1760=true := by decide +kernel
theorem rawFrame01Block1760_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1760=true := adjacent_block_sound 1 (by decide) rawFrame01Block1760 rawFrame01Block1760_adjacent_checked
theorem rawFrame01Block1760_size_checked : (rawFrame01Block1760.size==256)=true := by decide +kernel
theorem rawFrame01Block1760_boundary_checked : decide (rawFrame01Block1759[rawFrame01Block1759.size-1]!.singletonWord < rawFrame01Block1760[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1760_checked

theorem rawFrame01Block1761_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1761=true := by decide +kernel
theorem rawFrame01Block1761_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1761=true := adjacent_block_sound 1 (by decide) rawFrame01Block1761 rawFrame01Block1761_adjacent_checked
theorem rawFrame01Block1761_size_checked : (rawFrame01Block1761.size==256)=true := by decide +kernel
theorem rawFrame01Block1761_boundary_checked : decide (rawFrame01Block1760[rawFrame01Block1760.size-1]!.singletonWord < rawFrame01Block1761[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1761_checked

theorem rawFrame01Block1762_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1762=true := by decide +kernel
theorem rawFrame01Block1762_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1762=true := adjacent_block_sound 1 (by decide) rawFrame01Block1762 rawFrame01Block1762_adjacent_checked
theorem rawFrame01Block1762_size_checked : (rawFrame01Block1762.size==256)=true := by decide +kernel
theorem rawFrame01Block1762_boundary_checked : decide (rawFrame01Block1761[rawFrame01Block1761.size-1]!.singletonWord < rawFrame01Block1762[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1762_checked

theorem rawFrame01Block1763_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1763=true := by decide +kernel
theorem rawFrame01Block1763_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1763=true := adjacent_block_sound 1 (by decide) rawFrame01Block1763 rawFrame01Block1763_adjacent_checked
theorem rawFrame01Block1763_size_checked : (rawFrame01Block1763.size==256)=true := by decide +kernel
theorem rawFrame01Block1763_boundary_checked : decide (rawFrame01Block1762[rawFrame01Block1762.size-1]!.singletonWord < rawFrame01Block1763[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1763_checked

theorem rawFrame01Block1764_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1764=true := by decide +kernel
theorem rawFrame01Block1764_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1764=true := adjacent_block_sound 1 (by decide) rawFrame01Block1764 rawFrame01Block1764_adjacent_checked
theorem rawFrame01Block1764_size_checked : (rawFrame01Block1764.size==256)=true := by decide +kernel
theorem rawFrame01Block1764_boundary_checked : decide (rawFrame01Block1763[rawFrame01Block1763.size-1]!.singletonWord < rawFrame01Block1764[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1764_checked

theorem rawFrame01Block1765_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1765=true := by decide +kernel
theorem rawFrame01Block1765_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1765=true := adjacent_block_sound 1 (by decide) rawFrame01Block1765 rawFrame01Block1765_adjacent_checked
theorem rawFrame01Block1765_size_checked : (rawFrame01Block1765.size==256)=true := by decide +kernel
theorem rawFrame01Block1765_boundary_checked : decide (rawFrame01Block1764[rawFrame01Block1764.size-1]!.singletonWord < rawFrame01Block1765[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1765_checked

theorem rawFrame01Block1766_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1766=true := by decide +kernel
theorem rawFrame01Block1766_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1766=true := adjacent_block_sound 1 (by decide) rawFrame01Block1766 rawFrame01Block1766_adjacent_checked
theorem rawFrame01Block1766_size_checked : (rawFrame01Block1766.size==256)=true := by decide +kernel
theorem rawFrame01Block1766_boundary_checked : decide (rawFrame01Block1765[rawFrame01Block1765.size-1]!.singletonWord < rawFrame01Block1766[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1766_checked

theorem rawFrame01Block1767_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1767=true := by decide +kernel
theorem rawFrame01Block1767_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1767=true := adjacent_block_sound 1 (by decide) rawFrame01Block1767 rawFrame01Block1767_adjacent_checked
theorem rawFrame01Block1767_size_checked : (rawFrame01Block1767.size==256)=true := by decide +kernel
theorem rawFrame01Block1767_boundary_checked : decide (rawFrame01Block1766[rawFrame01Block1766.size-1]!.singletonWord < rawFrame01Block1767[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1767_checked

theorem rawFrame01Block1768_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1768=true := by decide +kernel
theorem rawFrame01Block1768_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1768=true := adjacent_block_sound 1 (by decide) rawFrame01Block1768 rawFrame01Block1768_adjacent_checked
theorem rawFrame01Block1768_size_checked : (rawFrame01Block1768.size==256)=true := by decide +kernel
theorem rawFrame01Block1768_boundary_checked : decide (rawFrame01Block1767[rawFrame01Block1767.size-1]!.singletonWord < rawFrame01Block1768[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1768_checked

theorem rawFrame01Block1769_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1769=true := by decide +kernel
theorem rawFrame01Block1769_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1769=true := adjacent_block_sound 1 (by decide) rawFrame01Block1769 rawFrame01Block1769_adjacent_checked
theorem rawFrame01Block1769_size_checked : (rawFrame01Block1769.size==256)=true := by decide +kernel
theorem rawFrame01Block1769_boundary_checked : decide (rawFrame01Block1768[rawFrame01Block1768.size-1]!.singletonWord < rawFrame01Block1769[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1769_checked

theorem rawFrame01Block1770_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1770=true := by decide +kernel
theorem rawFrame01Block1770_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1770=true := adjacent_block_sound 1 (by decide) rawFrame01Block1770 rawFrame01Block1770_adjacent_checked
theorem rawFrame01Block1770_size_checked : (rawFrame01Block1770.size==256)=true := by decide +kernel
theorem rawFrame01Block1770_boundary_checked : decide (rawFrame01Block1769[rawFrame01Block1769.size-1]!.singletonWord < rawFrame01Block1770[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1770_checked

theorem rawFrame01Block1771_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1771=true := by decide +kernel
theorem rawFrame01Block1771_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1771=true := adjacent_block_sound 1 (by decide) rawFrame01Block1771 rawFrame01Block1771_adjacent_checked
theorem rawFrame01Block1771_size_checked : (rawFrame01Block1771.size==256)=true := by decide +kernel
theorem rawFrame01Block1771_boundary_checked : decide (rawFrame01Block1770[rawFrame01Block1770.size-1]!.singletonWord < rawFrame01Block1771[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1771_checked

theorem rawFrame01Block1772_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1772=true := by decide +kernel
theorem rawFrame01Block1772_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1772=true := adjacent_block_sound 1 (by decide) rawFrame01Block1772 rawFrame01Block1772_adjacent_checked
theorem rawFrame01Block1772_size_checked : (rawFrame01Block1772.size==256)=true := by decide +kernel
theorem rawFrame01Block1772_boundary_checked : decide (rawFrame01Block1771[rawFrame01Block1771.size-1]!.singletonWord < rawFrame01Block1772[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1772_checked

theorem rawFrame01Block1773_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1773=true := by decide +kernel
theorem rawFrame01Block1773_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1773=true := adjacent_block_sound 1 (by decide) rawFrame01Block1773 rawFrame01Block1773_adjacent_checked
theorem rawFrame01Block1773_size_checked : (rawFrame01Block1773.size==256)=true := by decide +kernel
theorem rawFrame01Block1773_boundary_checked : decide (rawFrame01Block1772[rawFrame01Block1772.size-1]!.singletonWord < rawFrame01Block1773[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1773_checked

theorem rawFrame01Block1774_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1774=true := by decide +kernel
theorem rawFrame01Block1774_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1774=true := adjacent_block_sound 1 (by decide) rawFrame01Block1774 rawFrame01Block1774_adjacent_checked
theorem rawFrame01Block1774_size_checked : (rawFrame01Block1774.size==256)=true := by decide +kernel
theorem rawFrame01Block1774_boundary_checked : decide (rawFrame01Block1773[rawFrame01Block1773.size-1]!.singletonWord < rawFrame01Block1774[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1774_checked

theorem rawFrame01Block1775_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1775=true := by decide +kernel
theorem rawFrame01Block1775_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1775=true := adjacent_block_sound 1 (by decide) rawFrame01Block1775 rawFrame01Block1775_adjacent_checked
theorem rawFrame01Block1775_size_checked : (rawFrame01Block1775.size==256)=true := by decide +kernel
theorem rawFrame01Block1775_boundary_checked : decide (rawFrame01Block1774[rawFrame01Block1774.size-1]!.singletonWord < rawFrame01Block1775[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1775_checked

theorem rawFrame01Block1776_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1776=true := by decide +kernel
theorem rawFrame01Block1776_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1776=true := adjacent_block_sound 1 (by decide) rawFrame01Block1776 rawFrame01Block1776_adjacent_checked
theorem rawFrame01Block1776_size_checked : (rawFrame01Block1776.size==256)=true := by decide +kernel
theorem rawFrame01Block1776_boundary_checked : decide (rawFrame01Block1775[rawFrame01Block1775.size-1]!.singletonWord < rawFrame01Block1776[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1776_checked

theorem rawFrame01Block1777_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1777=true := by decide +kernel
theorem rawFrame01Block1777_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1777=true := adjacent_block_sound 1 (by decide) rawFrame01Block1777 rawFrame01Block1777_adjacent_checked
theorem rawFrame01Block1777_size_checked : (rawFrame01Block1777.size==256)=true := by decide +kernel
theorem rawFrame01Block1777_boundary_checked : decide (rawFrame01Block1776[rawFrame01Block1776.size-1]!.singletonWord < rawFrame01Block1777[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1777_checked

theorem rawFrame01Block1778_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1778=true := by decide +kernel
theorem rawFrame01Block1778_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1778=true := adjacent_block_sound 1 (by decide) rawFrame01Block1778 rawFrame01Block1778_adjacent_checked
theorem rawFrame01Block1778_size_checked : (rawFrame01Block1778.size==256)=true := by decide +kernel
theorem rawFrame01Block1778_boundary_checked : decide (rawFrame01Block1777[rawFrame01Block1777.size-1]!.singletonWord < rawFrame01Block1778[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1778_checked

theorem rawFrame01Block1779_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1779=true := by decide +kernel
theorem rawFrame01Block1779_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1779=true := adjacent_block_sound 1 (by decide) rawFrame01Block1779 rawFrame01Block1779_adjacent_checked
theorem rawFrame01Block1779_size_checked : (rawFrame01Block1779.size==256)=true := by decide +kernel
theorem rawFrame01Block1779_boundary_checked : decide (rawFrame01Block1778[rawFrame01Block1778.size-1]!.singletonWord < rawFrame01Block1779[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1779_checked

theorem rawFrame01Block1780_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1780=true := by decide +kernel
theorem rawFrame01Block1780_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1780=true := adjacent_block_sound 1 (by decide) rawFrame01Block1780 rawFrame01Block1780_adjacent_checked
theorem rawFrame01Block1780_size_checked : (rawFrame01Block1780.size==256)=true := by decide +kernel
theorem rawFrame01Block1780_boundary_checked : decide (rawFrame01Block1779[rawFrame01Block1779.size-1]!.singletonWord < rawFrame01Block1780[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1780_checked

theorem rawFrame01Block1781_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1781=true := by decide +kernel
theorem rawFrame01Block1781_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1781=true := adjacent_block_sound 1 (by decide) rawFrame01Block1781 rawFrame01Block1781_adjacent_checked
theorem rawFrame01Block1781_size_checked : (rawFrame01Block1781.size==256)=true := by decide +kernel
theorem rawFrame01Block1781_boundary_checked : decide (rawFrame01Block1780[rawFrame01Block1780.size-1]!.singletonWord < rawFrame01Block1781[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1781_checked

theorem rawFrame01Block1782_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1782=true := by decide +kernel
theorem rawFrame01Block1782_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1782=true := adjacent_block_sound 1 (by decide) rawFrame01Block1782 rawFrame01Block1782_adjacent_checked
theorem rawFrame01Block1782_size_checked : (rawFrame01Block1782.size==256)=true := by decide +kernel
theorem rawFrame01Block1782_boundary_checked : decide (rawFrame01Block1781[rawFrame01Block1781.size-1]!.singletonWord < rawFrame01Block1782[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1782_checked

theorem rawFrame01Block1783_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1783=true := by decide +kernel
theorem rawFrame01Block1783_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1783=true := adjacent_block_sound 1 (by decide) rawFrame01Block1783 rawFrame01Block1783_adjacent_checked
theorem rawFrame01Block1783_size_checked : (rawFrame01Block1783.size==256)=true := by decide +kernel
theorem rawFrame01Block1783_boundary_checked : decide (rawFrame01Block1782[rawFrame01Block1782.size-1]!.singletonWord < rawFrame01Block1783[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1783_checked

theorem rawFrame01Block1784_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1784=true := by decide +kernel
theorem rawFrame01Block1784_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1784=true := adjacent_block_sound 1 (by decide) rawFrame01Block1784 rawFrame01Block1784_adjacent_checked
theorem rawFrame01Block1784_size_checked : (rawFrame01Block1784.size==256)=true := by decide +kernel
theorem rawFrame01Block1784_boundary_checked : decide (rawFrame01Block1783[rawFrame01Block1783.size-1]!.singletonWord < rawFrame01Block1784[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1784_checked

theorem rawFrame01Block1785_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1785=true := by decide +kernel
theorem rawFrame01Block1785_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1785=true := adjacent_block_sound 1 (by decide) rawFrame01Block1785 rawFrame01Block1785_adjacent_checked
theorem rawFrame01Block1785_size_checked : (rawFrame01Block1785.size==256)=true := by decide +kernel
theorem rawFrame01Block1785_boundary_checked : decide (rawFrame01Block1784[rawFrame01Block1784.size-1]!.singletonWord < rawFrame01Block1785[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1785_checked

theorem rawFrame01Block1786_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1786=true := by decide +kernel
theorem rawFrame01Block1786_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1786=true := adjacent_block_sound 1 (by decide) rawFrame01Block1786 rawFrame01Block1786_adjacent_checked
theorem rawFrame01Block1786_size_checked : (rawFrame01Block1786.size==256)=true := by decide +kernel
theorem rawFrame01Block1786_boundary_checked : decide (rawFrame01Block1785[rawFrame01Block1785.size-1]!.singletonWord < rawFrame01Block1786[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1786_checked

theorem rawFrame01Block1787_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1787=true := by decide +kernel
theorem rawFrame01Block1787_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1787=true := adjacent_block_sound 1 (by decide) rawFrame01Block1787 rawFrame01Block1787_adjacent_checked
theorem rawFrame01Block1787_size_checked : (rawFrame01Block1787.size==256)=true := by decide +kernel
theorem rawFrame01Block1787_boundary_checked : decide (rawFrame01Block1786[rawFrame01Block1786.size-1]!.singletonWord < rawFrame01Block1787[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1787_checked

theorem rawFrame01Block1788_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1788=true := by decide +kernel
theorem rawFrame01Block1788_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1788=true := adjacent_block_sound 1 (by decide) rawFrame01Block1788 rawFrame01Block1788_adjacent_checked
theorem rawFrame01Block1788_size_checked : (rawFrame01Block1788.size==256)=true := by decide +kernel
theorem rawFrame01Block1788_boundary_checked : decide (rawFrame01Block1787[rawFrame01Block1787.size-1]!.singletonWord < rawFrame01Block1788[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1788_checked

theorem rawFrame01Block1789_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1789=true := by decide +kernel
theorem rawFrame01Block1789_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1789=true := adjacent_block_sound 1 (by decide) rawFrame01Block1789 rawFrame01Block1789_adjacent_checked
theorem rawFrame01Block1789_size_checked : (rawFrame01Block1789.size==256)=true := by decide +kernel
theorem rawFrame01Block1789_boundary_checked : decide (rawFrame01Block1788[rawFrame01Block1788.size-1]!.singletonWord < rawFrame01Block1789[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1789_checked

theorem rawFrame01Block1790_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1790=true := by decide +kernel
theorem rawFrame01Block1790_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1790=true := adjacent_block_sound 1 (by decide) rawFrame01Block1790 rawFrame01Block1790_adjacent_checked
theorem rawFrame01Block1790_size_checked : (rawFrame01Block1790.size==256)=true := by decide +kernel
theorem rawFrame01Block1790_boundary_checked : decide (rawFrame01Block1789[rawFrame01Block1789.size-1]!.singletonWord < rawFrame01Block1790[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1790_checked

theorem rawFrame01Block1791_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1791=true := by decide +kernel
theorem rawFrame01Block1791_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1791=true := adjacent_block_sound 1 (by decide) rawFrame01Block1791 rawFrame01Block1791_adjacent_checked
theorem rawFrame01Block1791_size_checked : (rawFrame01Block1791.size==256)=true := by decide +kernel
theorem rawFrame01Block1791_boundary_checked : decide (rawFrame01Block1790[rawFrame01Block1790.size-1]!.singletonWord < rawFrame01Block1791[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1791_checked

end TanukiP62.RawSyndromeCover.CertificateData
