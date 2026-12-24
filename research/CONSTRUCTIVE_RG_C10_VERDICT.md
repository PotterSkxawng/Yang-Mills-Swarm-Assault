# Constructive RG, spin-network positivity, and terminal landing: C10 campaign final verdict

## Integrator card

- **Exact claims and labels.**
  1. **Campaign synthesis (`SYNTHESIS`; no actual-Wilson theorem).** The finite-group, `SU(2)` model-class, 2D model, and spectral-algebra layer of the constructive-RG bridge is resolved by exact theorems, sharp constants, and exact counterexamples; **all actual 4D `SU(2)` Wilson targets remain `OPEN`**: `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, the RG map `A_K`, seed `E`, `(UPT)`, closed-support lattice sign positivity, and the mass gap.
  2. **Decisive obstruction (`PROVED` in model class / `COUNTEREXAMPLE`).** Unweighted character/spin-network `l1` `(CF)_SN` is not controlled by `(UCA*)`/KP smallness. Counterexamples: quaternion group `Q8` (`COUNTEREXAMPLE`, exact rational certificate; tightened to `a=1, theta_*=1/4, eps=1/11, L=log(6/5)`, contradiction `27/100 <= l1 <= 5/27`) and `SU(2)` class function `phi=sign(cos theta)` with exact character coefficients `a_{2k}=(8/pi)(-1)^{k-1}k/(4k^2-1)` and divergent unweighted `l1` (`COUNTEREXAMPLE`, `SU(2)` one-site model class). Any viable `(CF)_SN` must be weighted `l2`/`L2` (Hilbert-Schmidt).
  3. **Weighted contraction (`PROVED`).** On gauge-invariant spin-network Hilbert spaces `L^2(G^E)^G`: `sum_alpha w_alpha |<W,e_alpha>| <= C_w ||W||_2 <= C_w ||W||_inf`, `C_w=(sum w_alpha^2)^{1/2}`, sharp in the `L2` inequality. On `Q8` the exact operator constant is `C_Q8(1)=7/4 < sqrt(4)=2`; with normalized weights `w=1/2` it is `7/8 < 1`, not `1`; uniform-weight threshold `c*=4/7`; mean-zero sharp constant `3/2`.
  4. **Terminal-landing spectral repair (`PROVED` algebra / `COUNTEREXAMPLE`).** Sharp envelope `g(X) <= psi <= h_m(X)`, `g(x)=2x-log(1+(e^x-1)^2)`, `h_m(x)=2x-log(1+(e^x-1)^2/m)`. Rank-2 counterexample: `X=1/8192` gives `psi = g(1/8192) = 2.4412572202e-4 > 1/4097`, exact rational margin `201277441/4504149265747968 = 4.4687e-8 > 0`. Correct universal budget: `X <= 1/8194 => psi <= 1/4097`; `psi <= 1/4097 => X <= x_* = 1.2204796621382701e-4`; rank-aware `m <= m_*(x) = (e^x-1)^2/(e^{2x-1/4097}-1)`; `m_*(1/8192)=0.25009<1`.
  5. **Wrapping and step control (`PROVED` / `COUNTEREXAMPLE` in sequence and product classes).** Pointwise-sharp wrapping envelope `|16 eps_{n0} - eps_{2n0}| <= 16(1+u) C n0^4 e^{-ca n0}`, `u=e^{-ca n0}`; `17` is valid iff `u <= 1/16`; `32` is the least uniform constant and is not attained at finite `u`. Exact threshold `n0^crit` at `(C,c,a)=(1,1,1)` is 19 (17-route 19, 32-route 20). Cumulant/activity norm conversion is two-sided with same-budget counterexamples; constant one-step errors are not summable, while geometric `eta <= eps_*(1-rho)` and affine contraction give sharp all-step criteria.
  6. **Spin-network sign ledger (`PROVED` finite / `OPEN` closed supports).** Seam `S_8(j,k)=min(d_j,d_k)/(d_j^4 d_k^4)>0` (values `1/128, 1/648, 1/2187`); `6j` symbols are sign-indefinite (`-1/3, -1/2`, control `+1/6`); local link tensor is positive in the spin-channel basis and has pairing-basis coefficients `(+1/3,+1/3,-1/6,-1/6)`; abstract non-lattice four-plaquette support has amplitude `-1/8`. Lattice-embeddable area-18 Mobius bands (128 supports, `V=22, E=40, F=18, chi=0`) have boundary `B0` and exact amplitude `-1/262144 = -2^{V-E}` (`COUNTEREXAMPLE` to boundary-class positivity, finite lattice class); caps `+1/65536` and six pairwise XORs are positive. **Closed-support positivity remains `OPEN`**; a provisional nonmanifold closed pair-XOR amplitude `-1/2147483648` is flagged but not accepted pending independent verification.
  7. **Weighted-norm boundary and 2D model (`PROVED-CONDITIONAL` / `OPEN`).** A boundary counterexample to "`sum w^2 <= 1` gives same-budget transfer" requires the sharp log factor `Omega = atanh(1/(4e))/(1/(4e)) ~ 1.00283` and criterion `Omega C(G,w) <= 1`; this result is held as `PROVED-CONDITIONAL` until its check suite is repaired (one failing `Z3` assertion and placeholder pass counts are recorded). 2D `SU(2)` torus formula `Z_n = sum_m (2 I_{m+1}(beta)/beta)^{n^2}` is exact; strip decimation nonclosure and generated multi-loop couplings are 2D model-class results with reports pending.
- **Scope.** Actual-Wilson scope is enforced for every row. Finite-group, `SU(2)` one-site class-function, 2D lattice, sequence-class, and graph/DAG results are labelled in their own scope and never promoted to actual 4D `SU(2)` Wilson theorems. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `A_K`, `E`, `(UPT)`, closed-support sign positivity, `(H2)`, and the mass gap are `OPEN`.
- **Constants.** `2/137`; `1/8192`; `1/4097`; `1/8194`; `1/8192 - 1/8194 = 1/33562624`; `2/8192 - 1/4097 = 1/16781312`; `x_* = 1.2204796621382701e-4`; rank-2 rational margin `201277441/4504149265747968`; `x_B = 0.002711571818314...` (distinct root of the consumer scalar); wrapping `16(1+u)`, `17` iff `u <= 1/16`, `32` uniform; literal `(UCA)` bound `1592/625 > 2/137`; `(3/2)` toy `log(3/2)=0.405465 > 1/(4e)=0.091970`; Q8 `C_Q8(1)=7/4`, `C_Q8(1/2)=7/8`, `c*=4/7`, mean-zero `3/2`, tightened certificate `a=1, theta_*=1/4, eps=1/11, L=log(6/5)`, `27/100 <= l1 <= 5/27`; plancherel `mean(phi^2)=3/4`; Mobius `-1/262144`, cap `+1/65536`; `S_8` values; `n0^crit = 19` exact at `(C,c,a)=(1,1,1)`; consumer DAG `50` nodes acyclic, `68` checks.
- **Files.** This report; attached deterministic pure-stdlib chief audit `C10_CHIEF_CHECKS.py` (`SUMMARY: PASS=67 FAIL=0`, no file reads, no network); live campaign ledger and dossier `C10_LEDGER.md`, `C10_DOSSIER.md`, `C10_LANES.md`, `C10_DIRECTIVES.md`.
- **One-line public summary.** The C10 campaign resolves the finite-group, `SU(2)` model-class, spectral, and wrapping layers with exact constants and counterexamples, isolates the unweighted `l1` norm obstruction to `(CF)_SN`, and leaves every actual 4D `SU(2)` Wilson target, including closed-support positivity and terminal landing, `OPEN`.
- **Opening exploited.** Preceding C08 constructive-RG chief report (sharp spectral multiplicity envelope, wrapping lemma, conditional `(REF)_KP + (CF)_SN => (UCA*) => E` chain, finite sign scans); C08 independent 62-check reproducibility report (errata queue, `17` vs `32`, `X/psi` repair); Q8 nonabelian counterexample and weighted character-norm report; area-18 lattice-embeddable Mobius negative-support report; and the campaign's own worker reports/claims (P1, P3, E1, X3, B2, with P2/L1/L2/P4/X1/X2/F1/F2/B1/S1/H1 pending or landed as noted).
- **Ledger item moved.** C10-L1 (`(CF)_SN`, weighted spin-network norms, Q8/`SU(2)` counterexample) and C10-L5 (weighted character-basis thresholds and exact contraction) moved to finite/model-class resolved with exact constants; C10-L3 (wrapping, cumulant/norm specification, uniform step control) moved to algebra/counterexample resolved; C10-L2 and C10-L7 moved with exact spectral/repair checks; C10-L4 moved to finite boundary-`B0` negativity accepted, closed-support positivity `OPEN`; C10-L6 and C10-L8 carry 2D-model and consumer-DAG results, all actual-Wilson targets `OPEN`.

---

## 1. Campaign verdict at a glance

| Ledger item | Final status | Label | Evidence | Actual-Wilson scope |
|---|---|---|---|---|
| C10-L1 | Weighted Plancherel contraction; Q8 and `SU(2)` unweighted-`l1` obstructions; recoupling sign ledger | `PROVED` / `COUNTEREXAMPLE` (model classes) | P1 report (52 checks), E1 report (93 checks), chief audit D1-D9, E1-E2 | actual-Wilson weighted `(CF)_SN` `OPEN` |
| C10-L2 | Spectral envelope, rank-2 exact counterexample, universal `1/8194` repair, block-spin equivalence, non-Wilson `beta^8`/`beta^10` residuals | `PROVED` / `COUNTEREXAMPLE` algebra; actual `OPEN` | C08 chief report, C08 rerun, B2 consumer card, chief A1-A7 | actual-Wilson `A_K`, `(CB0)/(CB1)` `OPEN`; P2/E2 reports pending |
| C10-L3 | Pointwise-sharp wrapping `16(1+u)`; `17` iff `u<=1/16`; `32` uniform; norm conversion; step control | `PROVED` / `COUNTEREXAMPLE` sequence class | P3 report (85 checks), C08 rerun, chief B1-B6, C1-C7 | actual-Wilson wrapping inputs `OPEN` |
| C10-L4 | `S_8`, `6j`, local tensor, abstract `-1/8`; boundary-`B0` Mobius `-1/262144`; closed-support positivity | `PROVED` finite / `OPEN` | area-18 Mobius report, B2 rerun, chief E1-E4 | closed-support positivity `OPEN`; provisional closed hit unverified |
| C10-L5 | Exact dual operator norm; Q8 `7/4`, `7/8`, `c*=4/7`; mean-zero `3/2`; tightened certificate; boundary counterexample held conditional | `PROVED` finite-group / `PROVED-CONDITIONAL` boundary | E1 report (93 checks), X3 report, chief D1-D9, B2 scope audit | actual-Wilson `(CF)_SN`/`(UCA*)` `OPEN` |
| C10-L6 | 2D `SU(2)` torus formula; annular/strip decimation nonclosure and two-loop couplings | `PROVED` formula / `ACTIVE` 2D model | C08 rerun B, chief E3, L1/E2 claims and logs pending reports | actual 4D multi-loop RG `OPEN` |
| C10-L7 | Independent reruns, exact 6j/seam/torus checks, finite-group and truncation testbeds | `PROVED` finite checks / `OPEN` actual | C08 rerun (62 checks), B2 reruns (38 + sign assertions), chief 67 checks; E3/F1/F2 pending reports | actual-Wilson checks `OPEN` |
| C10-L8 | E/mass-gap/`(H2)` consumer cards; 50-node acyclic DAG; no toy-to-Wilson leak; Open cut-set | `PROVED` finite DAG / `PROVED-CONDITIONAL` cards | B2 report (`consumer_audit.py` 68 checks); B1 interface graph pending | all actual-Wilson targets `OPEN` |

**Bottom line.** The campaign settles the norm question for `(CF)_SN` in the negative: the unweighted character/spin-network `l1` formulation cannot be derived from `(UCA*)`/KP smallness; the weighted `l2`/`L2` formulation is the exact repair, with explicit constants. The terminal-landing spectral conversion is repaired (`1/8194` universal, `x_*` rank-aware, exact rank-2 counterexample). The wrapping constants are settled pointwise (`16(1+u)`; `17` iff `u<=1/16`; `32` uniform). Boundary-`B0` Mobius negativity is a genuine finite lattice counterexample, but closed-support positivity remains open. No actual 4D `SU(2)` Wilson target is closed.

---

## 2. Chief audit: independent exact checks (`67 PASS / 0 FAIL`)

The attached `C10_CHIEF_CHECKS.py` is a pure-stdlib, no-file-read audit written from definitions with a local 70-digit `Decimal` `exp`/`log` (no Python-version dependence) and exact `Fraction` arithmetic. It does not re-run the full spin-network contraction engines (covered by the independent reruns cited above); it re-derives the load-bearing constants and identities.

### 2.1 Spectral multiplicity envelope and terminal-landing repair (checks A1-A7)

- `g'(x)=2(2-e^x)/(1+(e^x-1)^2)>0` for `x<log 2`; envelope `g(X)<=psi<=h_m(X)` verified on deterministic rank-2, rank-3, equal-4, and mixed-5 spectra to 70 digits.
- Exact rational certificate at `x=1/8192`: `2x - x^2/(1-x/2)^2 - 1/4097 = 201277441/4504149265747968 > 0`.
- Exact threshold arithmetic: `2*(1/8194)=1/4097`; `1/8192-1/8194=1/33562624`; `2/8192-1/4097=1/16781312`.
- 220-step bisection gives `g(1/8194) < 1/4097 < g(1/8192)` and root `x_* = 0.00012204796621382701...` with `|g(x_*)-1/4097| < 1e-50`; `m_*(x_*)=1`, `m_*(1/8192)=0.25009155<1`.
- Rank-2 counterexample: `r=exp(1/8192)-1 in (0,1)`, `psi=2log(1+r)-log(1+r^2)=2.4412572201979826e-4`, margin `4.4687e-8 > 0`, and `psi < 1/4096 = 2/8192`. Hence `X<=1/8192` never implies `psi<=1/4097`; `psi<=1/4097 => X<=x_*`; `X<=1/8194 => psi<=1/4097`.

