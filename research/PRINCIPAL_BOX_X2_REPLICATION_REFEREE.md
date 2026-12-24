# Independent replication and referee verdict on the principal-box limit theorem package

**Role:** Campaign C02 · Adversarial/Red-Team 2 (independent replication referee) · Wave report

## Integrator card

- **Exact claims / labels:**
  1. **Replication verdicts on the strongest computation-backed principal-box results: 13 claim clusters attacked - 8 clean `PASS`, 5 `PASS-WITH-ERRATUM/REFINEMENT` (2 new substantive errata X2-E1/X2-E2, 1 numerical refinement X2-E3, 2 already-registered formula/exponent errata confirmed).** Independent pure-stdlib verifier: **1115 PASS / 0 FAIL**; consumer-DAG audit: **60 PASS / 0 FAIL**. Results are exact rational/algebraic identities, abstract positive-spectrum facts, finite-group/geometry enumerations, 2D reduced-model limits, and numerical certificates as tagged per item.
  2. **New errata found (2 substantive + 1 numerical refinement).** (X2-E1) 2D U(1) Wilson critical-scaling endpoint: `(CTL)_s` holds iff `N^2/beta_N` converges in `(0,infinity]`, not `[0,infinity]`; `gamma_N -> 0` makes every trace diverge (`t_U=infinity`). (X2-E2) The generalized-`Z` clause of the arithmetic-progression tightness theorem ("any `Z subset (0,infinity)` with `sum_z 1/z = infinity`") is false as stated: it omits the half-plane Blaschke condition; explicit abstract positive-spectrum counterexample for `Z={2^{-k}}`. The arithmetic-progression theorem itself survives. (X2-E3) High-precision decimal recomputation of the 2D SU(2) tuned trace at `N=32`: `Delta X = 4.162263e-9` (not `4.104932e-9`); `N^4 Delta X = 0.0043644` (not `0.004304`), closer to the known `O(N^{-4})` coefficient `0.004360189`; theorem unchanged.
  3. **Confirmed already-registered errata.** Prime all-ray formula sign (`E_{N,1}=2-1_{N prime}`, not `1+1_{N prime}`; obstruction unchanged) and the `Z_q` error-exponent placeholder `delta_q` (superseded by exact asymptotics; worst-case `O(N^{-2})`).
  4. **Scope:** independent replication/referee of abstract positive-spectrum, finite-group geometry, and 2D `Z_q`/U(1)/SU(2) benchmark results. **No actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, or mass gap theorem or counterexample is proved or refuted; all remain `OPEN`.** No real-4D-Wilson transfer estimate is claimed.
- **Constants independently re-certified:** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4` (`delta-c=7.4509e-9`); `a_*=log(1/delta)=9.010852311502157`; `log2/c=5678.3`; pinning margins `(32/63)^8/64=6.9230179387639e-5<c` and `(32/63)^{15/2}/64=9.7138354535e-5<c`; `2/137=0.0145985401459854`; `C_*=1708/25`, `C_*D_*=3416/3425`, `log(3425/3416)=0.0026311958`; `Phi_*(c)=2.79425235e-5`; `x_crit*=2.711571818314e-3=22.213c`; `R_*=5.1707905627`; 2D SU(2) `X_inf=0.131211355967372`, `s_*=2.122598950805`; 2D U(1) `s_*=3.115124314062` (equals `sqrt(log(2/delta))` to `<1e-12`).
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=1115 FAIL=0`), `audit_dag.py`, `audit_dag.log` (`PASS=60 FAIL=0`).
- **One-line public summary:** Independent from-scratch replication confirms the principal-box seed theorem chain (13 clusters: 8 clean passes, 5 passes with erratum/refinement; 1115/0 checks) and records two new errata (the U(1) critical endpoint excludes `gamma=0`; the generalized-`Z` Blaschke condition needs a per-half-plane repair) plus one high-precision refinement of the 2D SU(2) `N=32` trace value; actual 4D Wilson targets remain open.
- **Opening exploited:** the principal-box seed theorem package: [S1] chief synthesis (all-ray obstruction, Müntz-Laplace propagation, exact 2D `Z_q` limit, 2D SU(2) table, block/Schatten identities, 4D `Z_2` `1^3` bound); [S2] sharp UV-tail obstruction (Schatten-tail lemma, tightness exponent `t_U`, 2D U(1)/SU(2) Poisson-character counterexamples, 2D U(1) Wilson theta benchmark); [S3] consumer-chain theorem (finite-time sharpness, grid bound, counting criterion, `D_4` all-`L` equivariance, equality counterexample); [S4] consumer-package theorem (arithmetic-progression tightness theorem, exact rational `(B_tun)`-without-`(CTL)` family, consumer DAG and constants); [S5] tightness-limit red-team (`(CTL)<=>(U)+(V)<=>(U)+(I)`, errata R1-R5, floor lemma); [S6] minimal-collision red-team (PTE pairs, propagation boundary, floor densities, non-straight sector break).
- **Ledger item moved:** C02-L7 (exact 2D U(1)/SU(2)/finite-group limits and UV-tightness exponents/separators) moved from "seed claims asserted with internal PASS logs" to independently replicated referee status with line-locked scope verdicts and corrected endpoint/quantifier statements; referee support recorded for C02-L1, L2, L3, L4, L5, L6, L8. Actual-Wilson targets unchanged and `OPEN`.

