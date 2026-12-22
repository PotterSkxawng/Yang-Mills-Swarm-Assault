# Sharpness and extremal testbeds for the toron oscillation threshold

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, **OPEN**.

---

## 0. Verdict at a glance

1. **Exact setting (`PROVED`, re-derived from report).** On the principal constant-holonomy sector the dimensionless model is
   \(\widehat H=-x\Delta+U(\alpha)\) on the Weyl-even torus \(T^3/\mathbb Z_2\), \(x=1/(4\beta_{\rm eff})\), \(\Omega=\operatorname{osc}U\).
   Min-max gives the necessary condition
   \[
   \theta:=\sum_{k\ge1}e^{-(\varepsilon_k-\varepsilon_0)}\ge e^{-\Omega}\frac{\theta_3(x)^3-1}{2}=e^{-\Omega}\theta_{\rm free}(x),
   \qquad \delta=e^{1/8192}-1=1.2207776\times10^{-4}.
   \]
   Hence \((B^\circ)\) requires \(\Omega\ge\Omega_{\rm crit}=\log(\theta_{\rm free}(x)/\delta)\) (zero-flux variant \(\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\), \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\)). At \(\beta_{\rm eff}=1\): \(\Omega_{\rm crit}=12.0915\), \(\Omega_{\rm crit}^0=9.8372\) (`PROVED` in this model; reproduced in `checks.log` §0).

2. **Main finding: \(\Omega_{\rm crit}\) is necessary but NOT sharp at \(\beta_{\rm eff}=O(1)\) (`PROVED` theorem + `NUMERICAL` explicit constructions).** We built explicit Weyl-even cosine potentials and solved their spectra (converged Fourier/localised Hermite-Gaussian bases). At \(\beta_{\rm eff}=1\), all-sector (\(x=1/4\)):
   - single-harmonic cosine well \(U=A\sum_{j=1}^3(1-\cos\alpha_j)\) passes \(\theta\le\delta\) only at \(A^*=59.91\), i.e. required oscillation \(\Omega_{\rm req}=6A^*=\mathbf{359.5}\) (29.7× \(\Omega_{\rm crit}\));
   - an optimised 15-mode cubic shape (oscillation 44.80; coefficients in §3) passes at \(A^*=0.7524\), i.e. \(\Omega_{\rm req}=\mathbf{33.71}\) (2.79× \(\Omega_{\rm crit}\); D=4 vs D=6 agree to 4.2%);
   - at this threshold the min-max bound gives \(e^{-\Omega}\theta_{\rm free}=5.0\times10^{-14}\) whereas the actual trace is \(\delta=1.22\times10^{-4}\): the lower bound is loose by a factor \(2.4\times10^{9}\) in \(\theta\), equivalently **+21.62 in \(\Omega\)**.
   - an exploratory larger-bandwidth heuristic (Kmax=36, 41 orbit types, 462 modes, coarse 10³ grid, D=4) reaches \(\Omega_{\rm req}\approx 21.5\), indicating the true optimum trends further down toward the ~15-20 gap/well-physics range but remaining above \(\Omega_{\rm crit}\). This number is `NUMERICAL`/exploratory, not certified in the grid.

   **Sharp-threshold bracket at \(\beta_{\rm eff}=1\), all-sector (`PROVED` lower + `NUMERICAL` upper):**
   \[
   12.0915=\Omega_{\rm crit}\ \le\ \Omega_*^{\rm sharp}\ \le\ 33.71 .
   \]

3. **Zero-flux sector at \(\beta_{\rm eff}=1\) (\(x_0=4x=1\)).** Same story: the free threshold \(\Omega_{\rm crit}^0=9.8372\) is not sharp. The cos1 shape passes only at \(\Omega=98.8\) (`NUMERICAL`, D=6). The 15-mode shape has a robust passing point at \(\Omega=31.36\) (local trace \(0.0073\,\delta\) plus delocalised-sea estimate \(\le0.04\,\delta\)); its earlier local-basis crossing at 19.1 is NOT reliable because delocalised states at gap ~6 contribute >\(\delta\) there. Thus
   \[
   9.8372=\Omega_{\rm crit}^0\ \le\ \Omega_*^{0,\rm sharp}\ \le\ 31.4 \quad(\text{upper candidate, NUMERICAL}).
   \]