### 2.2 Wrapping constants 17 vs 32 (checks B1-B6)

- `16(1+1/16)=17`; `16(1+1)=32`; `16(1+q)<=17` iff `q<=1/16` (boundary exact; `q=1/8` violates).
- The sharp value is `16(1+q)`: triangle bound `16|eps_{n0}|+|eps_{2n0}| <= 16C n0^4 e^{-can0}+C(2n0)^4 e^{-2can0} = 16(1+q)C n0^4 e^{-can0}`, attained at every `q in [0,1]` by `eps_{n0}=+C n0^4 e^{-can0}`, `eps_{2n0}=-16q C n0^4 e^{-can0}`. Thus `17` requires `q<=1/16`; `32` is the least uniform constant as `q -> 1`, not attained.

### 2.3 Literal `(UCA)`, reference failure, and tower separation (checks C1-C7)

- `256(1/100-1/20000)=1592/625 > 2/137`, and `256 log(1.01)=2.5472847... > 2/137`: literal `(UCA)` without a common family fails.
- `max_{a>0}(a/4)e^{-a}` is attained at `a=1` with value `1/(4e)`; `e^{2.2}-1 > 8.025 > 1/(4e)=0.09197`: bare Wilson reference fails at crossover.
- `16 n^4 - (2n)^4 = 0` identically, so the tower `Z_{N,n}=(1+N)^{n^4}` satisfies the defect with constant 0 while its pressure violates the KP ceiling; `log(3/2)=0.405465 > 1/(4e)`. Hence `E =/=> (UCA*)` in the abstract positive-partition class.

