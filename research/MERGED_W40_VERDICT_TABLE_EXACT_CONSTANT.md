# Merged Four-Dimensional SU(2) Wilson Verdict Table and Shortest Actual-Wilson Proof Chain

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Merged verdict table covering all 24 campaign ledgers and all 192 load-bearing items, with exact labels, constants, open leaves, filed-report index, and inherited errata | `PROVED` (certified extraction; corpus synthesis, not a new 4D theorem) | 184 claim rows carry exact contract labels; 8 synthesis/governance work-package rows marked `MOVED (snapshot)` are reported `UNLABELLED` (no invented mathematical label); 216 filed reports and 471 claims indexed; 162 items named by >=1 filed report; 112 still launch-seed `OPEN`; 80 Chief-updated non-`OPEN` | `verdicts.json`, `VERDICT_TABLE.md`, `merge_verdicts.py`, `CHECK_LOG.txt` |
| Exact-constant audit of inherited and new-wave headline constants | `PROVED` (certified computation) | 48/48 constant checks PASS; total 64/64 checks PASS, 0 FAIL; exact `Fraction` arithmetic, 60-digit `Decimal`, and source-literal line-locks | `CHECK_LOG.txt`, `VERDICT_TABLE.md` §4 |
| Shortest complete from-scratch constructive chain: finite-torus Wilson measure/reflection positivity, simple box gap, physical energies `E_j=-N log r_j`, exponential clustering, Laplace-gap lemma, OS reconstruction | `PROVED` steps; final mass-gap step `PROVED-CONDITIONAL` | abstract reflection-positive lattice/OS chain; not an actual-Wilson estimate at the two open walls | `PROOF_CHAIN.md` §2 |
| Precise failing lemma `(UG-W)`: along principal tuning `a_N=1/N`, volume- and cutoff-uniform rescaled Wilson transfer gap `-N log(lambda_1/lambda_0)>=c>0` for all large `N` and box scales `s` | `OPEN` | actual 4D SU(2) Wilson lattice gauge theory | `PROOF_CHAIN.md` §2 |
| Separate existence-side wall `(E-OS)`: tightness/subsequential continuum thermodynamic limit and OS reconstruction | `OPEN` | actual 4D SU(2) Wilson continuum existence | `PROOF_CHAIN.md` §2 |
| Tuned-box consumer chain `X_T<=c <=> theta_T<=delta <=> q_T-log M_eff>=a_*`, `Phi_*(c)<2/137` -> Smith `E` gap `>=log(3425/3416)/ell_0` | `PROVED` algebra; consumer `PROVED-CONDITIONAL` | conditional on actual-Wilson `(B_tun)`/`X_N(s)<=1/8192` at one pinned moving tuned box and exact side/floor inputs | `PROOF_CHAIN.md` §3 |
| Actual-Wilson fixed `beta=1`, `(1,1,1)`, `T=1` slice ceiling `X_1 >= log(1+e^{-6}(Q-1)) > 0.002811964 = 23.0356c > c` | `PROVED` | actual 4D SU(2) Wilson, fixed one-site slice, every cutoff and full trace-class space only; not a moving-box `(B_tun)` result | `PROOF_CHAIN.md` §3 |
| Moving principal tuned-box leaf `(FL_princ)`/`(B_tun)` | `OPEN` | actual 4D SU(2) Wilson principal/post-AF sequence | `PROOF_CHAIN.md` §3 |
| Five quantifier obstructions separating finite-box gap, uniform lattice gap, fixed-coupling strong coupling, one-box trace bound, and the correct `1/N` scaling | `PROVED` + `COUNTEREXAMPLE` | free massless/massive scalar QFTs and exact rational positive stochastic transfer matrices only | `PROOF_CHAIN.md` §2 |
| All 24 actual-Wilson campaign targets | `OPEN` | no accepted theorem, computation, or counterexample closes any actual-Wilson target; global live ledger 24/24 `OPEN`, baseline 20/20 `OPEN` | `VERDICT_TABLE.md` §1-3 |