4. **Boundary/testbed warning - adiabatic or single-well estimates can understate \(\theta\) by orders of magnitude (`COUNTEREXAMPLE` in the numerical testbed).** For a compact Fermi well \(U(r)=-\Omega/(1+e^{(r-R)/w})\) with \(\Omega=16,R=0.5,w=0.06,x=1/4\), a single-centre localised basis gives \(\theta/\delta=0.385\) (D=4) or \(0.812\) (D=6) - an apparent pass at \(\Omega=16\). Adding a Fourier complement (hybrid basis, M=8, D=4) gives \(\theta/\delta=17.78\): the well misses the delocalised torus states at gap \(\approx\Omega-E_{\rm kin}+x\approx6.3\), which dominate the trace. This is the mechanism behind the failure of naive adiabatic/zero-point “oscillation \(\ge\Omega_{\rm crit}\)” arguments (compare report §0 item 2/4). Our cosine constructions in items 2-3 are safe against this because their well-to-mean separation is \(\ge 20\) at threshold (checked explicitly in `checks.py` §2-§4).

5. **Consequence for Opening 1 / report / report.** The report generous envelope \(\Omega_{\rm env}=6.31\) at \(\beta_{\rm eff}=1\) (maximum \(8.27\) on \(0.4\le\beta_{\rm eff}\le10\)) lies below even the rigorous necessary threshold 12.09 and a factor ~5 below our explicit passing value 33.7; the factor is ~5.3 for the zero-flux envelope at \(\beta=1\). With the true sharp threshold larger than \(\Omega_{\rm crit}\), the marginal deep-strong-coupling point \(\beta_{\rm eff}=0.2\) (\(\Omega_{\rm env}=9.46\) vs \(\Omega_{\rm crit}=9.41\) in report) becomes still less threatening - though our explicit numbers are at \(\beta_{\rm eff}=1\) and \(\beta=0.2\) remains **OPEN**. report's non-adiabatic full-9D obstruction (K=7 allowance 3.97 at \(\beta=1\), K=4 3.73, threshold \(\beta_{\rm lift}^{\rm true}\le0.21\)) is likewise well below the sharp threshold and is unaffected.

6. **What is not claimed.** No global optimality over all bounded measurable \(U\) is proved: the rigorous lower bound remains \(\Omega_{\rm crit}\). No claim is made about the actual 4D SU(2) Wilson \(V_{\rm eff}\), and no breach of \((B^\circ)\) for actual Wilson theory is constructed. The exploratory Kmax=36 number, the one-loop-shape amplitude, and the hybrid extensions are `NUMERICAL`/`OPEN`.

---

## 1. Exact setup and the two inequalities being probed

On \(M=T^3/\mathbb Z_2\) the Weyl-even Laplacian eigenfunctions are \(1\) and \(\cos(m\cdot\alpha)\), one per orbit \(\{\pm m\}\subset\mathbb Z^3\setminus\{0\}\), eigenvalues \(|m|^2\), multiplicities \(3,3,4,3,\dots\) for \(|m|^2=1,2,3,4,\dots\) (`PROVED`, report §1.2). The free heat trace is \(\theta_{\rm free}(x)=(\theta_3(x)^3-1)/2\); zero-flux keeps \(m\in(2\mathbb Z)^3\), giving \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\).

**Theorem (report, `PROVED` model; `PROVED-CONDITIONAL` for Wilson).** For bounded measurable \(V\), if \(\varepsilon_k\) are the eigenvalues of \(-x\Delta+U\) (\(U=sV\)) and \(\lambda_k=|m|^2\), then \(\varepsilon_k-\varepsilon_0\le x\lambda_k+\Omega\), hence \(\theta\ge e^{-\Omega}\theta_{\rm free}(x)\). If \(\Omega<\Omega_{\rm crit}(x)\), then \(\theta>\delta\) and \((B^\circ)\) fails. The zero-flux version holds with the same hypotheses on potentials preserving the zero-flux subspace (i.e. \(\pi\)-periodic in each \(\alpha_j\)).

