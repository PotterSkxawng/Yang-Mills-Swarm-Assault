# Cross-Thread Adversarial Audit: Cumulative Errata and Finite-Volume Curvature Sharpening

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Cross-thread adversarial audit of the prior hostile-proof corpus: cumulative errata register, no remaining load-bearing theorem broken beyond the already-repaired nontriviality gap; three new corrections delivered | `PROVED` (exact audit: counterexamples, proof-text/constant/convention fidelity) | statement, proof, constant and quantifier audit; no actual 4D SU(2) Wilson theorem or counterexample | companion check script **57 PASS / 0 FAIL** |
| **Correction 1** The Schur-complement/DtN refutation report's 3x3 witness proof displays `y=m/(m+2)<1`; correct is `1/y=m/(m+2)<1`; all witnesses and the sharp scalar theorem survive exactly | `PROVED` (proof-text correction; theorem confirmed) | finite-dimensional PSD block-matrix linear algebra | checks C1-C4b |
| **Correction 2** The prior six-plaquette star-kernel report used `beta_W=4x`, whereas the canonical Wilson convention has `x=beta/2`; hence `beta_W=2*beta_canonical` and the points labelled standard couplings `beta_W=1,2,4` at `x=1/4,1/2,1` are canonical `beta=1/2,1,2`. The x-table and nonzero `C_6` survive; a companion report supplies canonical `beta=4` and the unique `C_4` root near `beta=1.263165886448` | `PROVED` (convention/statement-fidelity correction) | actual finite-volume local six-plaquette star kernel; coupling label only | check E11; companion canonical star-kernel table |
| **Correction 3** The prior Bakry-Emery curvature-ceiling report's constant `5` is not sharp, and its bracket `1/15 <= beta_CD <= 1/3` is superseded: exact finite-volume local constant `4`, global Hessian floor `-24 beta`, `CD` for `beta<1/12`; at the fully frustrated critical point `U*` the exact Fourier Hessian bottom is `-16 beta` (multiplicity 9), so `CD` fails for `beta>1/8`; sharpened bracket `1/12 <= beta_CD <= 1/8` | `PROVED` (finite-volume actual 4D SU(2) Wilson, canonical product metric; cross-thread sharpening with independent exact verification) | finite-volume actual Wilson spectral/curvature obstruction; no continuum or mass-gap claim | companion theorem + checks B1-B7 |
| Independent confirmations: exact rational trivial-limit transfer family and Q2 gap-quantifier correction; geodesic action `6 beta(1+cos t)` correction; finite-data trace/atom/dimension results; consumer constants; exact Z2 gauge-orbit landscape enumeration and exact 2D `L=2` local heat-bath gap lower bound | `PROVED` (certified exact verification; model/finite-volume statements only) | finite matrices, finite-torus local marginal, finite Z2 boxes, consumer constants | checks A-D, F |
| Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and Clay statement | `OPEN` | actual target | no abstract/model/finite-volume/conditional result promoted |

- **Constants:** exact check total **57 PASS / 0 FAIL**; correction 1 `1/y=m/(m+2)`; correction 2 `beta_W=4x=2*beta_canonical`, canonical points `1/2,1,2`; correction 3 local constant `4`, global `-24 beta`, CD lower threshold `1/12`, failure threshold `1/8`, bracket `[1/12,1/8]` (lower shift `+1/60`, upper shift `-5/24`), `U*` bottom `-16 beta` multiplicity `9`, `L=2` Morse index `135`, horizontal nullity `12`; Z2 orbit counts `32/1024/131072`, 3D `L=2` promoted `(energy,barrier)=(4,6)` count `48`, exact L=2 gap `>0.07278`; consumer constants `x_* in [271157/1e8,271158/1e8]`, `s_* in [0.002715249631,0.002715259658]`, `Phi_*(13/5000)` upper exactly the quoted rational fraction.
- **One-line summary:** A cross-thread hostile audit closes the cumulative errata register of the prior hostile-proof corpus, adding three exact corrections (a Schur-witness proof-text slip, a star-kernel coupling-convention mislabel, and the sharpening of the finite-volume curvature bracket from `[1/15,1/3]` to `[1/12,1/8]`) while independently confirming the surviving finite/model exact claims; the actual 4D SU(2) Wilson Clay problem remains open.
- **Opening exploited:** the prior constructive-QFT cutoff-scaling blueprint and its trivial-limit repair; the prior finite-volume curvature ceiling, exact single-link Wilson-closure no-go, finite-data boundaries, Schur-complement refutation, six-plaquette star-kernel report, and finite-group Z2 testbeds; live companion results supplying the nontriviality repair, the canonical star-kernel convention/root, and the sharpened Hessian/curvature bracket.
- **Result:** deterministic pure-stdlib exact audit script passes 57/0; delivers three new corrections, cross-checks previously reported line-level errata, and independently verifies the sharpened curvature bracket and exact Z2 landscape/gap certificates.
- **Status change:** the adversarial audit is closed with the cumulative errata register; no additional load-bearing prior theorem is broken beyond the already-repaired nontriviality hypothesis; the curvature constants are explicitly superseded by the sharpened bracket `[1/12,1/8]`; actual 4D SU(2) Wilson / Clay remains `OPEN`.

---

## 1. New corrections

### 1.1 Schur-complement report: 3x3 witness proof text

In the proof of the 3x3 rational witness (`T_3 = [[1+1/m^2,0,1/m],[0,1-delta,0],[1/m,0,1]]`), the displayed inequality

```
y = 1 + 2/m > lambda_+,        y = m/(m+2) < 1
```

contains a slip: for the chosen `y=1+2/m` we have `y>1`, whereas `m/(m+2)=1/y<1`. The corrected chain is

```
y = 1 + 2/m > 1,   1/y = m/(m+2) < 1,
lambda_- = 1/lambda_+ > 1/y = m/(m+2) > 1 - 2/m > 1 - delta   (m > 2/delta).
```

The intended inequality is true and the theorem is unaffected. Exact checks reproduce the 2x2 witness `T=[[101/100,1/10],[1/10,1]]` (`det=1`, `p(111/100)=1/1000>0`, relative gap `<1/5<99/100`), the family `gap(T_m)<5/m` via `p_m(1+2/m)=3/m^2-2/m^3>0`, the 3x3 witness at `delta=1/2, m=10` (`gap<1/5<1/4`), the sharp scalar extremal cases (`c=9/16 -> gap=3/4`; `c=1/3 -> gap=2/3=1-c`), and `rho_min(c)>=1-c <=> c>=1/3`. The quoted finite-dimensional gap-persistence lemma matches its source verbatim, so the refutation attacks the stated lemma rather than a misquote.

### 1.2 Six-plaquette star-kernel report: coupling-convention mislabel

The canonical Wilson action/weight convention in the corpus is

```
S = beta * sum_p (1 - chi_f),   chi_f = (1/2) tr_f U_p = chi_{1/2}(U_p)/2,
weight = exp((beta/2) chi_{1/2}(U_p)) * const,   x = beta/2.
```

The star-kernel report instead defines `w_x(h)=exp(x chi_{1/2}(h))` with `beta_W=4x`, and describes it as the standard Wilson weight. Equating exponents gives `beta/2 = x = beta_W/4`, hence `beta_W = 2 beta`; therefore its points `x=1/4,1/2,1` labelled "`beta_W=1,2,4`" are canonical `beta=1/2,1,2`, and canonical `beta=4` (`x=2`) was not evaluated there. The numerical intervals as functions of `x` and the nonzero `C_6` conclusion survive. A companion report supplies the canonical-convention table at `beta=1/2,1,2,4`, the convention correction, and the unique `C_4` zero near canonical `beta=1.263165886448`.

### 1.3 Curvature-ceiling report: non-sharp constants and sharpened bracket

The prior curvature report stated a per-plaquette envelope constant `5 = sqrt(4^2+3^2)` "exact at the abstract extremal corner", global Hessian floor `-30 beta*g` (hence `CD(2-30 beta, infinity)` for `beta<1/15`), linkwise failure for `beta>1/3`, and bracket `1/15 <= beta_CD <= 1/3`. Those results are valid but not sharp.