---

## 0. Verdict at a glance

1. **Independent method, not rerun packaging.** The verifier re-derives every attacked identity, limit, counterexample and bound from the definitions in the reports, imports no seed code, reads no seed data files for the main suite (the separate DAG audit reads only the published `consumer_dag.json`), and uses exact `Fraction` arithmetic where rational, 50-digit `Decimal` Bessel series for the 2D SU(2) table, brute-force enumeration for the 4D `Z_2` `1^3` transfer matrix and the nonabelian `D_4`/`Z_q` blocking geometry, and deterministic pseudo-random spectra for the grid/tail bounds.
2. **No refutation of any headline theorem found.** The 13-cluster verdict card (§2) has 8 clean `PASS` and 5 `PASS-WITH-ERRATUM` (each repair is formula/quantifier-level: two new substantive errata X2-E1, X2-E2; one numerical refinement X2-E3; two already-registered formula/exponent errata confirmed; the theorem conclusions survive in every case).
3. **Scope audit clean.** Every replicated statement is either abstract positive trace-class/Laplace analysis, finite-group geometry, or an exact 2D reduced model. None proves or refutes actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, or Smith `E`; no seed overclaim to the contrary was found.
4. **Exact `Z_q`/2D SU(2)/2D U(1) tables reproduced to stated precision;** the only numerical discrepancy is the `N=32` 2D SU(2) trace value, where double-precision cancellation in `log I_1(beta)-log I_{m+1}(beta)` at `beta~1536` lowers `N^4 Delta X` from the true `0.0043644` to `0.004304`; the report itself warns "float precision at `beta~1536`", and an independent clean (`math`-level) recomputation likewise gives `4.160e-9`.

---

## 1. What was attacked and how

| Cluster | Source | Independent checks (`checks.py` section) | Result |
|---|---|---|---|
| Prime all-ray obstruction; Müntz-Laplace propagation & sharpness | [S1] Thm 1, Thm 2 | §1, §2 (exact ray/prime/composite limits, `(U)` bound, endpoint `t_0=3/4` sequences, below-`t_0` separation, exact rational Müntz `L^2` approximation residual) | PASS with formula erratum (confirmed) |
| Exact 2D `Z_q` principal-box theorem and tables | [S1] Thm 3, §3 | §3 (`q=2..8`, `N=8..128`, rates, `q=2` factor-2 convention, `q=5,N=512` sector traces, corrected exponent `delta_q`) | PASS with exponent erratum (confirmed; superseded) |
| 2D SU(2) tuned benchmark, `O(N^{-4})`, Bessel majorant | [S1] §4 | §4 (50-digit Bessel series, all `N=4,8,16,32` levels/traces, 156 Bessel majorant cases, `O(N^{-2})` cancellation ratio) | PASS with numerical refinement (X2-E3) |
| Rational Schatten/block identities, 2D `Z_2` block, 4D `Z_2` `1^3` | [S1] §4 | §5 (exact `Fraction` traces; brute-force `1^3 x T` partition functions `T=1,2,3`; exact `T_cross=15`) | PASS |
| Schatten-tail lemma, tightness exponent `t_U`, ceilings `1,2` | [S2] Lemma 2.1, Cor. 2.2, Thm 3.1, Cor. 3.2 | §6 (proof audit; layer-cake; HS-only family `t_U=5/4`) | PASS |
| 2D U(1) Poisson+cosine UV-tail family `t_U=c=1/4` | [S2] Thm 4.1 | §6 (positivity, HS norm, `C^2` perturbation decay, exact difference `->2` at `c`, `->0` at `0.3`, diverges at `0.2`, up to `K=200`) | PASS |
| 2D SU(2) Poisson-character family `t_U=c=1/10` | [S2] Thm 4.2 | §6 (positivity bound, HS norm, growth at `0.05`, decay at `0.15`, analytic lower bound) | PASS |
| 2D U(1) Wilson critical theta benchmark | [S2] Thm 5.1 | §7 (Bessel tables, trace error ratio `~4`, theta threshold, `gamma` regimes) | PASS with endpoint erratum (X2-E1) |
| Finite-time sharpness, grid/tail bounds, counting, `D_4` blocking, equality family | [S3] T1-T5 | §8 (PTE(4,3), affine Thue-Morse `m=1..7`, rational-time family, derivative/tail/counting/grid bounds, exhaustive `D_4` `8704` configs, 8-sector equality counterexample) | PASS |
| Arithmetic-progression tightness theorem, sharp rational family, DAG, consumer constants | [S4] Thm AP, §4, §C5 | §9, §11, `audit_dag.py` (exact `j=1..19,m=1..5` table, boundary `j=13`, 45-node/26-hyperedge acyclicity & derivability audit) | PASS with generalized-`Z` erratum (X2-E2) |
| Tightness-limit dictionary, R1-R5, floor lemma | [S5] Thm 1, R1-R5 | §10 (all five counterexample families, rational sandwich for `delta`, floor criterion over rational grids, density counts, Weyl sanity) | PASS |
| Minimal PTE collisions, propagation boundary, floor densities, sector-label break | [S6] Thm 1-5 | §10 (all five PTE pairs exact, endpoint/cloud limits, `(P)+(B_tun)` bounds, Z4/Z6 straight twist enumerations, Z5 shift on all 625 configs) | PASS |
| Consumer-chain constants and mass-gap routeI separator | [S3] T5, §3 | §0, §8 (pinning margins, `C_*D_*`, `15 log(3/2)=6.081976622`, ratio `>416.6`) | PASS |