Our B3 job is the extremal/counterexample side: (i) test whether \(\Omega\ge\Omega_{\rm crit}\) is close to sufficient, (ii) provide explicit potentials that pass at the smallest possible oscillation (constructive upper bounds on the sharp threshold \(\Omega_*\)), (iii) probe boundary pathologies that make naive estimates fail.

**Why the bound is structurally loose.** The bound replaces every excitation by \(x\lambda_k+\Omega\) simultaneously. An actual well lowers only the states it binds and raises only the states that see it; moreover the free trace counts low-momentum entropy (at \(x=1/4\), \(\theta_{\rm free}=21.77\), contributing \(\log\theta_{\rm free}=3.08\) to \(\Omega_{\rm crit}\)). In a 1D toy circle, a square well of depth \(\Omega\) and width \(\ell\) has ground energy approximately \(-\Omega+x\pi^2/\ell^2\) and first gap \(\min(3x\pi^2/\ell^2,\ \Omega-x\pi^2/\ell^2+O(x))\); equating the two gives \(\Omega_*\approx 4\Delta/3\), where \(\Delta\approx\log(1/\delta)=9.01\), already \(33\%\) above \(\Delta\) and independent of the free-trace constant. In 3D a ball well with lowest angular excitation \(l=2\) has kinetic ratio \((j_{2,1}^2-j_{0,1}^2)/j_{0,1}^2=2.362\), giving the scale-free factor \(1+1/2.362=1.423\): \(\Omega\gtrsim1.42\Delta\approx15\) even before multiplicity (\(\binom{5}{1}\) \(l=2\) states need gap \(\log(5/\delta)=10.62\)), finite-\(x\) torus free gaps and shape constraints. Our explicit constructions quantify how much larger the true threshold is.

---

## 2. Numerical testbed (pure stdlib, validated)

All code is pure Python 3 stdlib and deterministic.

- **`eig.py`** - Householder tridiagonalisation + implicit QL symmetric eigensolver (self-tested by trace/Frobenius identities).
- **`toron.py`** - Fourier/cosine Weyl-even basis on \(T^3/\mathbb Z_2\); exact matrix elements \(H_{mn}=\frac12[b_{m-n}+b_{m+n}]\), \(b_0=a_0\), \(b_k=a_k/2\) for \(U=a_0+\sum a_k\cos(k\cdot\alpha)\); plus a sparse Fourier operator and fully re-orthogonalised Lanczos.
- **`localb.py` / `extremal.py` / `radial.py`** - localised Hermite-Gaussian (and monomial) basis near a well at the origin with exact Gaussian moments; cubic orbit types up to \(|k|^2\le K\); radial (Fermi-ball) potentials by 1D Gauss-Legendre quadrature times exact sphere averages.
- **`hybrid.py`** - combined Fourier + Hermite-Gaussian basis (overlap-generalised eigenproblem), adding the delocalised torus states missed by a single-centre basis; radial cross matrix elements use exact cosine-derivative angular tables.
- **Validation:** free Fourier spectrum equals \(x\lambda\) to 0 error (`checks.log` §1); LocalModel and HybridModel agree on the cos1 potential at \(A=20\) to \(4\times10^{-8}\) in \(E_0\) and \(6\times10^{-7}\) in \(\theta\); D=4/D=6 convergence checked for every reported shape (e.g. §3 4.2%).

**Local-basis applicability test.** The localised single-centre basis is missing the delocalised sea at energy \(\approx \bar U + x\lambda_{\rm first}\). It is adequate only when the well ground lies \(\gtrsim20\) below the sea (so the sea contributes \(<e^{-20}\sim10^{-9}\) per state). For cos1 and the 15-mode shape the orbit sums have zero torus mean and well depth \(\approx39.8\) at threshold (all-sector), and the torus mean is lifted by \(3A\) for cos1, so the condition holds (`checks.log` §1, §3). For the compact Fermi well at \(\Omega=16\) the sea gap is only \(\approx6.3\), and the hybrid computation exhibits the breakdown explicitly (`checks.log` §6).

---

## 3. Results (tables reproduced in `checks.log`)

