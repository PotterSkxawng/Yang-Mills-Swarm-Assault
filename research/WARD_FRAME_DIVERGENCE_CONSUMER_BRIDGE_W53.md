# The frame-list Ward identity: exact divergence form, scalar increment-bound premise audit, and consumer position

**Scope.** Exact source-locked statement and test-function divergence identity for the frame-list Ward hypothesis in four-dimensional SU(2) Wilson theory; a premise audit against the scalar increment-birth bound; exact finite consumer-graph enumeration, rational constants, and a finite-representation contact computation. No actual-Wilson continuum theorem or counterexample is proved; every actual-Wilson input remains open.

## 1. Statement and exact test-function identity

Let `S_n` be the continuum Schwinger distributions of the scalar curvature density `S` and its derivatives, the 21-component curvature frame `J_C`, the stress tensor `T`, and their derivatives. Write `E_n=(R^4)^n`, `Delta_n = union_{i<j}{x_i=x_j}`, `D_n = E_n minus Delta_n`. Let `K: so(4) -> End(F)` be the `B_4`-equivariant frame contact with `K(F_0)=0` and `K(V_19) subset V_19` (`F=Sym^2 Lambda^2 R^4`, `dim F=21`, `F_0=span{s,omega}`, `dim F_0=2`, `dim V_19=19`), put `K^{(n)}(X)=sum_i K(X)_{[i]}`, and let `Q_i(chi,f)` be the admissible local higher-jet contacts: finite sums of `N(Sym grad chi(x_i))_{[i]}(d^gamma f)` with `N: Sym^2 R^4 -> End V` linear, and `(d^beta chi_nu)(x_i) M_{[i]}(d^gamma f)` with `|beta|>=2` and `M in End V`.

The frame-list Ward identity `(W_{K,Q})` holds on lists of length `n` iff for every `chi in C_c^infty(R^4;R^4)` and every `f in C_c^infty(D_n; V^{tensor n} tensor C)`:
```
sum_{mu,nu} S_{1+n}( T_{mu nu}(y) (d_{y,mu} chi_nu)(y) tensor f(x) )
  = - sum_{i=1}^n S_n( d_{x_i,nu}( chi_nu(x_i) f(x) ) )
    + sum_{i=1}^n S_n( K(Skew grad chi(x_i))_{[i]} f )
    + sum_{i=1}^n S_n( Q_i(chi,f) ),
```
with `Skew grad chi = (grad chi - grad chi^T)/2` and `T_{mu nu}=x A_{mu nu}+y delta_{mu nu} A_{mu mu}+z delta_{mu nu} S`. Integrating the stress-tensor derivative by parts gives the distributional divergence identity on `E_{n+1}`:
```
d_{x_0,mu} S^T_{1+n}( T_{mu nu}(x_0) tensor Phi_1(x_1)...Phi_n(x_n) )
  + sum_i delta^{(4)}(x_0-x_i) d_{x_i,nu} S_n(Phi_1,...,Phi_n)
  + C^{K,Q}_nu(x_0;x_1,...,x_n) = 0,
```
where the contact distribution is defined by
`C^{K,Q}_nu(f)[chi_nu] = sum_i S_n(K(Skew grad chi(x_i))_{[i]} f) + sum_i S_n(Q_i(chi,f))`.

Immediate specializations:
- **Separated probe.** If the support of `chi` is disjoint from all insertion projections, every contact term vanishes and `d_{x_i}[chi(x_i)f]=0`, so the identity reduces to `d_mu T_{mu nu}=0` away from insertions.
- **Flux probe.** If `grad chi=0` near all insertion projections, then `K,Q=0` and the identity reads `S_{1+n}(T_{mu nu} d_mu chi_nu tensor f) = - sum_i chi_nu(x_i) S_n(d_{x_i,nu} f)`, the translation of insertions; for profiles equal to 0 or 1 near insertions the sum runs over insertions where it is 1.
- **Vacuum `n=0`.** `S_1(T_{mu nu} d_mu chi_nu)=0` for all `chi`; translation invariance then leaves a constant real symmetric matrix `t` times Lebesgue measure.
- **Contact decomposition.** `(grad chi)^T = Sym grad chi - Skew grad chi`; an arbitrary contact evaluated on the transpose splits into `K(Skew grad chi)` plus a symmetric first-order term absorbed in `Q`, with `K=-Kcal|_{so(4)}`. No collapse to a pure conservation law is valid: the orbital term and the frame contact `K|_{V_19}` survive for general tests.

