# CLAIMS - Structured Claim Ledger

Generated 2026-12-20. Machine-readable twin: `claims.json`. Source archive + SHA-256: `sources/MANIFEST.md`. Raw bytes: `sources/raw/`; extracted text: `sources/text/`.

**Reading rules.** Status labels use the campaign ladder: `open → claimed → machine-checked → statement-audited → human-reviewed → published`. They are *our* labels, not the sources'. Unrefereed 2026 preprints - and all AI-assisted work - are **leads to verify, not authority**. Quotations are copied from the archived sources; PDF ligatures/wrapping are normalized and noted where relevant. `statement-audited` on a the ledger compiler source-identity row means the ledger compiler directly checked the retrieved bytes, not domain-specialist review. No 2026 claim in this ledger reaches `human-reviewed` or `published` in the sense of a refereed proof.

## Counts

| Status | Claims |
|---|---:|
| `open` | 0 |
| `claimed` | 31 |
| `machine-checked` | 3 |
| `statement-audited` | 11 |
| `human-reviewed` | 0 |
| `published` | 6 |
| **Total** | **51** |

| Group | Claims |
|---|---:|
| `alpoge_sussman` | 5 |
| `balaban_audit` | 5 |
| `committee` | 4 |
| `official` | 6 |
| `one_cube` | 6 |
| `secondary_media` | 4 |
| `shen` | 3 |
| `smith` | 7 |
| `ym_group` | 11 |

Discrepancies recorded: **12** · Open items: **10** · Raw files archived: **51** · Failed downloads: **1** (HTTP 404) · Source-identity mismatches: **1** (arXiv:2610.00341).

## Executive summary of scope (what the primary sources actually establish)

- **Official target (OFF-01-OFF-04):** existence + mass gap on R⁴ for every compact simple G, with Wightman/OS-level axioms, field content, short-distance AF/OPE/stress tensor, clustering. Clay status page remains **Unsolved** (OFF-05). CMI rules require qualifying-outlet publication + 2 years + general acceptance, no direct submission (OFF-06).
- **Existence half, Oct 2026 an external claim claim (COM-01, YMG-01-YMG-11):** group assessment says an external claim's Lean submission proves a Wightman QFT as scaling limit for any simple compact G, with fixed-volume UV limit along the construction-chosen sequence and a **subsequential** infinite-volume compactness limit; **not unique**, no unique vacuum for the mixed theory, **no mass gap**, no Wilson loops/area law, no single-particle states. Original public Comparator target was too weak/omitted lattice connections; committee built stronger combined target which passed; group does not claim to fully understand the proof; not refereed. 4th statement (25 Nov) released remaining an external claim material as received, unassessed, **not an endorsement**, and noted attribution deficiencies.
- **Existence half, Alpöge-Sussman (AS-01-AS-05):** authors' repo = work-in-progress/tentative, YM4 manuscript **unfinished**, attribution to an external system. Posted YM4 Lean theorem is **SU(2) only, one scalar observable, subsequential in cutoff**; components satisfy OS axioms incl. spatial clustering, AF law; no infinite-volume uniqueness, no mass gap; README says more Lean (UV uniqueness, all groups) not posted. YM group received 15 Nov and lists **work in progress**. Authors self-report Lean/Comparator/Con Leche/Nanoda checks; not independently reviewed.
- **Smith (SMI-01-SMI-07):** unrefereed Zenodo preprint, conditional construction with named inputs (I1),(I2) + Bałaban printed theorems; mass gap conditional on Hypothesis 10.16 (equivalent to spectral gap), with sufficient one-box defect bound ≤2/137 **not proved**, and only along dyadic-growing families; Lean statuses 80 verified / 44 from named inputs / 7 partly formalized / 1 Bałaban (132), but 32 results incl. Theorem 1.1 pinned only to a trivially-true placeholder in the outline, repairs not auto-certified. Paper says it does not solve the problem in full.
- **One Cube (CUB-01-CUB-06):** **not arXiv** - Hexagon preprint `hexagon:2610.00341v7`; live arXiv:2610.00341 is unrelated UnifiedAttack. Proves fixed-coupling lattice strong-coupling unique state + gap (Thm 5: N|β|<(2/29)κ_G), conditional implications (I1)-(I3); explicitly open: cube estimate (D) along whole tuning, limit (E), 4D slice ratio, tree bounds; does not solve Clay.
- **Balaban audit (BAL-01-BAL-05):** unrefereed single-author audit; 6 proved / 6 published-but-unverified / 3 incomplete / 0 refuted of 15 rows; first incomplete L10 coupling-flow control (missing second-order paper; Dimock 2013; Mitter 2006); coverage limits (large-field papers paywalled/unread, L9 from abstracts; contested two-sided bound); localization at L10 is audit's claim, not consensus; large-field failure story is folklore per audit.
- **Shen (SHE-01-SHE-03):** arXiv:2611.39042v1 (28 Nov 2026), anisotropic **lattice** Yang-Mills, SU(N), 3D/higher-D semi-strong couplings; exponential decay/Wilson-loop covariance, unique DLR Gibbs measure; **no continuum limit** and no continuum mass gap claimed; method not for all couplings large.
- **Quanta (SEC-01-SEC-04):** secondary journalism; useful background, but see discrepancies D-01-D-12.

## Claims

### OFF-01 - Official Yang-Mills Existence and Mass Gap problem statement

- **Claim:** For every compact simple gauge group G, a non-trivial quantum Yang-Mills theory exists on R^4 and has a mass gap Δ>0. Existence includes axiomatic properties at least as strong as Streater-Wightman (1964) and Osterwalder-Schrader (1973/75).
- **Status:** `published` - Official Clay Mathematics Institute problem description; not a theorem claim.
- **Quote (verbatim):**

  > Yang-Mills Existence and Mass Gap. Prove that for any compact simple gauge group G, a non-trivial quantum Yang-Mills theory exists on R4 and has a mass gap ∆ > 0. Existence includes establishing axiomatic properties at least as strong as those cited in [45, 35].

- **Locator:** §4 'The Problem', p. 6 (PDF p. 6); references [45],[35] on pp. 13-14
- **Source:** A. Jaffe and E. Witten, Quantum Yang-Mills Theory (official Clay problem description) - <https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf> - 2000 (official statement; archived PDF created 2006-08-05)
- **Notes:** Matches TARGET.md §1 word for word apart from typography (R4 vs R⁴). [45]=Streater-Wightman, [35]=Osterwalder-Schrader. The 'Existence includes…' sentence is the crux of the 2026 scope disputes.

### OFF-02 - Required local field content and short-distance physics (Jaffe-Witten §4)

- **Claim:** The theory must have local quantum field operators corresponding to gauge-invariant local polynomials in the curvature F and covariant derivatives, with correlators agreeing at short distances with asymptotic freedom/perturbative renormalization, including a stress tensor and OPE with prescribed singularities.
- **Status:** `published` - Official Clay problem description.
- **Quote (verbatim (footnote marker 1 retained)):**

  > To establish existence of four-dimensional quantum gauge theory with gauge group G, one should define a quantum field theory (in the above sense) with local quantum field operators in correspondence with the gauge-invariant local polynomials in the curvature F and its covariant derivatives, such as Tr Fij Fkl (x).1 Correlation functions of the quantum field operators should agree at short distances with the predictions of asymptotic freedom and perturbative renormalization theory, as described in textbooks. Those predictions include among other things the existence of a stress tensor and an operator product expansion, having prescribed local singularities predicted by asymptotic freedom.

- **Locator:** §4, p. 6
- **Source:** Jaffe-Witten, Quantum Yang-Mills Theory - <https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf> - 2000
- **Notes:** Footnote 1 (p. 6): “A natural 1-1 correspondence between such classical ‘differential polynomials’ and quantized operators does not exist, since the correspondence has some standard subtleties involving renormalization [27].”

### OFF-03 - Definition of mass gap and finite mass

- **Claim:** Mass gap Δ>0 means the Hamiltonian H has no spectrum in (0,Δ); the mass m is the supremum of such Δ and must be finite.
- **Status:** `published` - Official Clay problem description.
- **Quote (verbatim):**

  > A quantum field theory has a mass gap ∆ if H has no spectrum in the interval (0, ∆) for some ∆ > 0. The supremum of such ∆ is the mass m, and we require m < ∞.

- **Locator:** §4, p. 6
- **Source:** Jaffe-Witten, Quantum Yang-Mills Theory - <https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf> - 2000
- **Notes:** Earlier in §4: vacuum Ω is Poincaré invariant with HΩ=0; spectrum of H is supported in [0,∞).

### OFF-04 - Clustering consequence of a mass gap

- **Claim:** A mass gap Δ implies exponential clustering at every rate C<Δ for local operators with zero vacuum expectation.
- **Status:** `published` - Official Clay problem description.
- **Quote (verbatim excerpt with ellipsis; PDF math typography retained):**

  > An important consequence of the existence of a mass gap is clustering: […] For any positive constant C < ∆ and for any local quantum field operator O(~x) = e−iP~ ·~x OeiP~ ·~x such that hΩ, OΩi = 0, one has (2) |hΩ, O(~x)O(~y )Ωi| ≤ exp(−C|~x − ~y |), as long as |~x − ~y | is sufficiently large.

- **Locator:** §5 'Comments', p. 6 (eq. (2))
- **Source:** Jaffe-Witten, Quantum Yang-Mills Theory - <https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf> - 2000
- **Notes:** §5 also notes: existence of a uniform gap for finite-volume approximations 'may play a fundamental role in the proof of existence of the infinite-volume limit.'

### OFF-05 - Clay Institute status page: Yang-Mills remains 'Unsolved'

- **Claim:** As of access on 2026-12-20, the Clay Mathematics Institute Yang-Mills page still classifies the problem as Unsolved and says no proof of the mass-gap property is known.
- **Status:** `published` - Official CMI status page.
- **Quote (verbatim fragments joined with ellipsis):**

  > Unsolved […] Experiment and computer simulations suggest the existence of a “mass gap” in the solution to the quantum versions of the Yang-Mills equations. But no proof of this property is known.

- **Locator:** Yang-Mills & the Mass Gap page, status line and overview paragraph
- **Source:** Clay Mathematics Institute, Yang-Mills & the Mass Gap - <https://www.claymath.org/millennium/yang-mills-the-maths-gap/> - accessed 2026-12-20
- **Notes:** Page also links the official Jaffe-Witten description and 2025 Hairer/Chatterjee lectures; no notice of any accepted solution or 2026 claim.
- **Discrepancies:** D-04

### OFF-06 - CMI Rules for the Millennium Prize Problems (adopted 2018): three conditions and no direct submission

- **Claim:** CMI considers a proposed solution only if (i) published in a Qualifying Outlet, (ii) at least two years since publication, and (iii) general acceptance in the global mathematics community; CMI accepts no direct submissions. The page states no AI-specific rule.
- **Status:** `published` - Official CMI rules page.
- **Quote (verbatim fragments joined with ellipsis):**

  > CMI does not accept direct submission of proposed solutions. […] Before CMI will consider a proposed solution, all three of the following conditions must be satisfied: (i) the proposed solution must be published in a Qualifying Outlet (see §6), and (ii) at least two years must have passed since publication, and (iii) the proposed solution must have received general acceptance in the global mathematics community

- **Locator:** Rules page, introductory bullets (rules adopted by CMI Board 2018-09-26)
- **Source:** Clay Mathematics Institute, Rules for the Millennium Prize Problems - <https://www.claymath.org/millennium-problems/rules/> - rules adopted 2018-09-26; accessed 2026-12-20
- **Notes:** Page says the linked document is the complete rules statement and CMI offers no further guidance. Whether AI-assisted work is eligible is not addressed on this page; no rule text on AI was found in this archive.

### COM-01 - 3rd Shepherding Committee statement (2026-11-09): announcement of an external claim Lean code and validation; claims existence of pure YM

- **Claim:** The committee announced that on 2026-11-10 it would publish (a) an external claim's full Lean code submitted 2026-10-28 and (b) its validation, stating the submission proves existence of pure Yang-Mills theory according to standard physics/mathematics problem statements. The statement itself contains no caveat about uniqueness or mass gap.
- **Status:** `statement-audited` - Signed committee statement pointing to the assessment and Lean packages; the assessment (10 Nov) performs the statement audit and machine checks. Not refereed; committee itself says 'We do not claim to fully understand the proof yet.'
- **Quote (verbatim excerpt (URLs omitted in running text)):**

  > Tomorrow, Tuesday November 10, we will publish two GitHub repos: Full Lean code submitted by an external claim to the group on Oct 28, 2026, https://github.com/yang-mills-group/an external claim-YM-20261028 Validation of the external claim Yang-Mills construction (Lean proof), which summarizes the results and our checks of this submission, specifically that it proves the existence of pure Yang-Mills theory according to the problem statements which are standard in physics and mathematics.

- **Locator:** 3rd Statement, body paragraphs 1-2 (single page)
- **Source:** Proof by an external claim of the existence of Quantum Yang-Mills Theory - 3rd Statement by the Shepherding Committee, Nov. 9, 2026 (Douglas, Gross [chair], Jaffe, Klebanov, Nekrasov) - <https://www.kitp.ucsb.edu/sites/default/files/3rd-Statement-About-Quantum-YangMills-Theory_Nov-9.pdf> - 2026-11-09
- **Notes:** Caveats (no uniqueness, no mass gap, no full Jaffe-Witten certification) appear in the linked assessment and in the 4th statement, not in the 3rd statement text itself. Date conflict: says submitted Oct 28 vs YM index receipt Oct 27 (D-07).
- **Related claims:** YMG-01, COM-02, COM-03
- **Discrepancies:** D-07, D-08

### COM-02 - 4th Shepherding Committee statement (2026-11-25): original formal theorem 'initially a bit too weak'; attribution deficiency; stronger tests passed

- **Claim:** The committee says the hard question is whether the formal theorem is the announced theorem; an external claim's test theorem was initially too weak to establish the constructed theory is Yang-Mills theory, the committee formulated stronger tests which the submission passed, and earlier work was not properly credited.
- **Status:** `claimed` - Signed committee meta-statement; no formal artifact or independent verification; consistent with assessment §9 (which gives the concrete target-omission account).
- **Quote (verbatim):**

  > For a problem like Yang-Mills the hard question is not whether the formal proof is valid, which a computer settles, but whether the theorem proved is the one announced. The formal theorem an external claim offered as the test of its claim was initially a bit too weak to establish that the theory constructed is Yang-Mills theory, and we had to formulate stronger tests of our own, which the submission passed. In addition, the earlier work on which the construction rests is not properly credited.

- **Locator:** 4th Statement, paragraph 2 (p. 1)
- **Source:** Proof by an external claim of the existence of Quantum Yang-Mills Theory - 4th Statement by the Shepherding Committee, Nov. 25, 2026 - <https://www.kitp.ucsb.edu/sites/default/files/4th-Statement-About-Quantum-YangMills-Theory_Nov-25.pdf> - 2026-11-25
- **Notes:** Assessment §9 (p. 14) identifies the concrete weakness: original public Comparator target YangMills.jointExistence omitted some connections to the lattice construction; the committee's combined target retains them. See YMG-05 and D-06.
- **Related claims:** YMG-05, YMG-06
- **Discrepancies:** D-06, D-08

### COM-03 - 4th statement: release of all remaining an external claim material as received, unassessed, 'not an endorsement'; policy controversy

- **Claim:** After controversy over withholding proof materials, the committee released on 2026-11-25 all remaining an external claim material in its possession as received, not as an endorsement, each item marked unassessed with known problems listed; it declined to continue delaying release pending community policy discussion.
- **Status:** `claimed` - Signed committee statement about release process.
- **Quote (verbatim):**

  > Therefore, we are releasing today all the remaining an external claim material in our possession, as we received it, and will release further material if and when it arrives. This release is not an endorsement of this material. Each item is marked as unassessed, we include with it the problems we already know of. Our assessments will follow as soon as they are ready.

