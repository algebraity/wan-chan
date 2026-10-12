import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part062
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part061
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1984_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1984=true := by decide +kernel
theorem rawFrame01Block1984_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1984=true := adjacent_block_sound 1 (by decide) rawFrame01Block1984 rawFrame01Block1984_adjacent_checked
theorem rawFrame01Block1984_size_checked : (rawFrame01Block1984.size==256)=true := by decide +kernel
theorem rawFrame01Block1984_boundary_checked : decide (rawFrame01Block1983[rawFrame01Block1983.size-1]!.singletonWord < rawFrame01Block1984[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1984_checked

theorem rawFrame01Block1985_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1985=true := by decide +kernel
theorem rawFrame01Block1985_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1985=true := adjacent_block_sound 1 (by decide) rawFrame01Block1985 rawFrame01Block1985_adjacent_checked
theorem rawFrame01Block1985_size_checked : (rawFrame01Block1985.size==256)=true := by decide +kernel
theorem rawFrame01Block1985_boundary_checked : decide (rawFrame01Block1984[rawFrame01Block1984.size-1]!.singletonWord < rawFrame01Block1985[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1985_checked

theorem rawFrame01Block1986_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1986=true := by decide +kernel
theorem rawFrame01Block1986_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1986=true := adjacent_block_sound 1 (by decide) rawFrame01Block1986 rawFrame01Block1986_adjacent_checked
theorem rawFrame01Block1986_size_checked : (rawFrame01Block1986.size==256)=true := by decide +kernel
theorem rawFrame01Block1986_boundary_checked : decide (rawFrame01Block1985[rawFrame01Block1985.size-1]!.singletonWord < rawFrame01Block1986[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1986_checked

theorem rawFrame01Block1987_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1987=true := by decide +kernel
theorem rawFrame01Block1987_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1987=true := adjacent_block_sound 1 (by decide) rawFrame01Block1987 rawFrame01Block1987_adjacent_checked
theorem rawFrame01Block1987_size_checked : (rawFrame01Block1987.size==256)=true := by decide +kernel
theorem rawFrame01Block1987_boundary_checked : decide (rawFrame01Block1986[rawFrame01Block1986.size-1]!.singletonWord < rawFrame01Block1987[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1987_checked

theorem rawFrame01Block1988_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1988=true := by decide +kernel
theorem rawFrame01Block1988_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1988=true := adjacent_block_sound 1 (by decide) rawFrame01Block1988 rawFrame01Block1988_adjacent_checked
theorem rawFrame01Block1988_size_checked : (rawFrame01Block1988.size==256)=true := by decide +kernel
theorem rawFrame01Block1988_boundary_checked : decide (rawFrame01Block1987[rawFrame01Block1987.size-1]!.singletonWord < rawFrame01Block1988[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1988_checked

theorem rawFrame01Block1989_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1989=true := by decide +kernel
theorem rawFrame01Block1989_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1989=true := adjacent_block_sound 1 (by decide) rawFrame01Block1989 rawFrame01Block1989_adjacent_checked
theorem rawFrame01Block1989_size_checked : (rawFrame01Block1989.size==256)=true := by decide +kernel
theorem rawFrame01Block1989_boundary_checked : decide (rawFrame01Block1988[rawFrame01Block1988.size-1]!.singletonWord < rawFrame01Block1989[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1989_checked

theorem rawFrame01Block1990_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1990=true := by decide +kernel
theorem rawFrame01Block1990_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1990=true := adjacent_block_sound 1 (by decide) rawFrame01Block1990 rawFrame01Block1990_adjacent_checked
theorem rawFrame01Block1990_size_checked : (rawFrame01Block1990.size==256)=true := by decide +kernel
theorem rawFrame01Block1990_boundary_checked : decide (rawFrame01Block1989[rawFrame01Block1989.size-1]!.singletonWord < rawFrame01Block1990[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1990_checked

theorem rawFrame01Block1991_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1991=true := by decide +kernel
theorem rawFrame01Block1991_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1991=true := adjacent_block_sound 1 (by decide) rawFrame01Block1991 rawFrame01Block1991_adjacent_checked
theorem rawFrame01Block1991_size_checked : (rawFrame01Block1991.size==256)=true := by decide +kernel
theorem rawFrame01Block1991_boundary_checked : decide (rawFrame01Block1990[rawFrame01Block1990.size-1]!.singletonWord < rawFrame01Block1991[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1991_checked

theorem rawFrame01Block1992_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1992=true := by decide +kernel
theorem rawFrame01Block1992_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1992=true := adjacent_block_sound 1 (by decide) rawFrame01Block1992 rawFrame01Block1992_adjacent_checked
theorem rawFrame01Block1992_size_checked : (rawFrame01Block1992.size==256)=true := by decide +kernel
theorem rawFrame01Block1992_boundary_checked : decide (rawFrame01Block1991[rawFrame01Block1991.size-1]!.singletonWord < rawFrame01Block1992[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1992_checked

theorem rawFrame01Block1993_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1993=true := by decide +kernel
theorem rawFrame01Block1993_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1993=true := adjacent_block_sound 1 (by decide) rawFrame01Block1993 rawFrame01Block1993_adjacent_checked
theorem rawFrame01Block1993_size_checked : (rawFrame01Block1993.size==256)=true := by decide +kernel
theorem rawFrame01Block1993_boundary_checked : decide (rawFrame01Block1992[rawFrame01Block1992.size-1]!.singletonWord < rawFrame01Block1993[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1993_checked

theorem rawFrame01Block1994_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1994=true := by decide +kernel
theorem rawFrame01Block1994_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1994=true := adjacent_block_sound 1 (by decide) rawFrame01Block1994 rawFrame01Block1994_adjacent_checked
theorem rawFrame01Block1994_size_checked : (rawFrame01Block1994.size==256)=true := by decide +kernel
theorem rawFrame01Block1994_boundary_checked : decide (rawFrame01Block1993[rawFrame01Block1993.size-1]!.singletonWord < rawFrame01Block1994[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1994_checked

theorem rawFrame01Block1995_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1995=true := by decide +kernel
theorem rawFrame01Block1995_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1995=true := adjacent_block_sound 1 (by decide) rawFrame01Block1995 rawFrame01Block1995_adjacent_checked
theorem rawFrame01Block1995_size_checked : (rawFrame01Block1995.size==256)=true := by decide +kernel
theorem rawFrame01Block1995_boundary_checked : decide (rawFrame01Block1994[rawFrame01Block1994.size-1]!.singletonWord < rawFrame01Block1995[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1995_checked

theorem rawFrame01Block1996_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1996=true := by decide +kernel
theorem rawFrame01Block1996_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1996=true := adjacent_block_sound 1 (by decide) rawFrame01Block1996 rawFrame01Block1996_adjacent_checked
theorem rawFrame01Block1996_size_checked : (rawFrame01Block1996.size==256)=true := by decide +kernel
theorem rawFrame01Block1996_boundary_checked : decide (rawFrame01Block1995[rawFrame01Block1995.size-1]!.singletonWord < rawFrame01Block1996[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1996_checked

theorem rawFrame01Block1997_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1997=true := by decide +kernel
theorem rawFrame01Block1997_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1997=true := adjacent_block_sound 1 (by decide) rawFrame01Block1997 rawFrame01Block1997_adjacent_checked
theorem rawFrame01Block1997_size_checked : (rawFrame01Block1997.size==256)=true := by decide +kernel
theorem rawFrame01Block1997_boundary_checked : decide (rawFrame01Block1996[rawFrame01Block1996.size-1]!.singletonWord < rawFrame01Block1997[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1997_checked

theorem rawFrame01Block1998_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1998=true := by decide +kernel
theorem rawFrame01Block1998_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1998=true := adjacent_block_sound 1 (by decide) rawFrame01Block1998 rawFrame01Block1998_adjacent_checked
theorem rawFrame01Block1998_size_checked : (rawFrame01Block1998.size==256)=true := by decide +kernel
theorem rawFrame01Block1998_boundary_checked : decide (rawFrame01Block1997[rawFrame01Block1997.size-1]!.singletonWord < rawFrame01Block1998[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1998_checked

theorem rawFrame01Block1999_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1999=true := by decide +kernel
theorem rawFrame01Block1999_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1999=true := adjacent_block_sound 1 (by decide) rawFrame01Block1999 rawFrame01Block1999_adjacent_checked
theorem rawFrame01Block1999_size_checked : (rawFrame01Block1999.size==256)=true := by decide +kernel
theorem rawFrame01Block1999_boundary_checked : decide (rawFrame01Block1998[rawFrame01Block1998.size-1]!.singletonWord < rawFrame01Block1999[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1999_checked

theorem rawFrame01Block2000_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2000=true := by decide +kernel
theorem rawFrame01Block2000_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2000=true := adjacent_block_sound 1 (by decide) rawFrame01Block2000 rawFrame01Block2000_adjacent_checked
theorem rawFrame01Block2000_size_checked : (rawFrame01Block2000.size==256)=true := by decide +kernel
theorem rawFrame01Block2000_boundary_checked : decide (rawFrame01Block1999[rawFrame01Block1999.size-1]!.singletonWord < rawFrame01Block2000[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2000_checked

theorem rawFrame01Block2001_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2001=true := by decide +kernel
theorem rawFrame01Block2001_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2001=true := adjacent_block_sound 1 (by decide) rawFrame01Block2001 rawFrame01Block2001_adjacent_checked
theorem rawFrame01Block2001_size_checked : (rawFrame01Block2001.size==256)=true := by decide +kernel
theorem rawFrame01Block2001_boundary_checked : decide (rawFrame01Block2000[rawFrame01Block2000.size-1]!.singletonWord < rawFrame01Block2001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2001_checked

theorem rawFrame01Block2002_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2002=true := by decide +kernel
theorem rawFrame01Block2002_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2002=true := adjacent_block_sound 1 (by decide) rawFrame01Block2002 rawFrame01Block2002_adjacent_checked
theorem rawFrame01Block2002_size_checked : (rawFrame01Block2002.size==256)=true := by decide +kernel
theorem rawFrame01Block2002_boundary_checked : decide (rawFrame01Block2001[rawFrame01Block2001.size-1]!.singletonWord < rawFrame01Block2002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2002_checked

theorem rawFrame01Block2003_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2003=true := by decide +kernel
theorem rawFrame01Block2003_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2003=true := adjacent_block_sound 1 (by decide) rawFrame01Block2003 rawFrame01Block2003_adjacent_checked
theorem rawFrame01Block2003_size_checked : (rawFrame01Block2003.size==256)=true := by decide +kernel
theorem rawFrame01Block2003_boundary_checked : decide (rawFrame01Block2002[rawFrame01Block2002.size-1]!.singletonWord < rawFrame01Block2003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2003_checked

theorem rawFrame01Block2004_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2004=true := by decide +kernel
theorem rawFrame01Block2004_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2004=true := adjacent_block_sound 1 (by decide) rawFrame01Block2004 rawFrame01Block2004_adjacent_checked
theorem rawFrame01Block2004_size_checked : (rawFrame01Block2004.size==256)=true := by decide +kernel
theorem rawFrame01Block2004_boundary_checked : decide (rawFrame01Block2003[rawFrame01Block2003.size-1]!.singletonWord < rawFrame01Block2004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2004_checked

theorem rawFrame01Block2005_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2005=true := by decide +kernel
theorem rawFrame01Block2005_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2005=true := adjacent_block_sound 1 (by decide) rawFrame01Block2005 rawFrame01Block2005_adjacent_checked
theorem rawFrame01Block2005_size_checked : (rawFrame01Block2005.size==256)=true := by decide +kernel
theorem rawFrame01Block2005_boundary_checked : decide (rawFrame01Block2004[rawFrame01Block2004.size-1]!.singletonWord < rawFrame01Block2005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2005_checked

theorem rawFrame01Block2006_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2006=true := by decide +kernel
theorem rawFrame01Block2006_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2006=true := adjacent_block_sound 1 (by decide) rawFrame01Block2006 rawFrame01Block2006_adjacent_checked
theorem rawFrame01Block2006_size_checked : (rawFrame01Block2006.size==256)=true := by decide +kernel
theorem rawFrame01Block2006_boundary_checked : decide (rawFrame01Block2005[rawFrame01Block2005.size-1]!.singletonWord < rawFrame01Block2006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2006_checked

theorem rawFrame01Block2007_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2007=true := by decide +kernel
theorem rawFrame01Block2007_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2007=true := adjacent_block_sound 1 (by decide) rawFrame01Block2007 rawFrame01Block2007_adjacent_checked
theorem rawFrame01Block2007_size_checked : (rawFrame01Block2007.size==256)=true := by decide +kernel
theorem rawFrame01Block2007_boundary_checked : decide (rawFrame01Block2006[rawFrame01Block2006.size-1]!.singletonWord < rawFrame01Block2007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2007_checked

theorem rawFrame01Block2008_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2008=true := by decide +kernel
theorem rawFrame01Block2008_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2008=true := adjacent_block_sound 1 (by decide) rawFrame01Block2008 rawFrame01Block2008_adjacent_checked
theorem rawFrame01Block2008_size_checked : (rawFrame01Block2008.size==256)=true := by decide +kernel
theorem rawFrame01Block2008_boundary_checked : decide (rawFrame01Block2007[rawFrame01Block2007.size-1]!.singletonWord < rawFrame01Block2008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2008_checked

theorem rawFrame01Block2009_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2009=true := by decide +kernel
theorem rawFrame01Block2009_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2009=true := adjacent_block_sound 1 (by decide) rawFrame01Block2009 rawFrame01Block2009_adjacent_checked
theorem rawFrame01Block2009_size_checked : (rawFrame01Block2009.size==256)=true := by decide +kernel
theorem rawFrame01Block2009_boundary_checked : decide (rawFrame01Block2008[rawFrame01Block2008.size-1]!.singletonWord < rawFrame01Block2009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2009_checked

theorem rawFrame01Block2010_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2010=true := by decide +kernel
theorem rawFrame01Block2010_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2010=true := adjacent_block_sound 1 (by decide) rawFrame01Block2010 rawFrame01Block2010_adjacent_checked
theorem rawFrame01Block2010_size_checked : (rawFrame01Block2010.size==256)=true := by decide +kernel
theorem rawFrame01Block2010_boundary_checked : decide (rawFrame01Block2009[rawFrame01Block2009.size-1]!.singletonWord < rawFrame01Block2010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2010_checked

theorem rawFrame01Block2011_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2011=true := by decide +kernel
theorem rawFrame01Block2011_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2011=true := adjacent_block_sound 1 (by decide) rawFrame01Block2011 rawFrame01Block2011_adjacent_checked
theorem rawFrame01Block2011_size_checked : (rawFrame01Block2011.size==256)=true := by decide +kernel
theorem rawFrame01Block2011_boundary_checked : decide (rawFrame01Block2010[rawFrame01Block2010.size-1]!.singletonWord < rawFrame01Block2011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2011_checked

theorem rawFrame01Block2012_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2012=true := by decide +kernel
theorem rawFrame01Block2012_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2012=true := adjacent_block_sound 1 (by decide) rawFrame01Block2012 rawFrame01Block2012_adjacent_checked
theorem rawFrame01Block2012_size_checked : (rawFrame01Block2012.size==256)=true := by decide +kernel
theorem rawFrame01Block2012_boundary_checked : decide (rawFrame01Block2011[rawFrame01Block2011.size-1]!.singletonWord < rawFrame01Block2012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2012_checked

theorem rawFrame01Block2013_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2013=true := by decide +kernel
theorem rawFrame01Block2013_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2013=true := adjacent_block_sound 1 (by decide) rawFrame01Block2013 rawFrame01Block2013_adjacent_checked
theorem rawFrame01Block2013_size_checked : (rawFrame01Block2013.size==256)=true := by decide +kernel
theorem rawFrame01Block2013_boundary_checked : decide (rawFrame01Block2012[rawFrame01Block2012.size-1]!.singletonWord < rawFrame01Block2013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2013_checked

theorem rawFrame01Block2014_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2014=true := by decide +kernel
theorem rawFrame01Block2014_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2014=true := adjacent_block_sound 1 (by decide) rawFrame01Block2014 rawFrame01Block2014_adjacent_checked
theorem rawFrame01Block2014_size_checked : (rawFrame01Block2014.size==256)=true := by decide +kernel
theorem rawFrame01Block2014_boundary_checked : decide (rawFrame01Block2013[rawFrame01Block2013.size-1]!.singletonWord < rawFrame01Block2014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2014_checked

theorem rawFrame01Block2015_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2015=true := by decide +kernel
theorem rawFrame01Block2015_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2015=true := adjacent_block_sound 1 (by decide) rawFrame01Block2015 rawFrame01Block2015_adjacent_checked
theorem rawFrame01Block2015_size_checked : (rawFrame01Block2015.size==256)=true := by decide +kernel
theorem rawFrame01Block2015_boundary_checked : decide (rawFrame01Block2014[rawFrame01Block2014.size-1]!.singletonWord < rawFrame01Block2015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2015_checked

end TanukiP62.RawSyndromeCover.CertificateData