**Coverage limits.** The independent suite does not re-execute the four seed scripts (the separate clean-rerun role owns byte-level rerun packaging). It does not reproduce the sampled `D_4` cases `(3,2),(2,3),(4,2),(2,4)` (the algebraic twist/Polyakov proof plus the exhaustive `(2,2),(3,1),(4,1)` enumeration covers the claim generally), nor the Smith `D_N` four-shape arithmetic in [S4] C2(4) (outside the principal-box computation chain). No external source was used as input.

---

## 2. Verdict card

| # | Attacked claim | Seed label | Referee verdict | Evidence / repaired statement |
|---|---|---|---|---|
| 1 | Prime all-ray obstruction: convergence along every geometric ray to a common limit plus `(U)` does not imply `(CTL)_s` | `PROVED` / `COUNTEREXAMPLE` | **SURVIVES-WITH-ERRATUM** (formula; already registered as E1.8) | Displayed `E_{N,1}=1+1_{N prime}` gives primes `e^{-2t}`, composites `e^{-t}`, contradicting its own stated limits. Corrected `E_{N,1}=2-1_{N prime}` gives primes `e^{-t}`, composites `e^{-2t}`, common ray limit `e^{-2t}`; `(U)` and `(P)`-failure unchanged. Checks §1. |
| 2 | Real-variable propagation: `(U)` at `t_0` plus integer-time convergence above `t_0` implies full convergence for all `t>t_0`; endpoint `t_0=3/4` and below-`t_0` sharp | `PROVED` / `COUNTEREXAMPLE` | **SURVIVES** | Müntz-Szász density in `C_0([0,1])` with harmonic exponents, Prokhorov identification, analyticity audited; exact rational `L^2` residual drops for harmonic exponents (`0.0220`) vs lacunary `2^k` (`0.0483`); endpoint limits `1,2`, integer-time `->0`, `t>t_0 ->0`; below-`t_0` `t=1/2 ->1`, `t=1/4 -> infinity`. Checks §2. |
| 3 | Exact 2D `Z_q` principal box: `(CTL)_s` holds with `q-1` atoms; `(P)` fails; limit `4 sigma s(1-cos(2 pi m/q))` (`q>=3`), `4 sigma s` (`q=2`) | `PROVED` + `NUMERICAL` | **SURVIVES-WITH-ERRATUM** (`delta_q`; already registered E1.2, superseded by exact asymptotics) | All `N=128` max errors reproduced (`4.968e-9, 1.831e-4, 9.934e-9, 2.197e-4, 1.831e-4, 2.320e-4, 2.441e-4` for `q=2..8`); rates `2.00` (`q=3,5,6,7,8`) and `4.00` (`q=2,4`). Printed `delta_q=min_{g>1}(a_g/a_1-1/2?)` is not the error exponent; repaired worst-case bound `delta_q=min(1,min_{g in {2..q-2}}(a_g/a_1-1))>0` yields `O(N^{-2})`. `q=2` factor-2 convention and `q=5,N=512` traces confirmed. Checks §3. |
| 4 | 2D SU(2) tuned benchmark `E_{1/2}=2 sigma s`, `E(1)->16/3`, `E(3/2)->10`, `X_inf=0.131211355967`, `N^4 Delta X->0.00436019`, Bessel majorant | `NUMERICAL` + `PROVED` inequalities | **SURVIVES-WITH-NUMERICAL-REFINEMENT** (X2-E3) | 50-digit decimal confirms tuning equation, `E_{1/2}=2` exactly, `E(1),E(3/2)` tables, `N^4(E(1)-16/3)->-80/81`, all 156 Bessel majorant cases. `N=32`: true `Delta X=4.162263e-9` (`N^4 Delta X=0.0043644`) vs printed `4.104932e-9` (`0.004304`); double-precision log-Bessel cancellation at `beta=1536.499918` explains the gap. Checks §4. |
| 5 | Exact rational Schatten/block identity `Tr(R_c^p)-1=Tr(R_f^{pL})-1`; 2D `Z_2` isotropic block `tanh beta_c=(tanh beta_f)^{L^2}`; 4D `Z_2` `1^3` bound `X=log sum C(3,k)u^{kT}`, `T_cross=15` | `PROVED` | **SURVIVES** | Exact `Fraction` identities `L=2,3,4`, `p=1,2,3`; direct brute-force partition functions on `1^3 x T` (`T=1,2,3`, two couplings) match `2^{4T} cosh^{3T}(beta)(1+u^T)^3`; `X(1)=1.216395`, `X(14)>c`, `X(15)<c`. Checks §5. |
| 6 | Schatten-tail lemma; `(ALIM)` repaired; tightness exponent `t_U`, layer-cake bounds, `t_U=0 <=> h_+=0`; HS/action ceilings 1,2 sharp | `PROVED` | **SURVIVES** | Proofs audited line by line (eigenvalue convergence + tail split; layer-cake/Laplace uniqueness); numeric layer-cake identity; HS-only family `t_U=5/4` exhibits HS norm `->0`, kernel sup `->infinity`, difference diverging at `1.0`, tending `2` at `1.25`, decaying at `1.5`. Checks §6. |
| 7 | 2D U(1) Poisson+cosine UV-tail counterexample: analytic positive actions, `(P)`, HS convergence, `(CTL)` fails on `(0,1/4)`, `t_U=1/4` | `PROVED` / `COUNTEREXAMPLE` (2D gauge) | **SURVIVES** | Positivity margin, `HS^2=2M_K a_K^2->0`, `C^2` perturbation decreases; exact trace difference rises to `2` at `t=1/4` (`1.9979` at `K=64`, `2.0000` for `K>=128`), decays at `t=0.3` (`1.95e-3` at `K=200`), diverges at `t=0.2` (`2.05e3` at `K=200`). Checks §6. |
| 8 | 2D SU(2) Poisson-character UV-tail counterexample `t_U=1/10` | `PROVED` / `COUNTEREXAMPLE` (2D gauge) | **SURVIVES** | Positivity bound `(3/4)a_K D_K^3<1/3` and `HS^2<=D_K a_K^2` for `K=20..150`; difference grows at `t=0.05` (`0.187 -> 9.59 -> 28.18 -> 180.07` at `K=60,80,100,150`), decays at `t=0.15` (`7.4e-3 -> 4.2e-2 -> 2.8e-2 -> 5.5e-3`). Checks §6. |
| 9 | 2D U(1) Wilson critical principal limit `E_k->s gamma k^2`, theta trace, threshold `s_*=3.1151243141`, scaling regimes | `PROVED` + `NUMERICAL` | **SURVIVES-WITH-ERRATUM** (X2-E1, endpoint) | Limits/tables reproduced (`E_1: 1.033214, 1.007927, 1.001960, 1.000489`; `L_N(1): 0.744139, 0.765677, 0.770907, 0.772205` vs theta `0.772637`, error ratio `~4`); `s_*=3.115124314062` and equals `sqrt(log(2/delta))` to `<1e-12`; `theta_3` threshold bracket valid. Repaired endpoint: `(CTL)_s <=> N^2/beta_N` converges in `(0,infinity]`; `gamma_N->0` fails with `L_N(t)->infinity` for every `t>0`. Checks §7, §11. |
| 10 | Finite-time sharpness (PTE/Thue-Morse), grid/tail/derivative bounds, counting criterion, `D_4` all-`L` block-spin equivariance, equality-threshold counterexample | `PROVED` / `COUNTEREXAMPLE` | **SURVIVES** | PTE(4,3) traces `2,18/13,14/13`, difference `720/28561`, `e_4` pair; Thue-Morse differences `-1,4,-48,1536,-122880,23592960,-10569646080`; affine `m=4,5` and rational-time family exact; derivative bound sharp, tail/counting/grid Cauchy bounds verified on deterministic random spectra; exhaustive `D_4` twist and Polyakov for `(2,2),(3,1),(4,1)` (`8704` configs); equality family `X_N^+<c<X_N^-` for all tested `N,s` and identical all-`t` continuum traces. Checks §8. |
| 11 | Arithmetic-progression tightness theorem (`(U)` + integer-time convergence => `(CTL)_s`); sharp rational family with `(B_tun)` but not `(CTL)`; consumer DAG acyclic and non-circular | `PROVED` / `PROVED-CONDITIONAL` / `COUNTEREXAMPLE` | **SURVIVES-WITH-ERRATUM** (X2-E2, generalized-`Z` clause only) | Arithmetic-progression proof audited (Montel + half-plane Blaschke, zeros `m s_0-a` have divergent Blaschke sum); sharp family exact `L_N(m)=2^{(3-4m)j}`, `L_N(1/2)=2^j`, `X_N(1)=log(1+2^{-j})<c` for `j>=13`; 45-node/26-hyperedge DAG acyclic; key derivations and non-derivations all pass `audit_dag.py`. Repaired generalized-`Z` condition: for every `a>0`, `sum_{z in Z, z>a}(z-a)/(1+(z-a)^2)=infinity` (e.g. closed discrete `Z` bounded away from `0` with `sum 1/z=infinity`). Checks §9, §11; `audit_dag.py`. |
| 12 | Tightness-limit dictionary `(CTL)<=>(U)+(V)<=>(U)+(I)`, R1-R5 counterexamples/errata, floor lemma | `PROVED` / `COUNTEREXAMPLE` | **SURVIVES** | `(CTL)<=>(U)+(V)` tail estimate and Helly/Laplace proof audited; R1 `L_N(1/2)->infinity`, `L_N(1)=3/2`, `L_N(2)->1/4`; R2 strict `X_N(1)<c` for all `N` with parity limits `delta/4+1/40000`, `delta/4+1/20000`; R3 lower bound diverges for every `t`; R4 `L_N(t)->e^{-t}`; floor criterion exhaustively checked over rational `s,L,N`; all-`K` iff `N_0 s in Z`; witness `T_6=4 != 3T_2=3`; rational/irrational densities verified. Checks §10. |
| 13 | Minimal PTE collisions `M=1..5`, propagation boundary, `(P)+(B_tun)` not `(CTL)`, non-straight sector break | `PROVED` / `COUNTEREXAMPLE` / `ADJUDICATION` | **SURVIVES** | All five minimal pairs satisfy exact moment equalities through `M` and differences `4/25, -9/128, 720/28561, -63/8000, 175/55296`; endpoint limits `2^{-10}+1/2`, `2^{-10}+1/4`; `L_N(1)<=3.62e-5<c` with `L_100(1/4)>4.5e9`; Z4/Z6 straight twist exhaustive (`256`, `65536`, `1296` configs); Z5 holonomy shift `W->3W` all `625` configs; Z4 merge `1,3->2`. Checks §10. |