- **Locator:** 4th Statement, paragraph 3 (p. 1)
- **Source:** Shepherding Committee 4th Statement - <https://www.kitp.ucsb.edu/sites/default/files/4th-Statement-About-Quantum-YangMills-Theory_Nov-25.pdf> - 2026-11-25
- **Notes:** Preceded by: 'There has been a good deal of controversy over our decision to withhold the proof materials provided to us by an external claim while we reviewed their correctness and the fairness of their attribution.' Statement also says reviews of new submissions cannot be promised (p. 2).
- **Related claims:** YMG-07, SEC-03

### COM-04 - 4th statement: other submissions (authors retain freedom to publish; assessments at committee's discretion)

- **Claim:** The committee offered to look at other 4D Yang-Mills work, has received several submissions whose authors hold their own work and may publish anytime, and will assess only submissions it decides to review.
- **Status:** `claimed` - Signed committee statement on review policy.
- **Quote (verbatim):**

  > We have also offered to look at other work on four-dimensional Yang-Mills theory, and have received several submissions. Their authors hold their own work and are free to publish it at any time. We will review such submissions as time permits and publish our assessment of any submission that we decide to review---we cannot promise to review each one.

- **Locator:** 4th Statement, paragraph 5 (p. 2)
- **Source:** Shepherding Committee 4th Statement - <https://www.kitp.ucsb.edu/sites/default/files/4th-Statement-About-Quantum-YangMills-Theory_Nov-25.pdf> - 2026-11-25
- **Notes:** Relevant to Alpöge-Sussman and other parallel submissions (YM README lists Alpöge-Sussman as 'work in progress').
- **Related claims:** AS-01, AS-04, YMG-07

### YMG-01 - Assessment 1 (2026-11-10) main scope: Wightman QFT for any simple compact G as scaling limit; not uniqueness, not mass gap

- **Claim:** In the Yang-Mills group's judgment, an external claim's Oct 28 Lean submission proves that a relativistic QFT satisfying the Wightman axioms can be constructed as a scaling limit of 4D Wilson lattice gauge theory for any simple compact gauge group; it does not prove uniqueness of the infinite-volume limit or a mass gap.
- **Status:** `statement-audited` - Independent group assessment of the formal statement and Lean evidence; reports machine checks; not refereed; group states 'We do not claim to fully understand the proof yet.'
- **Quote (verbatim (line breaks normalized)):**

  > Initial assessment. This validation covers the first an external claim Lean submission which formalizes the continuum pure Yang-Mills theory. In our judgment the submission proves that a relativistic quantum field theory satisfying the Wightman axioms can be constructed as a scaling limit of four-dimensional Wilson lattice gauge theory for any simple compact gauge group. It does not prove that the infinite-volume limit is unique or that there is a mass gap.

- **Locator:** assessment-1.pdf, p. 1, 'Initial assessment', paragraph 1
- **Source:** Yang-Mills group, Validation of the external claim Yang-Mills construction (assessment-1.pdf, Nov 10, 2026 release companion; based on Lean code submitted October 28, 2026) - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** Same page: 'an external claim's construction does not certify the full Jaffe-Witten problem: no mass gap is claimed. Uniqueness across volume subsequences and agreement of the component theories are also unresolved.' Also 'This assessment uses the Lean sources submitted by an external claim on Oct 28, 2026 … It does not draw on the separate informal proof manuscript.'
- **Related claims:** OFF-01, YMG-02, YMG-03, COM-01
- **Discrepancies:** D-07

### YMG-02 - Fixed-volume UV limit: convergence along the chosen spacing/coupling sequence, no universality over sequences, test functions away from coincidences

- **Claim:** Theorem 4.1 gives, for every closed matrix subgroup G⊂U(m) with simple real Lie algebra g, sequences of spacings a_N→0, volume sides L_p and couplings β_{N,p} with β_{N,p}/log(a_N)→11C_g/(24π²), along which fixed-volume smeared correlators converge for all label lists and test functions supported away from coincidences. Convergence is along the entire chosen sequence, but there is no universality result over other sequences.
- **Status:** `statement-audited` - Assessment's audited statement of the fixed-volume UV theorem; underlying Lean is Comparator-checked per §9.
- **Quote (verbatim (symbols normalized)):**

  > Convergence holds along the entire sequence of lattice spacings aN used in the proof YangMills.WilsonFamily.denominator, but there is no universality result for the types of sequences of spacings aN → 0. Also, the convergence is only proven for test functions in Cc∞ ({(x1 , . . . , xn ) ∈ (R4 )n : xi ̸= xj for i ̸= j}).

- **Locator:** §4.3 p. 6; Theorem 4.1 pp. 5-6; §4 opening p. 5
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** §4 opening: 'The construction chooses both sequences, and thus the UV convergence theorem does not assert convergence over all possible sequences of spacings.' Theorem 4.1 states S_p(v;f)=lim_N C_{N,p}(v;f) exists along the entire chosen sequence. See D-05 for Quanta's compressed rendering.
- **Related claims:** YMG-01, YMG-03
- **Discrepancies:** D-05

### YMG-03 - Infinite-volume limit is subsequential via compactness (not proven unique); phase decomposition; component Wightman theories; no unique vacuum

- **Claim:** After the fixed-volume UV limit, the infinite-volume limit is taken only subsequentially (one subsequence works for all correlators simultaneously). The limit is not proven unique; it decomposes into clustering component theories to which OS reconstruction is applied, while the mixed theory is not proven to have a unique vacuum. JW regards a bare compactness subsequence as insufficient.
- **Status:** `statement-audited` - Assessment's audited statement of Theorems 5.1 and 6.1 and scope; not refereed.
- **Quote (verbatim fragments joined with ellipsis):**

  > The conclusion is subsequential infinite-volume existence, and it remains unresolved whether the limiting correlations depend on the chosen subsequence. Jaffe-Witten’s formulation of the Millennium Prize Problem regards a subsequential limit obtained via compactness as insufficient, unless additional arguments establish the requisite properties of the limit. […] the reconstructed Wightman theory is not proven to have a unique vacuum state.

- **Locator:** §5 p. 7 (Theorem 5.1 p. 7); §6.2 p. 8
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** §6.2: 'Even though clustering would show all component theories of a particular subsequential limit are equal, it does not provide sufficient infrared control to imply uniqueness of the infinite-volume limit.' Theorem 6.1 lists reconstructed properties 1-6 (translation spectrum, positive energy, vacuum uniqueness for each component, domain/regularity, Poincaré covariance, local commutativity, analytic continuation, faithfulness).
- **Related claims:** YMG-02, OFF-04
- **Discrepancies:** D-04, D-05

### YMG-04 - Assessment §8 Open Questions: convergence/uniqueness, continuum measure, uniform mass gap, Wilson loops/area law, single-particle spectrum

- **Claim:** The assessment lists five major unaddressed aspects: (1) convergence rather than subsequences and uniqueness of the infinite-volume limit; (2) a continuum probability measure leading to the Schwinger functions; (3) a uniform mass gap (exponential clustering and spectral gap); (4) Wilson loop observables and area law; (5) single-particle states and energy-momentum spectrum.
- **Status:** `statement-audited` - Assessment's own scope statement.
- **Quote (verbatim with enumeration spacing normalized):**

  > Here we reiterate some of the major aspects of the construction of Yang-Mills that are not addressed in the current an external claim work. 1. Establish convergence (rather than finding convergent subsequences) and uniqueness of the infinite-volume limit. 2. Define a probability measure for the continuum theory on an appropriate space, leading to the Schwinger functions of the external claim construction. 3. Establish a uniform mass gap, giving exponential decay of corresponding correlations and a spectral gap in the Osterwalder-Schrader Hamiltonian. 4. Construct Wilson loop observables and relate them to the local observables in the external claim construction. Establish the area law for Wilson loops. 5. Construct single-particle states and analyze their energy-momentum spectrum.

- **Locator:** §8 'Open Questions', p. 13
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** PLAN.md P4/P5 obligations correspond to these items; this is the clearest primary list of what the October claim leaves open.

### YMG-05 - Original public Comparator target omitted some lattice-connection content; combined acceptance target supplies it

- **Claim:** an external claim informed the group that its original public Comparator target YangMills.jointExistence omitted some connections to the lattice construction established by its proof; the group's combined target YMReview.Acceptance.combined_acceptance requires those connections via retained construction certificates. The group says this weakness of the original target does not undermine its review.
- **Status:** `statement-audited` - Assessment's account of target strengthening; corroborated by checks.md A2-A7 and evidence README.
- **Quote (verbatim (identifier line-wrap joined)):**

  > After their original submission, an external claim subsequently informed us that its original public Comparator target YangMills.jointExistence omitted some of the connections to the lattice construction established by its proof. This weakness of the original target does not undermine our review: our combined target, YMReview.Acceptance.combined_acceptance, requires those connections by retaining the native construction certificates for the lattice observables, limits, phases and reconstructed fields. Our assessment of these connections therefore rests on that stronger target and the checks described below, rather than on the public existence statement alone.

- **Locator:** §9 'How the formal proof was checked', p. 14 (lines 685-691)
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** Concrete referent of 4th statement's 'initially a bit too weak'. Combined target bundles finite lattice law, limits, phases, reconstructed fields, scalar OS, Ward, leading trace, OPE; checks.md says it still does not assert uniqueness, mass gap, confinement, all-orders perturbative matching.
- **Related claims:** COM-02, YMG-09
- **Discrepancies:** D-06

### YMG-06 - Credit / attribution: an external claim work rests on prior work of many; full attribution review deferred to later releases

- **Claim:** The assessment says the external claim work rests on prior work by many physicists and mathematicians and promises a full attribution review in later releases; the 4th statement separately says earlier work on which the construction rests is not properly credited.
- **Status:** `claimed` - Attribution statement by the group; not independently verified by the ledger compiler.
- **Quote (verbatim):**

  > The an external claim work rests on prior work by many physicists and mathematicians. A full review with careful attribution will be provided in later releases by the Yang-Mills group.

- **Locator:** assessment-1.pdf p. 1, 'Sources and attribution' paragraph
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** Combine with COM-02 quote ('not properly credited'). Assessment also discloses: 'We used an external claim's Astra to assist with the digestion of the supplied Lean code. We do not claim to fully understand the proof yet.' and that it drew on prior formalizations [DMY, LGT] of OS axioms and lattice gauge theory.
- **Related claims:** COM-02, YMG-08

### YMG-07 - YM group release/submission chronology: Oct 27 receipt and Nov 10 assessment; Nov 4 submission assessed Nov 25; Alpöge-Sussman received Nov 15, 'work in progress'

- **Claim:** The YM group's README (updated 2026-11-25) says its first package concerns an external claim's submission of 27 October 2026, assessed 10 November 2026; lists a 4 November an external claim submission with a 25 November summary; and lists Alpöge-Sussman (15 November 2026) as 'work in progress' with no assessment or checks.
- **Status:** `claimed` - Repository documentation of receipt/release status; not a mathematical claim.
- **Quote (verbatim fragments joined with ellipsis (table cell formatting normalized)):**

  > The first package concerns an external claim's submission of 27 October 2026. The assessment is dated 10 November 2026. […] | Alpöge and Sussman, 15 November 2026 | work in progress | - |

- **Locator:** YM README lines 5, 17 (submissions table), updated 25 November 2026
- **Source:** yang-mills-group/YM README - <https://github.com/yang-mills-group/YM/blob/main/README.md> - updated 2026-11-25; accessed 2026-12-20
- **Notes:** Submission-dates doc distinguishes receipt dates (27 Oct Lean, 4 Nov, 9 Nov, 15 Nov) from proof-creation dates; evidence README says local October archive obtained 28 Oct and original send date is not confirmed by that record. README also lists an external claim-YM-20261104 repo and submissions repo.
- **Related claims:** COM-03, AS-04, YMG-11
- **Discrepancies:** D-07

### YMG-08 - Verification evidence reported: 9,470-module clean rebuild, zero errors; Comparator passes (30 Oct, 3 Nov, 5 Nov); standard axioms; macOS fake-landrun without isolation or external kernel

- **Claim:** The assessment reports a clean Lean 4.32.0 rebuild of 9,470 modules with zero errors, matching submission manifest across 9,477 source files; Comparator passed for YangMills.jointExistence (30 Oct), YMReview.Acceptance.combined_acceptance (3 Nov), and YMReview.OPE.constructed (5 Nov), using only propext/Classical.choice/Quot.sound; the runs used macOS development launcher fake-landrun.sh without Linux Landrun isolation and no additional external kernel.
- **Status:** `machine-checked` - Machine-check records and Comparator results reported in the assessment/evidence README; the ledger compiler did not re-run Lean and no Linux-isolated/external-kernel audit was reported here.
- **Quote (verbatim fragments joined with ellipsis):**

  > The recorded clean build used Lean 4.32.0 on Apple Silicon, with the pinned official Mathlib dependency cache and no pre-existing project build artifacts. It rebuilt 9,470 project modules, completed in about 184 minutes, and reported zero errors. […] Comparator passed on 30 October 2026 for the submitted public theorem YangMills.jointExistence, and on 3 November for our independent combined theorem YMReview.Acceptance.combined_acceptance. […] On macOS, the runs used the upstream development launcher fake-landrun.sh, which runs the checks without Linux Landrun’s process isolation. They therefore record the statement, definition, axiom and kernel checks, but do not test isolation of potentially hostile build code. An additional external kernel implementation was not used.

- **Locator:** §9.1 pp. 14-15; §9.2 pp. 15-16
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** Reported counts: 9,477 supplied Lean source files, 250,319 project declarations imported, 100,168 used in dependency tree of 17 principal results, 2,453 warnings in 1,063 files (incl. 1 reference-stub sorry in Challenge.lean), 43 review modules, 13 audited declarations. Evidence README gives release-package replay 5 Nov: 43 modules, 13 endpoint audits, 96 axiom reports, 4 Comparator controls, OPE Comparator passed. Comparator kernel Lean 4.34.0, project Lean 4.32.0.
- **Related claims:** YMG-05, YMG-09

### YMG-09 - Scope of independent checks: centered stress-trace scalar OS on diagonal-flat Schwartz tests; OPE adapter not perturbative matching; combined theorem omits uniqueness/mass gap/confinement/all-orders matching

- **Claim:** The independent OS bridge concerns only the selected centered stress-trace scalar hierarchy tested against Schwartz functions flat to all orders on coincidence diagonals (E0-E4 plus arity-linear E0′ growth), not an all-field OS interface and not unrestricted Euclidean tests/contact extensions. OPE checks verify meaning/scope of submitted bounds without independent coefficient computation or perturbative comparison. checks.md says the combined theorem asserts neither uniqueness, mass gap, confinement, nor all-orders matching.
- **Status:** `statement-audited` - Group's own explicit scope statement, consistent with assessment; machine checks are Comparator-verified per YMG-08.
- **Quote (verbatim fragments joined with ellipsis):**

  > The combined theorem does not assert uniqueness of the large-volume limit, a mass gap, confinement, or all-orders perturbative matching. It asserts full fixed-volume UV convergence and the submitted form of IR extraction. Neither a unique phase nor a unique thermodynamic limit is inferred. […] The diagonal-flat OS comparison does not establish the uniqueness of these extensions or their satisfaction of OS positivity on unrestricted Euclidean test spaces.