- **Constants:** `c=1/8192=2^-13=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/delta)=9.010852311502157...`; `2/137=0.0145985401459854...`; `Phi_*(c)=2.7942523523224948e-5<2/137`; `C_*=1708/25`; `C_*(2/137)=3416/3425`; `log(3425/3416)=0.0026311958...`; `625/256=2.44140625`; `q_2=625/16`; `epsilon_c=log(1+delta^2)=1.490298020...e-8`; `2c=1/4096>1/4097` with difference `1/16781312`; fixed-slice ceiling `23.0356c`; finite-horizon optimizer `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`, `K_1^(2,2)=2(sqrt73-5)/3`, `q_2^(2)(1)=2684/2821<1`, `Phi_2(1)=621/5642`, exact `Phi_2(129/125)<Phi_2(1)` gap `0.0001159926`.
- **One-line public summary:** A machine-checked merge of all 24 campaign dossiers (192 items, 216 filed reports, 48 exact-constant checks, 64/64 PASS) finds zero actual-Wilson promotions; the shortest proof chain reduces the 4D SU(2) Wilson mass gap to `(UG-W)+(E-OS)` (and tuned-box `(FL_princ)`), with only a fixed-slice ceiling `23.0356c>c` newly proved while every moving-box/all-beta target stays open.
- **Credit:** built entirely from this wave's campaign ledgers, dossiers, and filed reports; no external or unlicensed material copied; external research is cited only through the wave's credit/licence ledger and does not change the actual-Wilson verdict.

---

## 1. What was merged

The merge reads all 24 campaign ledgers (8 load-bearing items each = 192), all campaign dossiers, every filed report integrator card, both the current and previous global live ledgers, and the inherited shortest-chain and consumer-theorem reports. It produces:

- **Global counts:** 24 campaigns; 192 items; 184 claim rows with exact contract labels; 8 synthesis work-package rows marked `MOVED (snapshot)` and reported `UNLABELLED`; 112 launch-seed `OPEN` items; 80 Chief-updated non-`OPEN` items; 162 items named by at least one filed report; 216 filed reports; 471 claims; 79 reports cited or mentioned by a Chief ledger/dossier.
- **Verdict invariant:** zero actual-Wilson promotions across all 192 items. Every positive move is algebra, finite-slice/model/testbed, conditional consumer, or governance/synthesis. The global live ledger remains 24/24 `OPEN` and the previous baseline 20/20 actual-Wilson rows remain `OPEN`.
- **Fidelity rules:** Chief ledger status is authoritative for accepted verdicts. Filed reports are indexed with labels but never promoted above an `OPEN`/seed ledger. A report is marked "cited" only when its identifier appears in the campaign dossier/ledger; others remain unadjudicated. Labels are extracted exactly (including multi-label statuses); no label is invented for work-package `MOVED` rows. Raw math bars inside status cells were preserved by a join fix and regression-checked.

## 2. Exact-constant audit

All 48 constant checks pass with exact `Fraction` arithmetic, 60-digit `Decimal` evaluations, and source-literal line-locks. Key checks:

- Tuned-box core: `c`, `delta`, `c<delta<c/(1-c)`, `a_*`, `2/137`, `Phi_*(c)` from the four-term series and `<2/137`.
- Consumer/Smith: `C_*`, `3416/3425`, `log(3425/3416)`, `625/256`, `q_2=625/16`.
- Corrected layered rate: `1-m^2=3/4` vs retracted `1-m^4=15/16`; witness `1/10>1/16`; legal non-hit line count `16^2-4^2=240`; separator coefficient `9/64`.
- Other headline constants: `beta_W=55615/100000=0.55615` with margin `8.289342e-6`; `C_Q8(1)=7/4`, `c*=4/7`; `887/6144<521/2048`; `93/20000`; `1/16384`; external 4D strong-coupling threshold `1/12`.
- Chain: `epsilon_c=1.490298020e-8`; `2c=1/4096>1/4097` difference `1/16781312`; fixed-slice ceiling `0.002811964=23.0356c>c`.
- Finite-horizon `n^{-2}` optimizer: exact `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`; `K_1^(2,2)` root of `3c^2+5c-4=0` in `(2.362669,2.362670)`; `q_2^(2)(1)=2684/2821<1`; `Phi_2(1)=621/5642`; exact rational `Phi_2(129/125)<Phi_2(1)`; report and check log agree on 126 PASS / 0 FAIL.