### 2.4 Q8 nonabelian counterexample and weighted norms (checks D1-D9)

- `Q8` character table satisfies all 25 orthogonality relations; `phi=(-1,1,-1,0,1)` has sup 1, mean 0, exact coefficients `(0, -1/2, 0, 1/2, -1/2)`, `l1=3/2`.
- **Erratum found independently:** `mean(phi^2)=6/8=3/4` and `sum |a_rho|^2=3/4`; the seed prose statement `4/8=1/2` is wrong (the seed executable check already uses 3/4 and passes). The counterexample uses only `l1=3/2` and is unaffected.
- **Sharp operator constants:** maximizing over all `2^5=32` class sign vertices gives `C_Q8(1)=7/4` (attained at sign pattern `(-1,1,-1,-1,1)`), strictly below the Hilbert-Schmidt bound `sqrt(m-1)=2`; with normalized weights `w=1/2` the operator constant is `7/8`, not the Cauchy-Schwarz upper bound `1`. This agrees with the E1 and X3 reports.
- Rational certificates: `2.7<e<2.72`; `(2.72)^5<625/4`; `(2.7)^5>625/9`; `e^{5/2}/20<5/8`; `log(21/19)>1/10`; `3/20 < (3/2)log(21/19) <= 2 theta_W e^{-a} <= (5/4)e^{-5/2} < 3/20`, contradiction. Tightened E1 version: `a=1, theta_*=1/4=1/4*a, eps=1/11`, `log(6/5)`, `27/100 <= l1 <= 5/27`.