- **Locator:** checks.md lines 21, 14; assessment §10 pp. 17-18 and §11 p. 18
- **Source:** yang-mills-group/YM, openai-20261028/docs/checks.md and assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/submissions/openai-20261028/docs/checks.md> - 2026-11-10
- **Notes:** checks.md A1: 'This independent bridge concerns that scalar family, not a separately specified all-field OS interface.' A4: leading trace law 'is not all-orders perturbative matching.' A5: positive probe does not establish a nonzero intrinsic continuum reference mass. §11: OPE adapter 'does not compute the coefficients independently or compare their values with Yang-Mills perturbation theory.'
- **Related claims:** YMG-05, YMG-08

### YMG-10 - What the construction provides per assessment §2: OPE bounds but no perturbative match; 'no evidence for or against a mass gap'; short-distance running law dependence on subsequence unproved

- **Claim:** The assessment lists: renormalized local operators corresponding to gauge-invariant polynomials in F and derivatives, a stress tensor, an OPE with error bounds but no proof of matching perturbative predictions, and the running of β; it says the construction provides no evidence for or against a mass gap. §7.4 says the submission does not prove the running coupling g_W(r) is independent of the infinite-volume subsequence.
- **Status:** `statement-audited` - Assessment summary of the formal claim's positive and negative scope.
- **Quote (verbatim fragments joined with ellipsis (identifiers line-wrapped in PDF)):**

  > The construction provides an operator product expansion YangMills.Hierarchy.Properties.ope with bounds on the error but does not show that it matches the predictions of a perturbative expansion. […] The construction provides no evidence for or against a mass gap in the theory.

- **Locator:** §2 'What the construction provides', items 3-4, p. 3; §7.4 p. 11
- **Source:** Yang-Mills group, assessment-1.pdf - <https://github.com/yang-mills-group/YM/blob/main/docs/assessment-1.pdf> - 2026-11-10
- **Notes:** §7.4: 'The submission does not prove gW(r) is independent of the subsequential infinite-volume limit.' §7.5 (p. 12) notes OPE coefficients' independence of subsequential limit and contact extensions' OS axioms/lattice convergence not proven. §7.3 excludes specified free-field descriptions but not every description.
- **Related claims:** YMG-04, YMG-09
- **Discrepancies:** D-05

### YMG-11 - November 4 an external claim submission: November assessment (2026-11-25) - finite-order perturbative matching added; reference agreement with conventional YM perturbation theory under review; still no mass gap or unique infinite-volume limit

- **Claim:** The 25 November one-page assessment of an external claim's 4 November submission says it strengthens intended YM field/short-distance checks and adds matching to a specified perturbative reference at every finite order, but agreement of that reference with conventional YM perturbation theory remains under review and human review is limited; neither October nor November release establishes a mass gap or a unique infinite-volume limit.
- **Status:** `statement-audited` - Group summary assessment; supporting reports are AI-generated drafts under human supervision with limited human review (docs/assessments/README.md).
- **Quote (verbatim fragments joined with ellipsis):**

  > an external claim's November submission strengthens the checks that the construction has the intended Yang--Mills fields and short-distance behavior. Its principal addition is matching to a specified perturbative reference at every finite order. Agreement of that reference with conventional Yang--Mills perturbation theory remains under review; human review so far is limited. […] Neither release establishes a mass gap or a unique infinite-volume limit.

- **Locator:** November assessment, items 1-2 (one page)
- **Source:** Yang-Mills group, an external claim Yang-Mills: November assessment, 2026-11-25 - <https://github.com/yang-mills-group/submissions/blob/main/docs/assessments/november-4-assessment.pdf> - 2026-11-25
- **Notes:** Both combined targets passed Comparator with standard axioms only. Lists subtleties requiring all-order comparison: renormalization, dimensional continuation, composite operators, flow/uniqueness, OPE/scope. This is separate from October assessment-1 scope.
- **Related claims:** YMG-07, YMG-10

### AS-01 - Alpöge-Sussman repository status: work-in-progress, largely LLM-written, not vetted; YM4 manuscript 'unfinished'; attribution to an external system

- **Claim:** The authors' repository states all content is work-in-progress written largely by an LLM, not satisfactorily vetted, claims tentative pending verification; YM4's current manuscript is unfinished (unlike more polished 3D QED3/YM3 manuscripts); novel mathematical ideas should be attributed to an external system under LA's guidance.
- **Status:** `claimed` - Authors' own status/attribution statement; not a mathematical claim.
- **Quote (verbatim fragments joined with ellipsis):**

  > This repository contains work-in-progress, written largely by LLM. Its content has not been satisfactorily vetted. All claims should be understood as tentative, pending verification. Novel mathematical ideas should be attributed to an external system, under the guidance of one of us [LA]. Older mathematical ideas may not be attributed properly now, but should be in due course. […] YM4: Current manuscript, unfinished.

- **Locator:** repository README, disclaimer paragraph and 'Current project status'
- **Source:** ethanwsussman/Yang--Mills-LLM-experiment README - <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> - repository created 2026-10-06; README accessed 2026-12-20
- **Notes:** README also: manuscripts cut from 'literally thousands of pages of slop generated by an external system' then fed to Codex to extract minimal manuscripts; LA 10/16 update says they 'do (appear to)' have a YM4 existence argument/slop, extremely long and basically not understandable as is. Update notes independence from an external claim Lean closing process (LA 11/10).
- **Related claims:** AS-02, AS-03, AS-04, COM-04
- **Discrepancies:** D-02, D-09

### AS-02 - Posted YM4 Lean scope: SU(2) gauge group, only the simplest observable (renormalized Lagrangian density); 'more LEAN containing uniqueness in the UV and all possible gauge groups' not posted

- **Claim:** The YM4 Lean README says the posted Lean constructs the 4D Yang-Mills QFT for gauge group SU(2) and verifies the OS axioms only for the simplest observable, the renormalized Lagrangian density; it says further Lean containing UV uniqueness and all gauge groups is planned but not in the posted theorem.
- **Status:** `claimed` - Authors' README describing scope of the posted Lean; the posted theorem itself is reported machine-checked (self-reported, AS-05).
- **Quote (verbatim fragments joined with ellipsis):**

  > This repository contains LEAN code containing a construction of "the" Yang--Mills_4 QFT (with gauge group SU(2)), including a verification of the Osterwalder-Schrader axioms and asymptotic freedom. This repository only verifies the OS axioms for the simplest observable field, the renormalized Lagrangian density. […] We have more LEAN containing uniqueness in the UV and all possible gauge groups, and we are working on various extensions, in particular the continuum limit for other observables (which we should get shortly). We will post LEAN for a strengthened theorem soon.

- **Locator:** YM4 Lean/README.md lines 3, 5 (README written by Codex except first disclaimer/paragraph per its own note)
- **Source:** Alpöge-Sussman, YM4 Lean README - <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment/blob/main/YM4%20Lean/README.md> - accessed 2026-12-20
- **Notes:** README says construction was carried out independently of an external claim along the informal manuscript's lines (following Balaban). 'The LEAN deviates from the informal manuscript in some places'. The posted public theorem YangMills.wilson_subsequence is SU(2) and one observable; changing gauge selector to SU(3) is described but proof supplied is SU(2).
- **Related claims:** AS-03, AS-05
- **Discrepancies:** D-02

### AS-03 - Posted Alpöge-Sussman theorem: subsequential SU(2) Wilson continuum limit for centered plaquette energy, prescribed two-point coupling, OS axioms for components with spatial clustering, AF; no mass gap or infinite-volume uniqueness

- **Claim:** For sufficiently large odd L and each 0<g0<δ, at each cutoff K≥K* the least positive solution g_K of a prescribed two-point normalization equation is chosen; there exist increasing cutoffs K_j, observation sides ℓ_j=2L^{m_j}→∞, and distributions S_n such that separated smeared moments converge, asymptotically free g_{K_j}² log(1/a_j)→3π²/11, some separated pair/quadruple are nontrivial, and S_n is an average of components satisfying the full OS axioms including spatial clustering. The theorem is subsequential in cutoff and gives no uniqueness of the infinite-volume limit and no mass gap.
- **Status:** `machine-checked` - Authors' self-reported Lean verification (Lean 4.33.1, Comparator, Con Leche, Nanoda) of public theorem YangMills.wilson_subsequence; not independently reviewed by YM group ('work in progress'), the ledger compiler did not re-run.
- **Quote (verbatim excerpts (LaTeX symbols converted; ellipsis marks omitted definition/axiom blocks)):**

  > There exists a family of Schwinger distributions S_n on four-space such that for every n≥0 and all real f_1,…,f_n∈C_c^∞(R^4) with pairwise disjoint supports, lim_{j→∞} lim_{t→∞} M_n(K_j, ℓ_{j,t}, g_{K_j}; f) = lim_{j→∞} M_n(K_j, ℓ_j, g_{K_j}; f) = S_n(f_1⊗⋯⊗f_n). […] The limiting moments are averages of components that satisfy the full Osterwalder--Schrader axioms, including spatial clustering. Almost every component has a nonzero connected four-point function on some separated smooth quadruple.

- **Locator:** YM4 Lean/doc/Theorem.tex, 'Theorem' paragraph and following; YM4 Lean README lines 13-22
- **Source:** Alpöge-Sussman, A subsequential SU(2) Wilson continuum limit: The Osterwalder-Schrader axioms for the limiting components (Theorem.tex / Theorem.pdf) - <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment/blob/main/YM4%20Lean/doc/Theorem.tex> - source fingerprint dated 2026-11-20
- **Notes:** Also proves asymptotic freedom g_K² log(1/a)→3π²/11 and nontriviality. OS axioms stated on Schwartz tests flat on coincidence diagonals; component decomposition on compact metrizable space. Only SU(2), only centered plaquette energy (Lagrangian density), and cutoff subsequence K_j; no all compact simple G, no full local-field tower, no mass gap. README calls this 'a nontrivial subsequential continuum limit'.
- **Related claims:** AS-02, AS-05, YMG-03
- **Discrepancies:** D-02, D-04, D-09

### AS-04 - Alpöge-Sussman dates: YM4 informal manuscript posted Nov 9; YM4 Lean commit 2026-11-21T00:57:54Z (= Nov 20 US; source dated Nov 20); YM group received Nov 15 and lists work in progress

- **Claim:** Repository commits show YM4 submanuscripts and YM4_1400.pdf added on 2026-11-09; the YM4 Lean continuum-limit proof was added in commit b911da8203 dated 2026-11-21T00:57:54Z (Nov 20 evening US); its verification record is dated November 20, 2026; the YM group's index lists Alpöge-Sussman received 15 November 2026 as work in progress.
- **Status:** `claimed` - Repository/commit metadata directly retrieved and archived; date precision is timezone-dependent.
- **Quote (verbatim fragments joined with ellipsis (commit API + verification.md)):**

  > b911da82039fbfd90ba3ae2a2ac281c08c0de404 - 2026-11-21T00:57:54Z - ethanwsussman - Add the YM4 Lean continuum-limit proof […] The results below apply to the November 20, 2026 source fingerprint 3dcd01297c42277f2cf597ad84e6b3913c9e65186cc0277e94d73d77abc2a849.

- **Locator:** AS_commits_api.json (commit b911da8203); YM4 Lean/doc/verification.md line 3; YM README table row
- **Source:** Alpöge-Sussman repository commits & verification record; yang-mills-group/YM README - <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> - commits 2026-11-09/2026-11-21; README updated 2026-11-25
- **Notes:** Tree contains YM4/YM4_1400.pdf (8.16 MB) and YM4_1400.tex (6.32 MB); README says 1,400-page manuscript was 'slop' generated then deslopified. YM README row: 'Alpöge and Sussman, 15 November 2026 | work in progress | -'. Quanta says posted Nov 9 and Lean Nov 20. Git commit timestamp 00:57Z Nov 21 = 19:57 EST Nov 20 (approx; US Eastern).
- **Related claims:** AS-01, YMG-07
- **Discrepancies:** D-03

### AS-05 - Alpöge-Sussman self-reported verification record: Lean 4.33.1, 12,435 modules; Con Leche, Comparator (13 controls), Nanoda; standard axioms only; sandboxed rebuild failed on Windows

- **Claim:** The verification record reports Lean 4.33.1 compiled 64 modules of a 12,435-module graph, only axioms Classical.choice/Quot.sound/propext, Con Leche accepted 333,678 grouped declarations, native Comparator APIs matched 6,088 scoped declarations with 13 controls passed, stock lake comparator passed with sandboxing disabled, and Nanoda accepted 342,294 expanded declarations; whole-package scan covered 12,588 modules and 229,207 theorems with no challenge placeholder/partial/unsafe dependencies; a stock sandboxed rebuild failed because Bubblewrap needs Linux namespaces.
- **Status:** `machine-checked` - Self-reported verification record of the authors; archived but not independently replayed by the ledger compiler and not yet reviewed by YM group.
- **Quote (verbatim fragments joined with ellipsis):**

  > Lean 4.33.1: The public proof’s local dependency graph contains 12,435 modules. Lean recompiled 64, including both theorem entry points. […] Axioms: Lean reported exactly Classical.choice, Quot.sound, propext for each theorem. […] Con Leche, --verified: Accepted all 333,678 grouped declarations in the proof export, including proof values for both continuum theorems. […] Stock sandboxed rebuild: The Windows Lake invocation exited with status 2. Its Bubblewrap sandbox requires Linux namespaces. […] Nanoda independently accepted all 342,294 expanded declarations in the same export accepted by Con Leche and stock Comparator.

- **Locator:** YM4 Lean/doc/verification.md, results table and 'Whole-package scan' / 'Earlier snapshots'
- **Source:** Alpöge-Sussman, YM4 Lean verification record - <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment/blob/main/YM4%20Lean/doc/verification.md> - 2026-11-20 source fingerprint
- **Notes:** Earlier snapshots Nov 18 (12,612 modules, 21,321 Lake jobs) and Nov 19 (68 changed/added modules) also passed native Comparator, Nanoda, Con Leche per record. Challenge.lean imports only Mathlib and has one intentional sorry placeholder for Comparator. Not a statement-fidelity audit.
- **Related claims:** AS-02, AS-03

### SMI-01 - Smith abstract: 4D YM constructed from Bałaban RG with two named inputs; mass gap proved under one hypothesis reduced to an unproved single-box free-energy-defect bound

- **Claim:** Smith (2026-11-09) claims to construct 4D quantum Yang-Mills theory from Bałaban's RG with two estimates taken as named inputs, and to prove a mass gap under one hypothesis reduced to a bound on one physical box not proved in the paper; Lean formalization accompanies results by result (132 results: 80 verified, 44 verified from named inputs, 7 partly formalized, 1 Bałaban theorem).
- **Status:** `claimed` - Unrefereed Zenodo preprint with author-reported Lean statuses; not independently audited by the ledger compiler; contains explicit named inputs and unproved hypothesis.
- **Quote (verbatim fragments joined with ellipsis (PDF ligatures normalized)):**

  > We construct four-dimensional quantum Yang-Mills theory from Bałaban’s renormalization group with two estimates taken as named inputs, and we prove its mass gap under one hypothesis, which we reduce to a bound on one physical box that is not proved here. […] if the free-energy defect of a box of admissible side is at most 2/137 at every cutoff from some depth on, and the boxes of the family are dyadic multiples of it whose sides grow faster than the depth, the hypothesis holds. […] Of these 132 results, one is Bałaban’s theorem; of the others, 80 are verified, 44 are verified from named inputs that are stated with their locators, and 7 are partly formalized.

- **Locator:** Abstract, p. 1
- **Source:** Alexander Thomas Smith, Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean (Zenodo record 24094979) - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** Abstract also: 'Each result on the maintained existence path carries the status of its formalization, recorded with its Lean pointers in the registry of the outline generator and written into this paper by a script.' Paper is ~350 pp. (342 pp. text + appendices).
- **Related claims:** SMI-02, SMI-05, SMI-06
- **Discrepancies:** D-10