## 3. Shortest actual-Wilson proof chain

**L0.** Finite-volume 4D SU(2) Wilson Gibbs measure on any finite torus, reflection positive, positivity improving (`PROVED`, standard finite construction). **L1.** Normalized Wilson transfer operator `T_{N,s}` has simple Perron eigenvalue `1` and finite-box gap `gamma_{N,s}=-log r_1>0` (`PROVED`, Perron-Frobenius). **L2.** `E_j^{(N,s)}=-N log r_j`, `Delta_{N,s}=N gamma_{N,s}` (`PROVED` transfer representation). **L3.** Exponential clustering `|corr(f,g;tau)| <= ||f||_infty||g||_infty exp(-Delta_{N,s} tau)` (`PROVED`, exact constant). **L4.** `(E-OS)` continuum limit/OS reconstruction (`OPEN`). **L5.** `(UG-W)`: `Delta_{N,s}(beta_N)=N gamma_{N,s}(beta_N)>=c>0` for all large `N,s` along principal tuning (`OPEN`, precise failing lemma; equivalently `gamma_{N,s}>=c/N`). **L6.** Laplace-gap lemma: uniform exponential decay at rate `c` forces OS spectrum in `(0,c)` empty (`PROVED`). **L7.** OS/Wightman reconstruction gives a nontrivial theory with gap `>=c` (`PROVED-CONDITIONAL` on `(E-OS)+(UG-W)`).

**Killed shortcuts.** Finite-box positive gap does not give volume uniformity (massless free scalar: `Delta_s=pi/s>0`, infimum 0); a cutoff-uniform lattice-unit gap forces an ultralocal limit (exact rational `2x2` family `p=1/4`, `gamma=log 2`, physical correlations `2^{-N tau}->0`); fixed-`beta` strong-coupling gap is not principal tuning; one-box `X<=c` gives only `E_1>=a_*/s`, which tends to 0 as `s->infinity`; fixed lattice cutoff with volume-only limit has no continuum limit. The correct scaling family `p_N=1/(2N+1)` gives `Delta_N=N log((2N+1)/(2N-1)) in (1,2N/(2N-1)] -> 1`.

**Tuned-box consumer chain.** For positive normalized transfer spectrum, `X_T<=c <=> theta_T<=delta <=> q_T-log M_eff>=a_*` (`PROVED` algebra). The exact series `Phi_*(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)` gives `Phi_*(c)=2.7942523523224948e-5<2/137`, hence conditional Smith gap `>=ell_0^{-1} log(3425/3416)`. The actual-Wilson leaf is `X_N(s)<=1/8192` at one pinned moving tuned box (`(FL_princ)`/`(B_tun)`, `OPEN`). The fixed `beta=1,(1,1,1),T=1` slice is instead a proved ceiling `X_1>=23.0356c>c` for every cutoff and the full space; it is not the moving-box target. The exact full block-class supremum `log dim H_N` is retracted by a two-line-state witness `X_T=log18>log15` (full class sup `+infty`); only the restricted compression class `K=P_N K P_N` retains it, while obstruction existence survives.

**Net wave effect:** no filed report or Chief-updated ledger status closes `(UG-W)`, `(E-OS)`, or `(FL_princ)`/`(B_tun)`. Genuine new actual-Wilson results are scope-bounded: fixed-slice ceiling, first-order coherence `R_coh^(1)<=3n'^2` (base) / `<=5n'^2` (site), leading-order cross-A Gram `beta_W^2 n'^4/16+O(beta_W^3)`, finite fixed-torus small-coupling H2, beta=0 dyadic endpoint, and a strict positive-coupling upper margin `lambda_*(n;beta_W)<1+2/n` for every `beta_W>0` (negative/deficit result; all-beta lower bounds remain open).