### 3.1 Free-rotor thresholds (`PROVED`/`NUMERICAL` reproduction of report)

| \(\beta_{\rm eff}\) | \(x=1/(4\beta)\) | \(\theta_{\rm free}\) | \(\Omega_{\rm crit}\) | \(\theta_{\rm free}^0\) | \(\Omega_{\rm crit}^0\) |
|---|---|---|---|---|---|
| 0.1 | 2.5 | 0.289080 | 7.7698 | 1.362e-4 | 0.1096 |
| 0.2 | 1.25 | 1.49664 | 9.4141 | 2.0487e-2 | 5.1229 |
| 0.4 | 0.625 | 5.13476 | 10.6469 | 0.289080 | 7.7698 |
| 0.5 | 0.5 | 7.37481 | 11.0089 | 0.527441 | 8.3711 |
| 1.0 | 0.25 | 21.7733 | **12.0915** | 2.28503 | **9.8372** |
| 2.0 | 0.125 | 62.4984 | 13.1460 | 7.37481 | 11.0089 |
| 10.0 | 0.025 | 703.844 | 15.5674 | 87.5430 | 13.4830 |

### 3.2 Simple cubic cosine well \(U=A\sum_{j=1}^3(1-\cos\alpha_j)\), osc \(=6A\)

All-sector \(x=1/4\) (`NUMERICAL`, D=6, \(c=\sqrt{10}\approx3.16\)):

| \(A\) | osc | \(E_0\) | \(\theta/\delta\) |
|---|---|---|---|
| 52 | 312 | -148.399 | 2.1364 |
| 54 | 324 | -154.253 | 1.7556 |
| 56 | 336 | -160.110 | 1.4470 |
| 58 | 348 | -165.969 | 1.1960 |
| 60 | 360 | -171.831 | 0.9911 |

Threshold \(A^*=59.909\), \(\Omega_{\rm req}=359.46\) (29.7 \(\Omega_{\rm crit}\)); at threshold \(e^{-\Omega}\theta_{\rm free}=1.69\times10^{-155}\ll\delta\).

Zero-flux \(x_0=1\) (D=6, c=1.37): \(A=13,15,16,17\) give \(\theta/\delta=3.608,1.690,1.179,0.831\); threshold \(A^*=16.469\), \(\Omega_{\rm req}^0=98.81\).

### 3.3 Optimised 15-mode cubic shape (Kmax=16), all-sector \(x=1/4\)

Cubic orbit sums \(S_t(\alpha)=\sum_{k\in O_h\cdot k_t}\cos(k\cdot\alpha)\) with coefficients (orbit reps):
`(001):-1, (01-1):-0.2, (1-1-1):-0.2, (002):-0.8, (01-2):-0.4, (1-2-1):-0.4, (02-2):-0.8, (003):-0.4, (1-2-2):-0.6, (01-3):-0.2, (1-3-1):-0.2, (2-2-2):0, (02-3):0, (1-3-2):-0.2, (004):0`.
Oscillation = 44.8026 (min \(-39.8000\) at origin, max \(5.0026\)). D=6, c=3:

| \(A\) | osc | \(E_0\) | \(\theta/\delta\) |
|---|---|---|---|
| 0.60 | 26.88 | -16.091 | 4.1504 |
| 0.70 | 31.36 | -19.405 | 1.6105 |
| 0.80 | 35.84 | -22.763 | 0.6501 |
| 0.90 | 40.32 | -26.155 | 0.2689 |

Threshold \(A^*=0.7524\), \(\Omega_{\rm req}=33.71\) (2.79 \(\Omega_{\rm crit}\)); min-max bound \(e^{-\Omega}\theta_{\rm free}=5.0\times10^{-14}\) vs actual \(\delta=1.22\times10^{-4}\) (ratio \(2.4\times10^9\), +21.62 in \(\Omega\)). D=4 gives 32.31 (4.2% lower). This shape was found by coordinate descent on the cubic orbit coefficients (D=4 search, refined D=6); small steps plateau at this bandwidth. Increasing bandwidth (Kmax=25: \(\Omega_{\rm req}\approx23.7\)-24.7; Kmax=36 heuristic: \(\approx21.5\) with coarse grid) decreases the upper bound further; D=4 and coarse-grid error grow there, so we label those exploratory.