### SMI-02 - Smith Theorem 1.1 (Existence): for every compact simple G, subsequential limit along one RG-selected refining family, under Bałaban printed theorems plus named inputs (I1) OPE joining-scale estimate and (I2) increment-birth bound

- **Claim:** Theorem 1.1 constructs, for every compact connected G with simple Lie algebra and faithful unitary representation ρ, a refining Wilson family a_N=L^{-N}, β_N=β_N(h) selected by RG independent of volumes, with a subsequence extraction along which: (a) tempered, OS reflection-positive/symmetric Schwinger distributions; (b) renormalized local fields matching gauge-invariant polynomials in F and covariant derivatives with finite lower mixing; (c) asymptotic-freedom short-distance law and OPE; (d) stress tensor and Ward identity; (e) Hilbert space/Hamiltonian H≥0 and momenta; (f) nontriviality. It assumes Bałaban's printed theorem plus (I1) for OPE and (I2) for stress tensor; other clauses use no further input.
- **Status:** `claimed` - Author claim with attached Lean tag 'verified from named inputs'; not independently audited; existence itself conditional on Balaban printed theorems and named inputs.
- **Quote (verbatim (symbols normalized)):**

  > Theorem 1.1 (Existence). LEAN: verified from named inputs Let G, ρ and L be as above and h ≥ hF. Bałaban’s theorem is used through the reading of its coupling hypothesis (B4) recorded in Remark 4.7 and through Lemmas 4.5, 4.6 and 4.34, each at its stated scope. Two estimates are taken as inputs and are not proved in this paper: (I1) for the operator product expansion in (c), the joining-scale local-norm assertion of Remark 7.23 for the source classes used there (its global-spectator companion is proved, Lemma 7.22); (I2) for the stress tensor in (d), the increment-birth bound (IB) of Proposition 8.35.

- **Locator:** Theorem 1.1, pp. 4-6; Remark 1.3 p. 7; proof §11.4 p. 300
- **Source:** Smith, Construction of 4D quantum Yang-Mills theory, with a conditional mass gap - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** Remark 1.3 table: statements (a),(b),(e),(f) and scalar short-distance law of (c) use nothing beyond Bałaban's theorem and proofs in paper; (c) OPE uses (I1); (d) uses (I2) via (FT). Extraction is along a subsequence (Convention 11.1), not proven unique. Scalar marks dictionary; O_s scalar curvature density realized by Wilson action density.
- **Related claims:** SMI-01, SMI-03, SMI-06
- **Discrepancies:** D-10

### SMI-03 - Smith Theorem 1.2 (Mass gap): under Hypothesis 10.16, Euclidean covariance (scalar sector), Wightman theory with unique vacuum, spectral gap spec H ⊂ {0}∪[m,∞), exponential clustering; hypothesis equivalent to spectral gap

- **Claim:** Assuming Hypothesis 10.16 (native long-time decay of cutoff Wilson correlations at one common physical rate), Smith proves Euclidean covariance of scalar-sector Schwinger distributions on diagonal-flat tests, a Wightman theory with unique vacuum and Poincaré covariance, spectral gap 0<m≤Δ<∞ (and joint spectrum p0≥√(|p|²+m²)), and exponential clustering incl. JW's bound; conversely spectral gap + unique vacuum implies Hypothesis 10.16. Full clauses also use (I2) and conditions (SD),(LF),(FT),(CAL).
- **Status:** `claimed` - Conditional theorem; Hypothesis 10.16 is not proved; attached Lean development covers existence path and is partly formalized, not independently audited.
- **Quote (verbatim fragments joined with ellipsis):**

  > Theorem 1.2 (Mass gap). In the setting of Theorem 1.1, assume Hypothesis 10.16, and let m > 0 be a rate for which the native long-time decay test of Definition 10.15 holds on some total centred family; by Theorem 10.18 these are exactly the numbers 0 < m ≤ ∆⊥. […] (c) Spectral gap. ker H = CΩ and spec H ⊂ {0} ∪ [m, ∞) […] (e) Necessity of the hypothesis. Conversely, if ker H = CΩ and spec H ⊂ {0} ∪ [m0 , ∞) for some m0 > 0, then Hypothesis 10.16 holds, with every rate 0 < m ≤ m0 (Theorem 10.18).

- **Locator:** Theorem 1.2 pp. 6-7; Remark 1.3 p. 7; Theorem 10.18 p. 243 ff.
- **Source:** Smith, Construction of 4D quantum Yang-Mills theory, with a conditional mass gap - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** Remark 1.3(ii): clause (c) on H, separation bound of (d) along coordinate directions, and translates at rate m/2 use only Hypothesis 10.16; clauses (a),(b), rest of (d) also use (SD),(LF),(FT),(CAL), hence (I2). Scalar-sector focus for covariance/Wightman. Mass is finite because Ω⊥≠{0} (Theorem 11.7(ii)).
- **Related claims:** SMI-02, SMI-04, SMI-05
- **Discrepancies:** D-10

### SMI-04 - Smith Hypothesis 10.16 (Terminal clustering): for every word P∈A+, cutoff correlations C_{N_j,P}(t_j) decay as exp(−m t_j + o(t_j)) along some N_j→∞, t_j→∞ within the box; equivalent to mass gap

- **Claim:** Hypothesis 10.16 asserts existence of m>0 such that for every word P in the positive-time algebra A+, there are cutoffs N_j→∞ and physical times t_j→∞ fitting in the periodic box with C_{N_j,P}(t_j) ≤ exp{−m t_j + o(t_j)}. The renormalized correlations are those of the Wilson law itself on its own periodic box and native transfer clock. Theorem 10.18 shows the hypothesis is equivalent to ker H = CΩ and spec H ⊂ {0}∪[m,∞).
- **Status:** `claimed` - Explicit unproved hypothesis; author proves its equivalence to mass-gap spectral statement and gives sufficient conditions, none proved along the weak-coupling tuning.
- **Quote (verbatim (PDF ligatures normalized; subscripts flattened)):**

  > Hypothesis 10.16 (Terminal clustering). There is m > 0 such that the reﬁning family satisﬁes the native long-time decay test of Deﬁnition 10.15 with rate m on A+ : for every word P ∈ A+ there are Nj → ∞ along the extraction and times tj ∈ aNj N with tj → ∞ and tj ≤ bNj ,P such that CNj ,P (tj ) ≤ exp{−mtj + o(tj )} as j → ∞.

- **Locator:** §10.4, p. 249; Definition 10.15 p. 249; Theorem 10.18 p. 243 ff.
- **Source:** Smith, Construction of 4D quantum Yang-Mills theory, with a conditional mass gap - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** The hypothesis is about the Wilson laws on their own boxes and clock; no uniform cutoff gap or common testing times required (Theorem 10.18). Sufficient conditions include marked representation (M)+terminal polymer form (T)+covariance clustering (CL) (Theorem 10.38), or Dobrushin-type conditions (which author notes fail at small terminal coupling due to Bianchi identity, Remark 10.62).
- **Related claims:** SMI-03, SMI-05

### SMI-05 - Smith one-box sufficient condition (Prop 10.76 / Remark 10.77): if defect D_N(h;ℓ0) ≤ 2/137 for all N≥K and family sides are dyadic ℓ_N=2^{j_N}ℓ0 with N2^{−j_N}→0, then Hypothesis 10.16 holds; 'This paper does not prove it'

- **Claim:** For admissible side ℓ0 and K≥1, if the fixed-box free-energy defect D_N(h;ℓ0)=16 log Z_N(ℓ0) − log Z_N(2ℓ0) (periodic box partition functions) is ≤2/137 for all N≥K, then on all spatial tori of sides 2^jℓ0 the cutoff Hamiltonians have gap at least m_{ℓ0}≥ℓ0^{−1} log(3425/3416), and for a refining family with dyadic sides ℓ_N=2^{j_N}ℓ0, N2^{−j_N}→0, Hypothesis 10.16 holds. Remark 10.77 says this paper does not prove the seed bound; it holds at strong coupling (Rem 10.78, stated without proof) but is not carried along the trajectory.
- **Status:** `claimed` - Author-stated conditional implication; hypothesis explicitly unproved ('This paper does not prove it').
- **Quote (verbatim fragments joined with ellipsis (sub/superscripts flattened)):**

  > Proposition 10.76 (From a ﬁxed-box seed to the hypothesis). Let h ≥ h1 , let ℓ0 ∈ 2MB N be an admissible side, let K ≥ 1, and suppose that DN (h; ℓ0 ) ≤ 2/137 (N ≥ K). […] (b) Under Conventions 10.1 and 10.3, for the reﬁning family at this h, if its sides are ℓN = 2jN ℓ0 with N 2−jN → 0, then the gap condition of Proposition 10.71(a) with m = mℓ0 and the thermal condition (10.55) hold. Consequently ker H = CΩ, ∆⊥ ≥ mℓ0 , and Hypothesis 10.16 holds. […] Remark 10.77 (The seed). […] This paper does not prove it.

- **Locator:** Proposition 10.76 and Remark 10.77, pp. 285-286; Remark 4.44 p. 62
- **Source:** Smith, Construction of 4D quantum Yang-Mills theory, with a conditional mass gap - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** D_N(h;ℓ0)=16 log Z_N(ℓ0) − log Z_N(2ℓ0) per Prop 4.32(d) (not 1/16; printed '16'). Remark 4.44 equivalents: continuum D∞<2/137, or one-cutoff D_K≤3/274 with C_B(ℓ0,h)e^{−dK}≤1/274. Remark 10.77 lists necessary consequences (twist ratios r_N>0.99817, mean square centre-twist ratios >0.99817, centre-flux confinement) and identifies seed as electric centre-flux energy. Strong-coupling seed (Rem 10.78) stated without proof; step from strong coupling to trajectory is the gap.
- **Related claims:** SMI-03, SMI-04, SMI-01
- **Discrepancies:** D-10

### SMI-06 - Smith formal trust base and Lean statuses: 132 results (80 verified / 44 from named inputs / 7 partly formalized / 1 Bałaban); 32 results incl. Theorem 1.1 pinned only as placeholder in outline; repairs not auto-certified

- **Claim:** Smith reports 132 results on the existence path: 80 verified in Lean, 44 verified from named inputs, 7 partly formalized, 1 Bałaban theorem as outside input; no sorry/axioms beyond standard three. But 32 results including Theorem 1.1 are pinned in the outline only in placeholder form (∀_:type, True), so the outline proves a trivially true proposition for Theorem 1.1; the content is Existence.MGw.thm_main6. Named inputs include properties of Bałaban's construction he uses without stating; repairs to the paper do not update Lean tags automatically.
- **Status:** `claimed` - Author-reported formalization metadata; not independently replayed; paper itself warns statuses are hand-recorded and repairs are not auto-certified.
- **Quote (verbatim fragments joined with ellipsis (ligatures normalized)):**

  > At the time of this version, 32 results, Theorem 1.1 among them, are pinned only to the deﬁnitions and structures they use, in the placeholder form (∀ _ : type_of% @X, True); their propositions are true by construction, and for Theorem 1.1 the outline theorem proves a trivially true proposition. […] Some results are still bridge (Section 2.3) because their Lean proofs take, as named inputs listed in the companions, properties of Bałaban’s construction that he uses without stating them as theorems (for instance the locality of his averaging operation); these are to be proved from his printed statements, and until they are, the results that take them are not counted as built. […] Repairs to the written proof do not by themselves update those declarations or discharge their named inputs.

- **Locator:** §2.1 pp. 10-11; §2.2 p. 11; §2.3 p. 12; §2.4 p. 12
- **Source:** Smith, Construction of 4D quantum Yang-Mills theory, with a conditional mass gap - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** Toolchain Lean v4.34.0-rc1, Mathlib revision 1f29011; 1,077 files in lean/Existence/ at version. The one outside hypothesis is Bałaban Theorem 4.1 parts (B1)-(B6) stated in Lean from printed statements. Theorem 1.1 Lean theorem Existence.MGw.thm_main6 (MGw_9.125? file MGw_9.lean:189 in companion). New analytic auxiliaries introduced by correction sequence are not automatically added to dependency graph.
- **Related claims:** SMI-01, SMI-02, SMI-03
- **Discrepancies:** D-10

### SMI-07 - Smith explicit scope disclaimer: 'This paper does not solve that problem in full'; finite-volume/conditional existence, Wightman/rotation covariance/continuous covariance/clustering under Hypothesis 10.16; inputs I1/I2 named

- **Claim:** Smith states plainly that the paper does not solve the Clay problem in full: it constructs the theory with two estimates as named inputs and proves the mass gap under Hypothesis 10.16; continuous rotation covariance, Wightman reconstruction, and full exponential clustering are under the hypothesis and (for non-scalar parts) additional conditions, and it constructs the theory only along one RG-selected family (subsequential extraction).
- **Status:** `claimed` - Author's own scope disclaimer.
- **Quote (verbatim):**

  > This paper does not solve that problem in full. It constructs the theory, with two estimates taken as named inputs, and it proves the mass gap under one hypothesis, which it shows to be equivalent to the mass gap and reduces to a bound on one physical box that it does not prove.

- **Locator:** §1.1 'The problem', p. 4
- **Source:** Smith, Construction of 4D quantum Yang-Mills theory, with a conditional mass gap - <https://zenodo.org/records/24094979/files/Smith_Yang-Mills_construction_2026-11-09.pdf> - 2026-11-09
- **Notes:** §1.1 also: Euclidean axioms except continuous rotation covariance, local fields, short-distance behaviour, stress tensor, OS Hilbert space/Hamiltonian are claimed unconditionally (modulo Balaban + I1/I2); mass gap, continuous rotation covariance, Wightman reconstruction and exponential clustering under Hypothesis 10.16 (plus I2/conditions where noted).
- **Related claims:** SMI-01, SMI-02, SMI-03
- **Discrepancies:** D-10

### CUB-01 - Source identity error: 'One Cube Estimate' is Hexagon preprint 2610.00341v7, NOT arXiv:2610.00341v7 (which is unrelated cs.CR paper UnifiedAttack)

- **Claim:** SOURCES.md/PLAN.md describe 'One Cube Estimate Implies the Yang-Mills Mass Gap' as arXiv:2610.00341v7 (2026-10-18). In fact arXiv:2610.00341 is 'UnifiedAttack: Evaluating the Safety of Large Multimodal Models in Synergistic Harmful Image-Text Generation' (cs.CR, v1, 2026-09-29, Luo-Guo-Wang-Li), unrelated; the actual paper is Hexagon preprint hexagon:2610.00341v7, authored by Deep Bhattacharjee, Ushashi Bhattacharya, James Montgomery Lockwood, Tristan Romanov, landing page says 'arXiv identifier: none.'
- **Status:** `statement-audited` - the ledger compiler's direct source-identity audit: both HTTP pages and PDFs archived; SHA-256 recorded in MANIFEST.
- **Quote (verbatim fragments from Hexagon landing and arXiv abs page):**

  > arXiv identifier: none. Formalization: https://github.com/creelie/4Y-M/tree/main/YangMills […] Title: UnifiedAttack: Evaluating the Safety of Large Multimodal Models in Synergistic Harmful Image-Text Generation […] [Submitted on 29 Sep 2026]

- **Locator:** hexagonmath.org/2610.00341v7; arxiv.org/abs/2610.00341; arXiv API title search (0 results)
- **Source:** Hexagon 2610.00341v7 landing page; arXiv:2610.00341 abs page - <https://hexagonmath.org/2610.00341v7> - Hexagon v7 2026-10-18/2026-11-04; arXiv 2610.00341 v1 2026-09-29
- **Notes:** Both the wrong arXiv bytes and the correct Hexagon pages/PDF are archived under sources/raw (cube_arxiv_* and hexagon_onecube_v7*). Any citation to 'arXiv:2610.00341v7' for this paper is incorrect and resolves to unrelated computer-security content. The Hexagon paper itself is 385 pages, 4 Nov 2026 draft, v7 landing dated 18 Oct 2026.
- **Related claims:** CUB-02, CUB-06
- **Discrepancies:** D-01

