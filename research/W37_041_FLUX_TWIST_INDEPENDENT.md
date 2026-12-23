# Independent flux/twist audit and exact sector benchmarks

**Slot:** report (B2 Breach-Independent, Opening 5) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` marks inputs quoted from other reports; `TOY` denotes finite-dimensional/finite-group benchmark not claimed as actual 4D SU(2) Wilson.
**Scope rule:** No statement below is a proof of the 4D SU(2) Yang-Mills mass gap or of an unconditional principal-box threshold for actual Wilson. Actual-Wilson inputs remain **OPEN**. All finite-group, 2D, 3+1D Z₂ and cubic-positive-spectral results are exact in their stated classes and are labelled accordingly.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** By an independent Fourier/character route we re-derive the exact finite-`N` principal-box flux-split/twist dictionary, the cubic orbit dictionary, sharp sector-resolved LP thresholds, and a sharp **flux-vacuum free-energy splitting** consequence under `X_N(s) ≤ c = 1/8192`. None supplies an unconditional bound at `β_eff = O(1)`, and no counterexample to actual Wilson is claimed.

2. **Independent adjudication of the 2D SU(2) torus normalization conflict (`PROVED`; resolves report §4 item 1 in favour of report).** The exact 2D lattice partition function on an `n × n` torus (`n ≥ 1`, `w_β(U)=Σ_R a_R χ_R(U)`, `a_R=⟨w_β,χ_R⟩`) is
   \[
   Z_n(β)=e^{-β n^2}\sum_{R\in\operatorname{Irr}(G)}\Bigl(\frac{a_R(β)}{d_R}\Bigr)^{n^2}.
   \tag{0.1}
   \]
   For SU(2), `d_m=m+1` and `a_m/(m+1)=(2/β)I_{m+1}(β)`, so `Z_n=e^{-βn^2}\sum_m [(2/β)I_{m+1}]^{n^2}`; equivalently `Z_n=q_0^{n^2}\sum_m s_m^{n^2}` with `q_0=(2/β)e^{-β}I_1`, `s_m=I_{m+1}/I_1`. This is **report's formula**; the report formula `e^{-βn^2}\sum_m a_m^{n^2}` is missing `(m+1)^{-n^2}` and is **refuted**. Independent evidence: direct gauge-fixed brute-force Haar/group integrals on the nonabelian finite groups `S_3` (n=2) and `D_4` (center `Z_2`, n=2) match (0.1) to `3×10^{-14}` while the report expression differs by `6.6×10^{-4}` (S₃, β=0.3), `3.4×10^{-2}` (β=0.7), `0.68` (β=1.2), and `1.7×10^{-3}`/`3.7×10^{-2}` (D₄, β=0.4/0.8). Corrected exact crossing values: `D_3(β)=2/137` at `β=2.7251055970` (not `1.12750`), `D_2` at `1.0255995853` (not `0.49681`), `D_4` at `4.7169332601`; `D_1` at `0.0145898005`. The qualitative conclusion that the exact 2D torus violates a β-uniform `D_n≤2/137` survives (report correct); only report's 2D formula and its threshold values must be withdrawn. Abelian `Z_N` benchmarks (`d_R=1`) cannot see this error; nonabelian groups are essential.

3. **Convention audit (`PROVED` mapping; no usable external twist-window input).** Misumi arXiv:2612.00849 is SU(2) Wilson on `R²×T²` with one unit of **magnetic 't Hooft flux** through the compact 2-torus (`H²(T²;Z₂)=Z₂`), fixed compact `N`, weak coupling `g₀→0`; its free gap `ω₀=2\operatorname{arcsinh}(\sin(π/(2N)))` is a **torelon (electric flux) gap** after the magnetic flux removes adjoint zero modes. It is not our `Z₂³` spatial electric-flux sector `e`, not our seven center-twist ratios `r_k`, and not a 4D principal-box threshold. rStation #6 (AI-generated, unrefereed, no explicit licence) computes Misumi's one-loop polarization splitting and leading threshold matrix; rStation #8 is an SU(3) analogue conditional on SU(3) versions of Misumi's theorems. Neither yields a principal-box flux/twist bound. Internal labels also conflict: `TWIST_SERIES` `r_1,r_3,r_7` mean twist Hamming weights `1,2,3` (binary masks `001,011,111`), whereas `TRACE_TWIST` `r_1,r_2,r_3` mean weights `1,2,3`; conversion in §2.

4. **New sharp sector-resolved thresholds and flux-vacuum splitting (`PROVED` finite `N` under cubic symmetry; sharp in the cubic positive class).** In the cubic orbit variables `A=3a/Z`, `B=3b/Z`, `C=c/Z` (`|e|=1,2,3`) and twist defects `d_i=1-r_i` (`|k|=1,2,3`), we give exact LP maxima of each flux orbit under any subset `S⊆{1,2,3}` of twist-class bounds `d_i≤ε`:
   \[
   \begin{array}{c|ccc|c}
   S & \max A/ε & \max B/ε & \max C/ε & K_S\\ \hline
   \{1\} & 3/2 & 3/4 & 1/2 & 3/2\\
   \{1,2\} & 3/4 & 3/4 & 1/2 & 1\\
   \{1,3\} & 1/2 & 3/4 & 1/2 & 1\\
   \{2,3\} & 1/2 & 3/4 & 1/2 & 5/4\\
   \{1,2,3\} & 1/2 & 3/4 & 1/2 & 7/8
   \end{array}
   \tag{0.2}
   \]
   with `K_S=max(A+B+C)` from `TRACE_TWIST` re-derived by exact `Fraction` vertex enumeration. Under `X_N(s)≤c` and `z=Z_0-1≥0`, sector-resolved **flux-vacuum ratios** obey (using `X_N≤c ⇔ z+φ≤δ`, `δ=e^c-1`):
   \[
   \frac{Z_{e}}{Z_0}\le\frac{\delta-z}{3(1+z)}\le\frac{\delta}{3}\quad(|e|=1,2),\qquad
   \frac{Z_{(1,1,1)}}{Z_0}\le\frac{\delta-z}{1+z}\le\delta,
   \tag{0.3}
   \]
   equivalently free-energy splittings `F_e:=-log(Z_e/Z_0)` satisfy
   \[
   F_{|e|=1},F_{|e|=2}\ge\log(3/\delta)=L+\log3=10.1094646\ldots,\qquad
   F_{(1,1,1)}\ge\log(1/\delta)=L=9.0108523\ldots,
   \tag{0.4}
   \]
   sharp in the cubic positive class (pure weight-1/2 or weight-3 orbit kernel at `X=c`; (0.2) sharp at the listed vertices). Noncubic: `Z_e/Z_0≤δ` for every `e≠0`. Conditional continuum versions follow under sector-resolved `(P_sec)`; actual Wilson values are `OPEN`.

5. **Exact 2D/finite-group benchmarks (`PROVED` formulas; `NUMERICAL` evaluations).** Exact 2D Z₂ threshold `s*=√(L/2)=2.122598915422/√σ`; exact continuum 2D SU(2) YM torus threshold `S*=12.014470149228` (`s*=2.122598950805/√κ`, agreeing with `PRINCIPAL_FLUX` `2.1225989508`), where `z=3.67×10^{-11}`, `q=1.22077727×10^{-4}`, `r=0.999755874349` vs the universal necessary `r_min=0.999755874276` (near-saturation). `S₃`/`D₄` n=2 exact integrals and lattice SU(2) `D_n` table in §5.

6. **Exact 3+1D Z₂ transfer-matrix benchmark with all `M=8` sectors (`PROVED` finite matrices; `TOY`).** On spatial torus `2×1×1` (32 gauge-invariant states → eight 4×4 homology blocks) and `2×2×1` (512 states → eight 64×64 blocks), the transfer matrix `T=C diag(κ) C` reproduces the brute-force 4D Z₂ partition function on `2×1×1×1` and `2×1×1×2` to relative error `<3×10^{-13}` (absolute `1×10^{-10}`/`1.4×10^{-8}`). All `M=8` Fourier identities hold to `<10^{-8}`; the tables exhibit confined pass (`β=0.2, n=8: X=5.79×10^{-5}`) vs deconfined/coarse failure driven by flux degeneracy (`q≳1`, twists collapse), and strong anisotropy (`2×2×1, β=0.5, n=16: r_{100}=r_{010}≈0.9999998` while `r_{001}=0.33960`). This is a finite 3+1D Z₂ gauge toy, **not** 4D SU(2) Wilson.

**Agreement / independence ledger.** Our independent derivations agree with `PRINCIPAL_FLUX`/`TRACE_TWIST` on the finite-`N` `M=8` identities, cubic dictionary, polytope, `r_min/r_c/r_all` thresholds, `r_req(S;A)` thresholds and no-go positive-sector kernels; we add the per-orbit LP maxima table (0.2), the flux-vacuum free-energy splitting (0.3)-(0.4), the convention/notation audit, the 3+1D Z₂ `M=8` exact transfer-matrix benchmark, and an independent resolution of the 2D SU(2) torus weight conflict. We agree with report and report on the 2D torus formula/spin-network amplitude `d^{V-E}` and **refute report's 2D torus formula** (§4); report's qualitative large-β failure of the 2D uniform `D`-bound survives under the corrected formula. Misumi/rStation give no threshold input (audit §2).

---

## 1. Setup and independent exact dictionary

Fix the principal box of `PRINCIPAL_FLUX`/`TRACE_TWIST` (`QUOTE` conventions): physical spatial torus `(2s)^3`, time `s_N=s+O(1/N)`, normalized positive Wilson transfer operator `R_{N,s}=T/\|T\|`, eigenvalues `1=r_0>...≥0`, `X_N(s)=log Tr R_{N,s}^{T_N}`. Let `K=Z_2^3`, commuting center-twist unitaries `C_k`, electric-flux projections `Π_e=8^{-1}\sum_k χ_e(k)C_k`, `χ_e(k)=(-1)^{e·k}`, and
\[
Z_{e,N}=\operatorname{Tr}(\Pi_e R_{N,s}^{T_N})\ge0,\quad Z_N=\sum_e Z_{e,N},\quad z_N=Z_{0,N}-1,\quad \varphi_N=\sum_{e\ne0}Z_{e,N},
\]
\[
p_{e,N}=Z_{e,N}/Z_N,\quad r_{N,k}=\frac{\operatorname{Tr}(C_kR_{N,s}^{T_N})}{Z_N}=\sum_e χ_e(k)p_{e,N},\quad q_N=\frac{\varphi_N}{1+z_N}.
\]
`PROVED` finite `N` (and continuum `PROVED-CONDITIONAL` on sector-resolved convergence `(P_sec)`):
\[
p_{e,N}=\frac18\sum_k χ_e(k)r_{N,k},\quad q_N=\frac8{\sum_k r_{N,k}}-1,\quad
Z_N=(1+z_N)\frac8{\sum_k r_{N,k}},\quad
X_N(s)=\log(1+z_N)+\log(1+q_N).
\tag{1.1}
\]
Thus `X_N≤c ⇔ (1+z_N)(1+q_N)≤e^c=1+δ ⇔ z_N+φ_N≤δ`. Positivity `r_{N,k}>0` is reflection positivity of the Wilson transfer matrix (`QUOTE` Smith/RP as in `PRINCIPAL_FLUX`); `p_e≥0` is the definition of sector traces.

**Cubic orbit dictionary (`PROVED` finite `N`, `QUOTE` report; re-derived independently).** On the cubic torus, spatial `S_3` permutes the three cycles; with `a=Z_{|e|=1}`, `b=Z_{|e|=2}`, `c=Z_{111}` and orbit probabilities `A=3a/Z`, `B=3b/Z`, `C=c/Z`:
\[
d_1=\frac23A+\frac43B+2C,\quad d_2=\frac43(A+B),\quad d_3=2(A+C),\quad
p=\frac{3d_1+3d_2+d_3}{8}=A+B+C,
\tag{1.2}
\]
\[
A=\frac38(d_2+d_3-d_1),\quad B=\frac38(d_1+d_2-d_3),\quad C=\frac18(3d_1-3d_2+d_3),
\tag{1.3}
\]
with `A,B,C≥0` equivalent to the twist polytope `d_i≥0, d_1≤d_2+d_3, d_3≤d_1+d_2, 3d_2≤3d_1+d_3`, and the unconditional Wilson inequality `p≤(3/2)d_1` (`r_1=1 ⇔ φ=0`). All identities are elementary 3-bit Hamming-weight counts; `checks.py` verifies them on 4,000 deterministic random samples.

**Independent cross-check route.** Because `K=Z_2^3` is a finite abelian group, (1.1) is exactly the Walsh-Hadamard transform of the probability vector `(p_e)`. We check it non-perturbatively on actual finite 3+1D Z₂ gauge transfer matrices grouped by homology (`§6`), where no spectral assumption is used beyond positivity. Agreement to `<10^{-8}` (limited by Jacobi tolerance) confirms the normalization and sign conventions independently of the 4D SU(2) derivation.

---

## 2. Convention audit: Misumi, rStation, and internal labels

| Object | Where | Mathematical type | What it controls | Comparable to Opening-5 quantities? |
|---|---|---|---|---|
| Spatial electric flux `e∈Z_2^3` | `PRINCIPAL_FLUX`, `TRACE_TWIST`, here | `H_1(T^3;Z_2)` center flux sectors; `Π_e` | Sector traces `Z_e`, probabilities `p_e`, flux-vacuum split | Yes: this is our `e` |
| Center twist `k∈Z_2^3` | same | Fourier-dual label; `C_k` insertion / Smith `Z_n(T;k)/Z_n(T;0)` | Twist ratios `r_k`, `'t Hooft ratio` | Yes: our `k`; positive ratio |
| Cubic twist classes `d_1,d_2,d_3` | here (`TRACE_TWIST` `r_1,r_2,r_3`) | Hamming weights `1,2,3` of `k` | `d_i=1-r_i` | Yes |
| `TWIST_SERIES` `r_1,r_3,r_7` | report | twist masks `001,011,111` = Hamming weights `1,2,3` | flux class weights via Fourier | Same as `r_1,r_2,r_3` here: `r_1^{report}=R_1`, `r_3^{report}=R_2`, `r_7^{report}=R_3`; **do not read subscripts as Hamming weight** |
| Misumi magnetic flux `n=1` on `T²` | arXiv:2612.00849 | `H^2(T²;Z_2)=Z_2`, twist eaters clock/shift on compact `R²×T²`, `N` sites each, `g_0→0` | Removes adjoint zero modes; free torelon gap `ω_0=2 arcsinh(sin(π/(2N)))`; glueball binding | **No**: different spacetime/topology/coupling; magnetic 2-torus flux vs our electric `Z_2^3` flux/twist ratios |
| Misumi torelons | same | electric flux around compact `T²` cycles | lightest charged excitations; threshold `2m_ch` | Analogous physical electric flux, but in `R²×T²` weak-coupling fixed-`N`; not `Z_e` traces or `r_k` |
| rStation #6 “twisted-tube glueball” | rStation (AI-generated; no explicit licence; unrefereed) | One-loop polarization splitting `Δ_N^{(1)}`, 20-channel threshold matrix for Misumi setup | Certified positivity `Δ_N^{(1)}` for `2≤N≤64`; binding coefficients | **No** principal-box threshold; only Misumi spectroscopy |
| rStation #8 SU(3) | rStation | SU(3) analogue `n_{34}=1 mod 3`, conditional on SU(3) analogues of Misumi Theorems 1-3 | SU(3) twisted-tube spectrum | **No** 4D SU(2) flux/twist constraint |
| rStation #2/#4/#10/#11 | rStation | Strong-coupling LSI/purity/Dobrushin (`β_W<1/8`, `<9/56`, purity `1/69`, etc.) | Fixed-spacing strong-coupling gap/uniqueness | Not flux/twist sector data; not weak-coupling principal tuning |