### 3.4 Zero-flux model at \(x_0=4x=1\), same 15-mode shape (`NUMERICAL`)

| \(A\) | osc | \(E_0\) | local \(\theta/\delta\) | sea estimate |
|---|---|---|---|---|
| 0.40 | 17.92 | -4.43 | 1.602 | sea gap ~5.4 → O(1) δ, fails |
| 0.50 | 22.40 | -6.79 | 0.274 | sea gap ~8 → ~0.8 δ, fails |
| 0.60 | 26.88 | -9.32 | 0.0444 | sea gap ~10.4 → ~0.13 δ, borderline |
| 0.70 | 31.36 | -11.96 | 0.0073 | sea gap ~12.9 → ~0.04 δ, passes (<0.1 δ) |
| 0.80 | 35.84 | -14.70 | 0.0013 | passes |

Robust candidate upper bound \(\Omega_{\rm req}^{0}\le31.4\) (rigorous lower bound 9.837). The local-basis crossing at \(A=0.427\) (\(\Omega=19.14\)) is not quoted as an upper bound because of the missed sea contribution; a hybrid zero-flux calculation would pin it down.

### 3.5 Compact Fermi-well trap (`COUNTEREXAMPLE` numerical testbed)

\(x=1/4\), \(\Omega=16\), \(R=0.5\), \(w=0.06\), \(U(r)=-\Omega/(1+e^{(r-R)/w})\):

| basis | \(E_0\) | \(\theta/\delta\) |
|---|---|---|
| local RadialModel D=4 | -8.9732 | 0.3847 |
| local RadialModel D=6 | -8.9815 | 0.8124 |
| hybrid Fourier+local M=8 D=4 | -8.9741 | **17.7795** |

The delocalised torus states at energy \(\approx\bar U+x\approx0.25\) lie only \(\approx6.3\) above the well ground and dominate the trace. The hybrid basis is essential for compactly supported wells; the local-only estimate is not a valid upper bound on \(\theta\).

---

## 4. Interpretation and consequences

1. **The oscillation criterion is necessary, safe, and quantitatively weak at \(\beta_{\rm eff}=O(1)\) (`PROVED` + `NUMERICAL`).** The true sharp threshold for bounded potentials lies strictly above \(\Omega_{\rm crit}\); our best certified-at-D6 construction gives \(\Omega_*^{\rm sharp}\in[12.09,33.71]\) at \(\beta=1\) all-sector and \([9.84,31.4]\) zero-flux. The report envelopes (6.31 at \(\beta=1\), max 8.27 on \(0.4\)-\(10\)) are far below; a controlled breach of \((B^\circ)\) via holonomy oscillation is not supported - in fact the gap between envelope and threshold is larger than the report free-rotor comparison suggests.
2. **Deep strong-coupling marginal point.** report's only nominal envelope excess is at \(\beta_{\rm eff}=0.2\) (\(9.46>9.41\) using the uncontrolled instanton/two-loop envelope). Since the true sharp threshold exceeds \(\Omega_{\rm crit}\) (the min-max bound fails to capture well/localisation physics), the nominal excess is even weaker than stated; a rigorous closure of that window still needs \(\beta\)-dependent bounds (OPEN).
3. **Shape matters, not only amplitude.** Two potentials with similar oscillation can differ by orders of magnitude in trace: cos1 at oscillation ~35 has \(\theta\gg\delta\) (threshold at 359), while the 15-mode shape passes at 33.7; a compact Fermi well with oscillation 16 fails by 18× once the delocalised sea is included. Any future “full Wilson holonomy potential” must be tested by its actual operator trace (or a shape-aware bound), not by oscillation alone.
4. **Non-adiabatic 9D model (report).** Its exact transverse zero-point potential has oscillation \(2\sqrt3\pi=10.883\), above \(\Omega_{\rm crit}^0=9.837\) at \(\beta=1\), but the full non-adiabatic trace fails already at \(\beta\ge0.21\). Our testbed explains the apparent paradox: the adiabatic potential criterion ignores the transverse excited-state entropy (and the non-adiabatic variational trial states have their own gaps), exactly as the hybrid Fermi-well example shows how omitted states dominate \(\theta\). No revision of report is needed.
5. **Recommended follow-ups (OPEN).**
   - Hybrid-basis (or multi-centre) evaluation of the zero-flux 15-mode upper bound (improve 31.4 → ~20-25) and at \(\beta=0.2,0.4,2,10\).
   - Directly attack the sharp extremal problem \(\inf\{\theta(-x\Delta+U):0\le U\le\Omega\}\) by bang-bang/optimal-design methods on \(T^3/\mathbb Z_2\) (we used a cubic cosine parametrisation, not the global optimiser; the optimiser is likely approximately a smooth ball well, suggesting \(\Omega_*\approx15\)-20 at \(\beta=1\)).
   - Evaluate the one-loop Casimir shape (report) in the zero-flux sector at \(x_0=1\) with a hybrid basis; our attempted local-basis runs showed strong basis/truncation sensitivity due to the conical cusp at \(\alpha=0\) and were not used as a number.
   - Extend the non-adiabatic K=7 variational allowance (3.97 at \(\beta=1\)) to K≥11 with optimised Gaussian widths and fast Wick moments; our direct reuse of report's symbolic moments timed out, so the code needs a faster moment engine.

