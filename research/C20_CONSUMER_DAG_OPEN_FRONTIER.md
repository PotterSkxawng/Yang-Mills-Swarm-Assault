# Consumer Dependency Graph for Yang-Mills Existence and Mass Gap: Exact Constants, Open Frontiers and Killed Routes

## Summary

- **Claims and labels:** `PROVED` (finite consumer-graph certificate); exact model/testbed/abstract/local results are cited only in their true scope; actual 4D SU(2) Wilson existence, continuum limit, mass gap and the Clay problem remain **`OPEN`**.
- **Core result:** The accepted Yang-Mills corpus maps to an acyclic, scope-typed AND-OR proof graph with 40 accepted nodes and 28 named open leaves. Every accepted node is disconnected from the Clay root when the open leaves are removed. The minimum proof frontier has **size 4**; exactly **7** inclusion-minimal frontiers attain it, and every frontier contains the two statement-fidelity obligations: all compact simple gauge groups and the OS/Wightman field/stress/OPE/AF reconstruction package.
- **Killed routes:** 20 shortcut routes are explicitly killed or conditioned, including Wilson-only single-link real-space RG closure, trace-only transfer bootstrap, finite loop moments, 2D RG closure, single-plaquette heat-bath gap, `S1_5` equivalence, four gap-quantifier errors, factor-7 flux gap, `E <=> mass gap`, unconditional improved H2 gap constant, cross-wall shortcuts, universal reflection-positive/coarse-law boundary layers, unconditional ultraviolet-wing no-go, finite-support Borel cancellation, strong-coupling-to-crossover, full-B4 symmetry for E1, and the displayed CB1/`g` monotonicity errors.
- **Checks:** companion `consumer_dag.py` is pure Python 3 standard library, deterministic, reads no files, uses no network: **PASS=47 FAIL=0 TOTAL=47**.
- **One-line public summary:** A machine-checked consumer graph over the accepted Yang-Mills corpus names all 28 missing hypotheses, proves a minimum proof frontier of size four, and lists 20 killed shortcut routes with exact constants while actual 4D SU(2) Wilson existence and mass gap remain open.

## 1. Exact constant ledger (rechecked in 47 checks)

- Spectral thresholds: `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `a_*=log(1/delta)=9.010852311502157`; `D_*=2/137=0.0145985401459854`; `C_*=1708/25=68.32`; `q_max=3416/3425`; `log(3425/3416)=0.002631195`; `delta_10^max=(25/1708)(3416/3425)^1024=9.8926626483e-4`; `delta_11^max=6.68612e-5`.
- Single-cubic-torus equivalence: sharp `Phi_*(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)` has root `x_*=0.0027115718183` of `Phi_*=2/137`, `s_*=e^{x_*}-1=0.0027152514543`, `Phi_*(1/8192)=2.79425235e-5<2/137` (margin 522.45x), rational seed `x_0=13/5000` gives exact `Phi_*(x_0)=0.0133898425346` and rational upper certificate `0.014300116441<2/137`. The older coarse bound `Phi_old(x)=2 sum 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` has `Phi_old(1/8192)=2.3014910e-4<2/137` (margin 63.43x) and root `x_crit_old=9.544279e-4`; both bounds are valid and must not be mixed.
- Pinning and terminal algebra: `u0=32/63`; `u0^(15/2)/64=9.713835e-5<1/8192`; `eps_c=log(1+delta^2)=1.4902980201734589e-8`; `x_M=1.2204796621382701e-4` with `g(x_M)=1/4097` and margin `1/8192-x_M=2.2346286173e-8`; `g(X)=2X-log(1+(e^X-1)^2)`; `g'(u)=2(2-e^u)/(1+(e^u-1)^2)` is positive only on `[0,ln 2]` and `g'(1)=-0.3634576607`; `2c=1/4096>1/4097` with exact difference `1/16781312`.
- FVC/flux: `eta_*=e^{1/2055}-1=4.86736e-4`; `C_opt=1/eta_*=2054.50004`; `s5=eta_*^(1/32)=0.787912395`; `q_*=f^{-1}(1/548)=9.13242517134e-4`, `f(t)=2log(1+t)-log(1+t^2)`; generic flux log `log(1/q_*)=6.998509`, orbit-3 `8.097121`, sevenfold `8.944419`.
- Block-resampling constants: `varpi=min(1/2,1/C_A)/Gamma`; baseline gap `m_*=16 varpi/(625e^2 ell)`; improved `m_*^imp=varpi/(16e^2 ell)` only if `n_k->infty`; ratio `625/256=2.44140625`, `m_*/m_*^imp=256/625=0.4096`; `(2+1/2)^4=625/16`; coherence leakage `kappa<=alpha R_coh/n'^4`; tiled dense-cover coefficient `c_2^tile(n)=(n+1)/(32n^2(n+2))` gives `3/512` at n=2, `1/360` at n=3, leading `1/(32n^2)`.
- Model/counterexample constants: trace pair spectra `{0,3,5,6}` vs `{1,2,4,7}` with traces 14,14; second powers 70,70; third powers 368 vs 416; gaps `log(6/5)=0.182322` vs `log(7/4)=0.559616`; loop moments `11/2, 65/4, 389/8`, `W_6` difference `+1/2`; B4 order 384, `T1(1/7)=15/49`, `T2(1/7)=15/64`; `c_G=11/(3pi^2)=0.3715110067`, `c_*=17/(3pi^4)=0.0581738994`, `3pi^2/11=2.6917102912`, `B_L/A_L=17/(11pi^2)=0.1565872838`, ultraviolet-wing slope `1-(3/2)ln2 c_G=0.61373`; rational scaling family `N log((2N+1)/(2N-1)) in (1, 2N/(2N-1)] -> 1`.