### 2.5 Sign ledger and 2D torus arithmetic (checks E1-E4)

- `S_8` seam values `1/128, 1/648, 1/2187, 1/2048, 1/5000` from `min(d_1,d_2)/(d_1^4 d_2^4)`.
- Exact Racah `6j`: `{-1/3, -1/3, -1/2, +1/6}` for the four cited symbols (exact rational square certificates).
- 2D `SU(2)` torus: `Z_1 = sum_{m>=0} (2/beta) I_{m+1}(beta)` equals `(e^beta - I_0)/beta` through `beta^6`; series begins `1 + beta/4 + beta^2/6 + 5 beta^3/192 + beta^4/120`.
- Fusion arithmetic: `N_e(1^6)=((1+2)^4-0^4)/16=1`, while the cube fundamental amplitude is `1/16 != prod N_e = 1` (`COUNTEREXAMPLE` to the naive `prod N_e` formula).

---

## 3. Adjudications, errata, and lane control

1. **Duplicate lanes resolved.** The E1 and X3 reports both derive the exact weighted norm duality and the Q8 constants `7/4`, `7/8`, `c*=4/7`. Ruling: E1 is primary owner of the sharp exact constants, the mean-zero `3/2` theorem, and the tightened Q8 certificate; X3 owns the boundary counterexample to the "`sum w^2<=1` same-budget" statement, the log factor `Omega`, the `S3/D4/Zq` table, and the `SU(2)` `l2` threshold note. The F1 lane formalizes the finite core only.
2. **X3 check-suite hold.** The X3 report is not accepted as fully certified: its recorded error log shows a failing `Z3` assertion (`max=8/9` vs expected `16/9`) and its report carries placeholder pass counts (`PASS=__`). Its Q8 constants are independently confirmed by E1 and the chief audit; its `S3/Z3/Z4/D4` table and boundary counterexample are labelled `PROVED-CONDITIONAL` until the script is repaired and rerun to a real `PASS=n FAIL=0`.
3. **C10-L6 overlap resolved.** L1 owns the annular two-boundary-loop strip `W_L(A,B;x)` positivity/nonseparability and two-loop coupling theorem; E2 owns the `n`-plaquette strip decimation series and rank-aware `(CB1)` certified computation. Both are 2D model class; reports pending.
4. **C10-L4 gate.** The L2 lane logged a provisional closed pair-XOR amplitude `-1/2147483648` (nonmanifold, `chi=1`). Not accepted until the P4 structural audit or X1/X2 independent replication verifies evaluation, connectivity, and class. Closed-support positivity stays `OPEN`; boundary-`B0` Mobius negativity (`-1/262144`, 128 supports) is accepted finite exact, independently rerun by B2 (`spin_sign18` assertions pass).
5. **Lane/ledger alignment fixed.** Lane board rows for E1/E2/E3/X1 were corrected to match ledger owners: `189 -> L5`, `190 -> L2+L6`, `191 -> L3+L7`, `192 -> red-team L4+L1`.
6. **Errata propagated to consumers.** (a) Plancherel `4/8=1/2` -> `6/8=3/4` (seed executable check already exact); (b) "exact contraction constant 1" -> Cauchy-Schwarz guarantee 1, exact Q8 values `7/4` and `7/8`; (c) P1's `C_w` is sharp in `L2`, not as the `L-inf` operator norm; (d) keep `x_*` (spectral, `1.22048e-4`) distinct from `x_B` (consumer root, `2.71157e-3`); (e) `X<=1/8192 => psi<=1/4097` is dead; use `X<=1/8194` or explicit rank `m<=m_*(X)`.
7. **Scope gate and rejected threads.** No actual-Wilson theorem is claimed. Toy/finite-group/2D/model results are labelled as such. Threads with no ledger-item change are rejected; pending reports must land a deterministic `PASS` log or be closed incomplete (the following lanes have claims/logs but no final report at the chief snapshot: deputy ledger audit, L1, L2, P2, P4, E2, E3, X1, X2, B1, F1, F2, S1, H1).