## 4. Inherited-claim errata carried

1. **Layered operator-norm rate:** the inherited bound `||R_g||=beta_{n'}(g)` and cube bound `m^2 beta_{n'}(g)^2` are false for every irrep dimension `d>1`; the exact norm is `Lambda(g)=max_rho |c_rho|/d_rho`. The SU(2) fundamental rates `127/128` and `511/512` are withdrawn; corrected `1-m^2 Lambda^2` gives `63/64` at legal `m=1/4` and `15/16` at the boundary limit, with universal `Lambda^2<=v/4`. The sign-character rate `1-m^2` (`3/4` at `m=1/2`), phase witness `1/10>1/16`, `K_t>=240`, and Smith constants are unaffected.
2. **Two-block full-space H2 formula:** refuted by an exact one-dimensional `Z_2` counterexample (`W` floor `2/3` Haar, `6/7` weighted); replaced by the four-block coupled `W-K_g` Schur criterion; physical H2 lives on the gauge-invariant space `A'`.
3. **Zero-coupling sharp margin:** `1+2/n` (anchor count `n^3(n+2)`), not `(1+1/n)^2`; at `n=2` the sharp value is `2`, not `9/4`; strict upper margin holds for every positive coupling.
4. **Block-class supremum retracted:** `log dim H_N` is false in the full class (`X_T=log18>log15`, full-class sup `+infty`); restricted `K=P_NKP_N` only; obstruction existence survives. Fixed-slice factor audit: factor 16 is minimal for exponent 8 (`q16=6.9230e-5<c`), factor 15 for `<c`; updated certified thresholds reproduce at `3/2` and `2`.
5. **Decimal-bracket correction:** two printed upper bounds for the arbitrary-coarse-rate optimizer were truncated rather than rounded; corrected brackets `varpi0_* in (0.41665562094,0.41665562095)` and `h=2` bracket `(0.4867245868,0.4867270)`; conclusions unchanged.
6. **Flat SU(2) endpoint:** quartic `(1-1/n')^4` (infimum `1/16`), not cubic `(1-1/n')^3`; cubic survives in abelian `Z_2`.
7. **Weight-6 multiplicity:** actual dictionary `889` (ambient `1373`, bosonic quotient `1048`); kernel `1373-889=484=159+325`; `sigma=1`, `kappa<1` stands.
8. **External display-only:** the SU(3) plaquette upper display is `0.721947...`; still SU(3), fixed coupling, not SU(2)/continuum/mass-gap evidence.

## 5. Scope, reproducibility, and limitations

- **Scope audit:** a heuristic scan of all 216 report integrator cards flagged 4 lines across 4 reports; line review shows each is properly scope-qualified (fixed slice, beta=0 endpoint, negative/deficit, or meta/audit description). Unresolved overclaims: 0. Zero actual-Wilson promotions in the 192 ledger statuses.
- **Ledger freshness:** the global live ledger had not been refreshed from its launch seed (24/24 `OPEN`) while the synthesis ledger recorded its work packages as `MOVED (snapshot)`; 14/24 campaign dossiers remained launch-seed at snapshot. This is a coordination defect only; actual-Wilson status stays `OPEN`. Reports in seeded campaigns are listed unadjudicated and not promoted.
- **Reproducibility:** deterministic pure-Python standard-library generator reading only listed sources; no network; 64/64 checks pass; SHA-256 manifest of outputs and key sources. Snapshot is the maximum source-file timestamp; a wave-close rerun is recommended after all 24 dossiers refresh.
- **Limitations:** this is a synthesis and exact-audit report, not a new 4D SU(2) Wilson theorem; fixed-slice, finite-volume, model-class, and conditional results are never promoted. The Clay existence-and-mass-gap statement remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