## 2. Dependency graph and open-frontier theorem

**Nodes:** 40 accepted closed nodes (exact kernels, exact model/testbed counterexamples, local finite-torus theorem, audit/reproducibility results), 28 open leaves, and derived AND-OR consumer nodes.

**Main rules:**
- `E_STATEMENT` has three alternative sufficient rules: direct `E/FVC/B_*` datum; continuum spectral convergence to pinned `(B_tun)`; quantitative instanton-tail trace plus FVC criterion.
- `W1_GAP`: `E` plus the Smith dyadic gap/thermal/OS chain gives a uniform transfer gap `m >= l0^-1 log(3425/3416)`.
- `W385_GAP`: volume-uniform rescaled transfer gap `(UG-W)` plus existence/OS limit `(E-OS)` gives a mass gap via the abstract cutoff-scaling theorem.
- `H2_DIAG` has three alternatives: direct split inequality; Route A `(X_avg)+(BL)+(BP_f)`; Route B SDPI `M1+M2`.
- `W2_GAP`: `(H1)+(H2)_diag`, separate Def.-44 diagonal limit/nontriviality/AC regularity, and the repaired consumer theorem give the baseline gap `m_*` (or `m_*^imp` if `n_k->infty`).
- `MASS_GAP` is reached by any of `W1_GAP`, `W2_GAP`, `W385_GAP`.
- `SMITH_UV_CHAIN` requires the full constructive existence stack (E, literal L10 or O4c, Balaban inputs, terminal landing, volume barrier, pinning, I1, I2, uniform OPE and terminal algebra).
- `EXISTENCE_AXIOMS` is reached by the constructive chain, by `(E-OS)`, or by independently verifying the external existence-only package.
- `CLAY_ROOT` additionally requires field/stress/OPE/AF/E1/E4/Wightman reconstruction and the every-compact-simple-group quantifier.

**Certificate:** DP over AND-OR frontiers plus exhaustive subset check over all subsets of up to four open leaves proves:
- root is not provable with none of the 28 leaves;
- every minimal frontier is sufficient and inclusion-minimal;
- no frontier of size <=3 exists;
- minimum size = 4, with exactly 7 minimum frontiers.

