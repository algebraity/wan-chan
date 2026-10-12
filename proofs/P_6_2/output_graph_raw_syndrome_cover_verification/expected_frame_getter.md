# Exact expected-length getter for the accepted raw streams

Let \(B_f(b)\) be the joined array blocks from the fourteen raw streams in
[the hierarchical assembly proof](hierarchical_stream_assembly.md). Let
\(N_f\) denote their literal record counts. The corresponding actual
`RawChoiceFrame.expectedLength` values are

\[
(1562275,657800,177100,33649,4845,1540,560,105,153,
 230230,53130,8855,1140,231).
\]

For each \(f<14\), these are exactly \(N_f\). This is a finite equality of
the unchanged frame fields and the unchanged stream counts. It does not
depend on a raw-record acceptance theorem.

Define a getter at the type used by the concrete certificate constructor:

\[
g_f:\operatorname{Fin}(\mathrm{expectedLength}_f)
       \longrightarrow\mathrm{RawChoiceRecord},\qquad
g_f(i)=B_f(\lfloor i/256\rfloor)[i\bmod256].
\]

The bracket uses the original total array getter. On its bounded domain,
the checked block sizes establish that the selected entry is present.
The getter is defined for every natural family index; acceptance is
required only for the fourteen actual families.

The hierarchical accepted stream originally supplies the identical
formula at type `Fin N_f`. Substituting the equality
\(N_f=\mathrm{expectedLength}_f\) changes only the index type: a finite
index retains its natural value, so both block and in-block addresses
remain identical. Therefore its entire `AcceptedFrame` statement
transfers to \(g_f\), including every accepted record and exhaustive
coverage of the actual singleton-choice domain. This is precisely
`FinalCodeCover.RawStreamAccepted g`.

No equality with the original flat data dispatcher is needed. The
certificate consumes the accepted getter and its coverage theorem. This
adapter adds no finite acceptance premise and does not remove any
original record, size, ordering, or cardinality obligation. It can be
instantiated only after the fourteen concrete streams have been accepted.