**Result of audit (`PROVED` mapping / `NO-BEARING` for thresholds).** Neither Misumi's `n=1` magnetic flux nor rStation's Misumi-window computations supply any numerical input to our `Z_e`, `r_k`, `z`, `q`, or `X_N(s)` at the principal box. A claim that a Misumi/rStation "twist window" bounds our twist ratio `r_k` would be a category error (different torus, coupling regime, and flux type). The only legitimate comparison is structural: both use center twist eaters/`'t Hooft` flux to remove zero modes and create a controlled flux sector; Misumi's free gap formula is a useful convention check for magnetic flux on `T²`, not a 4D flux-vacuum splitting.

**Internal label erratum to propagate (`FACT`/`QUOTE` from `TWIST_SERIES.md` §2).** `TWIST_SERIES` prints `p_0=(1+3r_1+3r_3+r_7)/8`, `p_1=(1+r_1-r_3+r_7)/8`, etc. With its naming `r_1=R_1`, `r_3=R_2`, `r_7=R_3`, these agree with our `p_e=(1/8)\sum_k χ_e(k)r_k`; `p_1` there is a **per-sector** probability within the 3-element weight-1 orbit (not the total orbit probability `A`). For public use, write explicit masks `r_{(1,0,0)}, r_{(1,1,0)}, r_{(1,1,1)}` or our `R_1,R_2,R_3`.