**Seven minimum frontiers (all include the two mandatory obligations `O-OS_FIELDS`, `O-G_GENERAL`):**
1. `O-W1_E` (direct E/FVC/B_* datum) + `O-EOS` + `O-OS_FIELDS` + `O-G_GENERAL`;
2. `O-W1_E` + `O-EXT_VERIFY` + `O-OS_FIELDS` + `O-G_GENERAL`;
3. `O-W2_P` (continuum spectral convergence) + `O-EOS` + `O-OS_FIELDS` + `O-G_GENERAL`;
4. `O-W2_P` + `O-EXT_VERIFY` + `O-OS_FIELDS` + `O-G_GENERAL`;
5. `O-W3_IT` (quantitative IT/gluing) + `O-EOS` + `O-OS_FIELDS` + `O-G_GENERAL`;
6. `O-W3_IT` + `O-EXT_VERIFY` + `O-OS_FIELDS` + `O-G_GENERAL`;
7. `O-UGW` (volume-uniform rescaled transfer gap) + `O-EOS` + `O-OS_FIELDS` + `O-G_GENERAL`.

**All 17 inclusion-minimal frontiers by size:** size 4: 7 above; size 5: 2 (direct split inequality plus separate Def.-44 limit, with either existence route); size 6: 2 (SDPI M1+M2 plus Def.-44, with either existence route); size 7: 4 (Def.-44 plus either Route A or the R_coh/alpha refinement, plus either existence route); size 10: 2 (full constructive existence chains through literal L10 or O4c).

**Mandatory obligations:** every frontier contains `O-OS_FIELDS` (renormalized gauge-invariant curvature-polynomial fields, stress tensor, asymptotic-freedom/OPE short-distance law, E1 O(4) covariance, E4 clustering, Wightman reconstruction/nontriviality) and `O-G_GENERAL` (every compact simple gauge group). Proving a spectral gap bound alone cannot close the Clay statement.

**28 open leaves:**
- Principal spectral wall: E/FVC/B_* datum; continuum spectral convergence `(P)/(FV-LIM)/(CTL)_s`; quantitative instanton-tail/twisted gluing.
- Constructive transfer-gap route: volume-uniform rescaled transfer gap `(UG-W)`; existence/OS limit `(E-OS)`.
- Block-resampling wall: split inequality `(H2)_diag`; Route A boundary-layer norm `(BL)`, weak-coupling `(BP_f)`, averaged leakage `(X_avg)`; Route B SDPI `M1`, `M2`, coherence `R_coh<=C n'^2`, uniform `alpha`; separate Def.-44 limit/nontriviality/AC regularity; conditional ultraviolet-wing covariance `(GC*)`.
- Constructive existence stack: pinning, literal L10, `O4c`/`LOC2_T`, `(I1)`, `(I2)`, Balaban quoted inputs, volume-barrier residual, terminal landing `(CB0)/(CB1-psi)`, strong-coupling `(G2-rest)`, Borel `t=2` all-spin cancellation.
- Statement fidelity: OS/Wightman fields/stress/OPE/AF/E1/E4; every compact simple group; independent verification of the external existence-only package (which has no mass gap and no unique infinite volume).

## 3. Accepted results mapped to the graph

- **Kernels feeding the graph:** exact Smith-Wilson identity and Wilson reflection-positive PSTS structure; E-to-dyadic-gap/thermal chain; `E <=> B_*(x)` single-cubic-torus equivalence for `x in [delta_10^max,x_*]`; pinned `(B_tun) <=> E` with `u0^(15/2)/64<1/8192` and both valid MAC bounds; FVC exact criterion, `S1_5` strictly stronger counterexample and flux-gap correction; terminal positive-transfer algebra and repaired CB1; uniform OPE channel algebra; repaired Theorem A'/B2 baseline/improved gap constants; H1 `BP(n0,1/2)` quote on diagonal tori; Route A and SDPI Gram algebra; exact abstract cutoff-scaling gap theorem `(UG-W)+(E-OS)=>gap`; exact finite-torus four-dimensional SU(2) Wilson single-link decimation no-go (six incident plaquettes, fifteen six-link loops, coefficient `beta^2/8`).
- **Model/testbed results (isolated, no proof edge to Clay):** trace-only transfer bootstrap non-identifiability; 2D SU(2) exact-RG non-closure (`-x^4/24`, `-x^6/72`); finite loop-moment spurious positive measure (`W_6` difference `+1/2`); single-plaquette central heat-bath gap (`0.566872573278` at x=1); trace and moment minimality theorems with dimension erratum; toron/compression/principal-limit/twist/tail/polymer/Borel/coherence/fibre/sector/compression/Gaussian-barrier exact results; audit and clean-rerun certificates.
- **Statement-fidelity audit results:** full 384-element B4 counterexample to symmetry-derived E1; factor-7 flux gap withdrawn; `S1_5` retired as equivalent target; `E` not equivalent to mass gap; improved H2 constant only under `n_k->infty`; displayed CB1 false below `eps_c`; `g` monotone only to `ln 2`; trace-bootstrap dimension is `2^K` not `2^(K+1)`.