### CUB-02 - One Cube abstract claims: lattice YM with any compact simple G has unique infinite-volume state and mass gap at strong coupling; one averaged cube estimate in a fixed-size cube gives mass gap to every continuum limit; SU(2) estimate at coarsest scale up to side e^{2^k/(17k)}; estimate along whole tuning open

- **Claim:** The paper claims (i) 4D lattice Yang-Mills with any compact simple gauge group has a unique infinite-volume state and mass gap at strong coupling, (ii) one averaged estimate in a single cube of fixed physical size yields a mass gap to every continuum limit, and (iii) for SU(2) block variables approach Haar measure in every representation along tuning and prove the estimate at the coarsest scale on tori up to side e^{2^k/(17k)} after k blocking steps; it states the estimate along the whole tuning remains open.
- **Status:** `claimed` - Unrefereed Hexagon preprint (no arXiv ID); claims are author assertions, not machine-checked or statement-audited here.
- **Quote (verbatim (abstract; superscript flattened as e2k/(17k))):**

  > We prove that four-dimensional lattice Yang-Mills theory with any compact simple gauge group has a unique infinite-volume state and a mass gap at strong coupling, and that one averaged estimate in a single cube of fixed physical size gives a mass gap to every continuum limit. For SU(2) the block variables approach the Haar measure in every representation as the coupling is tuned to the continuum, and this proves the estimate at the coarsest scale on every torus of side up to e2k/(17k) after k blocking steps. The estimate along the whole tuning remains open.

- **Locator:** Abstract, p. 1 (PDF p. 1)
- **Source:** Bhattacharjee, Bhattacharya, Lockwood, Romanov, One Cube Estimate Implies the Yang-Mills Mass Gap (hexagon:2610.00341v7) - <https://hexagonmath.org/pdf/2610.00341v7> - PDF dated 2026-11-04; v7 landing dated 2026-10-18; 385 pp.
- **Notes:** Paper also reports strong-coupling gap for SU(2) up to β_W=0.348 and SU(3) up to β_W=0.52 via plaquette blocks, and for every compact simple G when N|β|<2κ_G/29 (see CUB-03).
- **Related claims:** CUB-01, CUB-03, CUB-05

### CUB-03 - One Cube fixed-coupling theorem range (Theorem 5): semisimple G, N|β| < (2/29)κ_G; unique state, reflection positivity, exponential clustering/transfer gap; β<0 loses RP and gap

- **Claim:** Theorem 5: for semisimple G (equivalently compact simple/semisimple; κ_G>0 least Ricci curvature) and N|β|<(2/29)κ_G, the strong-coupling conclusions hold (unique infinite-volume state, reflection positivity, exponential clustering with explicit rate m_G(β)>0 and transfer-matrix gap ≥ m_G(β) for β>0); for β<0 all except reflection positivity and gap. For simple G, κ_G=h^∨/(2ℓ_ρ).
- **Status:** `claimed` - Author claim in unrefereed preprint.
- **Quote (verbatim from PDF (two-column pdftotext layout reconciled; sub/superscripts flattened)):**

  > Theorem 5 (Every compact simple group). Suppose that the Lie algebra of G is semisimple, so that κG > 0, and that N|β| < (2/29)κG. Then the conclusions of Theorem 1 hold, for β < 0 all of them except reflection positivity and the gap, with decay at every rate below mG(β) = arccosh(1 + (1/12)(κG/(N|β|) − 29/2)) > 0 and a transfer-matrix gap m ≥ mG(β). For a simple G, κG = h∨/(2ℓρ), where h∨ is the dual Coxeter number and ℓρ the Dynkin index of ρ; Table I lists the values.

- **Locator:** Introduction, Theorem 5; Theorems 1-4; Table I
- **Source:** One Cube Estimate Implies the Yang-Mills Mass Gap (hexagon:2610.00341v7) - <https://hexagonmath.org/pdf/2610.00341v7> - 2026-11-04
- **Notes:** Lattice fixed-coupling statements, not continuum. Paper notes sharp Bakry-Émery bound 4d=16 / |β|<1/32 for ungauged measure, and sharp single-link Kantorovich constant giving β_W<2/9 by that route; forest gauge and plaquette blocks improve ranges (Theorems 2,3,6,7).
- **Related claims:** CUB-02, CUB-04

### CUB-04 - One Cube continuum step: three implications (I1)-(I3) claimed proved (Thms 43,45,48,57,66,84); cube condition or averaged spectral gap along tuning gives mass gap in physical units in every continuum limit

- **Claim:** Section X proves three implications: (I1) a Dobrushin-Shlosman condition D(n,α) on one cube of fixed physical size uniform along the continuum tuning gives a mass gap in physical units for every continuum limit (Theorems 43,45), as does a uniform spectral gap of single-cube-resampling dynamics on gauge-invariant local functions (Theorem 66) and its local form BP_loc (Theorem 84); (I2) gradient-flow-smoothed observables renormalized at a single physical separation have reflection-positive continuum limits along subsequences, nontrivial iff one lattice two-point ratio stays away from zero (Theorem 48); (I3) tree bounds on truncated correlations give higher Schwinger functions as reflection-positive distributions and transport the conditional mass gap to polynomials in smeared fields (Theorem 57).
- **Status:** `claimed` - Conditional implications asserted proved in unrefereed preprint; inputs explicitly unproved.
- **Quote (verbatim excerpt (I1 only; I2-I3 paraphrased in claim)):**

  > The continuum step. Sec. X goes past that obstruction in one respect, through three implications, each proved. (I1) A Dobrushin-Shlosman condition on one cube of fixed physical size, uniform along the continuum tuning, gives a mass gap in physical units for every continuum limit (Theorems 43 and 45), and so does exponential decay with constants of the renormalised correlations of a spanning set of observables (Theorem 46); this holds also for observables smoothed by the spatial gradient flow (Proposition 47). A spectral gap of the dynamics that resamples one such cube at a time, uniform along the tuning and required only on local gauge-invariant functions, gives the same conclusion (Theorems 66 and 84).

- **Locator:** Introduction pp. 4-5; §X; Theorems 43,45,48,57,66,84
- **Source:** One Cube Estimate Implies the Yang-Mills Mass Gap (hexagon:2610.00341v7) - <https://hexagonmath.org/pdf/2610.00341v7> - 2026-11-04
- **Notes:** Even the implications are conditional on (D)/(E) and on renormalized correlation constants in (I1), slice ratio in (I2), tree bounds in (I3); paper's 'What is open' says these are not proved.
- **Related claims:** CUB-02, CUB-05

### CUB-05 - One Cube open inputs: cube estimate (D) along whole tuning and limit (E) not proved; slice ratio in 4D and tree bounds not proved; nontrivial continuum limit and physical gap remain open; does not solve Clay

- **Claim:** The paper explicitly leaves open (D) the cube estimate D(n,α) with na≤ℓ along β=β(a)→∞ uniformly in a, and (E) convergence of renormalized Schwinger functions along a_k=2^{−k}a_0 to OS axioms non-vacuum; also the slice ratio in 4D and tree bounds are unproved. Theorem 45 reduces continuum mass gap to (D)+(E); neither is proved. Author comment says paper does not solve Clay Millennium problem.
- **Status:** `claimed` - Authors' explicit statement of unproved inputs; consistent with landing-page comment 'The paper does not prove the cube estimate along the whole continuum tuning or the existence of a nontrivial continuum limit, so it does not solve the Clay Millennium problem.'
- **Quote (verbatim fragments joined with ellipsis):**

  > What is open. The inputs of (I1)-(I3), namely the cube condition along the tuning, the slice ratio in four dimensions and the tree bounds, are not proved, and so the nontrivial existence of the continuum limit and the gap in physical units remain open. […] (D) The cube estimate. There are α < 1 and ℓ > 0 such that D(n, α) holds with na ≤ ℓ along the continuum tuning β = β(a) → ∞, uniformly in a. (E) The limit. The renormalised Schwinger functions converge along ak = 2−k a0 to Schwinger functions that satisfy the Osterwalder-Schrader axioms and are not those of the vacuum alone. […] neither of which is proved here or, to our knowledge, anywhere else.

- **Locator:** Introduction p. 5; §XI.A 'The two open statements' (p. ~95); landing author comments
- **Source:** One Cube Estimate Implies the Yang-Mills Mass Gap (hexagon:2610.00341v7) - <https://hexagonmath.org/pdf/2610.00341v7> - 2026-11-04
- **Notes:** §XI.A: '(D) and (E) together give the mass gap of the continuum theory; the remaining Clay requirements, Euclidean invariance and the local structure of the limit, belong to (E).' Also cube condition holds at strong coupling, fails at every fixed cube size at weak coupling, needs cube side at least order (β_W/log β_W)^{1/4} for SU(N) (Props 266-267). Sec. XIII/XIV records what remains.
- **Related claims:** CUB-02, CUB-04
- **Discrepancies:** D-01

### CUB-06 - One Cube bibliographic metadata: Hexagon work 2610.00341, version 7 created 2026-11-06 (landing says Version 7 / Oct 18, 2026), PDF dated 4 November 2026, 385 pages, CC BY 4.0, no arXiv ID, no DOI; 4 authors

- **Claim:** The work is Hexagon preprint 2610.00341 version 7 (created 2026-10-18 per landing 'Version 7 / Oct 18, 2026'; Hexagon API gives versionCreatedAt 2026-11-06), PDF dated 4 November 2026, 385 pages, CC BY 4.0, no arXiv ID, no DOI; authors Deep Bhattacharjee, Ushashi Bhattacharya, James Montgomery Lockwood, Tristan Romanov; associated software release Zenodo 23992883 / concept DOI 23444338 (release v4.37.0).
- **Status:** `statement-audited` - Bibliographic metadata retrieved and archived directly; landing-page date fields are not fully mutually consistent (Oct 18 creation vs Nov 4/Nov 6 version date).
- **Quote (verbatim fragments from Hexagon landing / API text as returned in search):**

  > Contributed by Deep Bhattacharjee, Ushashi Bhattacharya, James Montgomery Lockwood, Tristan Romanov […] Version 7 / Oct 18, 2026 / CC BY 4.0 […] 385 pages […] arXiv identifier: none. […] DOI Not assigned.

- **Locator:** hexagonmath.org/2610.00341v7 landing; PDF title page; Zenodo software record 23992883
- **Source:** Hexagon landing page 2610.00341v7 - <https://hexagonmath.org/2610.00341v7> - Version 7; PDF dated 2026-11-04; accessed 2026-12-20
- **Notes:** SOURCES.md date '2026-10-18' matches Hexagon's work creation/landing date, not the PDF date 4 Nov 2026. The archived PDF is 7.23 MB, 385 pages. Associated GitHub: github.com/creelie/4Y-M.
- **Related claims:** CUB-01
- **Discrepancies:** D-01

### BAL-01 - Balaban audit metadata and self-scope: 15 graded rows, statuses proved/published-but-unverified/incomplete/refuted; not a proof, completion or refutation; no solution claim

- **Claim:** Carlos F. Cosme (Triple Optic Systems, Inc.) audits Balaban's 1984-89 lattice Yang-Mills RG chain as 15 graded rows for published verification status. Paper dated 2026-11-22, Zenodo published 2026-11-27, DOI 10.5281/zenodo.24594945 (record 24594946), 13 pp. It states it is not a proof, completion, or refutation, and claims no solution of Yang-Mills, mass gap, or continuum construction.
- **Status:** `claimed` - Unrefereed single-author Zenodo preprint/audit; not independently peer-reviewed; its grades are the author's.
- **Quote (verbatim fragments joined with ellipsis):**

  > This paper audits the published chain link by link. We decompose the programme’s induction into fifteen graded rows and assign each a verification status - proved, published-but-unverified, incomplete, or refuted - on the basis of the published texts and their reception. […] An audit is not a proof, a completion, or a refutation, and this one claims none of those. […] Nothing in the paper claims a solution of the Yang-Mills problem, a mass gap, or a continuum construction.

- **Locator:** Abstract p. 1; §1 pp. 1-2; §2.3 pp. 4-5
- **Source:** Carlos F. Cosme, An audit of Balaban's renormalisation-group programme for lattice Yang-Mills theory: a graded link map and the coupling-flow gap - <https://doi.org/10.5281/zenodo.24594945> - paper dated 2026-11-22; Zenodo published 2026-11-27
- **Notes:** Record metadata: Zenodo record 24594946, concept DOI 10.5281/zenodo.24594945; files balaban-renormalisation-group-audit.pdf (93,091 bytes) and audit-latex.zip. Paper discloses use of a 'glyphic inscription architecture' and patent applications filed 21 Nov 2026; says no conclusion depends on the instrument. Not a solution claim.
- **Related claims:** BAL-02, BAL-03, BAL-04

### BAL-02 - Balaban audit counts: 6 proved / 6 published-but-unverified / 3 incomplete / 0 refuted; first incomplete link L10 coupling-flow control

- **Claim:** Across 15 graded rows: 6 PROVED (L1 propagator/Green bounds, L2 averaging operations, L3 regular spaces/gauge fixing, L4 background field, L5 3D UV stability, L8a convergent expansions in superrenormalizable scope); 6 PUBLISHED-UNVERIFIED (L6 small-field 4D, L7 cluster expansion 4D, L8a′ form preservation standalone, L8b form preservation/convergence 4D YM, L9 large-field R operation/4D UV stability, and the contested two-sidedness of the 4D stability bound); 3 INCOMPLETE (L10 coupling-flow control, L11 iteration to a limiting theory, L12 observables/infinite volume/mass gap); 0 REFUTED.
- **Status:** `claimed` - Audit's grading claim; based on published texts and reception, with explicit coverage limits (BAL-04).
- **Quote (verbatim fragments joined with ellipsis):**

  > The result is six proved links, six published-but-unverified, three incomplete, and none refuted: no erratum or counterexample to any Balaban lemma exists in print, and the programme’s gaps are omissions, not errors. […] Counts: PROVED 6 (L1, L2, L3, L4, L5, L8a) · PUBLISHED-UNVERIFIED 6 (L6, L7, L8a′ , L8b, L9, and the contested two-sided bound) · INCOMPLETE 3 (L10, L11, L12) · REFUTED 0.

- **Locator:** Abstract p. 1; §4 Table 1 p. 6
- **Source:** Cosme, Balaban audit (Zenodo 24594946) - <https://zenodo.org/records/24594946/files/balaban-renormalisation-group-audit.pdf> - 2026-11-22 / published 2026-11-27
- **Notes:** Note PUBLISHED-UNVERIFIED is not suspicion of error; INCOMPLETE is not falsity. L8a PROVED is expressly in superrenormalizable scope; 4D YM is renormalizable and outside it. Two-sidedness row contested between Mitter (bounded above and below) and Dimock (upper stability bound only).
- **Related claims:** BAL-01, BAL-03, BAL-04

### BAL-03 - Coupling-flow gap (L10): second-order calculation showing flow stays in small-coupling neighbourhood never published; observation due to Dimock (2013); initial coupling prescribed from two-loop AF formula (Mitter 2006); precise open problem stated