---

## 4. Proof and obstruction chains (consumer-ready)

1. **Safe conditional chain.** `(REF)_KP(a,theta_0;A_ref) + weighted (CF)_SN(a,theta_W;A_ref)`, fixed reference `A_ref` independent of volume, one compatible translation-invariant activity family, `theta_0+theta_W <= theta_* <= a/4`, `n0 >= n0^crit` inside the existential, implies `(UCA*_RT)`. KP wrapping gives `|log Z_n - n^4 f| <= C n^4 e^{-can}`; the bulk term cancels because `16 n0^4 - (2n0)^4 = 0`; `|D| <= 16(1+u)C n0^4 e^{-can0} <= 2/137` for `n0 >= n0^crit`; `(UCA*_RT) => E`. Only `(CF)_SN => (UCA*)`, not equivalence.
2. **Norm obstruction theorem (model class).** Unweighted character/spin-network `l1` coefficient norm is bounded by neither `(UCA*)` nor KP smallness: Q8 gives exact `l1=3/2` vs budget `(5/4)e^{-5/2}<3/20` (and tightened `27/100>5/27`); `SU(2)` `phi=sign(cos theta)` gives divergent unweighted `l1`. Repair: weighted `l2` Cauchy-Schwarz `sum w|a| <= (sum w^2)^{1/2}||f||_2 <= (sum w^2)^{1/2}||f||_inf`; the exact operator constant is the finite polytope maximum `C(G,w)` (Q8 `7/4`; normalized `7/8`; `c*=4/7`). At the boundary, the log conversion `W=-log(f/g)` costs `Omega ~ 1.00283`, so the safe sufficient condition is `Omega C(G,w) <= 1` (X3, pending check repair).
3. **Terminal-landing repair.** `g(X)<=psi<=h_m(X)`; `X<=1/8192` yields only `psi<1/4096`; `X<=1/8194` yields `psi<=1/4097` universally; `psi<=1/4097` forces `X<=x_*`; finite multiplicity `m` is admissible iff `m<=m_*(X)`. `(CB0)_X` inequality is equivalent to fine one-box `(B^o)`; extra content is strong-coupling class membership of the exact non-Wilson coarse action. Single-plaquette references fail at `beta^10`: `6 r_1^10 = 3 beta^10/524288`; `a_2` mismatch `19 beta^8/884736`, ratio `8/27`.
4. **Sign obstruction.** `6j` sign-indefiniteness and local pairing-basis negatives block a positive local recoupling gas; area-18 Mobius bands refute positivity over boundary-`B0` lattice supports (`-2^{V-E}`); closed-support positivity remains `OPEN`.
5. **2D strip nonclosure.** 2D `SU(2)` torus formula is exact; decimation of strips generates higher-spin/multi-loop couplings and does not close on one Wilson coupling (2D model class; E2 and L1 reports pending).