All algebraic steps were checked in exact rational arithmetic: the Leibniz rule `div(chi f)=(div chi)f+chi.grad f`; the transpose/Skew decomposition; the contact sign; compactly supported integration by parts `int T_{mu nu} d_mu chi_nu = -int (d_mu T_{mu nu}) chi_nu` with a nonzero exact test value; the `n=0` constant-matrix vanishing; and the separated/flux jet reductions.

## 2. Premise audit against the scalar increment-birth bound

The printed increment-birth bound `(IB)` is
`|Cov_{mu_a}(F_pi,D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_infty`, `0<=j<N`,
for probes of scalar-sector lists only; the stress-tensor Ward theorem is likewise stated only on scalar-sector probes. Scalar marks are required to be `B_4`-scalars, whereas frame components in `V_19` transform in nontrivial `B_4` irreps.

Premise ledger for the frame-list identity, with none supplied by the scalar bound:
1. Existence, temperedness, tensor laws, and diagonal extension of mixed one-stress plus one-frame-plus-scalars Schwinger distributions on `D_n`.
2. Construction of the symmetric stress tensor `T=xA+y delta D+z delta S` with probe-independent calibrated coefficients, on frame probes.
3. Translation invariance and `B_4` covariance on the enlarged lists.
4. The scalar-sector Ward identity on scalar-sector probes (the only scalar output; a different identity that neither quantifies over nor constrains one-frame-plus-scalars lists).
5. The frame-probe increment-birth bound `(IB)_1`: the same inequality for a one-frame-plus-`S` probe `F_pi`.
6. The two-frame square/high-pair bound `(HP)_1`, since `E F_pi^2` for a one-frame probe is a two-frame moment at arbitrary/coincident support; separated and reflected two-frame moments are covered, but the two-frame source condition is a separate leaf.
7. The non-scalar marked-source birth extension `(BIRTH)_1`, because the multi-scale births lemma is formulated for scalar marked sources.
8. The frame-transport condition `(FT1)_1`, equivalent for the proof to `(IB)_1+(HP)_1+(BIRTH)_1`, with probe-independent equivariant transport maps and a Schwartz-seminorm remainder.
9. Frame contact-limit identification `(FT2)_1` and the index contact `K|_{V_19}` in the ten-dimensional contact space `Hom_{B4}(Lambda^2,End V_19)`.
10. Source conditions `(SD)_1/(SD)_2` on one-frame and two-frame lists; only separated/reflected cases are verified unconditionally.
11. Calibration and large-field bounds on one-frame probes.
12. The coincident stress/frame distributional pairing across the diagonal.
13. Allowed local `Q_i` and the transpose/contact decomposition.
14. The annular condition on one-frame lists (separate leaf).
15. Uniformity in cutoff/volume/member and the residual-OPE bound `sigma<2`.
16. The exact finite-lattice Ward identity `mu_a(R_chi F)=mu_a(F R_chi S_a)`, `mu_a(R_chi S_a)=0` for every polynomial `F` including frame and Ward words (unconditional, finite lattice only).
17. The actual-Wilson SU(2) realization along the common extraction.

**Conclusion.** The scalar increment-birth bound supplies 0 of these 17 premises. The only I2-dependent output is the scalar-sector Ward identity. The minimal missing continuum package for the frame-list identity is `(FT1)_1 = (IB)_1+(HP)_1+(BIRTH)_1` plus `(FT2)_1` frame-contact limits and the coincident stress/frame pairing, with the annular condition as a separate leaf. An independent literal-contact/Taylor-Ward-word route reduces the analytic core instead to a residual-frame OPE/subtraction bound `ROPE-SUB-FRAME` (`sigma<2`), which also does not follow from the scalar increment bound; adding any of the ten frame-contact parameters changes the frame Ward residual while leaving every scalar-sector datum and every `(IB)`-shaped covariance unchanged.

**Precision on `Q` and on the two contact conventions.** Smith's printed hypothesis is `(W_{K,Q})` with general admissible local higher-jet contacts `Q` allowed. The campaign target used for the derived Ward identity is the strengthened form with `Q=0`; `Q=0` is therefore not the literal printed hypothesis, and a proof that needs nonzero `Q` must say so. The annular condition is a separate leaf, not part of the Ward hypothesis. Two contact conventions appear in the source: the Euclidean-covariance definition writes `K(Skew grad chi)` with `K=-Kcal|_{so(4)}` and `(grad chi)^T = Sym grad chi - Skew grad chi`, while the stress-tensor section writes `K(grad chi)` and absorbs the symmetric first-order part into `Q`; quotations mixing them must record the conversion.

**Model-scope status.** Finite and Gaussian model-scope witnesses to non-implication of the frame-list Ward identity from scalar-sector data are recorded only at their model scope. The structural Gaussian witness with a stress tensor in the frame span remains conditional on an unverified contact-class hypothesis for derivative fields, and a recent model certificate reported a failed stress-span check and a broken contact-class/interface certificate; it is therefore downgraded and not counted as a full printed-hypothesis counterexample. Another finite-dimensional witness satisfies only a truncated instance of the increment-birth inequality on scalar probes, not the full refining-trajectory marked-law bound, and lacks the printed stress and reflection-positivity clauses. No witness meets the full printed or actual-Wilson kill condition.

## 3. Consumer position

- **Accepted dependency graph.** The frame-list Ward hypothesis forward-reaches exactly the frame covariance node `E1_FRAME` and the all-field Wightman node `WIGHTMAN_ALL`. Cutting it underives exactly those two nodes; every scalar, Smith-E, mass-gap, `(H2)`, `H1`, `BP_loc`, Wall-II, and OPE node remains derivable. It has no forward edge to Smith `E`, the numerical mass gap, `(H2)_diag`, `H1`, or `BP_loc`.
- **Existence bundle.** The coarse all-field existence/Clay bundle has eight open leaves `{Balaban B1-B6 package, Remark-4.7 coupling reading, scalar increment-birth bound, finite-box clustering seed, two-frame source condition, frame-list Ward hypothesis, frame annular condition, sharp-time condition}`, with the frame-list Ward hypothesis a singleton cut; the all-groups lift adds a ninth leaf. The statement-locked refinement has eleven open leaves `{four Balaban reading inputs (B5, B6, Smith 4.5, Smith 5-11), Remark-4.7 coupling reading, terminal clustering hypothesis, scalar increment-birth bound, two-frame source condition, frame-list Ward hypothesis, frame annular condition, sharp-time condition}` and eleven singleton cuts (twelve with the all-groups lift; fourteen after replacing the increment-birth bound by the four-root refinement: extended joining-scale OPE, extended operator product expansion, subtraction, and floor). The exact Wightman frontier node is terminal clustering (equivalent to a spectral gap), while the finite-box seed implies it only one way. The gap target keeps seven bundles and thirty minimal cuts with the coarse block-variable bound open (eighteen with that bound supplied on the quoted range).
- **Printed scalar path.** The printed main existence and mass-gap theorems do not use frame covariance: their bundle is `{Balaban B1-B6 package, Remark-4.7 coupling reading, finite-box clustering seed, scalar increment-birth bound}` (existence alone `{Balaban B1-B6 package, Remark-4.7 coupling reading}`). The eight-/eleven-leaf bundles are for the stronger all-field Wightman target; the frame-list Ward hypothesis is not load-bearing for the printed scalar path.
- **All-field refinements and quantifier layers.** The Euclidean-covariance theorem has two layers. Layer (a) assumes the two-frame source condition and the Ward and annular conditions on lists of one normalized-frame insertion plus copies of the scalar curvature density, and concludes covariance for one normalized-frame insertion plus scalar-sector fields with null space `N` equal to `0` or `W` and normalization identity on `N`. Layer (b), for `N=0` all-frame-list and derivative covariance, additionally assumes the Ward identity and annular condition on all lists of frame fields and copies of the scalar with `D_n=E_n minus Delta_n`. Full-dictionary covariance further factors as a derivative-field extension and a contact extension across spatial coincidences. Binding names distinguish scalar/frame Wightman targets by contact-extension and sharp-time-operator leaves (10/24, 11/25, 12/26 leaves/cuts), and the 11/25 and 12/26 derivative/full-dictionary variants. The frame-list Ward hypothesis remains a cut for all these variants because each contains the one-frame covariance layer; the extra leaves are not credited to it. A codimension-3 contact-normalization condition is a consequence on the normalized branch, not an independent hypothesis and not a substitute for the Ward identity.

## 4. Exact constants and contact representation

- **Wall-I (independent of the frame-list Ward identity).** `C_*=1708/25`, `s_*=2/137`, `q=3416/3425`, `1-q=9/3425`, `3/274+1/274=2/137`, `26311/10^7 < log(3425/3416) < 26312/10^7`, gap `>= ell0^{-1} log(3425/3416)`; optimal envelope gap `>93/(20000 ell0)` with `1-q_opt>463/100000`; fallback `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125>23/5000`, gap `>23/(5000 ell0)`; dyadic erratum `delta10^max=25/1708*(3416/3425)^1024=9.8926626483e-4 > 1/8192 > delta11^max=6.6861213784e-5`. UV feasibility: `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/10)=21/100`, `R1(1/100)=201/10000`; witness `D' gamma^2=45/686` feasible at `1/7,1/10` and failing at `1/100`; maximum `gamma^2=10/49`.
- **Wall-II (independent).** `varpi=min(1/2,1/C_A)/Gamma <= 1/2` (equality iff `C_A<=2, Gamma=1`); `m_*=16 varpi/(625 e^2 ell) <= 8/(625 e^2 ell) in (0.0017322,0.0017323)/ell`; `m_*^imp=varpi/(16 e^2 ell) <= 1/(32 e^2 ell) in (0.0042292,0.0042293)/ell`; ratio `625/256`; `q_n=(2+1/n)^4`, `q_2=625/16`, `q_1=81`.
- **Frame contact representation.** Over the 384 signed permutations, `dim(F,F_0,A,W,V_19)=(21,2,9,10,19)`, `dim End_{B4}(V_19)=5`, `dim Hom_{B4}(Lambda^2,F)=0`, `dim Hom_{B4}(Lambda^2,End V_19)=10=3+5+1+1`; contact branch dims `(3,6,7,10)` and codims `(7,4,3,0)`, actual branches `N=0` (codim 7) and normalized `N=W` (codim 3). No numerical constant attaches to the frame-list Ward hypothesis itself; it is a distributional identity with allowed local contacts.
- **Relaxed-class extrema are not Wilson bounds.** At `beta=1,L=1`, `c=1/8192`, `delta=e^c-1=1.2207776...e-4`, and the class infima satisfy `A_2/delta~0.14033<1`, `A_3/delta~5.346e-5`; these concern the relaxed class `mI<=K<=MI`, not the actual Wilson multiplication operator, and do not yield an actual-Wilson bound.

## 5. Verification and scope

A deterministic pure-standard-library exact-arithmetic checker verifies the source locators and frozen statement row, the divergence/IBP algebra, the 17-premise audit, the 61-node graph frontiers and cut, the corrected frame-covariance cuts, the coarse and statement-locked bundle/cut tables, the exact constants and interval enclosures, the independent 384-element `B_4` representation computation, and twelve corruption controls. All finite-graph, rational, representation, and finite-lattice statements are labelled at their finite scope only. The frame-list Ward identity for actual four-dimensional SU(2) Wilson, the two-frame source condition, the annular condition, the derivative/contact extensions, the sharp-time fields, Smith `E`, the mass gap, `(H2)`, `H1`, `BP_loc`, existence, UV-OS, and the Clay problem remain open; no toy, finite, or conditional result is promoted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
