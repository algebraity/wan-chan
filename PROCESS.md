## The agent team

The TANUKI-CD WAN-CHAN process involves the use of a 4-agent team which manages the hunt for
the tensor rank of a given algebra. Each agent has a dedicated role in the team and owns its
own processes. It is called WAN-CHAN because it is a program designed to go out and "fetch"
the tensor rank of an algebra like a puppy is known to fetch a stick.

### Agent 1

Manages the CDCL process. Agent 1 owns the CaDiCaL code used in the project and its processes.
As new constraints come in, this agent is responsible for adding the new constraints without
restarting the search and monitoring or a result. Results of SAT or UNSAT must be reported in
a .md file in the `results` directory.

### Agent 2

Proves new analytic results that could make the production of an UNSAT result easier. Results
are sent to Agent 3 before being used in CaDiCaL. All proofs must be written up full in a .md
file in `proofs` before being sent to Agent 3 for formalization and machine verification.
Each proof should receive its own subdirectory in this directory and files related to it must
be kept there.

### Agent 3

Owns Lean and proof verification. Every proof received from Agent 2 requires formalization in
Lean in the `lean` directory, followed by a .md file explaining why the formalization and
machine verification matches the claimed result semantically. Each result should be given its
own subdirectory and should have a name matching that of the result in `proofs` so that the
results can be easily cross-examined and verified.

### Agent 4

Performs literature review and looks for known results that could add constraints for Agent 1
or serve as an input for Agent 2. All papers examined and used must have a dedicated subdirectory 
in the `references` directory, along with a copy of any paper or preprint used if allowed
by its license. Results should also receive formalization by Agent 3 before being sent to
Agent 1 and Agent 2; no outside sources must be relied upon for correctness because they are
verified in Lean before being used.

## Rules for all agents

There is a list of rules that must be followed by all agents throughout the process.

* Do not commit or push with `git`. Only the human user can do this.
* Write intermediate case tables, compiler logs and progress snapshots under the ignored `.work` directory. Use a scratch checkout for generators that write beside their scripts. For a public result, keep the proof and verifier accessible and archive the large generated inputs required for replay. [Verification pack guide](lean/README.md).
* Stream all CaDiCaL proofs through verification in RAM: do not store the proofs themselves to disk and instead provide verification scripts in `code` for each proof.
* All new rank results must be recored in the `results` directory, including the time that the search started, when it stopped, the number of variables and clauses in CDCL, the state of the verification, and local links to the in-repository location of any proofs, references, or Lean formalization code (the subdirector{y, ies} of `lean`) used in the new rank result or bound.
* Organize each directory as follows: one subdirectory of each per algebra studied, e.g. `lean/C_6_2/...` and `results/C_6_2/...` etc. to keep things organized. All subdirectories corresponding to specific results must be placed in these algebra-specific subdirectories.
* If you are given a list of algebras to work on, move on to the next when one is finished:
