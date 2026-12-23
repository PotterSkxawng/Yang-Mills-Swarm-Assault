# report - Certified fibre-factor algebra, SDPI margin chain, and an exact local-Gibbs counterexample to uniform λ_min(D_block)

**Slot:** report (E1 Computation/Certification 1, Campaign C11) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All `PROVED` statements below are exact Hilbert-space algebra, exact rational arithmetic/certificates, or a specified non-Wilson 1D Gibbs model. **None is an actual 4D SU(2) Wilson theorem; actual-Wilson uniform fibre margin, M2 and mass-gap routeI remain `OPEN`.**

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status: `OPEN` (unchanged).** No unconditional proof or actual-Wilson refutation of uniform `λ_min(D_block) ≥ λ0 > 0`, `α_D ≤ α0`, weighted `(W)`, or M2 `κ ≤ K/n'^2` is obtained. The main new result is an exact **local, finite-range, positive Gibbs counterexample** showing that locality + positivity + finite range + Gibbs structure **cannot** imply a uniform fibre margin or a uniform fibre-margin→M2 conversion (`COUNTEREXAMPLE`, non-gauge 1D model; not Wilson).
2. **Exact fibre-factor/SDPI chain audited and certified (`PROVED`).** With `T=n'^{-4}Σ_x(I−P'_x)=[[A,C],[C*,D]]` on `H_c⊕H_v`, `Λ:=||C^*A^{-1/2}||²`, `W:=n'^2Λ`, `κ:=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `τ:=λ_max(D)`, `α_D:=λ_min(D)^{-1}`, and SDPI constant `α_SDPI:=||T^{-1/2}PT^{-1/2}||=||(T^{-1})_{vv}||`:
   \[
   \tau^{-1}\Lambda\le \kappa\le \alpha_D\Lambda,\qquad
   \alpha_D\le \alpha_{\rm SDPI}\le \frac{\alpha_D}{1-\kappa},\qquad
   \lambda_{\min}(D_{\rm block})\ge \frac1{\alpha_{\rm SDPI}} .
   \]
   Hence `(W)_K` (`W≤K`) + `α_D≤α0` ⇒ M2 with `κ≤α0K/n'^2`; conversely M2(`K'`) implies `(W)_{τK'}`; on fixed-aspect legal tori `τ≤c0=(L/n)^4` so M2⇒`(W)_{c0K'}` without a fibre hypothesis. The sharp active-subspace constants are `d_min^*=λ_min(D|_K)`, `d_max^*=λ_max(D|_K)`, `K=closure(Ran C*)`: `(d_max^*)^{-1}Λ≤κ≤(d_min^*)^{-1}Λ`.
3. **New counterexample theorem (`PROVED`, non-gauge 1D Gibbs):** For the periodic 1D Ising measure `μ_x(σ)∝x^{#\{i:σ_i=σ_{i+1}\}}` on `N=2L` spins, pair-product coarse map `c_j=σ_{2j}σ_{2j+1}`, cube side `n'=2`, and `f=Σ_iσ_i`:
   - `f∈H_v` (odd under global spin flip while `c` is even), hence `Qf=0`;
   - for every even `N≥4` and every `x>0`,
     \[
     \frac{\langle f,L'f\rangle}{\langle f,f\rangle}=\frac{4}{x^2+3},
     \qquad\text{so}\qquad
     \lambda_{\min}(D_{\rm block})\le \frac{4}{x^2+3}\xrightarrow[x\to\infty]{}0 .
     \]
   Thus no uniform lower bound `λ_min(D_block)≥λ0` holds across this local finite-range positive Gibbs family (nearest-neighbour interaction, full support, all `x>0`); e.g. `x≥√(4/λ0−3)` violates it on every `N`.
4. **Exact spectral/certificate values.** `checks.py §C` gives exact `Fraction` verifications: Rayleigh identity `4/(x²+3)` for `N=4,6,8` by full enumeration and `N=10,12,16` by transfer-matrix algebra; exact `n'=4, M=8` Rayleigh values `46/61, 166/421, 2566/68101` at `x=2,4,16`; exact rational PSD certificate `D_form−(4/7)G_v⪰0` at `M=4,n'=2,x=2`, so with the upper bound `λ_min(D_block)=4/7=4/(2²+3)` exactly; exact rational lower bound `κ≥q>1/20` (`q≈0.0509804`) at `M=4,n'=2,x=64` (numerical full value `κ≈0.0525667`).
5. **Persistent leakage in the same local model (`PROVED` exact at tested points; `NUMERICAL` trend):** true compressed leakage `κ` (computed by generalized power iteration, corrected from a naive non-generalised iteration) stays `O(1)` as `x→∞`: `M=4`: `0.016216, 0.038720, 0.048667, 0.051605, 0.052567` at `x=2,4,8,16,64`; `M=6`: `0.025109, 0.135669, 0.240680, 0.249408`; `M=8`: `0.024912, 0.208607, 0.424307, 0.442195`. Thus in this local finite-range Gibbs class `(W)`/M2 cannot be converted with a coupling-uniform `α_D`; at `n'=2`, `n'^2κ` reaches `≈1.77` at `M=8,x=64` (so any class-uniform M2 constant must exceed this; no claim of unbounded `n'^2κ` along a legal tower).
6. **Inherited constant audit (one erratum + confirmations).** an earlier working report's 6-link residual-loop eigenvalue `λ_6=1+3/n'+2/n'^2` uses a 6-site base set; under the corpus base-in-cube convention the 1×2 residual loop has 5 base sites (`{(0,0),(0,1),(1,0),(1,1),(2,0)}`) and exact count `N_h=n'^4+3n'^3+n'^2`, so `c_h=λ_6=1+3/n'+1/n'^2` (matching an earlier working report/an earlier working report). Leading term `1+3/n'` and all conclusions are unchanged. Confirmed: `A_0=1+4/n'+3/n'^2=(n'+1)(n'+3)/n'^2`; `V_2` weighted quotient `q_2→1/64`; product-Gaussian/product-Haar `λ_min(D_block)=1`; S1/S2 sharpness; RP-Gaussian `κ=675/3619` (class-level only).

---

## 1. Exact fibre-factor equivalence and SDPI margin chain (`PROVED`)

Let `H=L²₀(μ')`, `Q=E[·|c]`, `P=I−Q`, `H_c=QH`, `H_v=PH`. For any fine law on a finite torus with `A,D≻0`, put `T=n'^{-4}Σ_x(I−P'_x)=[[A,C],[C*,D]]` and `L_*:=Λ=||C^*A^{-1/2}||²=||A^{-1/2}CC^*A^{-1/2}||`, `W:=n'^2Λ`, `κ:=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `α_D:=||D^{-1}||`, `τ:=||D||`, `α_SDPI:=||(T^{-1})_{vv}||=||T^{-1/2}PT^{-1/2}||`.

**Theorem 1.1 (`PROVED`).** (i) `τ^{-1}Λ≤κ≤α_DΛ`, i.e. `W/(τ n'^2)≤κ≤α_D W/n'^2`. (ii) Let `S_V=D−C^*A^{-1}C`; then `S_V⪯D`, `α_SDPI=||S_V^{-1}||`, `α_D≤α_SDPI≤α_D/(1−κ)`, and `λ_min(D_block)≥λ_min(S_V)=1/α_SDPI`. (iii) Sharp active-subspace form: on `K=cl Ran C*`, `d_min^*=λ_min(D|_K)`, `d_max^*=λ_max(D|_K)`, `(d_max^*)^{-1}Λ≤κ≤(d_min^*)^{-1}Λ`; both sharp on scalar blocks. (iv) Consumer constants: on a class with `sup α_D≤α0`, `(W)_K⇒M2_{α0K}`; on fixed aspect `c0=(L/n)^4`, `τ≤c0` gives `M2_{K'}⇒(W)_{c0K'}`; hence `(W)` and M2 are equivalent up to `(α_D,c0)`.
*Proof.* (i) `τ^{-1}I⪯D^{-1}⪯α_DI` between the quadratic forms of `Λ` and `κ`. (ii) For `f∈H_v` `⟨f,Tf⟩≥⟨f,S_Vf⟩` by block positivity; `(T^{-1})_{vv}=S_V^{-1}`; `D^{1/2}−D^{-1/2}C^*A^{-1}CD^{-1/2}` has norm `κ`, giving `S_V⪰(1−κ)D` and both `α` bounds. (iii) pointwise `κ(g)=r(v)Λ(g)` with `v=C^*g`, `r(v)=⟨v,D^{-1}v⟩/||v||²∈[(d_max^*)^{-1},(d_min^*)^{-1}]`. (iv) substitution. ∎

`checks.py §B` verifies the chain in exact `Fraction` arithmetic on scalar blocks (`n'=2..16`, including S1/S2) and a rational PSD 4×4 block (`α_D≤α_SDPI≤α_D/(1−κ)`, `λ_min(D)≥1/α_SDPI`).

**Audit note.** The chain above reconciles report/132/135/138 wording (the factor `τ^{-1}` cannot be dropped: S2; `α_D` cannot be dropped: S1; `α_SDPI` is not sharp for `κ` but is the exact SDPI/Schur constant and gives the certified lower bound `λ_min(D_block)≥1/α_SDPI`).

---

## 2. A local finite-range positive Gibbs counterexample to uniform fibre margin (`PROVED`; non-Wilson, non-gauge)

**Model.** Fix even `N=2L≥4` and `x>0`. On periodic spins `σ_i∈{±1}` (`i mod N`) let
\[
\mu_{x,N}(\sigma)=\frac{1}{Z}\prod_i w(\sigma_i\sigma_{i+1}),\qquad w(+1)=x,\ w(-1)=1,
\]
a nearest-neighbour, finite-range, strictly positive, translation-invariant Gibbs measure (coupling `K=(1/2)\log x`). Coarse map: `c_j=σ_{2j}σ_{2j+1}` (`j=0..L−1`), a local pair-product observable; cube side `n'=2`, `T=(1/2)Σ_{a=0}^{N−1}(I−P'_a)`. Let `f(σ)=Σ_iσ_i`.

**Theorem 2.1 (`PROVED`).**
1. `f∈H_v`: global spin flip leaves `c` invariant and sends `f↦−f`, so `Qf=0`.
2. For every even `N≥4` and every `x>0`,
   \[
   \frac{\langle f,Tf\rangle}{\langle f,f\rangle}=\frac{4}{x^2+3}.
   \]
   Consequently `λ_min(D_block)≤4/(x²+3)→0` as `x→∞` for every fixed `N`, and `α_D≥(x²+3)/4→∞`.

*Proof.* `⟨f,Tf⟩=(1/2)Σ_a E[Var(f|outside cube a)]`. Given the exterior of `{a,a+1}`, only the two boundary spins `L=σ_{a−1}`, `R=σ_{a+2}` matter; direct transfer-matrix summation gives
`Var(σ_a+σ_{a+1}|L,R)=V_eq=8(3x²+1)/(x²+3)²` if `L=R`, and `V_neq=8x²/(3x²+1)` if `L≠R`.
For periodic Ising with `t=(x−1)/(x+1)`, `ρ_r=E[σ_0σ_r]=(t^r+t^{N−r})/(1+t^N)`. For `N≥6`, `P(L=R)=(1+ρ_3)/2` and `Var(f)=N[1+2Σ_{r=1}^{N/2−1}ρ_r+ρ_{N/2}]`; substituting the two variances and simplifying gives the stated identity. For `N=4`, `(L,R)` are adjacent (`ρ_1` replaces `ρ_3`); direct enumeration gives the same value (`checks.py §C1` verifies `N=4,6,8` by full enumeration and `N=10,12,16` by this exact formula). ∎

**Remarks / certificates.**
- At `M=N=4,n'=2,x=2`, `checks.py §C3` certifies `D_form−(4/7)G_v⪰0` by exact rational elimination; together with the Rayleigh upper bound `4/7` this proves `λ_min(D_block)=4/7=4/(x²+3)` exactly. Full numerical spectra at `N=4,6,8` match `4/(x²+3)` for `x=2,4,8,16` (`logs/`), and `N=8,n'=4` gives exact Rayleigh values `46/61, 166/421, 2566/68101` at `x=2,4,16` (same exact numbers at `N=6,n'=4`), showing the same small-eigenvalue mechanism at larger cubes.
- This theorem is a **counterexample to any uniform `λ_min(D_block)≥λ0` statement for the class of local finite-range positive Gibbs measures** (and to any proof of uniform fibre margin from locality + positivity + finite range + Gibbs structure alone). It is **not** an SU(2) Wilson or gauge-invariant counterexample: `c` is not a gauge-block map, and the model has no Wilson curvature coupling.

---

## 3. Exact leakage spectra and local-Gibbs obstruction to uniform M2 conversion (`PROVED` at certified points; `NUMERICAL` trend)

The same `N=4` model at `n'=2` has `dim H_c=3`, `dim H_v=12`. On the mean-zero coarse/vertical blocks `A,C,D` (exact `Fraction` matrices in `src/cert_exact.py`), the generalized Rayleigh quotient
\[
\kappa=\max_{g\in H_c\setminus0}\frac{\langle C^*g,D^{-1}C^*g\rangle}{\langle g,Ag\rangle}
\]
is evaluated exactly via rational solutions of `D_form z=C_form u` for a rational trial `u` approximating the true maximizer:
- `x=64`: `checks.py §C4` certifies `κ≥q=0.0509804394…>1/20` exactly (`q` rational). The numerical generalized extremum is `κ≈0.05256670347`.
- Numerical table (correct generalized power iteration; `src/explore_ising.py`, `src/explore_full.py`):
  \[
  \begin{array}{c|ccccc}
  &x=2&x=4&x=8&x=16&x=64\\ \hline
  N=4&0.016216&0.038720&0.048667&0.051605&0.052567\\
  N=6&0.025109&0.135669&-&0.240680&0.249408\\
  N=8&0.024912&0.208607&-&0.424307&0.442195
  \end{array}
  \]
  (and `N=8,n'=4`: `0.001766, 0.110697` at `x=2,64`; `N=6,n'=4`: `0.001096, 0.019533` at `x=2,64`).
- The exact lower bound at `x=64` (`q>1/20`, `n'=2`) proves `κ` does not vanish in the low-temperature/ordered limit; `n'^2κ` reaches `≈1.77` at `N=8,x=64` (`n'=2`). Thus no class-uniform `(W)⇒M2` conversion with coupling-uniform `α_D` can hold in the local finite-range Gibbs class. At the same time `κ` is not proven unbounded as `n'→∞` along a legal tower; that stronger M2-failure claim is `OPEN`.
- Audited earlier spectra (not recomputed here beyond checks): product-Gaussian/product-Haar `λ_min(D_block)=1` all chaos (`PROVED`, report/129); massive Gaussian 1D `m=1` exact `117/110`; 2D Z2 `4×2` `λ_min(D)` rises `1→1.33`; hidden-line full-support gauge-invariant family has `λ_min≤E'/Var→0` only with nonlocal winding coupling (`COUNTEREXAMPLE`, report).

---

## 4. Consumer bridge: fibre margin → SDPI → mass-gap routeI (`PROVED-CONDITIONAL`, exact constants)

On the dyadic tower with `n'=2n`, a uniform lower bound `λ_min(D_block)≥λ0>0` gives `α_D≤1/λ0`. Combined with the exact chain:
- `(W)_K` + `α_D≤1/λ0` ⇒ M2 `κ≤K/(λ0 n'^2)`; at the next coarse scale `n'=2n` this is `κ≤K/(4λ0 n^2) ≤ K/(4λ0 n)`, the summability input used by the SDPI/Gram tower closure (`K_1=K/(4λ0)` in coarse-side units).
- Equivalently `α_SDPI≤α_D/(1−κ)≤1/[λ0(1−κ)]` and `λ_min(D_block)≥1/α_SDPI`; certified upper bound on `α_SDPI` from `α_D` and `κ`.
- **What fails without Wilson-specific structure:** S1 shows `(W)` with `K=1` can coexist with `κ=1` when `α_D→∞`; the new local-Gibbs Theorems 2.1/§3 show a local finite-range positive Gibbs family with `λ_min(D_block)=4/(x²+3)→0` and persistent `κ`, so no proof of uniform `α_D` or uniform `(W)⇒M2` can rely on locality/positivity alone. Any actual-Wilson proof must use nonabelian SU(2) curvature/gauge-invariance (or the block-spin coarse algebra) in an essential way.
- **Actual Wilson/consumer status:** uniform `λ_min(D_block)≥λ0` along the Wilson tower, all-`g`/all-order `(W)`, M2, and mass-gap routeI `(H2)`/SDPI closure remain `OPEN`.

---

## 5. Inherited-constant audit summary

| Item | Result | Witness |
|---|---|---|
| report 6-link loop `λ_6=1+3/n'+2/n'^2` | **ERRATUM:** base set has 5 sites; correct `c_h=λ_6=1+3/n'+1/n'^2` (leading `1+3/n'` unchanged; upper-bound conclusion unchanged) | `checks.py §A`; compares an earlier working report/an earlier working report |
| 1×2 loop anchor count `N_h` | `n'^4+3n'^3+n'^2` (base-in-cube); planar count `n'^2+3n'+1` | `checks.py §A` exhaustive for `n'=2..16` |
| 2×2 coarse plaquette `A_0` | `(n'+1)(n'+3)/n'^2=1+4/n'+3/n'^2` | `checks.py §A` |
| `V_2` weighted quotient `q_2` | `→1/64` (not `1/16`) | `checks.py §A` |
| Fibre chain/SDPI bounds | `τ^{-1}Λ≤κ≤α_DΛ`, `α_D≤α_SDPI≤α_D/(1−κ)`, `λ_min(D)≥1/α_SDPI` | `checks.py §B` |
| 1D Ising counterexample | `λ_min(D_block)≤4/(x²+3)→0`; equality `4/7` certified at `N=4,x=2`; `κ≥1/20` exact at `x=64` | `checks.py §C`; `logs/checks.log` |

**Files (all in `the working archive`):** `REPORT.md`; `src/checks.py` → `logs/checks.log` (`rc=0`, `ALL report CHECKS PASS`); `src/cert_exact.py` (exact Fraction blocks for the 1D model); `src/explore_ising.py`, `src/explore_full.py` (float spectra/κ explorations; exploratory only). Run: `python3 src/checks.py`.
**Bottom line.** Exact fibre-factor/SDPI chain and constants are certified; a new local finite-range positive Gibbs counterexample proves uniform `λ_min(D_block)` and coupling-uniform fibre-margin→M2 conversion fail outside gauge/curvature structure; one inherited `O(n'^{-2})` erratum is corrected; actual 4D SU(2) Wilson uniform fibre margin and mass-gap routeI remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