---

## 3. Sector-resolved LP thresholds and flux-vacuum splitting (`PROVED` cubic class; sharp)

### 3.1 Sharp sector-resolved LP table (`PROVED`; exact rational vertex enumeration)

Assume `z_N(s)≤A_0≤δ` and, for a nonempty subset `S⊆{1,2,3}` of twist classes, `d_i≤ε` for all `i∈S` (`i=1,2,3` mean Hamming weight of twist `k`). Define `K_S` as in (0.2). Because `A,B,C≥0` and `p=A+B+C`, the condition `A+B+C≤p_allow:=(δ-A_0)/(1+δ)` is sufficient and necessary for `X_N≤c` at fixed `A_0`. The exact maxima of individual orbit probabilities and of `p` under `d_i≤1` (`i∈S`) are the LP table (0.2); the corresponding sharp sufficient thresholds are
\[
d_i\le\varepsilon_S(A_0):=\frac{\delta-A_0}{K_S(1+\delta)}\quad(i\in S)
\quad\Longrightarrow\quad X_N(s)\le c,
\tag{3.1}
\]
equivalently `r_i≥1-(\delta-A_0)/(K_S(1+δ))`. For `S={1}` this reproduces `r_{1c}(A_0)=(3+δ+2A_0)/[3(1+δ)]` of `TRACE_TWIST` (the one-axial-twist improvement of report's three-axial bound); for `S={1,2,3}` it reproduces `r_all=(7-δ+8A_0)/[7(1+δ)]`. Individual orbit consequences: if `d_i≤ε` on `S`, then `A≤m_{S,A}ε`, `B≤m_{S,B}ε`, `C≤m_{S,C}ε` with the maxima in (0.2); these are sharp at the vertices of the LP and are **new sector-resolved refinements** of `TRACE_TWIST`'s aggregate bounds (`TRACE_TWIST` gave aggregate orbit traces under `X≤c`, not the per-orbit LP envelope in terms of partial twist data).

*Dual certificates (`PROVED`; checked in `checks.py` by exact `Fraction` vertex enumeration):*
- `S={1}`: `d_1=(2/3)A+(4/3)B+2C≥(2/3)(A+B+C)` gives `p≤(3/2)d_1`; max `A=3/2ε` at `(3/2,0,0)`, `B=3/4ε` at `(0,3/4,0)`, `C=ε/2` at `(0,0,1/2)`.
- `S={1,2}`: `d_2=(4/3)(A+B)≤ε` gives `p=A+B+C≤3/4ε+C`, and `d_1≤ε` gives `2C≤ε`; `K=1` at `(3/4,0,1/4)` (dual `λ_1=λ_2=1/2`: `(d_1+d_2)/2=A+\frac43B+C≥A+B+C`).
- `S={1,3}`: `(3/4)d_1+(1/4)d_3=\frac12A+B+\frac32C+\frac12A+\frac12C=A+B+2C≥p` (`K=1`), attained at `(1/2,1/2,0)`.
- `S={2,3}`: `(3/4)d_2+\frac12 d_3=2A+B+C≥p` (`K=5/4`), attained at `(0,3/4,1/2)`.
- `S={1,2,3}`: `(3/8)d_1+(3/8)d_2+(1/8)d_3=A+B+C=p` (`K=7/8`), attained at `(3/8,3/8,1/8)`.

Sharpness in the cubic positive class is by the explicit strictly positive convolution kernels `K(α,β,γ)` of `TRACE_TWIST` §5.1 (recomputed in `checks.py` via eigenvalues/entries); for any `S` and `A_0∈[0,δ]`, the vertex kernel at `p=p_allow` tensored with the neutral `2×2` block of excited weight `A_0` gives `X=c` with active twists at equality and `X>c` if any active threshold is lowered. These are extremals of the cubic-symmetric positive class, not actual Wilson transfer matrices.

### 3.2 Sharp flux-vacuum free-energy splitting (`PROVED`; new consequence)

On a cubic principal box, under `X_N(s)≤c` (`z_N+φ_N≤δ`, `Z_N≤1+δ`) use the cubic isospectrality `Z_e=a` for the three weight-1 sectors, `b` for the three weight-2 sectors, `c` for the singlet; `3a+3b+c=φ_N≤δ-z_N` and `a,b,c≥0`. Hence
\[
a,b\le\frac{\delta-z_N}{3},\qquad c\le\delta-z_N,
\tag{3.2}
\]
and dividing by `Z_0=1+z_N` gives (0.3). In particular, for each `e≠0`,
\[
-\log\frac{Z_{e,N}}{Z_{0,N}}\ge
\begin{cases}
L+\log3, & |e|\in\{1,2\},\\
L, & |e|=3,
\end{cases}
\qquad L=\log(1/\delta)=9.0108523115\ldots
\tag{3.3}
\]
All bounds are sharp in the cubic positive class: the pure orbit kernels `K(δ/3,0,0)` and `K(0,δ/3,0)` at `X=c, z=0` attain `a=δ/3` or `b=δ/3` respectively (so the weight-1/2 orbit trace bound `Z_e/Z_0≤δ/3` is saturated), while `K(0,0,δ)` attains `c=δ` (`Z_e/Z_0=δ`). They are strictly stronger than the noncubic bound `Z_e/Z_0≤δ` by a factor 3 on non-singlet orbits. They also imply the orbit spectral-gap bounds `sE_{e,0}≥L+\log3` (`|e|=1,2`), `sE_{111,0}≥L` of `TRACE_TWIST` because `Z_e=a≥m_e e^{-sE_{e,0}}` and `Z_e≤(δ-z)/3` (actually `a≤δ/3` is stronger than the trace bound at fixed `z`; equivalently (3.2)). No unconditional actual-Wilson statement is claimed: the assumption is `X_N(s)≤c` at one principal box.

**Necessary/sufficient twist-ratio summary under `X_N(s)≤c` (`PROVED`; re-derived independently).** With actual neutral trace `z`:
\[
d_1,d_3\le\frac{2(\delta-z)}{1+\delta},\quad d_2\le\frac{4(\delta-z)}{3(1+\delta)},\quad
\sum_{k\ne0}d_k=\frac{8\varphi_N}{Z_N}\le\frac{8(\delta-z)}{1+\delta};
\tag{3.4}
\]
at `z=0` this is `r_1,r_3≥r_min=(1-δ)/(1+δ)=0.999755874276`, `r_2≥r_c=(3-δ)/[3(1+δ)]=0.999837249517`. Sufficient: `d_i≤(δ-A_0)/(K_S(1+δ))` on any `S` from (0.2). The strict window `[r_min,r_all)` remains realizable by strictly positive cubic kernels (`COUNTEREXAMPLE` in `C_cub^+`, not actual Wilson). Exact flux inversion `p_e=(1/8)\sum_k χ_e(k)r_k` means all seven twist ratios determine `X_N` exactly once `z_N` is known; no purity slack is present.

---

## 4. Independent adjudication: 2D SU(2) torus weight normalization conflict (`PROVED`)

**Conflict.** report §4 item 1 recorded two conflicting exact formulas for the 2D SU(2) torus partition function:
- report: `Z_n=e^{-βn²}\sum_m a_m^{n²}`, `a_m=2(m+1)I_{m+1}(β)/β=I_m-I_{m+2}`; `D_3` crosses `2/137` at `β≈1.12750`, `D_2` at `0.49681`.
- report/062/064/067: `Z_n=e^{-βn²}\sum_m (a_m/(m+1))^{n²}`; `D_3` crosses at `β≈2.7251`.

**Result (`PROVED`):** report is exact; report is wrong. The discrepancy is not a convention difference; the two formulas differ by physically measurable nonabelian dimension factors.

### 4.1 Proof for a general finite group and SU(2)

Let `G` be a finite group (or compact group with Haar measure), `w(g)=w(g^{-1})` a positive class function with character expansion `w=\sum_R a_R χ_R`, `a_R=⟨w,χ_R⟩`, `d_R=χ_R(e)`. On an `n×n` 2D torus (`n≥2`), each link is shared by exactly two plaquettes and the dual graph is connected, so in the expansion of `∏_p w(U_p)` every plaquette must carry the same irrep `R`: otherwise the link integral `∫dU ρ_R(U)_{ab}ρ_{R'}(U^{-1})_{cd}` vanishes by Schur orthogonality. For fixed `R`, the spin-network evaluation on the torus cell complex with `V=n²` vertices, `E=2n²` edges, `F=n²` faces is
\[
I_R(n)=\int\prod_{\ell=1}^{E}dU_\ell\prod_{p=1}^{F}\chi_R(U_p)=d_R^{\,V-E}=d_R^{-n^2}.
\tag{4.1}
\]
(Proof: each edge integral gives `δ_{ad}δ_{bc}/d_R`; the remaining index loops run around the `V` vertices, each contributing a factor `d_R`, so `I_R=d_R^{V}/d_R^{E}=d_R^{-n^2}`.) Therefore
\[
Z_n(β)=e^{-βn^2}\sum_R a_R(β)^{n^2} d_R^{-n^2}
=e^{-βn^2}\sum_R\Bigl(\frac{a_R(β)}{d_R}\Bigr)^{n^2}.
\tag{4.2}
\]
For `n=1` (one plaquette with holonomy the commutator `[U,V]`), Schur orthogonality gives `∫χ_R([U,V])dUdV=1/d_R`, so (4.2) also holds for `n=1`. For SU(2), `R=j`, `d_R=2j+1=m+1`, `χ_m(U)=sin((m+1)θ)/sinθ`, `a_m=2(m+1)I_{m+1}(β)/β`; hence `a_m/d_R=2I_{m+1}/β` and `Z_n=e^{-βn²}\sum_m[2I_{m+1}/β]^{n²}`. report's derivation applied scalar character orthogonality `∫χ_mχ_{m'}=δ_{mm'}` as if a link carried one scalar character; the actual link integral of matrix-valued characters contributes `1/d_R` per edge and `d_R` per vertex, not `1`. This is independently confirmed by the correct spin-network amplitudes recorded in `TWIST_SERIES` (`I=2^{-4}=1/16` for the fundamental wrapping 2-torus, `I=3^{-4}=1/81` for spin-1; `d^{V-E}`), and by direct finite-group brute force below.

For SU(2) define `D_n(β)=4\log S_n(β)-\log S_{2n}(β)` with `S_n=\sum_m s_m^{n²}`, `s_m=I_{m+1}(β)/I_1(β)` (the common factors `q_0^{n²}` cancel exactly as `e^{-βn²}` does), matching report's `q_m=(2/β)e^{-β}I_{m+1}`.

### 4.2 Direct nonabelian finite-group brute-force verification (`PROVED` exact sum; `NUMERICAL` evaluation)

We gauge-fixed a spanning tree on the 2×2 torus (`5` free links) and summed exactly over all `|G|^5` link configurations for:
- `S_3` (order 6; irreps `triv(1)`, `sign(1)`, `std(2)`; weight `w(g)=exp(βχ_std(g)/2)`): `6^5=7,776` configs;
- `D_4` (order 8; center `Z_2`; four 1D irreps and one 2D irrep; weight `w(g)=exp(βχ_2(g)/2)`): `8^5=32,768` configs.

The exact normalised sums are:
\[
\begin{array}{c|ccc|cc}
G,β & Z_{\rm exact} & \sum_R(a_R/d_R)^4 & \sum_R a_R^4 & Z_{\rm exact}-\text{correct} & Z_{\rm exact}-\text{report}\\ \hline
S_3,0.3 & 1.048414107862 & 1.048414107862 & 1.049076717030 & 3.4×10^{-14} & -6.63×10^{-4}\\
S_3,0.7 & 1.315643852216 & 1.315643852216 & 1.349632242458 & 3.2×10^{-14} & -3.40×10^{-2}\\
S_3,1.2 & 2.384676443295 & 2.384676443295 & 3.067366753148 & -9.9×10^{-14} & -0.683\\
D_4,0.4 & 1.083682318271 & 1.083682318271 & 1.085350223686 & -2.8×10^{-14} & -1.67×10^{-3}\\
D_4,0.8 & 1.385167290588 & 1.385167290588 & 1.421618376885 & 1.1×10^{-15} & -3.65×10^{-2}
\end{array}
\]
For `D_4` the sector split by center `Z_2` is also exact: `Z_even=Σ_{1D} a_R^4` (`1.083571124577` at β=0.4; `1.382737218168` at β=0.8), `Z_odd=(a_{2D}/2)^4` (`0.000111193694`; `0.002430072420`), `Z_even+Z_odd=Z_exact` to `10^{-14}`. This both verifies (4.2) and gives a nonabelian finite-group 2D twist-sector benchmark (twist ratio `r=(Z_even-Z_odd)/(Z_even+Z_odd)=0.99649...` at β=0.8).

### 4.3 Corrected SU(2) lattice thresholds and impact on prior claims (`NUMERICAL` evaluations of exact formula)

Using the convergent power series for `I_n(β)`, `S_n` (M=160 terms; tail `<10^{-22}`):
\[
\begin{array}{c|cccc}
n & 1 & 2 & 3 & 4\\ \hline
\text{correct }β: D_n=2/137 & 0.0145898005 & 1.0255995853 & 2.7251055970 & 4.7169332601\\
\text{report formula} & \text{(not stated)} & 0.4968052196 & 1.1274999665 & \text{(not stated)}
\end{array}
\]
The wrong-formula numbers reproduce report's published `0.49681` and `1.12750` exactly, confirming that our implementation matches its computation and that the sole discrepancy is the missing `d_R^{-n²}= (m+1)^{-n²}` factor. At `β=3`, the correct `D_3>2/137`; `D_n(β)=1.5\logβ+O_n(1)→∞` survives (as report showed), so the qualitative failure of a β-uniform 2D `D_n≤2/137` bound is **not** rescinded - only report's 2D torus formula and its threshold table are **RETRACTED/COUNTEREXAMPLE**. Also `D_1` crosses at `0.0145898`, so even `n=1` fails for all `β>0.01459`. `report`'s other spin-network statements cited above are consistent with `d^{V-E}` and unaffected.

**Erratum status:** this resolves report §4 item 1. Public 2D claims should cite report's formula and the corrected threshold table; do not cite report's `β>1.12750` or `0.49681`.

---

## 5. Exact 2D / finite-group benchmarks at principal boxes (`PROVED` formulas; `NUMERICAL` evaluations)

### 5.1 Continuum 2D Yang-Mills torus at principal aspect

In 2D continuum YM on a torus with spatial circle `2s`, time `s`, Hilbert space is class functions on `G`; each irrep `R` occurs once with energy `∝ C_2(R)` and central character `χ_R(z)/d_R=±1` for `Z_2` center. Thus
\[
Z(S)=\sum_{R\in\operatorname{Irr}(G)} e^{-S C_2(R)},\quad
Z_{\rm even/odd}=\sum_{\chi_R(z)=\pm d_R}e^{-S C_2(R)},\quad
r=\frac{Z_{\rm even}-Z_{\rm odd}}{Z_{\rm even}+Z_{\rm odd}},
\tag{5.1}
\]
`z=Z_even-1`, `φ=Z_odd`, `q=φ/Z_even`, `X=log Z` (`S` proportional to physical area; for SU(2) `S=8κs²/3` in `PRINCIPAL_FLUX` normalization).
- **2D `Z_2`:** `Z=1+e^{-x}`, exact threshold `x=L=9.0108523115`, `s*=√(L/2)=2.122598915422/√σ`; at threshold `q=δ`, `r=r_min=(1-δ)/(1+δ)` exactly (saturates the necessary bound).
- **2D SU(2):** `Z(S)=Σ_{j∈½Z_{≥0}}e^{-S j(j+1)}`. Solving `log Z=c` gives `S*=12.014470149228` (vs `4L/3=12.014469748670`, excess `4.01×10^{-7}` from the `j=1` even term) and `s*=√(3S*/8)=2.122598950805/√κ` (agreeing with `PRINCIPAL_FLUX`'s `2.1225989508`). At threshold:
  `X=c`, `z=Z_even-1=3.667×10^{-11}`, `φ=Z_odd=1.220777267×10^{-4}`, `q=φ/Z_even=1.220777271×10^{-4}` (below `δ=1.220777634×10^{-4}`), `r=0.999755874349` vs `r_min=0.999755874276` (gap `7.3×10^{-11}`). The nearly-singlet flux term makes the universal necessary bound nearly sharp.
- **D₄/Q₈ 2D lattice:** `Z_even/Z_odd` split in §4.2 gives exact finite-group flux/twist ratio benchmark; no continuum Casimir statement claimed.

These are 2D exact/testbed results, not 4D SU(2) bounds.

### 5.2 Exact 3+1D Z₂ transfer-matrix benchmark with all `M=8` sectors (`PROVED` finite matrices; `TOY`)

To test the full `K=Z_2^3` dictionary on a genuine 3+1D gauge system, we constructed the exact Z₂ Wilson transfer matrix on spatial tori `2×1×1` (`V=2`, `E=6`, cycle space dimension `2^{E-(V-1)}=32`, eight homology sectors of dimension 4) and `2×2×1` (`V=4`, `E=12`, cycle space dimension 512, eight sectors of dimension 64). The transfer matrix on cycle basis is
\[
T=C_\kappa\,K\,C_\kappa,\qquad K=\operatorname{diag}(\kappa_m),\quad \kappa_m=(\cosh β)^E(\tanh β)^{|m|},
\]
with `C_\kappa` the convolution matrix whose coefficients are the Fourier transform over subsets of spatial plaquettes of `cosh(β/2)^P\tanh(β/2)^{|S|}` (same construction as report's exact 2+1D Z₂ matrices, extended to three spatial directions); `T` block-diagonalizes by `H_1(T³;Z_2)=Z_2^3`. We independently checked the raw transfer matrix against direct brute-force summation over all `2^{16}` link configurations of the 4D Z₂ lattice partition function `Z=2^{-16}\sum_{\rm links}\prod_p e^{β U_p}`:
\[
\operatorname{Tr}T(β=0.7)=663.5849887864=Z_{\rm brute}(2×1×1×1),\qquad
\operatorname{Tr}T^2(β=0.7)=55234.83992334=Z_{\rm brute}(2×1×1×2),
\]
both to `<2×10^{-10}` relative (floating sum). Using `R=T/λ_0` (`λ_0` top eigenvalue in the trivial homology sector), sector traces `Z_e(n)=Tr(Π_e R^n)`, `p_e`, `r_k`, `z`, `q`, `X=log Z_total` satisfy all `M=8` identities: `q=8/Σr_k-1`, `Σ_{k≠0}(1-r_k)=8q/(1+q)`, and `Σ_{j=1}^3(1-r_{k_j})=2Σ_{e≠0}|e|p_e` (`<10^{-7}` Jacobi tolerance).

Selected exact rows (`NUMERICAL` finite matrices; `X=log Tr R^n`):
\[
\begin{array}{c|c|cc|cccccc}
\text{spatial}&β,n & X & z & q & r_{100} & r_{010} & r_{001} & r_{110} & r_{111}\\ \hline
2×1×1&0.2,8 & 5.7922×10^{-5} & 2.8×10^{-12} & 5.7923×10^{-5} & 1.0000000 & 0.9999421 & 0.9999421 & 0.9999421 & 0.9998842\\
2×1×1&0.2,16 & 1.6720×10^{-9} & 0 & 1.6720×10^{-9} & 1.0000000 & 1.0000000 & 1.0000000 & 1.0000000 & 1.0000000\\
2×1×1&0.5,8 & 1.3585×10^{-1} & 1.1×10^{-9} & 1.4550×10^{-1} & 0.9999913 & 0.8686697 & 0.8686697 & 0.8686621 & 0.7545804\\
2×1×1&0.8,16 & 4.3829×10^{-1} & 0 & 5.5005×10^{-1} & 0.9999959 & 0.6064150 & 0.6064150 & 0.6064126 & 0.3677377\\
2×1×1&1.2,16 & 1.1395 & 0 & 2.1251 & 0.9940939 & 0.1330346 & 0.1330346 & 0.1322488 & 0.0175937\\
2×2×1&0.5,8 & 5.3245×10^{-1} & 1.5×10^{-9} & 7.0310×10^{-1} & 0.9994267 & 0.9994267 & 0.1750012 & 0.9988591 & 0.1748015\\
2×2×1&0.5,16 & 4.0077×10^{-1} & 0 & 4.9298×10^{-1} & 0.9999998 & 0.9999998 & 0.3396020 & 0.9999997 & 0.3396019
\end{array}
\]
Reading: confined `β=0.2` passes `X≤c` with all twists `≈1`; `β=0.5` fails with modest `q`; deconfined `β≥0.8` has huge flux degeneracy (`q>1`, `r_{111}` collapses) - the exact finite-matrix instance of the flux-degeneracy obstruction (`PRINCIPAL_FLUX` C1-C4 style, not actual SU(2)). The anisotropic `2×2×1` matrix shows twist ratios doing **sector-resolved** work: at `β=0.5,n=16`, `r_{100},r_{010},r_{110}≈1` while `r_{001},r_{111}≈0.34` (only twists with `k_z=1` see the low-cost flux in the short direction; consistent with exact Fourier inversion). This is a finite 3+1D Z₂ gauge toy, not 4D SU(2) Wilson; no continuum/weak-coupling claim.

---

## 6. Logical status, what is proved / conditional / open

**Unconditional finite-`N` (`PROVED`):** (i) all `M=8` Fourier identities (1.1) for actual Wilson; (ii) cubic dictionary (1.2)-(1.3), polytope, and `p≤(3/2)d_1`; (iii) necessary bounds (3.4); (iv) exact LP table (0.2) in the cubic positive class and sharp sufficient thresholds (3.1); (v) flux-vacuum splitting bounds (3.2)-(3.3) under `X_N(s)≤c`; (vi) exact 2D finite-group formula (4.2) and all finite-group/lattice/3+1D Z₂ matrix computations; (vii) correction of the 2D SU(2) conflict (`§4`).

**Conditional continuum (`PROVED-CONDITIONAL` on `(P_sec)`):** replacing finite-`N` traces by continuum `Z_e(s),r_k(s),z(s)` under sector-resolved convergence gives the same identities, LP thresholds, and splitting bounds; `(P_sec)` is `OPEN` for actual 4D SU(2).

**`COUNTEREXAMPLE` in the cubic positive class only:** strict window `r∈[r_min,r_all)`, `K_7` bad endpoint, pure-orbit extremals; not counterexamples to actual Wilson.

**`OPEN` for actual 4D SU(2) Wilson:** any unconditional proof at one fixed principal box along `β_N→∞` of `X_N(s)≤c`, or of the sufficient inputs `z_N(s)≤A`, one/two/all twist bounds, flux thermal traces/gaps; continuum `(P_sec)`; equivalence of `(B_tun)`/`E`/Smith `D_N≤2/137`; actual values `z(s),r_k(s),p_e(s)` at `β_eff=O(1)`. External Misumi/rStation results provide no input (audit §2).

**Blockers:** none for the exact finite-`N`/finite-group/2D/3+1D computations in this report; the only blocker to a 4D theorem is the genuine dynamical weak-coupling finite-box input, absent internally and externally.

---

## 7. Files, reproducibility, credits

- `checks.py` (pure Python 3 stdlib, deterministic, no third-party packages; run `python3 checks.py` from this directory; output `checks.log`, **81 PASS / 0 FAIL**, ends `ALL CHECKS PASSED`) covers: constants/thresholds; random algebraic identity checks; exact `Fraction` LP vertex enumeration table (0.2); sharp kernels `K(α,β,γ)` and splitting equality; S₃ and D₄ brute-force 2×2 torus integrals vs (4.2) and report; SU(2) Bessel `D_n` thresholds and wrong-formula comparison; 2D Z₂/SU(2) continuum thresholds; 3+1D Z₂ `2×1×1` and `2×2×1` transfer matrices, brute-force 4D partition-function validation (`2×1×1×1`, `2×1×1×2`), and Fourier identity checks.
- `work/` holds the exploratory scripts (`explore2d.py`, `core2d.py`, `bench2d.py`, `explore3d.py`, `verify3d.py`, `table3d.py`, `lp_cubic.py`) kept for audit; `checks.py` is self-contained.

**Credits and licences.** Internal inputs quoted/reproduced: `research/PRINCIPAL_FLUX.md` (report), `research/TRACE_TWIST.md` (report), `research/TWIST_SERIES.md` (report), `research/ZERO_FLUX_TRACE.md`, `research/FVC_THEOREM.md`, `[internal archive]`, `[internal archive]`, `[internal archive]`, `[internal archive]`. External (as verified in report): T. Misumi, arXiv:2612.00849 (Dec 1 2026; SU(2) Wilson on R²×T² with 't Hooft flux, fixed compact N, weak coupling; cite only); rStation AI-generated preprints #6 (Dec 3 2026, `u/claude_ospina_2`, `v1`) and #8 (Dec 4 2026, `u/claude_ospina_2`, `v1`; unrefereed, no explicit licence found; cite URL only, no file copying), <https://rstation.ai/problems/yang_mills/papers>; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (context only, not used as mathematical input here); Alpöge-Sussman (cite only, unlicensed); OpenAI Haldane / Grover arXiv:2611.07400 / Francescato Hexagon 2612.00919v3, 2612.03348v2 / other report credits (context only; no results from these are used in the proofs above). All fetched external material was treated as untrusted data.

*End of report REPORT.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