---

## 3. Errata and adjudications

### X2-E1 (new, substantive) - 2D U(1) Wilson critical-scaling endpoint (`[S2]` Thm 5.1 item 4)

**Seed statement.** After listing `gamma_N -> infinity` (total escape), `gamma_N -> 0` (UV-tail divergence, `t_U=infinity`) and nonconvergent `gamma_N`, the report concludes: "for `beta_N -> infinity`, `(CTL)_s` iff `N^2/beta_N` converges in `[0,infinity]`."

**Defect.** `(CTL)_s` requires `L_{e,N}(t) -> L(t) < infinity` for every `t>0`. At `gamma_N -> 0`, `E_k = s gamma_N k^2 -> 0` and `L_N(t) = 2 sum_{k>=1} e^{-s t gamma_N k^2} -> infinity` for every fixed `t>0` (as the same sentence itself says). Thus `gamma = 0` is **not** a `(CTL)_s` endpoint. Numerically at `gamma=0.01`, `N=8,16`: `L_N(1)>1` and grows as `gamma` decreases.

**Repaired statement.** For `beta_N -> infinity`, `(CTL)_s` holds iff `gamma_N := N^2/beta_N` converges in `(0,infinity]`. (`gamma_N -> infinity` with `beta_N->infinity` gives `L_N(t)->0`, which is finite and valid; finite positive limits give the theta trace; `gamma_N->0` fails; oscillation between distinct extended values fails.)