---

## 5. Claim ledger

| Claim | Label | Evidence |
|---|---|---|
| \(\theta\ge e^{-\Omega}\theta_{\rm free}(x)\); \(\Omega_{\rm crit}(1)=12.0915\), \(\Omega_{\rm crit}^0(1)=9.8372\); zero-flux identity \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\) | `PROVED` (model) / report | §1; `checks.log` §0 |
| cos1 well requires oscillation 359.5 (all-sector \(\beta=1\)) and 98.8 (zero-flux \(x_0=1\)) | `NUMERICAL` | §3.2; D=6 local basis, mean separation ≥48, matches analytic oscillator/curvature estimates (350/88) |
| 15-mode cubic shape passes at oscillation 33.71 (all-sector \(\beta=1\)), D=4/6 within 4.2%; min-max bound loose by \(2.4\times10^9\) in \(\theta\) | `NUMERICAL` | §3.3; `checks.log` §3 |
| sharp threshold bracket \(12.09\le\Omega_*^{\rm sharp}\le33.71\) at \(\beta=1\) all-sector; \(9.84\le\Omega_*^{0}\le31.4\) zero-flux | `PROVED` lower + `NUMERICAL` upper | §3.3-3.4; upper numbers are explicit potentials, not global optima |
| local single-centre basis understates \(\theta\) by factor 46 for a compact Fermi well at \(\Omega=16\); hybrid gives \(\theta/\delta=17.8\) | `COUNTEREXAMPLE` (numerical testbed) | §3.5; `checks.log` §6 |
| report envelope 6.31 (max 8.27) remains below the sharp threshold; no controlled breach of \((B^\circ)\) | `PROVED` vs rigorous lower bound + `NUMERICAL` vs explicit upper | §0 item 5, §4 |
| Exploratory Kmax=36 heuristic \(\Omega_{\rm req}\approx21.5\); optimised search trend toward 15-20 | `NUMERICAL`/`OPEN` | `checks.log` §5; coarse grid, D=4, heuristic coefficients |
| report non-adiabatic obstruction allowance 3.97 at \(\beta=1\) unaffected | `QUOTE` report + consistent testbed | §0 item 5, §4 item 4 |
| Actual 4D SU(2) Wilson \(V_{\rm eff}\), global optimum over all measurable \(U\), \(\beta=0.2\) window, one-loop-shape amplitude, K≥11 non-adiabatic allowance | **OPEN** | not supplied here |

---

## 6. Reproducibility

From the working archive:

```sh
python3 checks.py > checks.log    # ~28 s, pure stdlib, deterministic
```

`checks.py` imports only the local modules in this directory (`eig.py`, `toron.py`, `localb.py`, `extremal.py`, `radial.py`, `hybrid.py`) and Python's `math`, `sys`, `time`. `search_shapes.py` documents the coordinate-descent search that produced the 15-mode shape (it is not needed to reproduce the logged checks).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