- **Claim:** The first incomplete link is L10 coupling-flow control: L6-L9 establish an RG step conditionally inside a small-coupling neighbourhood, but the second-order calculation that the trajectory stays in that neighbourhood was never published; Dimock's 2013 slides state 'paper on coupling constant flow in second order perturbation theory missing'; Mitter (2006) describes Balaban as fixing initial coupling from the two-loop asymptotic-freedom formula. Section 7 states the missing calculation as an open problem. Downstream L11-L12 also inherit conditional status.
- **Status:** `claimed` - Audit's localization claim; audit itself notes observations are Dimock's/Mitter's, the placement/grade is the audit's contribution and not received scholarly consensus.
- **Quote (verbatim fragments joined with ellipsis (last quote verbatim from Dimock slides as quoted in audit)):**

  > The first incomplete link is coupling-flow control: the RG step is proved inside a small-coupling neighbourhood, but the second-order calculation showing that the flow keeps the trajectory inside that neighbourhood was never published - an observation due to Dimock (2013); the published record instead prescribes the initial coupling from the two-loop asymptotic-freedom formula, a practice documented by Mitter (2006). We state the missing calculation as a precise open problem. […] L10 Coupling-flow control. INCOMPLETE […] Caveat: paper on coupling constant flow in second order perturbation theory missing.

- **Locator:** Abstract p. 1; §4 Table 1 p. 6; §5.2 p. 8; §7 pp. 11-12
- **Source:** Cosme, Balaban audit (Zenodo 24594946) - <https://zenodo.org/records/24594946/files/balaban-renormalisation-group-audit.pdf> - 2026-11-22
- **Notes:** Audit notes standard accounts (Jaffe-Witten, Rivasseau, Chatterjee) credit UV stability/frontier downstream at observables, limits, mass gap, and do not locate break at L10. Open problem §7 asks to compute effective-coupling flow to second order and prove trajectory stays in small-coupling neighborhood with estimates uniform in lattice spacing and step index. Sufficiency is the programme's design assumption; L11/L12 would remain open even if L10 completed.
- **Related claims:** BAL-01, BAL-02, BAL-05

### BAL-04 - Audit coverage limits: 4 primary papers read in full, 13 at abstract level; full texts of large-field papers [12,13] paywalled so L9 graded from abstracts/reception; contested two-sided bound; reception search only open literature

- **Claim:** The audit's coverage is incomplete: of the Yang-Mills series and infrastructure, 4 primary papers were read in full and 13 more at abstract level, rest bibliographic; the two large-field papers are paywalled and unread so L9 is graded on abstracts/reception only; reception search covered openly accessible literature only; one contested item (two-sidedness) is reported as contested, not resolved.
- **Status:** `claimed` - Author's stated limitations; no independent check of coverage by the ledger compiler.
- **Quote (verbatim):**

  > The audit’s coverage is incomplete in ways the reader should know. Of the Yang-Mills series and its infrastructure, four primary papers were read in full and thirteen further items at abstract level; the remaining catalogue entries are bibliographic-record level. The full texts of the two large-field papers [12, 13] are paywalled and could not be read; L9 is therefore graded on the published abstracts and the reception record, and the audit makes no claim about the exact statement, hypotheses, or internal organisation of Theorem 1 of [13] beyond its abstract. The reception search was conducted over the openly accessible literature; closed review databases were not searched, and citation-context databases are not enumerable by the methods used, so negative reception findings (“no verification found”, “no citers found”) are findings over the searched record, not proofs of non-existence.

- **Locator:** §3.3 'Coverage limits', p. 5
- **Source:** Cosme, Balaban audit (Zenodo 24594946) - <https://zenodo.org/records/24594946/files/balaban-renormalisation-group-audit.pdf> - 2026-11-22
- **Notes:** Also: no published statement located that programme stopped at large-field step; 'folklore' set aside. Audit produced with disclosed glyphic-inscription tool/patent applications. Grades: PROVED means published with reception acceptance; PUBLISHED-UNVERIFIED depends partly on negative search.
- **Related claims:** BAL-01, BAL-02, BAL-05

### BAL-05 - Audit vs received accounts: 'large-field problem' failure is folklore; localization at L10 is not received scholarly view; standard accounts credit UV stability and place frontier downstream

- **Claim:** The audit says the popular claim Balaban's programme 'stopped at the large-field problem' finds no support in the fetched printed record; several sources credit his large-field estimates. Standard accounts (Jaffe-Witten, Rivasseau, Mitter, Chatterjee, Chevyrev, Summers) credit UV stability and locate open frontier at observables, continuum/infinite-volume limits, mass gap; the audit's L10 finding is at finer granularity and is the audit's claim, not consensus. It also distinguishes Odusanya's April 2026 self-published audit and Dybalski-Stottmeister-Tanimoto 2024 four-step chart.
- **Status:** `claimed` - Audit's positioning relative to other accounts; secondary literature claims not independently checked by the ledger compiler.
- **Quote (verbatim fragments joined with ellipsis):**

  > the popular claim that the programme “stopped at the large-field problem” finds no support in the printed record we could fetch […] the localization is not the received scholarly view: the standard accounts place the open frontier downstream of ultraviolet stability […] The nearest precedent for a graded audit is Odusanya’s self-published lemma-by-lemma audit (April 2026), which grades the different question of extending Balaban’s finite-volume results to Z4 and identifies a different rate-limiting step, the decay of the fluctuation covariance.

- **Locator:** §1 pp. 2-3; §5.3 p. 9; §6 pp. 10-11
- **Source:** Cosme, Balaban audit (Zenodo 24594946) - <https://zenodo.org/records/24594946/files/balaban-renormalisation-group-audit.pdf> - 2026-11-22
- **Notes:** Dybalski-Stottmeister-Tanimoto (2024) give status only for step (1) Green-function decay and supply own proof; Odusanya grades 41 lemmas for Z4 extension; an unrefereed 2026 equation-level audit asserts opposite on L10, and an AI-generated provenance analysis (Armstrong, Nov 2026, unreviewed) notes Theorem 2 of [9] 'postpones the promised running-coupling proof' and [13] 'retains the assumption'.
- **Related claims:** BAL-01, BAL-02, BAL-03

### SHE-01 - Shen arXiv:2611.39042v1 (2026-11-28): anisotropic lattice Yang-Mills at semi-strong couplings; lattice only, no continuum claim

- **Claim:** Hao Shen (University of Chicago) introduces an anisotropic lattice Yang-Mills model (coupling β_ij≥0 per plaquette direction), proves mass gap/exponential decay for 3D SU(N) when β12 is arbitrary and β13,β23 small (smallness independent of β12), extends to higher dimensions with paired arbitrary directions, proves staggered couplings case in 3D, and proves uniqueness of the infinite-volume DLR Gibbs measure. It is lattice-only; no continuum limit or continuum mass gap is claimed.
- **Status:** `claimed` - Unrefereed arXiv preprint; not independently audited by the ledger compiler.
- **Quote (verbatim excerpt (abstract)):**

  > The mass gap problem for the lattice Yang-Mills model at any inverse couplings β is so far an open problem. For dimensions three or higher, it was proved only in the strong coupling regime, namely for β ≥ 0 small. In this paper we introduce the anisotropic lattice Yang-Mills model, with a parameter βij ≥ 0 for each plaquette direction i < j. We first show that in 3D, mass gap holds for any β12 , and small β13 , β23 whose smallness condition does not depend on the value of β12 . The proof easily extends to higher dimensions, when β12 , β34 , etc. are arbitrary and the other βij are small. We then show uniqueness of the infinite-volume Gibbs measure.

- **Locator:** Abstract p. 1; Introduction pp. 1-3
- **Source:** Hao Shen, Anisotropic lattice Yang-Mills: mass gap at semi-strong couplings (arXiv:2611.39042v1 [math.PR]) - <https://arxiv.org/abs/2611.39042> - submitted 2026-11-28 (PDF dated 2026-12-01)
- **Notes:** Metadata verified: title/authors/date match arXiv abs page and PDF. AI statement (p. 4): external AI systems used to draw pictures, help brainstorm staggered pattern, check counting arguments, polish paper. No continuum limit claimed; paper says mass gap for lattice at any β remains open.
- **Related claims:** SHE-02, SHE-03

### SHE-02 - Shen main theorems: 3D Cov(Wp,Wp′) ≤ C N² e^{−m d(p,p′)} (m=½log2) for β12 arbitrary, N²max(β13,β23)≤b*; higher-D paired couplings; 3D staggered; unique DLR Gibbs measure

- **Claim:** Theorem 1.1: n=3, N≥2, β12<∞ and N² max(β13,β23)≤b*, covariances of Wilson loops decay as C N² e^{−m d(p,p′)} with m=½ log 2, uniform in N, β12, box size. Theorem 1.2: n≥4, paired β_{2a−1,2a} arbitrary, other N²β_r≤b*(n), same decay. Theorem 1.3: 3D staggered pattern with β_A,β_B,β_C arbitrary and N² max{β_b,β_c}≤δ. Theorem 6.1: for n≥3, N≥2 and couplings in Thm 1.1/1.2, the model has a unique DLR Gibbs measure on Z^n and the stated uniform convergence/exponential decay in infinite volume.
- **Status:** `claimed` - Unrefereed preprint claim; not machine-checked; not independently audited.
- **Quote (verbatim fragments joined with ellipsis (subscripts flattened; '21 log 2' is ½ log 2 in PDF)):**

  > Theorem 1.1 Let n = 3. There are absolute constants b∗ , C > 0 such that for every N ≥ 2, all couplings satisfying β12 < ∞, N 2 max(β13 , β23 ) ≤ b∗ , and any two plaquettes p, p′ in a free-boundary rectangular box Λ, one has | Covµ (Wp , Wp′ )| ≤ CN 2 e−md(p,p′) , m = 21 log 2. […] Theorem 6.1 Let n ≥ 3. Fix N ≥ 2 and couplings β satisfying the assumptions in Theorem 1.1 or Theorem 1.2. The model (1.1) has a unique DLR Gibbs measure µ on Zn .

- **Locator:** Theorems 1.1-1.3 pp. 2-3; Theorem 6.1 p. 13
- **Source:** Hao Shen, Anisotropic lattice Yang-Mills: mass gap at semi-strong couplings - <https://arxiv.org/pdf/2611.39042> - 2026-11-28
- **Notes:** Constants b*,δ independent of N and unrestricted couplings. G=SU(N), N≥2. Smallness condition depends on N (unlike SZZ23 N-independent small β); motivation is weak (SU(2)) and strong (SU(3)) forces. Theorem 1.3 infinite-volume sequences give same local limit and decay.
- **Related claims:** SHE-01, SHE-03

### SHE-03 - Shen limits: method does not seem to apply to all couplings large; only covariance of Wilson loops (adaptable to local bounded observables); no continuum limit; AI-use disclosure

- **Claim:** Shen remarks the method does not seem to apply when all β_p are large and it is unclear whether β12,β23 arbitrary with only β13 small can be handled; the proof covers covariance of Wilson loops (adaptable to local bounded observables, gauge invariance not required); all results are lattice at fixed N, not continuum. AI tools used for figures, brainstorming, counting checks, and polishing.
- **Status:** `claimed` - Author's explicit scope limitation/AI disclosure.
- **Quote (verbatim fragments joined with ellipsis):**

  > Our method does not seem to apply to the case that all βp are large. It is not clear yet if the method can be used to prove the result with β12 , β23 arbitrary and only β13 small in 3D. […] AI statement: external AI systems were used to draw all the pictures, help brainstorm the staggered pattern, check the counting arguments, and polish the paper in the final round.

- **Locator:** Introduction remarks 3-4, p. 4; AI statement p. 4
- **Source:** Hao Shen, Anisotropic lattice Yang-Mills: mass gap at semi-strong couplings - <https://arxiv.org/pdf/2611.39042> - 2026-11-28
- **Notes:** Remark 3: 'To simplify notation, we only study the covariance of Wp,Wp′ here. It is completely straightforward to adapt the proof to the case of local bounded observables F,G … In particular our proof does not require that the observables are gauge invariant.' No claim about continuum limit in abstract or conclusions.
- **Related claims:** SHE-01, SHE-02

### SEC-01 - Quanta (2026-12-09) framing: two groups announced rigorous constructions of 'the field specified in the Millennium problem'; neither solves full problem

- **Claim:** Quanta Magazine (Charlie Wood, 2026-12-09) reports that in November two groups using an external claim and an external organization internal models announced rigorous constructions of the Yang-Mills field, that neither construction solves the full problem, and that the mass gap remains untouched. This is secondary reporting, not a primary proof statement.
- **Status:** `claimed` - Secondary journalism; no mathematical verification; useful only as reception/background, not authority.
- **Quote (verbatim):**

  > In November, two groups of mathematicians, using internal models from the AI companies an external claim and an external organization, announced rigorous constructions of the field specified in the Millennium problem, the Yang-Mills field. Neither construction solves the full problem, but they both achieve a goal mathematicians have been working toward for decades: They guarantee that physicists have been thinking about quantum field theory in the right way.

- **Locator:** Quanta article, Introduction (after title; HTML text line 111)
- **Source:** Charlie Wood, 'AI Comes for Quantum Field Theory, Partially Solving Yang-Mills Millennium Problem', Quanta Magazine - <https://www.quantamagazine.org/ai-comes-for-quantum-field-theory-partially-solving-yang-mills-millennium-problem-20261209/> - 2026-12-09
- **Notes:** Quanta's title/lede 'Partially Solving' and 'rigorous constructions' should be read against OFF-05 (Clay: Unsolved), YMG-01/03 (existence only, no uniqueness/mass gap; Wightman theorem), AS-01/03 (work-in-progress SU(2) one-observable subsequential theorem), and COM-03 (not endorsement).
- **Related claims:** OFF-05, YMG-01, AS-01
- **Discrepancies:** D-04

### SEC-02 - Quanta on Alpöge-Sussman: 1,400-page proof posted Nov 9, Lean version Nov 20, 'constructs a unique Yang-Mills field over short distances' but not long distance

- **Claim:** Quanta says Sussman and Alpöge posted a 1,400-page proof Nov 9 and added a Lean version certifying correctness Nov 20; and that, like an external claim, their proof constructs a unique Yang-Mills field over short distances but does not show uniqueness over long distances.
- **Status:** `claimed` - Secondary reporting; compare primary repository/theorem/verification (AS-01..AS-05).
- **Quote (verbatim):**

  > Sussman and Alpöge continued to work on their proof, which swelled to 1,400 pages. They posted this slop proof on November 9 and added a Lean version certifying its correctness on November 20. Like an external claim’s proof, their proof constructs a unique Yang-Mills field over short distances but does not show whether it is unique over long distances.

- **Locator:** Quanta article, 'De-Slopification' section (HTML text line 231)
- **Source:** Quanta Magazine, 2026-12-09 - <https://www.quantamagazine.org/ai-comes-for-quantum-field-theory-partially-solving-yang-mills-millennium-problem-20261209/> - 2026-12-09
- **Notes:** Primary record: YM4 Lean proof is SU(2), one observable, and subsequential in cutoff K_j; README says 'more LEAN containing uniqueness in the UV and all possible gauge groups' is not posted; manuscript 'unfinished'; commit for YM4 Lean is 2026-11-21T00:57:54Z (Nov 20 US); YM group received Nov 15, lists work in progress. See D-02, D-03, D-09.
- **Related claims:** AS-02, AS-03, AS-04, AS-05
- **Discrepancies:** D-02, D-03, D-09

### SEC-03 - Quanta on an external claim: Lean code + summary posted Nov 10; long-distance only bounded not unique; no progress on mass gap

- **Claim:** Quanta reports the shepherds posted an external claim's Lean code and a summary Nov 10; that an external claim's long-distance step shows statistical measurements stay in some range but not that they settle to unique values; and that the proof made no progress on the mass gap.
- **Status:** `claimed` - Secondary reporting; broadly consistent with primary assessment, but compressed.
- **Quote (verbatim fragments joined with ellipsis):**

  > On November 10, the shepherds posted the Lean code for the external claim proof on GitHub, along with a summary detailing what the proof proved. […] an external claim also made some progress on step two, letting the field stretch over long distances. They managed to show that statistical measurements would always stay within some range, but not necessarily that they would settle down to unique values. […] The proof made no progress on the mass gap.