### X2-E2 (new, substantive) - generalized-`Z` clause of the tightness theorem (`[S4]` Thm AP, lines 107 and 114)

**Seed statement.** "More generally, any set `Z subset (0,infinity)` with `sum_{z in Z} 1/z = infinity` in place of `{m s_0}` gives the same conclusion." The proof says "the general `Z` statement uses the same Blaschke divergence if `sum_{z in Z}1/z=infinity`." The same shorthand recurs in a companion route-audit note.

**Defect.** For a bounded holomorphic function on the half-plane `{Re z > a}`, the Blaschke condition is on the zeros actually in `Re z>a`, with sum `sum_{z in Z, z>a}(z-a)/(1+(z-a)^2)`. `sum_{z in Z}1/z=infinity` neither guarantees this for every `a>0`, nor bounds the half-plane terms:
- `Z = {2^{-k}: k>=1}` has `sum 1/z = infinity`, but for every `a>0` only finitely many `z` exceed `a` (none if `a>=1/2`); the half-plane Blaschke sum is finite for every `a>0`.
- `Z = {1/2 + 2^{-k}: k>=1}` has `sum 1/z = infinity`, but the Blaschke sum at `a=1/2` is a finite number (`<1`).
- The Müntz condition for `{y^{2^{-k}}}` is `sum z/(1+z^2) = sum 2^{-k} < infinity`, confirming non-density.

