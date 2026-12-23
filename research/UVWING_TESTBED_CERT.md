# report - E3 Exploit-Computation, Opening 35: UV-wing `(GC*)/(CD-poly-W)`

**Slot:** report (E3 Exploit-Computation) · **Opening 35:** UV-wing `(GC*)`/`(CD-poly-W)` new gauge-invariant witness

> **Honesty header.** Nothing below proves or refutes `(CD-poly-W)` or `(GC*_1)` for actual 4D SU(2) Wilson at `β_k = k+2`. Those remain **OPEN** for actual Wilson. The new computations are (i) an exact-orbit, finite-volume spectral computation of the cube-resampling BP constant in the exactly solvable 2D Z2 lattice gauge model (a testbed, not Wilson), (ii) an L=8 extension of the free-Maxwell Wick-square first-chaos barrier, and (iii) exact arithmetic audits of inherited report and report external thresholds.

---

## 0. Verdict at a glance

1. **Actual-Wilson status unchanged.** `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(GC*_1)` and `(SVG-W)` remain **OPEN**; the UV-wing conditional no-go of full-range `(H2)_diag` remains `PROVED-CONDITIONAL` on those inputs (given the quoted v7 Cor. 166/102 and Theorem 64). No a candidate result upgrade; no counterexample to `(GC*_1)` or `(CD-poly-W)` for actual 4D SU(2) Wilson.

2. **New exact finite-volume computation - 2D Z2 lattice gauge BP spectrum (`NUMERICAL` spectral values + exact orbit enumeration; testbed only).** On a 3×3 torus, gauge orbits number `2^{L²+1}=1024`, each of size 256. The cube-resampling operator for side `n=2` (average over all `L²=9` cube origins) was built exactly on the orbit space and its largest mean-zero eigenvalue `λ_1` gives
   \[
   \inf_{f\ne\mathrm{const}}\frac{E_2(f)}{\mathrm{Var}(f)}
   =\frac{L^2}{n^2}(1-\lambda_1)=\frac94(1-\lambda_1).
   \]
   With Gibbs weights `μ(o)∝ q^{-N_-(o)}`, `q=e^{-2β}`:
   | `q` | `β` | `λ_1` | `min E_2/Var` | `BP(2,1/2)`? |
   |---:|---:|---:|---:|:---|
   | `1/2` | 0.34657 | 0.50682980 | 1.10963295 | **holds** (margin +0.6096) |
   | `1/4` | 0.69315 | 0.73735343 | 0.59095479 | **holds** (margin +0.0910) |
   | `1/8` | 1.03972 | 0.90668680 | 0.20995470 | **FAILS** (deficit −0.2900) |
   At `β=1.0397` the deconfined weak-coupling phase therefore provides an explicit bounded gauge-invariant test function on the 1024-dimensional orbit space with `E_2(f)/Var(f)≤0.28735<1/2`; a finite-volume **counterexample to the BP(2,1/2) inequality in 2D Z2 gauge theory**. The witness is frozen as `z2_witness_M1.txt` (1024 integers in `{-1,0,1,2}`, 40 nonzero entries: one `2`, 19 entries `1`, 20 entries `-1`) and its inequality is certified in **pure integer arithmetic** by `verify_witness.py`/`verify_witness.log` (no floating point in the certificate): `Z=855548192`, `Var=numVar/Z²` with `numVar=850385468833923072`, `E_2(f)≤0.33384078`, and the integer comparison `2·Z·numE2_hi < S²·n²·numVar` holds at `S=10^9` (LHS `1954871998420601508360820713214967808 <` RHS `3401541875335692288000000000000000000`). This is a `PROVED` finite-model certificate (2D Z2 toy), **not** 4D SU(2) Wilson at `β_k=k+2`; it does not contradict any actual-Wilson `OPEN` status. The `L=3` BP failure threshold lies above `β_c=0.4407` (between 0.693 and 1.040), reflecting finite-size/cube-shape effects; the direction matches the massless-photon expectation.