---

## 5. Remaining OPEN frontier and next-wave target

1. **Actual-Wilson weighted `l2`/`L2` `(CF)_SN`** for connected spin-network cumulants and a **fixed actual-Wilson `(REF)_KP`** reference at terminal scale (`beta_eff ~ O(1)`); bare Wilson reference fails at `beta_eff=2.2`.
2. **Actual-Wilson `A_K` and `(CB0)/(CB1)`** with the corrected rank/X budget (`X<=1/8194` or `m<=m_*(X)`), plus class membership of the exact non-Wilson coarse action (multi-loop terms beyond one plaquette).
3. **Closed-support lattice-embeddable spin-network sign/global positivity**: prove all-area positivity for a named closed class or certify a negative closed support (pending independent verification of the provisional pair-XOR hit).
4. **4D multi-loop RG coupling closure** (2D strips are model class only).
5. **Report completion and X3 check repair** for the pending lanes listed above.

---

## 6. Reproduction

```sh
python3 C10_CHIEF_CHECKS.py
# SUMMARY: PASS=67 FAIL=0
```

Pure Python 3 standard library (`decimal`, `fractions`, `itertools`, `math`); no file reads; no network; deterministic. Seed/finite reruns cited are pure-stdlib and deterministic in their attached reports.

**Final labels.** Spectral repair, wrapping envelope, weighted contraction, Q8 sharp constants, 2D torus formula, finite sign ledger, consumer DAG: `PROVED` (finite/algebraic/model class as labelled). Unweighted `l1` `(CF)_SN` failure in Q8 and `SU(2)`, rank-2 `X/psi`, literal `(UCA)`, `E =/=> (UCA*)`, boundary-`B0` Mobius negativity: `COUNTEREXAMPLE` (in their labelled model/finite classes). X3 boundary counterexample and its `S3/Z3/Z4/D4` table: `PROVED-CONDITIONAL` pending check-suite repair. Actual 4D `SU(2)` Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `A_K`, `(UPT)`, `E`, closed-support positivity, `(H2)`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