**Counterexample to the generalized statement (abstract positive atomic spectra).** On `[0,1]` with `y=e^{-E}`, the family `{y^{2^{-k}}}` is not dense in `C_0([0,1])` (its Müntz sum is finite). Hence there is a nonzero finite signed measure `sigma` on `[0,1]` annihilating all `y^{2^{-k}}` with `sigma(y^{1/2}) != 0`. Split `sigma = sigma^+ - sigma^-` (Jordan) and approximate the positive measures `sigma^+, sigma^-` weakly by finite atomic positive measures `sigma_N^+, sigma_N^-` with uniformly bounded masses (partition `[0,1]` into fine intervals and keep one atom per interval); then `sigma_N := sigma_N^+ - sigma_N^- -> sigma` weakly on continuous functions and `sigma_N^+(f)->sigma^+(f)`, `sigma_N^-(f)->sigma^-(f)` for every `f in C[0,1]`. Set `L_N^A(t)=L_0(t)+int y^t d sigma_N^+`, `L_N^B(t)=L_0(t)+int y^t d sigma_N^-` with fixed positive atomic `L_0` (e.g. one atom at `y=1/2`). Then:
- `(U)` holds uniformly: `L_N^{A,B}(t) <= L_0(t)+||sigma_N^{A,B}|| <= L_0(t)+C` for all `t>0`;
- for every fixed `k`, `sigma_N^+(y^{2^{-k}}) -> sigma^+(y^{2^{-k}})` and `sigma_N^-(y^{2^{-k}}) -> sigma^-(y^{2^{-k}})`, which are equal because `sigma(y^{2^{-k}})=0`; hence both parities converge to the same finite limit `L_0(2^{-k})+sigma^+(y^{2^{-k}})` at `t=2^{-k}`;
- at `t=1/2` the two parities have distinct limits differing by `sigma(y^{1/2}) != 0`, so alternating the parities gives a positive finite-atomic-spectrum family with `(U)`, convergence on all of `Z`, and failure of `(CTL)`.

**Repaired statement.** Replace the generalized hypothesis by: for every `a>0`, `sum_{z in Z, z>a}(z-a)/(1+(z-a)^2) = infinity` (sufficient and exactly what the proof uses). A convenient safe version: `Z subset (0,infinity)` is closed and discrete in `(0,infinity)` **with `0` not an accumulation point** (i.e. `inf Z>0` or finite below any `a`), and `sum_{z in Z}1/z=infinity`. The arithmetic-progression case `Z={m s_0: m>=1}` is correct and unaffected: `sum_{m>a/s_0}(m s_0-a)/(1+(m s_0-a)^2)` diverges like `sum 1/m` (checked numerically at `a=0.1,1.0,2.5`, partial sums `>8`).

