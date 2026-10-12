For a packed word \(v\in\{0,\ldots,2047\}\), the existing six-bit mask
\(F(v)\) records exactly those saved linear symmetries \(g\) fixing \(v\).
The accepted common-mask theorem states
\[
  \operatorname{bit}(F(v),g)=1\quad\Longleftrightarrow\quad \rho_g(v)=v.
\]
This property concerns the actual six maps and the existing literal table.

Partition that table into thirty-two consecutive literal arrays of length 64.
The array with index \(b\) contains \(F(64b),\ldots,F(64b+63)\).
A finite conditional dispatcher selects array \(b\) for \(b<32\) and returns an
empty array otherwise. Define the new getter by selecting array
\(\lfloor v/64\rfloor\), then entry \(v\bmod64\), with zero as the default.
For every bounded packed word both indices are valid; no default is used.

The exact equality to the original table is verified through sixty-four Boolean
checks. Check \(j\) asserts equality of both getters at all thirty-two words
\(32j+r\), \(0\le r<32\). For arbitrary \(v<2048\), set
\(j=\lfloor v/32\rfloor\) and \(r=v\bmod32\). Then \(j<64\), \(r<32\),
and \(32j+r=v\). The accepted check therefore proves equality at \(v\).
The finite checks compare the two literal functions directly; their correctness
does not depend on the generating program.

Substitution in the accepted fixed-mask theorem yields
\[
  \operatorname{bit}(\operatorname{getFixedMaskFast}(v),g)=1
  \quad\Longleftrightarrow\quad \rho_g(v)=v.
\]
The new getter supplies the same actual stabilizer-intersection recurrence in
the cached branch proof. Each child candidate used there is already required
to satisfy \(v<2048\), so bounded equality supplies every required substitution.
All descriptors, spans, transition records, branch edges and color tests retain
their existing meanings. This change affects evaluation cost alone; complete
finite branch acceptance and the final rank assembly remain separate obligations.