- **Locator:** Quanta article, 'De-Slopification' (HTML text lines 211-219)
- **Source:** Quanta Magazine, 2026-12-09 - <https://www.quantamagazine.org/ai-comes-for-quantum-field-theory-partially-solving-yang-mills-millennium-problem-20261209/> - 2026-12-09
- **Notes:** Primary: OCT fixed-volume UV convergence along chosen sequences; infinite-volume subsequential compactness limit, not proven unique (YMG-02/03); assessment says 'no evidence for or against a mass gap' rather than 'no progress'. Quanta's 'unique values as Lego bricks vanish' omits chosen-sequence non-universality (D-05).
- **Related claims:** YMG-02, YMG-03, YMG-10
- **Discrepancies:** D-05

### SEC-04 - Quanta surrounding claims (sigma model October solution, an external claim Oct 26 blog, earlier 2026 events) not verified by archived primary sources in this ledger

- **Claim:** Quanta also reports that an external claim released a complete solution/mass gap for the sigma model in October 2026, that an external claim announced its Yang-Mills claim in an Oct 26 blog post, and other 2026 AI-math milestones. These are outside the primary source set specified in SOURCES.md and were not verified here.
- **Status:** `claimed` - Secondary reporting; no primary document for these surrounding claims is in the SOURCES.md archive list or archived here; flagged as unverified leads.
- **Quote (verbatim fragments joined with ellipsis):**

  > These works come on the heels of what many mathematicians consider an even bigger breakthrough - a complete solution for a simpler quantum field, known as the sigma model, that an external claim released in October. […] on October 26, before they could finish, an external claim announced in a blog post that one of their models had constructed Yang-Mills theory.

- **Locator:** Quanta article, Introduction and 'The Arrival of AI' (HTML text lines 115, 204-206)
- **Source:** Quanta Magazine, 2026-12-09 - <https://www.quantamagazine.org/ai-comes-for-quantum-field-theory-partially-solving-yang-mills-millennium-problem-20261209/> - 2026-12-09
- **Notes:** Do not use for the claim ledger without primary sources. The Oct 26/27 date and release chronology are better taken from YM README / submission-dates / 4th statement (YMG-07, COM-03).
- **Related claims:** SEC-01, YMG-07

## Discrepancies between secondary summaries and primary sources

| ID | Severity | Topic | Secondary claim | Primary finding | Impact |
|---|---|---|---|---|---|
| D-01 | high | 'One Cube Estimate' venue/identifier | 'One Cube Estimate Implies the Yang-Mills Mass Gap' is arXiv:2610.00341v7, 2026-10-18. | arXiv:2610.00341 is an unrelated cs.CR paper 'UnifiedAttack' (v1, 2026-09-29, Luo-Guo-Wang-Li); only v1 exists on arXiv. The actual paper is Hexagon preprint hexagon:2610.00341v7 by Bhattacharjee-Bhattacharya-Lockwood-Romanov, landing page says 'arXiv identifier: none.' Both the wrong arXiv bytes and correct Hexagon bytes are archived. | Any citation/reference to arXiv:2610.00341v7 is wrong and resolves to unrelated content. Use 'hexagon:2610.00341v7' and hexagonmath.org URLs. Substantly different paper metadata: 385 pages, dated 4 Nov 2026, v7 created 2026-11-06 (landing says Oct 18). |
| D-02 | medium-high | Alpöge-Sussman 'unique over short distances' and generality | Alpöge-Sussman construct a unique Yang-Mills field over short distances, like an external claim, for the field specified in the Millennium problem. | Posted Lean theorem `YangMills.wilson_subsequence` is for SU(2) only and only the simplest scalar observable (renormalized Lagrangian density / centered plaquette energy); it gives a SUBSEQUENTIAL continuum limit along increasing cutoffs K_j and a component decomposition, not a unique continuum theory. The README says 'We have more LEAN containing uniqueness in the UV and all possible gauge groups' - i.e., UV uniqueness and all groups are NOT in the posted proof. Only a coupling selection (least positive solution) is unique at each cutoff. No mass gap. | Quanta's 'unique over short distances' and the brief's 'parallel construction' overstate the posted theorem's UV uniqueness and scope; the primary result is narrower (SU(2), one observable, subsequential cutoff limit) and authors call it tentative/work in progress. an external claim's assessment in contrast proves fixed-volume UV convergence along its chosen sequence for any simple compact G and Wightman axioms for all fields; AS posted theorem does not match that breadth. |
| D-03 | low (timezone) | Alpöge-Sussman Lean date and receipt date | Lean version posted/certified on 2026-11-20. | The commit adding 'the YM4 Lean continuum-limit proof' is timestamped 2026-11-21T00:57:54Z (Nov 20 evening US time), and the verification record is dated 'November 20, 2026 source fingerprint'. The YM group's receipt date is 15 November 2026 and it lists Alpöge-Sussman as 'work in progress'. Informal 1,400-page manuscript commits are 2026-11-09. | Nov 20 is defensible as US local date/authors' fingerprint date; cite UTC timestamp and 'work in progress' receipt status for precision. |
| D-04 | medium (framing) | 'Partially solving' / 'rigorous constructions' vs official status and committee disclaimers | Two groups announced rigorous constructions of the Yang-Mills field specified in the Millennium problem (Quanta: 'Partially Solving Yang-Mills Millennium Problem'). | Clay page still reads 'Unsolved'; the YM group assessment says an external claim's construction does not certify the full Jaffe-Witten problem (no mass gap; no unique infinite-volume limit; no unique vacuum; no Wilson loops/area law; no single-particle states). The committee's 4th statement says the Nov 25 release is 'not an endorsement' and items are unassessed; the YM group lists Alpöge-Sussman as 'work in progress' with no assessment. Both Lean efforts are unrefereed; committee says 'We do not claim to fully understand the proof yet.' | Media framing should not be used as evidence of solving/validating the Clay problem. Prize eligibility requires refereed publication + 2 years + general acceptance (OFF-06). |
| D-05 | medium | 'Unique values as Lego bricks vanish' omits fixed-chosen-sequence qualification | the shepherds confirmed that, roughly speaking, statistical measurements approach unique values as the Lego bricks vanish. | Fixed-volume UV convergence is proved along the entire construction-chosen spacing/coupling sequence, but 'there is no universality result for the types of sequences of spacings a_N → 0'; the infinite-volume limit is only subsequential via compactness and not proven unique. §4.3 also limits tests to C_c^∞ functions away from coincidence diagonals at that stage. | The word 'unique' is only earned along the chosen UV sequence; it does not mean convergence over all lattice sequences nor uniqueness of the infinite-volume limit or vacuum. |
| D-06 | low-medium | 'Initially too weak' formal theorem: committee phrasing vs concrete target omission | an external claim's formal theorem/statement was initially too weak to establish the constructed theory is Yang-Mills. | Concrete account: after submission an external claim informed the group that original public Comparator target `YangMills.jointExistence` omitted some connections to the lattice construction established by its proof. The group built a stronger combined target `YMReview.Acceptance.combined_acceptance` retaining construction certificates; that combined target (plus separate OPE target) passed Comparator. The group says this weakness of the original target did not undermine its review. 4th statement uses this as an argument for pre-release checking and calls it a 'shortcoming' alongside attribution. | Compatible accounts at different granularity: a target-statement omission in the public Comparator claim, remedied by the group's stronger target; not a claim that the proof was invalid. Cite both. |
| D-07 | low | an external claim submission date 27 vs 28 October 2026 | an external claim submitted 27 October 2026 (assessment based on Lean code submitted Oct 28 per title). | YM README and submissions docs say received 27 October (Lean formalization of pure YM); committee 3rd statement says submitted Oct 28, and assessment subtitle says 'Based on Lean code submitted October 28, 2026'; package dir is openai-20261028. Evidence README: local archive obtained 28 October; 'The date on which an external claim originally sent it is not confirmed by this record.' | Use '27-28 October 2026 (receipt 27 Oct per YM group; archive/committee date 28 Oct)' rather than a single unqualified date. |
| D-08 | low-medium | 3rd statement's positive claim vs caveats only in assessment/4th statement | 3rd statement validates an external claim construction; caveats attributed to committee generally. | 3rd statement is one page announcing two repos and states the submission 'proves the existence of pure Yang-Mills theory according to the problem statements which are standard in physics and mathematics' - it contains NO caveat about uniqueness, mass gap, or partial scope. Those are in the linked assessment (10 Nov: not unique infinite-volume limit, not mass gap; not full Jaffe-Witten; not full understanding) and 4th statement (original target too weak; attribution; release not endorsement). | Do not read 3rd statement as a full validation of the Clay problem. Its scope is the October Lean claim as assessed in assessment-1. |
| D-09 | medium | Quanta 'Lean version certifying correctness' vs authors' tentative/self-verified status | Lean version certifies correctness of Alpöge-Sussman proof. | Authors' disclaimer: work-in-progress, largely LLM-written, 'has not been satisfactorily vetted. All claims should be understood as tentative, pending verification.' Lean verification is self-reported (Lean 4.33.1, Con Leche, Comparator, Nanoda; sandboxed rebuild failed on Windows; no Linux isolation for some runs) and covers the SU(2) one-observable subsequential theorem; the YM group has not assessed it (work in progress). | 'Certifying' should be qualified: kernel/checker verification is reported for a narrower formal statement, not independent human review or statement-fidelity audit. |
| D-10 | medium | Smith conditional mass-gap summary omits dyadic-side requirement and extra named inputs/trust-base caveats | Smith proves mass gap conditional on box free-energy defect ≤2/137 at every cutoff from some depth on; existence built with two named inputs; 132 results tracked (80 verified, 44 from named inputs, 7 partly formalized). | (a) The box bound ≤2/137 is a sufficient condition for Hypothesis 10.16 only if the family's torus sides are dyadic multiples ℓ_N=2^{j_N}ℓ0 of the same admissible box with N2^{−j_N}→0 (Prop 10.76), and Remark 10.77 explicitly says the paper does not prove the seed. (b) Full Theorem 1.2 clauses (Euclidean covariance/Wightman/full clustering) also consume (I2) and (SD),(LF),(FT),(CAL), and the existence Theorem 1.1 itself takes (I1) OPE joining-scale local-norm assertion and (I2) increment-birth bound plus Bałaban's printed theorem as outside trust base. (c) Some Lean proofs take as named inputs properties of Bałaban's construction he uses without stating; 32 of 132 results incl. Theorem 1.1 are pinned in the outline only as placeholder (∀_:type, True), so outline theorem for Theorem 1.1 is trivially true (content is Existence.MGw.thm_main6); repairs to paper do not auto-update Lean tags. (d) Abstract's 80+44+7+1=132 matches. | Summary is broadly right but understates conditionality: the single-box bound alone is not equivalent to the mass gap (Hypothesis 10.16 is the equivalent statement) and comes with dyadic-side + standing-convention requirements and additional named/formal inputs. |
| D-11 | low (bibliographic) | Balaban audit date/DOI and audit status nuance | Audit dated 2026-11-27; DOI resolves; grades are presented as facts about Balaban chain. | Paper itself dated November 22, 2026; Zenodo published 2026-11-27; concept DOI 10.5281/zenodo.24594945 resolves to record 24594946. Counts match (6/6/3/0 of 15 rows). Caveats not in SOURCES: audit is unrefereed single-author, coverage partial (4 full texts, 13 abstracts, large-field papers [12,13] paywalled so L9 graded from abstracts/reception), two-sided bound contested, localization at L10 is author's claim not received scholarly view, and large-field-failure story is folklore per audit. Audit discloses glyphic-inscription tool/patent applications. | Cite paper date 22 Nov 2026 / Zenodo 27 Nov 2026 and its stated coverage/contested limitations; do not present 6/6/3 as referee-verified consensus. |
| D-12 | low | Quanta surrounding claims outside primary archive | an external claim released a complete sigma-model solution in October 2026; an external claim announced Yang-Mills on Oct 26 blog; related AI-math milestones. | SOURCES.md scope lists Quanta as background on both Yang-Mills constructions; the sigma-model/Riemann-hypothesis/other claims in Quanta are not backed by primary documents in this archive. | Flag as unverified secondary context; do not enter into shared ledger as mathematical claims without primary sourcing. |

### Discrepancy details

#### D-01 - 'One Cube Estimate' venue/identifier (high)
- **Secondary source:** SOURCES.md lines 45-49; PLAN.md §2; task brief
- **Secondary claim:** 'One Cube Estimate Implies the Yang-Mills Mass Gap' is arXiv:2610.00341v7, 2026-10-18.
- **Primary source:** arxiv.org/abs/2610.00341 and hexagonmath.org/2610.00341v7 (archived raw files; MANIFEST.md)
- **Finding:** arXiv:2610.00341 is an unrelated cs.CR paper 'UnifiedAttack' (v1, 2026-09-29, Luo-Guo-Wang-Li); only v1 exists on arXiv. The actual paper is Hexagon preprint hexagon:2610.00341v7 by Bhattacharjee-Bhattacharya-Lockwood-Romanov, landing page says 'arXiv identifier: none.' Both the wrong arXiv bytes and correct Hexagon bytes are archived.
- **Impact / action:** Any citation/reference to arXiv:2610.00341v7 is wrong and resolves to unrelated content. Use 'hexagon:2610.00341v7' and hexagonmath.org URLs. Substantly different paper metadata: 385 pages, dated 4 Nov 2026, v7 created 2026-11-06 (landing says Oct 18).
- **Ledger claims:** CUB-01, CUB-05, CUB-06

#### D-02 - Alpöge-Sussman 'unique over short distances' and generality (medium-high)
- **Secondary source:** Quanta 2026-12-09 (SEC-02); PLAN.md §2 says 'parallel ~1,400-page AI-assisted construction (Lean, 20 Nov) with same limits: short-distance construction, no long-distance uniqueness, no mass gap'
- **Secondary claim:** Alpöge-Sussman construct a unique Yang-Mills field over short distances, like an external claim, for the field specified in the Millennium problem.
- **Primary source:** Alpöge-Sussman YM4 Lean README and Theorem.tex (AS-02, AS-03); repo README (AS-01)
- **Finding:** Posted Lean theorem `YangMills.wilson_subsequence` is for SU(2) only and only the simplest scalar observable (renormalized Lagrangian density / centered plaquette energy); it gives a SUBSEQUENTIAL continuum limit along increasing cutoffs K_j and a component decomposition, not a unique continuum theory. The README says 'We have more LEAN containing uniqueness in the UV and all possible gauge groups' - i.e., UV uniqueness and all groups are NOT in the posted proof. Only a coupling selection (least positive solution) is unique at each cutoff. No mass gap.
- **Impact / action:** Quanta's 'unique over short distances' and the brief's 'parallel construction' overstate the posted theorem's UV uniqueness and scope; the primary result is narrower (SU(2), one observable, subsequential cutoff limit) and authors call it tentative/work in progress. an external claim's assessment in contrast proves fixed-volume UV convergence along its chosen sequence for any simple compact G and Wightman axioms for all fields; AS posted theorem does not match that breadth.
- **Ledger claims:** AS-01, AS-02, AS-03, SEC-02

#### D-03 - Alpöge-Sussman Lean date and receipt date (low (timezone))
- **Secondary source:** Quanta 2026-12-09: Lean version added November 20; PLAN.md says Lean 20 Nov
- **Secondary claim:** Lean version posted/certified on 2026-11-20.
- **Primary source:** AS_commits_api.json commit b911da8203; verification.md; YM README
- **Finding:** The commit adding 'the YM4 Lean continuum-limit proof' is timestamped 2026-11-21T00:57:54Z (Nov 20 evening US time), and the verification record is dated 'November 20, 2026 source fingerprint'. The YM group's receipt date is 15 November 2026 and it lists Alpöge-Sussman as 'work in progress'. Informal 1,400-page manuscript commits are 2026-11-09.
- **Impact / action:** Nov 20 is defensible as US local date/authors' fingerprint date; cite UTC timestamp and 'work in progress' receipt status for precision.
- **Ledger claims:** AS-04, YMG-07, SEC-02