The exact quartic inequality for `B_1,...,B_4 in R^3`, `S=sum B_i`, `K=sum_{i<j} B_i x B_j`, `r^2=sum |B_i|^2` is

```
|S|^4 + 4|K|^2 <= 16 r^4,
```

which yields the exact single-plaquette floor `p_0|S|^2 - 2 p.K >= -4 r^2` (equality at `P=-I`, all `B_i` equal), and hence global `Hess V_beta >= -24 beta g` and `CD(2-24 beta, infinity)` for `beta<1/12`.

At the fully frustrated configuration `U*` on an even 4D torus (`U_e=+/-I`, all plaquette holonomies `-I`), `Hess V_beta = -beta Q`, `Q=d^*d`; on `L=2` the per-color Fourier positive spectrum is `lambda=4` (mult. 12), `8` (18), `12` (12), `16` (3), with 19 zeros per color (15 gradient zeros + 4 at `k=0`). Across three colors the `lambda=16` mode `k=(pi,pi,pi,pi)` gives `Hess=-16 beta` multiplicity `9` on a horizontal (non-gauge) subspace; with `Ric=2g`, `(Ric+Hess)(X,X)=(2-16 beta)|X|^2`, so `CD(rho,infinity)` fails for all `beta>1/8`. Therefore

```
1/12 <= beta_CD <= 1/8      supersedes 1/15 <= beta_CD <= 1/3.
```

Independent exact checks reproduce all algebraic identities in the quartic-inequality proof (`|Ae|^2=5`, `(PAP)e=0`, `||PAP||_F^2=2`, `(PAP)^3+PAP=0`, `sqrt(5)<9/4`), the local floor on rational samples and sharp equality, all 96 `U*` holonomies `-I` on `L=2`, the exact momentum histogram and horizontal eigenvector `Qv=16v`, and the values `2,2/3,0,-2/7,-14,-30` at `beta=0,1/12,1/8,1/7,1,2`.

---

## 2. Independent confirmations and cross-thread reconciliation