## 4. Twenty killed routes

1. Wilson-only single-link 4D RG closure: actual finite-torus local no-go, six plaquettes, fifteen six-link loops, coefficient `beta^2/8`.
2. Trace-only transfer bootstrap determines gap: 4x4 positive pair, same first two traces, third powers 368 vs 416, different gaps.
3. Finite loop moments determine next loop: atomic measure matches first five moments, differs at sixth by `+1/2`; minimal atoms `ceil((N+1)/2)`.
4. 2D exact RG closes on Wilson form: mismatch `-x^4/24` and `-x^6/72`; 4D local lift is the finite-torus no-go.
5. Single-plaquette heat-bath gap gives volume gap: global central walk only.
6. `S1_5` is weakest/equivalent: strictly stronger; `D=0.01459676<2/137` while trace ratio `1.957>1`.
7. Finite-box gap gives volume-uniform gap: massless scalar `Delta_s=pi/s` has infimum zero.
8. Uniform lattice-unit gap is the target: 2x2 stochastic family with `gamma=log 2` gives correlations `2^{-N tau}->0` (ultralocal).
9. Fixed-beta strong-coupling gap promotes to principal tuning: fixed coupling `0.001836866` versus tuning `>=2.4e8`.
10. One-box trace bound gives volume-uniform gap: only finite-box `E1>=a_*/s`, decaying in box scale.
11. Universal factor-7 flux gap: generic `6.998509`; orbit-3 `8.097121`; sevenfold `8.944419`.
12. `E` or `B_*` equivalent to mass gap: only finite-volume equivalence proved.
13. Improved H2 gap constant unconditionally: overstates by `625/256=2.44140625`.
14. Cross-wall shortcuts: constrained pure-link Z2 and U(1) Villain separations; extended-label model `BP_loc+(H2)+RP+gap` does not imply `E`.
15. Universal reflection-positive/coarse-law boundary layer: explicit Gaussian counterexamples with `||sum D_x||~c n'^4` and full-L2 aspect growth.
16. Unconditional ultraviolet-wing `(H2)_diag` no-go: only conditional on open `(GC*)`; averaged winding-loop witness impossible.
17. Finite-support Borel cancels `t=2`: `t=2<c_*=2.6917102912` persists; all-spin sum nonuniform.
18. Strong-coupling window reaches crossover/tuning: endpoints `<=~0.3637` conditional versus `beta_N>=2.4258e8`.
19. Full-B4 symmetry gives E1/E4: explicit `C_m=e^{-m||x-y||_1}` satisfies B4 order 384, gap and E4, fails E1 at rational rotation `(3/5,4/5)`.
20. Displayed CB1 X-form and `g` monotone on `[0,1]`: CB1 false for `0<=eps*<eps_c`; `g` increasing only on `[0,ln 2]`, `g'(1)=-0.3634577`.

## 5. Reproduction and scope

```
python3 consumer_dag.py
# SUMMARY PASS=47 FAIL=0 TOTAL=47
```

Pure Python 3 standard library, deterministic, reads no files, no network, no third-party imports. Actual 4D SU(2) Wilson existence, continuum limit, mass gap and the Clay problem remain **`OPEN`**; no finite-model, 2D, single-plaquette, local finite-torus, abstract or conditional result is a Clay proof. Companion files: `consumer_dag_open_frontier.py` and `consumer_dag_open_frontier_output.txt`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