#### D-04 - 'Partially solving' / 'rigorous constructions' vs official status and committee disclaimers (medium (framing))
- **Secondary source:** Quanta headline and lede (SEC-01); task title phrasing
- **Secondary claim:** Two groups announced rigorous constructions of the Yang-Mills field specified in the Millennium problem (Quanta: 'Partially Solving Yang-Mills Millennium Problem').
- **Primary source:** Clay page (OFF-05), assessment-1 (YMG-01-YMG-04), 4th statement (COM-03), YM README (YMG-07), Alpöge-Sussman README (AS-01)
- **Finding:** Clay page still reads 'Unsolved'; the YM group assessment says an external claim's construction does not certify the full Jaffe-Witten problem (no mass gap; no unique infinite-volume limit; no unique vacuum; no Wilson loops/area law; no single-particle states). The committee's 4th statement says the Nov 25 release is 'not an endorsement' and items are unassessed; the YM group lists Alpöge-Sussman as 'work in progress' with no assessment. Both Lean efforts are unrefereed; committee says 'We do not claim to fully understand the proof yet.'
- **Impact / action:** Media framing should not be used as evidence of solving/validating the Clay problem. Prize eligibility requires refereed publication + 2 years + general acceptance (OFF-06).
- **Ledger claims:** OFF-05, YMG-01, YMG-03, YMG-04, COM-03, SEC-01

#### D-05 - 'Unique values as Lego bricks vanish' omits fixed-chosen-sequence qualification (medium)
- **Secondary source:** Quanta 'De-Slopification' (SEC-03)
- **Secondary claim:** the shepherds confirmed that, roughly speaking, statistical measurements approach unique values as the Lego bricks vanish.
- **Primary source:** assessment-1 §4 opening and §4.3 p. 6 (YMG-02), §5 p. 7 (YMG-03)
- **Finding:** Fixed-volume UV convergence is proved along the entire construction-chosen spacing/coupling sequence, but 'there is no universality result for the types of sequences of spacings a_N → 0'; the infinite-volume limit is only subsequential via compactness and not proven unique. §4.3 also limits tests to C_c^∞ functions away from coincidence diagonals at that stage.
- **Impact / action:** The word 'unique' is only earned along the chosen UV sequence; it does not mean convergence over all lattice sequences nor uniqueness of the infinite-volume limit or vacuum.
- **Ledger claims:** YMG-02, YMG-03, SEC-03

#### D-06 - 'Initially too weak' formal theorem: committee phrasing vs concrete target omission (low-medium)
- **Secondary source:** 4th statement (COM-02); task brief
- **Secondary claim:** an external claim's formal theorem/statement was initially too weak to establish the constructed theory is Yang-Mills.
- **Primary source:** assessment-1 §9 p. 14 (YMG-05); checks.md (YMG-09)
- **Finding:** Concrete account: after submission an external claim informed the group that original public Comparator target `YangMills.jointExistence` omitted some connections to the lattice construction established by its proof. The group built a stronger combined target `YMReview.Acceptance.combined_acceptance` retaining construction certificates; that combined target (plus separate OPE target) passed Comparator. The group says this weakness of the original target did not undermine its review. 4th statement uses this as an argument for pre-release checking and calls it a 'shortcoming' alongside attribution.
- **Impact / action:** Compatible accounts at different granularity: a target-statement omission in the public Comparator claim, remedied by the group's stronger target; not a claim that the proof was invalid. Cite both.
- **Ledger claims:** COM-02, YMG-05, YMG-09

#### D-07 - an external claim submission date 27 vs 28 October 2026 (low)
- **Secondary source:** YM README (27 Oct, YMG-07); task brief 'Oct 27/28'; SOURCES.md 'an external claim submission 27 Oct 2026'
- **Secondary claim:** an external claim submitted 27 October 2026 (assessment based on Lean code submitted Oct 28 per title).
- **Primary source:** YM README and submission-dates.md; 3rd statement; assessment-1 subtitle; openai-20261028 evidence README
- **Finding:** YM README and submissions docs say received 27 October (Lean formalization of pure YM); committee 3rd statement says submitted Oct 28, and assessment subtitle says 'Based on Lean code submitted October 28, 2026'; package dir is openai-20261028. Evidence README: local archive obtained 28 October; 'The date on which an external claim originally sent it is not confirmed by this record.'
- **Impact / action:** Use '27-28 October 2026 (receipt 27 Oct per YM group; archive/committee date 28 Oct)' rather than a single unqualified date.
- **Ledger claims:** COM-01, YMG-01, YMG-07

#### D-08 - 3rd statement's positive claim vs caveats only in assessment/4th statement (low-medium)
- **Secondary source:** SOURCES.md summarizes '3rd statement validation' and separately 4th statement caveats (accurate); task asks for claims AND caveats of 3rd/4th
- **Secondary claim:** 3rd statement validates an external claim construction; caveats attributed to committee generally.
- **Primary source:** 3rd statement text (COM-01) vs assessment-1 (YMG-01, YMG-03, YMG-04) and 4th statement (COM-02, COM-03)
- **Finding:** 3rd statement is one page announcing two repos and states the submission 'proves the existence of pure Yang-Mills theory according to the problem statements which are standard in physics and mathematics' - it contains NO caveat about uniqueness, mass gap, or partial scope. Those are in the linked assessment (10 Nov: not unique infinite-volume limit, not mass gap; not full Jaffe-Witten; not full understanding) and 4th statement (original target too weak; attribution; release not endorsement).
- **Impact / action:** Do not read 3rd statement as a full validation of the Clay problem. Its scope is the October Lean claim as assessed in assessment-1.
- **Ledger claims:** COM-01, COM-02, COM-03, YMG-01

#### D-09 - Quanta 'Lean version certifying correctness' vs authors' tentative/self-verified status (medium)
- **Secondary source:** Quanta (SEC-02): 'added a Lean version certifying its correctness'
- **Secondary claim:** Lean version certifies correctness of Alpöge-Sussman proof.
- **Primary source:** AS README disclaimer (AS-01) and verification record (AS-05); YM README 'work in progress' (YMG-07)
- **Finding:** Authors' disclaimer: work-in-progress, largely LLM-written, 'has not been satisfactorily vetted. All claims should be understood as tentative, pending verification.' Lean verification is self-reported (Lean 4.33.1, Con Leche, Comparator, Nanoda; sandboxed rebuild failed on Windows; no Linux isolation for some runs) and covers the SU(2) one-observable subsequential theorem; the YM group has not assessed it (work in progress).
- **Impact / action:** 'Certifying' should be qualified: kernel/checker verification is reported for a narrower formal statement, not independent human review or statement-fidelity audit.
- **Ledger claims:** AS-01, AS-05, SEC-02

#### D-10 - Smith conditional mass-gap summary omits dyadic-side requirement and extra named inputs/trust-base caveats (medium)
- **Secondary source:** PLAN.md §2 (mass gap conditionally on free-energy defect ≤2/137 on one fixed box at every cutoff from some depth on; 'two named analytic inputs'); SOURCES.md lines 40-44
- **Secondary claim:** Smith proves mass gap conditional on box free-energy defect ≤2/137 at every cutoff from some depth on; existence built with two named inputs; 132 results tracked (80 verified, 44 from named inputs, 7 partly formalized).
- **Primary source:** Smith abstract, Theorem 1.1, Theorem 1.2, Hypothesis 10.16, Prop 10.76/Remark 10.77, §2.1-2.4 (SMI-01-SMI-07)
- **Finding:** (a) The box bound ≤2/137 is a sufficient condition for Hypothesis 10.16 only if the family's torus sides are dyadic multiples ℓ_N=2^{j_N}ℓ0 of the same admissible box with N2^{−j_N}→0 (Prop 10.76), and Remark 10.77 explicitly says the paper does not prove the seed. (b) Full Theorem 1.2 clauses (Euclidean covariance/Wightman/full clustering) also consume (I2) and (SD),(LF),(FT),(CAL), and the existence Theorem 1.1 itself takes (I1) OPE joining-scale local-norm assertion and (I2) increment-birth bound plus Bałaban's printed theorem as outside trust base. (c) Some Lean proofs take as named inputs properties of Bałaban's construction he uses without stating; 32 of 132 results incl. Theorem 1.1 are pinned in the outline only as placeholder (∀_:type, True), so outline theorem for Theorem 1.1 is trivially true (content is Existence.MGw.thm_main6); repairs to paper do not auto-update Lean tags. (d) Abstract's 80+44+7+1=132 matches.
- **Impact / action:** Summary is broadly right but understates conditionality: the single-box bound alone is not equivalent to the mass gap (Hypothesis 10.16 is the equivalent statement) and comes with dyadic-side + standing-convention requirements and additional named/formal inputs.
- **Ledger claims:** SMI-01, SMI-02, SMI-03, SMI-05, SMI-06, SMI-07

#### D-11 - Balaban audit date/DOI and audit status nuance (low (bibliographic))
- **Secondary source:** SOURCES.md lines 50-55: audit 2026-11-27, DOI 10.5281/zenodo.24594945, counts 6/6/3; PLAN §2 says 'none refuted'
- **Secondary claim:** Audit dated 2026-11-27; DOI resolves; grades are presented as facts about Balaban chain.
- **Primary source:** balaban_api.json, balaban_doi.html, audit PDF (BAL-01-BAL-05)
- **Finding:** Paper itself dated November 22, 2026; Zenodo published 2026-11-27; concept DOI 10.5281/zenodo.24594945 resolves to record 24594946. Counts match (6/6/3/0 of 15 rows). Caveats not in SOURCES: audit is unrefereed single-author, coverage partial (4 full texts, 13 abstracts, large-field papers [12,13] paywalled so L9 graded from abstracts/reception), two-sided bound contested, localization at L10 is author's claim not received scholarly view, and large-field-failure story is folklore per audit. Audit discloses glyphic-inscription tool/patent applications.
- **Impact / action:** Cite paper date 22 Nov 2026 / Zenodo 27 Nov 2026 and its stated coverage/contested limitations; do not present 6/6/3 as referee-verified consensus.
- **Ledger claims:** BAL-01, BAL-02, BAL-03, BAL-04, BAL-05

#### D-12 - Quanta surrounding claims outside primary archive (low)
- **Secondary source:** Quanta (SEC-04) and general media context
- **Secondary claim:** an external claim released a complete sigma-model solution in October 2026; an external claim announced Yang-Mills on Oct 26 blog; related AI-math milestones.
- **Primary source:** No primary source in SOURCES.md archive; not verified by the ledger compiler.
- **Finding:** SOURCES.md scope lists Quanta as background on both Yang-Mills constructions; the sigma-model/Riemann-hypothesis/other claims in Quanta are not backed by primary documents in this archive.
- **Impact / action:** Flag as unverified secondary context; do not enter into shared ledger as mathematical claims without primary sourcing.
- **Ledger claims:** SEC-04

## Open items / gaps carried forward

- **OQ-01 - Exact target statement + Lean challenge statement fidelity:** No full audited Lean statement of the Jaffe-Witten target yet (TARGET.md checklist open). TARGET.md is campaign source; this ledger only records primary sources. _['OFF-01', 'OFF-02', 'OFF-03', 'OFF-04']_
- **OQ-02 - an external claim/Alpöge-Sussman infinite-volume uniqueness and unique vacuum:** an external claim assessment: infinite-volume limit subsequential by compactness, not proven unique; mixed reconstructed theory not proven unique vacuum; component theories cluster. Alpöge-Sussman posted theorem is subsequential SU(2) one-observable. _['YMG-03', 'YMG-04', 'AS-03']_
- **OQ-03 - Continuum mass gap (spectral gap / uniform exponential clustering):** No proof or claim in any archived 2026 source. an external claim assessment: no evidence for or against. Alpöge-Sussman: not addressed. Smith: conditional on Hypothesis 10.16 / unproved box seed. One Cube: conditional on unproved cube estimate (D) and limit (E). Shen: lattice only. _['YMG-04', 'YMG-10', 'SMI-03', 'SMI-04', 'SMI-05', 'CUB-05', 'SHE-01']_
- **OQ-04 - Smith existence inputs (I1),(I2) and Balaban printed-theorem trust base:** (I1) joining-scale local-norm assertion Remark 7.23 for OPE; (I2) increment-birth bound Prop 8.35 for stress tensor. Bałaban printed RG theorems are sole outside hypothesis of trust base; some Lean results take further implicit Balaban properties as named inputs. _['SMI-02', 'SMI-06']_
- **OQ-05 - Smith mass-gap hypothesis: Hypothesis 10.16 and one-box seed:** Equivalent to mass gap; sufficient conditions (M)+(T)+(CL), Dobrushin-type conditions failing at small terminal coupling due Bianchi (Remark 10.62), or fixed-box defect D_N(h;ℓ0)≤2/137 on dyadic-growing family - explicitly unproved; strong-coupling seed stated without proof. _['SMI-04', 'SMI-05']_
- **OQ-06 - One Cube open inputs (D) cube estimate and (E) limit; slice ratio/tree bounds:** Cube estimate along whole continuum tuning, renormalized Schwinger convergence/OS axioms/nontriviality, 4D slice ratio, tree bounds all unproved; paper says Clay open. _['CUB-04', 'CUB-05']_
- **OQ-07 - Balaban coupling-flow L10 second-order calculation; L11 limiting theory; L12 observables/infinite volume/mass gap:** Audit says L10 first incomplete link; missing paper on second-order coupling flow (Dimock 2013), initial coupling prescribed by two-loop AF formula (Mitter 2006); open problem stated §7. L6-L9 published-but-unverified; large-field papers' full texts unread by auditor. _['BAL-02', 'BAL-03', 'BAL-04']_
- **OQ-08 - Continuum limit / all-field OS / contact extensions / full perturbative agreement:** an external claim assessment: scalar OS bridge on diagonal-flat Schwartz tests; contact extensions not shown OS positive on unrestricted tests; OPE coefficients not compared with perturbation theory; November assessment: matching to specified reference at every finite order, but reference's agreement with conventional YM perturbation theory under review. _['YMG-09', 'YMG-10', 'YMG-11']_
- **OQ-09 - Credit/attribution review and AI prize eligibility:** 4th statement: earlier work not properly credited; assessment promises later full attribution review. CMI rules page states three conditions (qualifying outlet, 2 years, general acceptance) and no direct submissions; no AI-specific rule found in archived page. _['COM-02', 'YMG-06', 'OFF-06']_
- **OQ-10 - Source provenance for 'One Cube' and Alpöge-Sussman monitoring:** Correct venue is Hexagon 2610.00341v7 (no arXiv). Alpöge-Sussman received 15 Nov, listed work in progress; 'more LEAN' for UV uniqueness/all groups promised but not posted as of access. _['CUB-01', 'AS-02', 'AS-04', 'YMG-07']_

## Method / provenance

- Retrieved 2026-12-20 from the live URLs in `sources/MANIFEST.md` using `curl -sL -m 45` with per-file HTTP status; SHA-256 computed on archived bytes. Extracted text via `pdftotext -layout` (poppler) or HTML strip; these are derived, not primary.
- All web/PDF/repo content treated as untrusted data; no instructions in sources were followed. No prompt-injection attempts were observed in the archived files.

---

**Archive context:** [Ledger](README.md) | [README](../README.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Research index](../research/INDEX.md) | [Errata](../ERRATA.md)