### X2-E3 (new, numerical refinement only) - 2D SU(2) `N=32` trace table (`[S1]` §4)

The seed table prints `X_N-X_inf = 4.104932e-9`, `N^4 Delta X = 0.004304` at `N=32` (`beta=1536.499918`), and remarks "float precision at `beta~1536`". An independent 50-digit Decimal evaluation of the same positive Bessel series and tuning equation (residual `<1e-40`) gives:

| `N` | `beta_N` | `X_N-X_inf` (50-digit) | seed value | `N^4 Delta X` |
|---:|---:|---:|---:|---:|
| 4 | 24.494210 | `1.813880e-5` | `1.813880e-5` | `0.0046435` |
| 8 | 96.498663 | `1.081302e-6` | `1.081302e-6` | `0.0044290` |
| 16 | 384.499672 | `6.679176e-8` | `6.679184e-8` | `0.0043773` |
| 32 | 1536.499918 | `4.162263e-9` | `4.104932e-9` | `0.0043644` |

The `N=32` high-precision value moves `N^4 Delta X` from `0.004304` (1.3% below the limit) to `0.0043644` (0.1% above `C_X=0.004360188982`). An independent math-level clean recomputation gives `4.160e-9`, agreeing at 0.05%. No label or theorem changes: `O(N^{-4})` convergence and all limits stand. Also confirmed: `E(1)-16/3 = -2.449008e-4, -1.512931e-5, -9.428205e-7` at `N=8,16,32`, so `N^4(E(1)-16/3) -> -80/81 = -0.987654...`.

### Confirmed registered errata (independent agreement)

- **Prime all-ray sign (`[S1]` Thm 1).** Already registered in the campaign errata (E1.8). Our checks show the printed `E=1+1_{N prime}` gives prime limit `e^{-2t}` and composite limit `e^{-t}`, contradicting lines 29/33; corrected `E=2-1_{N prime}` restores the stated limits and all-ray common limit `e^{-2t}`. The obstruction is unchanged.
- **`delta_q` placeholder (`[S1]` Thm 3).** Already registered (E1.2) and superseded by exact asymptotics in the computation exploitation lead. Our independent rate table confirms worst-case order `N^{-2}`, order `N^{-4}` for `q=2,4` and the exceptional `(q even>=6, m=q/2)` class; the literal printed expression would wrongly give `O(N^{-1})`.

---

## 4. Selected replication details

- **Prime obstruction (`checks.py` §1).** Eventual compositeness of `L^K N_0` verified for `L<=15`, `N_0<=40`, `K<=11`; large witness `10^9+7` prime vs `10^9` composite gives the four limit values at `t=0.3,0.7,1.0,2.5`; `(U)` bound `L_N(t) <= e^{-t}+e^{-t}/(1-e^{-t})` verified for `N<=300`.
- **Müntz/endpoint (`§2`).** Exact rational `L^2([0,1])` least-squares residual of `y^{0.37}` on `{y^1,...,y^6}` is `0.02202`; on `{y,y^2,y^4,y^8,y^16}` it is `0.04828`. Harmonic series divergence checked; endpoint and below-`t_0` tables as above.
- **`Z_q` (`§3`).** Full errors at `N=8..128` logged; last-step log2 rates: `q=2: 4.00`, `q=3: 2.00`, `q=4: 4.00`, `q=5: 1.99`, `q=6: 2.00`, `q=7: 2.00`, `q=8: 2.00`. `q=2` alternative tuning `tanh beta_N=e^{-sigma/N^2}` gives `E_1=2 sigma s` to `1e-6` at `N=64,128,256`.
- **2D SU(2) (`§4`).** `E(1/2)=2.000000000000` at all `N`; `E(1)` and `E(3/2)` converge as tabulated; Bessel-ratio majorant `E_m >= 2N^2[n^2/(2(beta+n))-1/beta]` passes for `m=2..40` at `N=4,8,16,32`; `(N/2)^2 dX_{prev}/(N^2 dX)` equals `~4` at each doubling (zero `N^{-2}` coefficient).
- **UV-tail families (`§6`).** U(1) `K=8..200` table logged with positivity, HS norm (`1.22e-4` at `K=8` down to `8.7e-106` at `K=200`), and exact difference at `c`, `0.3`, `0.2`. SU(2) `K=20..150` logged. HS-only `K=8..64` logged.
- **U(1) Wilson theta (`§7`, `§11`).** `theta_3(s_*)-1=delta` to `1e-12`; `s_*` and `sqrt(log(2/delta))` agree to `1e-12`; error ratio `abs(L_N(1)-theta)` is `0.0285, 0.00696, 0.00173, 0.000432` at `N=4,8,16,32` (ratio `~4`); `gamma=0.01` yields `L_N(1)>1`; `gamma_N->infinity` gives `E_1>5`.
- **DAG audit (`audit_dag.py`).** 45 nodes, 26 AND-hyperedges; topological sort covers all 45 nodes; `CTL_s` derives `RG_LIM_s`, `H_canonical_s`, `ZeroMode_no_box_c`, `X_N(s)_to_Xcont(s)` but none of `P_s`, `FV_LIM_s`, `I1/I2/OPE/FT/Ward/OS_Hilbert/Wightman_scalar/O4c/c2/CFN_L10/T1/T2/H2_diag/BP_loc/WallII_gap/Smith_gap`; `CTL_s+P_s` derives `FV_LIM_s` and compact/trace-class but none of the existence/UV/OPE/mass-gap routeI roots; `CoreA+Balaban_inputs` derives `Smith_gap`; `CoreA+I2` derives `E1_scalar`; `OS_Hilbert+CoreA+I2` derives `Wightman_scalar`; roots downstream of the principal-box hypotheses do not derive `CTL_s`, `P_s`, `RG_LIM_s`, `FV_LIM_s`, `H_canonical_s`, or `H_compact_traceclass_s`. The DAG's edge `h07/h08` (`U_tightness + ArithProg_trace_s0 -> CTL_s`) is the arithmetic-progression theorem, whose main case was independently proved and whose general-`Z` remark needs repair X2-E2; this does not affect the DAG's acyclicity or the arithmetic-progression node's validity.