3. **Wick-square first-chaos barrier extended to L=8 (`NUMERICAL`, reproducible FFT).** For the free 4D SU(2) Maxwell Wick-square  `O_x∝Σ_a(F^a_{01}(x))^2−mean`, the momentum convolution `h(q)=Σ_k g(k)g(q−k)` with `g(k)=(k̂_0²+k̂_1²)/k̂²`, `g(0)=0` has
   `min h/max h = 0.71468448 (L=4), 0.73181922 (L=6), 0.73388109 (L=8)` (our independent pure-stdlib 4D FFT reproduces report's L=4,6 values exactly and adds L=8). The ratios stabilize near `0.734>0`, so the report/265 linear-additive Gaussian barrier persists to L=8: no real linear additive plane-wave mode of this gauge-invariant quadratic density can witness `(GC*_1)`. This obstructs first-chaos additive witnesses only; nonlinear/nonlocal or non-Gaussian witnesses remain outside the theorem, consistent with the nonconstructive free-Maxwell `(GC*)` via `r^{-8}` covariance.

4. **report external-findings integration and exact arithmetic audit.** The rStation strong-coupling numbers quoted by report were independently re-derived from the raw fetched pages:
   - rStation #2: `K=C_G−4dN|β|=1−32β>0 ⇔ β<1/32 ⇔ β_W=4β<1/8`; SZZ comparator `β<1/48 ⇔ β_W<1/12`; gain `3/2`. Exact.
   - rStation #11: `K_inv=N/2+N/(2d−1)−4dN|β|=1+2/7−32β=9/7−32β>0 ⇔ β<9/224 ⇔ β_W<9/56=0.160714…`; equals `(2d+1)/(8d(2d−1))`; side-2 replacement `N/(2d)` gives `β_W<5/32=0.15625`. Exact. (The `9/56` figure is the `β_W=4β` conversion of `β<9/224`; the formula `N/2+N/(2d−1)−4dN|β|` is correctly recorded.)
   - rStation #10: Wilson region `β<1/9`, explicitly inside #2's `β<1/8`; exact.
   - rStation #4: Grover threshold `1/[2(2^D−1)^2]` is `1/18, 1/98, 1/450` at `D=2,3,4`; the `1/69` recursion threshold and `1.658/β_0` gap at `1/450` are as quoted; closed form `2^{-2D-1}=1/512` at `D=4`. Exact arithmetic of these statements; the analytic recursion proof itself is not re-audited here (`CLAIMED`, unrefereed, cite only).
   **Inapplicability to Opening 35 (`PROVED` arithmetic):** on the UV-wing sequence `β_k=k+2` (even `k≥12`, so `β_k≥14`), all these fixed-spacing strong-coupling windows are off by factors `β_k/(9/56)≥87.1` at `k=12`, `≥137.1` at `k=20`, `≥261.3` at `k=40`, `≥622.2` at `k=100`, growing linearly. They supply no UV-wing covariance lower bound, near-vacuum spectral weight, or fine/fibre witness. The internal strong-coupling frontier (`β_W≤0.3637` conditional star/polymer; `0.539` conditional hybrid) also remains far below `β_k`.

5. **Inherited report arithmetic/errata independently rechecked (`PROVED` arithmetic).** (i) The time-winding fine Dirichlet bound is `E'_{n_k}(\bar W_{0,k})≤4n_k²/L_k²=4n_0²2^{-k}`; the printed `2^{-k/2}` in `GC_STAR_PROOF` (3.2) is too large by `2^{k/2}` (e.g. 64× at `k=12`), while the published variance cap `Var≤8n_0²2^{-k}` still kills the route. (ii) Spatial winding bound `4n_0 2^{-k/2}` is correct. (iii) At `n_0=2` the caps are `32·2^{-k}` and `16·2^{-k/2}`. (iv) The report 4-state `P` is symmetric stochastic nonnegative with uniform invariant law; the eigenvector `u=(1,1,-1,-1)/2` has eigenvalue `λ_1=1−1/L_k`, and with `f=√w u+√(1−w)u_2` one has `Var_π(f)=1/4` (uniform `π`), so the normalization to `Var=1` requires rescaling `f→2f` (report factor-4 correction verified in exact Fractions). (v) The Beta(9) RP counterexample `Cov(d)=10!d!/(d+10)!=1/binom(d+10,10)` and recurrence `C(d)/C(d-1)=d/(d+10)` hold exactly.

6. **What remains OPEN.** Actual-Wilson `(CD-poly-W)` / `(CD-subexp-subseq-W)` for one fixed bounded local gauge-invariant observable at mesoscopic distances, equivalently `(SW-W)` near-vacuum spectral weight or `(SVG-W)`; or a genuinely fine/fibre bounded gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var(f_k)→0`. The shift-origin averaged-loop obstruction, the free-Maxwell first-chaos barrier, the 4-state RP/local-Gaussian counterexamples, and our 2D Z2 BP-failure testbed all leave these actual-Wilson targets untouched.

---

## 1. Files and reproducibility

| File | Purpose | Run |
|---|---|---|
| `REPORT.md` | this report | - |
| `z2_gauge.py` | exact GF(2) orbit generation + cube-resampling operator + largest mean-zero eigenvalue on 2D Z2 gauge L=3 | `python3 z2_gauge.py 3 2 4` → `z2_gauge_fixed.log`; `python3 z2_gauge.py 3 8` → `z2_gauge_q8.log` |
| `z2_witness_M1.txt` | frozen integer witness on 1024 orbit states (values in `{-1,0,1,2}`, 40 nonzero) | produced by `z2_cert.py` from the q=1/8 eigenvector |
| `verify_witness.py` | pure-integer interval certificate that the frozen witness satisfies `E_2/Var<1/2` at q=1/8 | `python3 verify_witness.py > verify_witness.log` |
| `z2_cert.py` | interval screen of rounded eigenvectors (`M=1,10,100`) + witness generation | `python3 z2_cert.py > z2_cert.log` |
| `maxwell_wick.py` | pure-stdlib 4D FFT for Wick-square convolution `h(q)` | `python3 maxwell_wick.py 2 4 6 > maxwell_wick_full.log`; then L=8 appended (`t=9.65s`) |
| `audit.py` | exact rational/integer audits of sequence, rStation thresholds, report constants, RP chain, Beta counterexample, Wick ratios (`122 PASS / 0 FAIL`) | `python3 audit.py > audit.log` |
| `z2_vec_L3_base*.txt` | top eigenfunction on the 1024 orbit states | produced by `z2_gauge.py` |
| `z2_inspect.py` | summarises saved eigenvector by negative-plaquette count and holonomy bits | `python3 z2_inspect.py` |

Logs present in this slot: `z2_gauge_fixed.log`, `z2_gauge_q8.log`, `z2_cert.log`, `verify_witness.log`, `maxwell_wick_full.log`, `audit.log`. The early `z2_gauge.log` was removed (it used an unconverged stationary iteration; the fixed-Gibbs version is in `z2_gauge_fixed.log` and `z2_gauge_q8.log`).

---

## 2. 2D Z2 gauge computation: definitions and scope

- Lattice: `Λ_L=(Z/LZ)²`, `L=3`, links `hx(x,y), vy(x,y)` bits. Gauge orbits are labelled by `E=L²+1=10` invariants: the first `L²−1=8` plaquette bits (`p_last` is their XOR by the product constraint) plus two global holonomy bits `H,V`. There are `2^{10}=1024` orbits, each of size `2^{L²−1}=256` (verified by exact link-level counts in the earlier orbit table).
- Gibbs weight `W(o)=q^{-N_-(o)}` with `q=e^{-2β}`, `N_-` the number of negative plaquettes; for `q=1/base` the code uses the integer proportional weight `base^{N_+}=base^{L²−N_-}`.
- Cube side `n=2`: a 2×2 vertex square; its internal links are the 4 links of one elementary plaquette boundary. `P_z` resamples these 4 links conditionally given all other links (16 configurations). `P=(1/L²)Σ_z P_z` is reversible with respect to the exact Gibbs orbit distribution `μ(o)=W(o)/ΣW`; eigenvalues were computed with the symmetrised operator `D^{1/2}PD^{-1/2}` using 40 power iterations (starting random, seed 1), and `λ_1` is the largest mean-zero eigenvalue.
- Dirichlet form: `E_2(f)=(1/n²)Σ_z ⟨f,(I−P_z)f⟩ = (L²/n²)⟨f,(I−P)f⟩`, so `min_f E_2(f)/Var(f)=(L²/n²)(1−λ_1)=9/4·(1−λ_1)`. `BP(2,1/2)` is the inequality `(1/2)Var(f)≤E_2(f)`, i.e. `min E_2/Var ≥ 1/2`.
- Labels: the orbit enumeration, Gibbs weights and Dirichlet algebra are exact; the three displayed `λ_1` values are `NUMERICAL` (double-precision power iteration, 40 iterations). The sign of the conclusion `min E_2/Var − 1/2` at `q=1/8` is a large margin (−0.290) and at `q=1/2,1/4` a clear positive margin. The `q=1/8` failure is upgraded to a rigorous finite certificate by `verify_witness.py` on the frozen integer witness `z2_witness_M1.txt` (pure integer interval comparison, no floating point in the inequality); `z2_cert.py` also shows rounded versions `M=10,100` give ratio bounds `0.21069`, `0.20995`, converging to the spectral value `0.20995`.

**Interpretation limitations.** 2D Z2 gauge has no 4D UV wing, no SU(2) nonabelian structure, no `β_k=k+2`, and no relation to the v7 Cor. 166 coarse law. The computation is a finite-volume testbed for the BP/Dirichlet inequality and the shift-origin framework, not evidence for or against 4D SU(2) Wilson `(GC*_1)`. In particular, the weak-coupling BP failure in 2D Z2 is expected from the massless 2D photon and does **not** imply BP failure for 4D Wilson along the UV wing.

---

## 3. Free-Maxwell Wick-square first-chaos barrier at L=8

The pure-stdlib 4D FFT `maxwell_wick.py` computes `g(k)` and `G=IFFT(g)`, then `h(q)=N·DFT(|G|²)(q)` (normalisation checked by matching report's L=4,6 ratios). Results:
- L=4: `h_min=8.3051409040e-04`, `h_max=1.1620709685e-03`, `min/max=0.71468448` (matches report `0.714684`).
- L=6: `h_min=1.6598619779e-04`, `h_max=2.2681311469e-04`, `min/max=0.73181922` (matches report `0.731819`).
- L=8: `h_min=5.2595848042e-05`, `h_max=7.1668078690e-05`, `min/max=0.73388109` (`imin=2340`).
All `h_min>0`; by report Theorem 4.1 (Gaussian spectral barrier), every linear additive mode of `O_x` obeys `E_n(f)/Var(f)≥min h/max h≥0.714` at these L, so no linear additive plane-wave/smooth mode witnesses `(GC*_1)` in this . The L=4→6→8 sequence stabilizes near `0.734`; an analytic large-L limit is not proved here (`OPEN` analytic, `NUMERICAL` up to L=8). This is still only a first-chaos obstruction; higher-chaos/nonlinear/nonlocal witnesses are not excluded.

---

## 4. Pointers to prior work and credits

- Opening 35 prior state and terminology: `research/GC_STAR_PROOF.md` (report), `research/CD_POLY_PROOF.md` (report), `research/UV_NOGO_PROOF.md` (report), `research/UV_H2_NOGO.md` (report), `research/PUBLIC_REPORT.md`, and report platoon reports report/264/265/268/269/270/271 (all in-repo, read-only here).
- External survey report (`the working archive`, snapshot 2026-12-23 04:20Z) and its primary fetched pages: rStation papers #2, #4, #10, #11 (<https://rstation.ai/problems/yang_mills/papers/2/v1>, `/4/v1`, `/10/v1`, `/11/v1`; AI-generated by `u/claude_ospina_2`; no explicit licence found; cite only, unrefereed `CLAIMED`); Yi Yu Zenodo 25530047 (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0). No external text or code was copied into this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