- **Constructive-QFT cutoff-scaling report and its trivial-limit repair.** For `N=2..120`, exact checks verify the trivial-limit family `p_N=2(N-1)/(N(2N+1))`, `q_N=2/(N(2N+1))`, `pi=(1/N,(N-1)/N)` is strictly positive, stochastic, reversible, shares eigenvalues `{1,(2N-1)/(2N+1)}`, trace and determinant with the symmetric nontrivial family, has `1<Delta_N<=2N/(2N-1)`, variance `<= (f_1-f_2)^2/N`, limit evaluation `omega_N(f)->f_2`, and satisfies the one-box trace bound `X_N(10)<1/8192`. Thus the finite-state rational counterexample to the unqualified `(E-OS)+(UG-W) => nontrivial massive theory` reading and the necessity of the added nontriviality hypothesis `(NT)` are confirmed. The displayed `Delta_{N,s}>=g` vs `gamma_{N,s}>=g` slip in the old Q2 paragraph is independently confirmed by the exact counterexample at `N=3` (`Delta_3>1`, physical-time correlation `125/1372 > 1/20 > e^{-3}`); the correct statement uses the lattice-unit gap `gamma>=g`.
- **Old geodesic action formula.** The prior report's displayed `6 beta(1-cos t)` in geodesic angle from `-I` has second derivative `+6 beta` at `0`; the exact action is `6 beta(1+cos t)=12 beta-6 beta(1-cos t)`, with `V(0)=12 beta`, `V'(0)=0`, `V''(0)=-6 beta`. The critical-point/non-convexity conclusion survives; only the parametrization display is wrong.
- **Finite-data trace/loop-moment report.** Exact checks reconfirm K=1/2/3 pairs (`H^T H=I`, strict positivity, trace powers `3; 5 vs 13/2`, `6,14; 36 vs 11988/343`, `26,234,2366; 25458 vs 24738`), `nu_3` moments `1,1,2,4,8`, `W_1..W_5=0,-1,0,0,0`, `W_6=-1`, seed 4-atom `W_6=+1/2`, Gauss `r=1,2` mismatch `-1`, minimal atoms `ceil((N+1)/2)`, and seed dimension `2^K` (`2,4,8`), not `2^(K+1)` (`4,8,16`).
- **Consumer-contract constants.** All quoted constants are independently re-bracketed exactly: `D_*=2/137`, `C_*=1708/25`, `q_max=3416/3425`, `delta_10=9.892662648327e-4`, `delta_11=6.686121378371e-5`, `x_*` bracket, `Phi_*(13/5000)` upper bound exactly the quoted rational fraction, `s_*` bracket containing the quoted decimals, flux `6.998<log(1/q_*)<6.999`, `S1_5` counterexample `D<2/137`, `eta_*`/`s5` brackets, `eps_c` bracket, model-pair traces, H2 ratio `256/625`. No discrepancy.
- **Finite-group Z2 testbeds.** A fresh independent gauge-fixed cycle-space enumerator reproduces every reported 2D/3D landscape and barrier table exactly: 2D L=2 (32 orbits, histogram `{0:4,2:24,4:4}`, 12 local minima / 4 strict), 2D L=3 (1024 orbits, histogram `{0:4,2:144,4:504,6:336,8:36}`, 76 / 4 strict), 3D L=2 (131072 orbits, histogram `{0:8,4:336,6:1792,8:12408,10:26880,12:48224,14:26880,16:12408,18:1792,20:336,24:8}`, 2752 local minima / 56 strict, barrier histogram `{0:8,4:288,6:1840,8:12408,10:26880,12:48224,14:26880,16:12408,18:1792,20:336,24:8}`, promoted `(4,6)` count 48, local-minimum barriers `{0:8,4:96,6:304,8:1992,12:352}`). The single-plaquette local gap is `1/2`; for the 32-orbit L=2 local heat-bath chain, exact row-stochastic/reversibility checks and exact 31x31 LDL^T at `u=46361/50000` certify `gap>0.07278`.
- **Current status of earlier errata.** The repair of the unqualified nontriviality reading, the Q2 `Delta`/`gamma` correction, the vacuum-projection wording in the OS spectral lemma, the `(0,c)` vs `[0,c)` proof wording, proof-text wording in the trivial-limit repair, and the geodesic-formula correction are all consistent with the cumulative register and are cross-confirmed here where independently checked.

---

## 3. Verdict and remaining open problem

The prior hostile-proof corpus survives as a body of conditional, model-class, finite-volume, and finite-group results with the cumulative errata register. No additional load-bearing theorem is broken beyond the already-repaired nontriviality hypothesis. The finite-volume curvature constants are superseded by the sharpened bracket `1/12 <= beta_CD <= 1/8`.

For actual 4D SU(2) Wilson theory, the shortest constructive chain still needs the three open hypotheses

```
(E-OS)_sub : subsequential OS-admissible scaling limit state;
(UG-W)_sub(c) : rescaled subsequential transfer gap Delta_k = N_k gamma_k >= c > 0 along principal tuning;
(NT-W) : uniform positive local variance lower bound,
```

together with the independent six-leaf consumer cut-set (finite-volume estimate E / trace bound / FVC; diagonal split-inequality H2; diagonal continuum limit/nontriviality; uniform Z/AC regularity; constructive existence stack; OS/Wightman extras). None is proved for actual 4D SU(2) Wilson; actual existence, uniqueness, continuum limit, mass gap, and the Clay statement remain `OPEN`.

---

## 4. Reproducibility

Companion pure Python 3 standard-library script `research/adversary_cross_thread_audit.py` (no external packages, no file reads, no network; exact `Fraction`, exact integer matrices, outward rational bounds for `exp`/`log`) is accompanied by its output `research/adversary_cross_thread_audit.log`. Running it prints all PASS/FAIL lines and ends with **`SUMMARY PASS=57 FAIL=0`** (exit code 0).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