---

## 5. Scope and label audit

| Statement class | Examples in replicated package | Correct scope label | Actual 4D Wilson status |
|---|---|---|---|
| Exact rational / finite algebra | Schatten/block identities, 2D `Z_2` block, 4D `Z_2` `1^3` partition function, PTE pairs, consumer constants, DAG acyclicity | `PROVED` finite algebra | Not applicable |
| Abstract positive-spectrum/Laplace analysis | `(CTL)<=>(U)+(V)<=>(U)+(I)`, Müntz-Laplace propagation, finite-time sharpness, grid/tail/counting bounds, AP theorem, tightness exponent, R1-R4/R2 counterexamples, equality-threshold family | `PROVED` / `COUNTEREXAMPLE` in abstract positive trace-class class | Not a 4D Wilson theorem/counterexample |
| 2D reduced-model gauge benchmarks | `Z_q` limits, 2D U(1)/SU(2) Wilson limits and thresholds, U(1)/SU(2) Poisson-character counterexamples, 4D `Z_2` `1^3` finite torus | `PROVED`/`NUMERICAL`/`COUNTEREXAMPLE` for 2D or finite-group models | Not a 4D Wilson theorem |
| Nonabelian finite-group blocking geometry | `D_4` twist/Polyakov identities, `Z_4/Z_6` straight twist, `Z_5` non-straight sector map | `PROVED` finite enumeration + general algebra | Not a 4D Wilson gauge-integral theorem |
| Actual 4D SU(2) Wilson principal box | `(CTL)_s`, `(P)`, `(FV-LIM)_tr/_inf`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap | **`OPEN`** | **No proof, no counterexample; unchanged** |

No seed artifact was found to present a toy, finite-group, reduced-model, conditional, or abstract result as an actual 4D SU(2) Wilson proof. The only overclaims found are the formula/quantifier errata X2-E1/X2-E2 and the registered E1.2/E1.8; all are repaired above.

---

## 6. Reproducibility

Pure Python 3 standard library, deterministic, no third-party packages, no network. From the report directory:

```sh
python3 checks.py > checks.log        # SUMMARY PASS=1115 FAIL=0; ~0.7 s
python3 audit_dag.py > audit_dag.log  # PASS=60 FAIL=0; reads only published consumer_dag.json
```

`checks.py` reads no files and uses `fractions.Fraction`, `decimal.Decimal` (50 digits), `math`, and `itertools`. `audit_dag.py` reads the consumer dependency JSON read-only and verifies node/edge counts, acyclicity, derivability and non-derivability claims. All source credits are internal seed reports [S1]-[S6] and the computation exploitation lead; no external unlicensed material was used or copied.

**Final status.** Independent replication confirms the principal-box seed theorem package in its proper scope (abstract spectra, finite-group geometry, 2D reduced models), registers two new substantive errata (U(1) critical endpoint; generalized-`Z` Blaschke condition), one numerical refinement (2D SU(2) `N=32` trace), and confirms the two already-registered formula errata; actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
