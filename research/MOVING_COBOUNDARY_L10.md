# Sharp Moving-Coboundary Replacement for Step-Homogeneity in the L10 Two-Loop Flow: Exact Classification, Certified Constants, and Audits

**Topic:** Literal L10 / `(E1)` / `(SI+)` / transient control / minimal local lemma.
**Status labels:** `PROVED` (abstract algebra/analysis and exact rational identities here); `PROVED-CONDITIONAL` (from explicitly named hypotheses/readings); `COUNTEREXAMPLE` (finite-dimensional/model-class only); `NUMERICAL` (finite Decimal/float computations); `OPEN` (actual 4D SU(2) Wilson inputs).

---

## 0. Bottom line

1. **The exact step-homogeneity hypothesis `(SI+)` is replaceable by a strictly weaker bounded-moving-coboundary condition (`PROVED`, abstract dynamical class).** For any sequence of uniformly contracting tail maps `F_k` (`Lip(F_k) ≤ ρ < 1`, `F_k(0)=0`) with `O(1/u)` generation `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, and any step-dependent coefficient family `C_{2,k}` on the tube with **uniform Lipschitz constant `L_c`** (no step-independence of `C_{2,k}` or of `F_k` is needed), there is a bounded moving primitive `H_k` solving
   ```
   H_{k+1}(F_k δ) − H_k(δ) = C_{2,k}(δ) − B        (all k, all δ∈B_r)
   ```
   **if and only if** the scalar sequence `c_{2,k}(0) := C_{2,k}(0)` has bounded partial sums around the constant `B`:
   ```
   M_0 := sup_{N≥1} |Σ_{j<N} (c_{2,j}(0) − B)| < ∞.                                      (BB)
   ```
   Necessity follows by evaluating at `δ=0`; sufficiency is explicit:
   ```
   H_k(δ) = s_k − Σ_{n≥0} [ C_{2,k+n}(F_{k+n-1}∘…∘F_k δ) − c_{2,k+n}(0) ],
   s_k := Σ_{j<k} (c_{2,j}(0) − B),     |s_k| ≤ M_0,
   ```
   with sharp uniform bounds
   ```
   |H_k(δ)| ≤ C_H := M_0 + L_c r/(1−ρ),      Lip(H_k) ≤ L_H := L_c/(1−ρ).               (MBC)
   ```
   In the bounded moving coordinate `w_k := u_k + H_k(δ_k)/u_k`, the one-step flow becomes a **fixed-coefficient** CFN normal form with coefficient `B = B_moving` and explicit remainder constant `C_w` (Theorem 2.2). This absorbs arbitrary equi-Lipschitz state-dependent non-homogeneity, arbitrary periodic/summable scalar non-homogeneity, and even **alternating contraction maps `F_k`** (a time-dependent moving coordinate exists where no fixed state-space coordinate can exist), without any bounded-primitive assumption on the full non-homogeneous term along perturbed orbits.

2. **Exact obstruction and sharpness (`COUNTEREXAMPLE`/`PROVED`, model classes).** If `(BB)` fails (e.g. unbounded-growing scalar coefficient `e_k=⌊log₂(k+1)⌋`, or any scalar sequence with unbounded partial sums around every `B`), no bounded moving primitive exists; along terminal shooting the last `O(h/A_L)` steps accumulate drift `∼ log N/A_L`, defeating every fixed terminal window. The Lipschitz constant must be summable along the contraction: replacing `L_c` by a growing sequence forces unbounded primitives (explicit linear model `α_{k+1}ρ−α_k=k+1` gives `α_5=114`). The sharp constant `L_c r/(1−ρ)` is attained exactly by `F(δ)=ρδ`, `C(δ)=B+L_c δ`.

3. **Consequence for the minimal local lemma.** The minimal package is reduced from `L_min^+`/`L_min*` (step-homogeneous single `c_2` and fixed `F`) to `L_min^{MBC}`: (A1) uniform Lipschitz one-step coefficient family `C_{2,k}` with remainder `O(u^{-2}(1+log u)^M)`, (A2) step-dependent uniform contractions `F_k` in a fixed Banach norm with `O(1/u)` (or `O(u^{-1}(1+log u)^{M_ψ})`) generation, (A3) scalar bounded primitive `(BB)` around some `B`. Under `L_min^{MBC}`, Fatou/barrier comparison gives forward containment for `B≤B_L`, two-sided pinning for `B=B_L`, and exit for `B>B_L`, with explicit constants. Every clause of `L_min^{MBC}` is necessary in exact model classes. The weakened hypotheses (A1)-(A3) remain `OPEN` for the actual Wilson block map; nothing here proves actual `(SI+)`, `(ORL)`, `(LOC2*)`, `B≤/<B_L`, literal `(E1)`, or L10.

4. **Certified exact/numeric computation.** `checks.py` (pure Python 3 stdlib) reproduces all listed rational identities, sharp constants, toy orbits, errata, and DAG acyclicity: **45 PASS, 0 FAIL** (`checks_output.txt`). Key audited values: sharp cohomology bounds `C_a^+=2/5`, `L_a^+=14/15` (old `13/30,16/15`); exact 4-step CFN orbit `max|e_k|v_k²=0.900665544 ≤ C_pred=4.013333333`; period-2 moving coordinate `h_even=-12δ/7`, `h_odd=-1/4-10δ/7`, `B=11/20`, `C_H=9/4`, `L_H=2`, exact perturbed orbit `|e'_k|u_k² ≤ 303/50`; period-3 primitive `α=(-22/7,-30/7,-32/7)`; saturated `4/h` sequence `3.854472, 3.951616, 3.983902, 3.994864`.

5. **Audits/errata found.** (i) The CFN exact identity in the inherited Opening-30 report has a remainder sign inconsistent with its own `(NF1′)` (`+r_k` should be `−r_k`; exact discrepancy `2r_k`); bounds are unaffected. (ii) The `k_*` transient-layer formula in the L10 reserve report omits `−log C_r`; corrected formula shifts by `±10` layers at `C_r=10^{±3}`. (iii) “Fixed `F` is load-bearing” is true only for a **fixed state-space coordinate**; a bounded time-dependent moving coordinate exactly absorbs alternating `F_k`. (iv) `max|θ_k+NR|=3/4` (not `5/4`) for the quoted local-Gaussian parameters; the bound `<10/e` survives. Full list in §4.

---

## 1. Setting and inherited interface

Pinned dictionary (`PROVED` algebra): `G=SU(2)` fundamental, odd block factor `L≥13`, `u_k=g_k^{-2}=β_W`, recursion `u_{k+1}=u_k−β^B_{k+1}`, with
```
c_G = 11/(3π²),   c_* = 17/(3π⁴),   γ₂ = c_*/c_G² = 51/121,
A_L = c_G log L,  B_L = c_* log L,   B_L/A_L = 17/(11π²).
```
Values (`NUMERICAL`, 80-digit Decimal, audited): `A_L(3)=0.408146557323525304`, `B_L(3)=0.063910560808054764`, `A_L(13)=0.952906917895740989`, `B_L(13)=0.149213105897896701`.

Inherited interface (opening-30/Theorems T/T+): for a real Banach tail chart `E`, ball `B_r`, reference `R_*`, `δ_k=R_k−R_*`, one-step expansion and tail dynamics are
```
β^B_{k+1} = A_L + C_{2,k}(δ_k)/u_k + r_k,     |r_k| ≤ C_r u_k^{-2}(1+log u_k)^{M_r},
δ_{k+1} = F_k(δ_k) + Ψ_k(δ_k),                 sup_{B_r}||Ψ_k|| ≤ C_ψ u_k^{-1}(1+log u_k)^{M_ψ}.
```
Here `C_{2,k}(δ):=c_{2,k}(R_*+δ)` on `B_r`, and `c_{2,k}(0)=C_{2,k}(0)` is the scalar coefficient at the reference tail. The inherited step-homogeneity `(SI+)` imposes `F_k≡F` fixed and `C_{2,k}≡C_2` fixed (a single quadratic functional). We prove that for the normal-form and coarse-window conclusions neither exact homogeneity is needed; the sharp replacement is uniform Lipschitz `C_{2,k}`, uniform contractions `F_k`, and scalar bounded primitive `(BB)`.

---

## 2. The moving-coboundary normal-form theorem

### 2.1 Lemma 2.1 (bounded moving primitive; exact iff classification) - `PROVED`

Let `F_k:B_r→B_r` satisfy `F_k(0)=0`, `Lip(F_k)≤ρ<1` uniformly, and let `C_k:B_r→R` satisfy `Lip(C_k)≤L_c<∞` uniformly. Put `c_k:=C_k(0)`. For a constant `B∈R`, the following are equivalent:

(i) There exists a bounded sequence of functions `H_k:B_r→R` with `H_{k+1}(F_kδ)−H_k(δ)=C_k(δ)−B` for all `k≥0`, `δ∈B_r`.
(ii) `M_0 := sup_{N≥1}|Σ_{j<N}(c_j−B)| < ∞`.

Moreover, under (ii), the explicit sequence
```
g_k(δ):=C_k(δ)−c_k,   g_k(0)=0,
H^0_k(δ):=−Σ_{n≥0} g_{k+n}(F^{(n)}_k δ),        F^{(n)}_k:=F_{k+n-1}∘…∘F_k,
s_k:=Σ_{j<k}(c_j−B),  H_k:=s_k+H^0_k
```
converges uniformly/absolutely on `B_r`, solves the cohomological equation, and satisfies
```
H^0_{k+1}(F_kδ)−H^0_k(δ)=g_k(δ),   H_{k+1}(F_kδ)−H_k(δ)=C_k(δ)−B,
|H_k(δ)|≤M_0+L_c r/(1−ρ)=:C_H,     Lip(H_k)≤L_c/(1−ρ)=:L_H.
```
The constants `C_H`, `L_H` are sharp.

**Proof.** *Necessity.* Set `δ=0` in (i): since `F_k(0)=0`, `H_{k+1}(0)−H_k(0)=c_k−B`. Summing `k=0,…,N−1` gives `H_N(0)−H_0(0)=Σ_{j<N}(c_j−B)`; boundedness of `H_N(0)` gives (ii).
*Sufficiency.* Since `F^{(n)}_k` is a composition of `n` `ρ`-Lipschitz maps fixing `0`, `||F^{(n)}_k δ||≤ρ^n||δ||≤ρ^n r`. Since `g_{k+n}(0)=0` and `Lip(g_{k+n})≤L_c`,
```
|g_{k+n}(F^{(n)}_k δ)| ≤ L_c ||F^{(n)}_k δ|| ≤ L_c r ρ^n,
```
so the series for `H^0_k` converges uniformly and absolutely, with `|H^0_k(δ)|≤L_c r/(1−ρ)`. Telescoping gives `H^0_{k+1}(F_kδ)−H^0_k(δ)=g_k(δ)`:
```
H^0_{k+1}(F_kδ) = −Σ_{n≥0} g_{k+1+n}(F^{(n)}_{k+1} F_k δ)
               = −Σ_{m≥1} g_{k+m}(F^{(m)}_k δ),
H^0_k(δ)       = −g_k(δ) − Σ_{m≥1} g_{k+m}(F^{(m)}_k δ).
```
Add `s_{k+1}−s_k=c_k−B` to obtain `H_{k+1}(F_kδ)−H_k(δ)=c_k−B+g_k(δ)=C_k(δ)−B`. Lipschitz:
`Lip(g_{k+n}∘F^{(n)}_k)≤L_c ρ^n`, whose sum is `L_c/(1−ρ)=L_H`. Bounds on `H_k` follow from `|s_k|≤M_0` and `|H^0_k|≤L_c r/(1−ρ)`. Sharpness: the scalar model `F_k(δ)=ρδ`, `C_k(δ)=B+L_c δ` gives `g_{k+n}(F^{(n)}δ)=L_c ρ^n δ`, so `H^0_k(δ)=−L_c δ/(1−ρ)`; at `δ=r` both `|H_k|=L_c r/(1−ρ)` and `Lip(H_k)=L_c/(1−ρ)` are attained. ∎

### 2.2 Theorem 2.2 (moving-coordinate CFN normal form) - `PROVED`

Assume (A1)-(A3):
- **(A1)** One-step expansion with uniform Lipschitz family: on `R_*+B_r`, `β^B_{k+1}=A_L+C_k(δ_k)/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^{M_r}`, `Lip(C_k)≤L_c<∞` uniformly, `M_r≥0`.
- **(A2)** Step-dependent uniform contractions with generation: `F_k:B_r→B_r`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`; `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `sup_{B_r}||Ψ_k||≤C_ψ u_k^{-1}(1+log u_k)^{M_ψ}`, `ρ r+C_ψ/U_*≤r` (tube closure with `U_*≥1`, `M_ψ≥0`), and `δ_0∈B_r`.
- **(A3)** Scalar bounded primitive `(BB)` for some `B`: `M_0=sup_N|Σ_{j<N}(C_j(0)−B)|<∞`.

Let `H_k` be as in Lemma 2.1, set `M:=max(M_r,M_ψ,0)`, and define
```
w_k := u_k + H_k(δ_k)/u_k.
```
Assume `u_k≥U_*` with `U_*≥max(1,2C_H,3A_L,e^{M-1})`, and the step-size margin
`(|B|+C_H)/U_*+C_r U_*^{-2}(1+log U_*)^{M_r} ≤ A_L/2`. Then `u_k/2 ≤ w_k ≤ 2u_k`, and the exact identity
```
w_{k+1} − w_k + A_L + B/w_k =: e_k
  = −B H_k(δ_k)/(u_k² w_k) − r_k + ΔH_k/u_k + H_{k+1}(δ_{k+1}) β_{k+1}/(u_k u_{k+1}),    (2.1)
ΔH_k := H_{k+1}(δ_{k+1}) − H_{k+1}(F_kδ_k),   |ΔH_k| ≤ L_H C_ψ u_k^{-1}(1+log u_k)^{M_ψ},
```
holds identically, and hence
```
w_{k+1} = w_k − A_L − B/w_k + e_k,
|e_k| ≤ C_w w_k^{-2}(1+log w_k)^M,     C_w := 4·2^M C_w^u,
C_w^u := C_r + L_H C_ψ + 3A_L C_H + 2|B| C_H.                                         (2.2)
```
(For large `U_*`, the factor `2^M` may be replaced by `(1+log 2/(1+log(U_*/2)))^M`, and the `2|B|C_H u_k^{-3}` term is `O(u^{-3})`.)

**Proof.** Using `u_{k+1}−u_k=−A_L−C_k(δ_k)/u_k−r_k` and `H_{k+1}(δ_{k+1})−H_k(δ_k)=C_k(δ_k)−B+ΔH_k`:
```
w_{k+1}−w_k = −A_L−B/u_k−r_k+ΔH_k/u_k+H_{k+1}(δ_{k+1})(u_k−u_{k+1})/(u_k u_{k+1}).
```
Add `A_L+B/w_k` and use `1/w_k−1/u_k=−H_k(δ_k)/(u_k² w_k)`, `u_k−u_{k+1}=β_{k+1}=A_L+C_k/u_k+r_k`. The bound uses `|H_k|≤C_H`, `|ΔH_k|≤L_H C_ψ u^{-1}(1+log u)^{M_ψ}`, `β_{k+1}≤A_L+A_L/2≤3A_L/2`, `u_k u_{k+1}≥u_k²/2` (since `u_{k+1}≥u_k−3A_L/2≥u_k/2`), and `w_k≥u_k/2`; `C_w^u` collects the four terms. Passing to `w`: `u_k/2≤w_k≤2u_k` gives `u_k^{-2}≤4w_k^{-2}` and `(1+log u_k)^M≤(1+log(2w_k))^M≤2^M(1+log w_k)^M` for `w_k≥1`. ∎

**Corollary 2.3 (Fatou barrier in the moving coordinate).** Under (A1)-(A3), the CFN recursion (2.2) has fixed coefficient `B`; applying the inherited L10_LITERAL Lemma 3.4/Theorem 3.5 barrier comparison to `(w_k)` yields, with constants depending only on fixed data and `h` (not on `N,k,torus,history`):
- if `B≤B_L`: forward containment for the two-loop-tuned initial coupling, terminal `w_N≥h−C_h`;
- if `B=B_L`: two-sided pinning `|w_N−h|≤C_h`;
- if `B>B_L`: tube exit for all sufficiently large `N`.
In the original `u` coordinate this is `u_N=w_N+O(1/w_N)` (since `|H_k|≤C_H`), so the same `O(C_H/h)` terminal window holds. `PROVED-CONDITIONAL` on the abstract package (A1)-(A3) and the inherited barrier lemma; for actual Wilson (A1)-(A3) remain `OPEN`.

### 2.3 Interpretation: the sharp bounded-moving-coboundary replacement

- **State-dependent non-homogeneity is always absorbable.** No mean/primitivity condition is imposed on `C_k(δ)−c_k`; only uniform Lipschitz `L_c` is used. Thus arbitrary bounded step-dependence of the vertex/covariance functionals is harmless for the coarse CFN/window once written in the moving coordinate.
- **Scalar non-homogeneity is absorbable exactly under `(BB)`.** Constant sequences (`c_k≡c`) choose `B=c`; periodic sequences with mean `B` have bounded partial sums; the alternating local-Gaussian model `c_k∈{3/10,4/5}` is absorbed with `B=11/20` (the 2-step average) and `s_k∈{0,−1/4}`; summable perturbations `Σ2^{-k}` are absorbed with `B=lim c_k`. Nonzero periodic mean is **not** fatal for a moving-coordinate fixed-`B` theorem: it simply shifts the effective constant to the cycle average (matching the p-step averaged coefficient of the inherited Opening-30 Corollary 4.3).
- **Alternating contractions `F_k` are absorbable** by `H^0_k`; the inherited model `F_0(δ)=δ/2`, `F_1(δ)=δ/4`, `C_k(δ)=B_eff+δ` is solved exactly by the periodic linear primitive `H_even=−12δ/7`, `H_odd=−10δ/7` (with `B=B_eff`). This does not contradict the inherited no-go for a **fixed state-space** coordinate `A(δ)`: fixed `A(δ)=aδ` would require `a/2−a=1` and `a/4−a=1`, i.e. `a=−2` and `a=−4/3` simultaneously. The fixed-object obstruction is real; the load-bearing requirement is weakened to a bounded time-dependent moving object.
- **Sharp failure modes (each in an exact scalar model):**
  - `(BB)` fails: `c_k=B_0+⌊log₂(k+1)⌋` has unbounded partial sums around every `B`; no bounded `H_k` exists (necessity at `δ=0`), and terminal shooting accumulates `∑ e_j/u_j∼log N/A_L→∞` over the last `O(h/A_L)` steps for fixed `h`.
  - Uniform Lipschitz fails: `F_k(δ)=ρδ`, `g_k(δ)=(k+1)δ` forces linear primitive coefficients `α_{k+1}ρ−α_k=k+1`; for `ρ=1/2`, `α_0,…,α_5=0,2,8,22,52,114`, unbounded.
  - Fixed contraction magnitude fails: inherited Jordan/spectral-radius-only examples show `Lip(F)≤ρ<1` in a fixed Banach norm is needed, not spectral radius.
  - Generation order `O(1/u)` (or `O(u^{-1}(1+log u)^{M_ψ})`) is needed; `O(u^{-α})`, `α<1`, gives residual `u^{-1-α}`, not absorbable by any log power `u^{-2}(1+log u)^M`.
- **Pointwise literal physical `(E1)` is unchanged.** Even under (A1)-(A3) with exact moving CFN, the original `u`-coordinate coefficient is `C_k(δ_k)`; uniform fixed-`B` pointwise `(E1)` in `u` along shooting requires `C_k(δ_k)=B` at every fixed step (inherited Prop. 4.2/a prior report criterion), which fails whenever `C_k` is not constant along the orbit. The moving coordinate proves the coarse/window theorem, not literal physical `(E1)`.

### 2.4 Minimal package `L_min^{MBC}` - `PROVED-CONDITIONAL`

> **`L_min^{MBC}`.** On a localized Banach tail chart `(E,||·||_*)`, ball `B_r`, reference `R_*`:
> - **(A1)** one-step expansion with uniformly Lipschitz step-dependent coefficient family `C_{2,k}` and remainder `C_r u^{-2}(1+log u)^{M_r}`;
> - **(A2)** step-dependent contractions `F_k` with `F_k(0)=0`, `Lip(F_k)≤ρ<1`, and generation `Ψ_k` with `sup||Ψ_k||≤C_ψ u^{-1}(1+log u)^{M_ψ}`, tube closure `ρr+C_ψ/U_*≤r`, `δ_0∈B_r`;
> - **(A3)** scalar bounded primitive `(BB)` around some `B`.
>
> Then Theorem 2.2 + Corollary 2.3 give moving-coordinate CFN and forward/two-sided/exit statements determined by `B` versus `B_L`, with explicit constants `C_H=M_0+L_c r/(1−ρ)`, `L_H=L_c/(1−ρ)`, `C_w` of (2.2).

**Minimality (model classes).** Drop (A3): scalar `e_k=⌊log₂(k+1)⌋` breaks bounded primitive and terminal window. Drop uniform `L_c`: linear recurrence `α_{k+1}ρ−α_k=k+1` gives unbounded `α_k`. Drop generation rate `1`: inherited `α<1` exponent model. Drop Banach contraction: inherited Jordan model. Drop coefficient bound/order: Smith's `O(u^{-1}(1+½log u)^{20})` dominates every `u^{-2}(1+log u)^M`. Relative to the inherited `L_min^+`/`L_min*`, the hypotheses “single `c_2`” and “fixed `F`” are **not** necessary for the coarse conclusions when moving coordinates are allowed; they are necessary only for a fixed state-space coordinate.

---

## 3. Certified computations and exact tables

All entries below are produced by `checks.py` (pure stdlib; `45 PASS, 0 FAIL`). Rational identities are exact `Fraction`; transcendental constants are 80-digit `Decimal`; finite Decimal/float orbit checks are labelled `NUMERICAL`.

### 3.1 Constants and sharp cohomology

| Quantity | Value / certificate | Check |
|---|---|---|
| `c_*/c_G²` | `51/121` exact `Fraction` | exact |
| `B_L/A_L` | `17/(11π²)`, independent of `L` (`<1e-60` Decimal error) | exact/Decimal |
| `A_L(3)`, `B_L(3)` | `0.408146557323525304`, `0.063910560808054764` | 80-digit |
| `A_L(13)`, `B_L(13)` | `0.952906917895740989`, `0.149213105897896701` | 80-digit |
| sharp `C_a^+` (`ℓ=1/3,Q=1/5,λ=1/2,r=1/2`) | `2/5`, attained at `δ=r` | exact |
| sharp `L_a^+` | `14/15`, attained as derivative at `δ=r` | exact |
| older denominators (an earlier campaign) | `C_old=13/30`, `L_old=16/15`; new/old ratios `0.923077`, `0.875` | exact |
| 4-step exact CFN orbit | `max|e_k|v_k²=0.900665544 ≤ C_pred=4.013333333` (`C_pred=2(C_r+L_a C_ψ+3A_L C_a+|B_eff|C_a)`) | exact |

### 3.2 Moving-coboundary models (exact rational / Decimal)

Period-2 model: `F_0(δ)=δ/2`, `F_1(δ)=δ/4`, `ρ=1/2`, `C_k(δ)=e_k+δ`, `e=(3/10,4/5)`, `B=11/20`, `s=(0,−1/4)`, `H_even=−12δ/7`, `H_odd=−1/4−10δ/7`.
- Exact coboundary `H_{k+1}(F_kδ)−H_k(δ)=C_k(δ)−B` verified for `k=0..5` and `δ∈{−1,−1/2,−1/10,0,1/3,1/2,1}`.
- Bounds: actual `max|H|=12/7 ≤ C_H=9/4`; actual `Lip(H)=12/7 ≤ L_H=2`; `B=(3/10+4/5)/2=11/20`.
- Series truncation `N=20` for `H^0_0(1)` gives error `1.597e-9 ≤ 1.907e-6` geometric bound.
- Exact perturbed rational 4-step orbit (`u_0=20`, `δ_0=1/10`, `A=1/2`, `C_ψ=1/10`, `C_r=1/100`, `Ψ_k=C_ψ/u_k`, `r_k=C_r/u_k²`): `max|e'_k|u_k² = 1234875577421/3816438782100 ≈ 0.3236 ≤ C_w=303/50=6.06`; physical-coordinate residual `max|e^u_k|u_k = 0.305513` (O(1/u), nonzero).
- Fixed state-space contradiction: `a=−2` vs `a=−4/3`; moving solution `α_even=−12/7`, `α_odd=−10/7` satisfies both equations exactly.

Period-3 state-dependent non-homogeneity: `F(δ)=δ/2`, `a=(1,2,3)`, `C_k(δ)=B_eff+a_kδ`, `B=B_eff`; exact primitive `α=(-22/7,-30/7,-32/7)`, `max|α|=4.571429 ≤ C_H=6`, `≤ L_H=6`. 300-step Decimal perturbed orbit (`u_0=2000`, `δ_0=0.1`, `A=0.5`, `C_ψ=10`, `B_eff=0.1`): `max|e'|u²=45.788597 ≤ C_w=70.2` while `Σ_{j<300} a_jδ_j=6.516316` (and grows like `log N`; inherited bounded-primitive hypothesis `M=sup_N|Σ C_j(δ_j)|` fails along this orbit).

### 3.3 Scalar classification, sharpness, saturation

- Partial sums exact: constant `1/2` absorbed with `B=1/2` (`max|=0`); alternating `(3/10,4/5)` absorbed around `11/20` (`max|=1/4`); `2^{-k}` absorbed around `0` (`max|<2`).
- Harmonic `1/(k+1)` partial sums `H_10=2.92897, H_100=5.18738, H_1000=7.48547, H_10000=9.78761` (`H_N−log N−γ` error `<0.001`).
- Unbounded primitive `e_k=⌊log₂(k+1)⌋`: terminal-shooting drift surrogate at `h=10, A=0.4081465…`, `N=10,100,1000,10000`: `1.935637, 21.308467, 79.776060, 185.688703` (growing; breaks any fixed window).
- Sharp `L_c r/(1−ρ)` attained: `ρ=2/3, L_c=1, r=1` gives `|H|=3` exactly.
- Growing Lipschitz: `α_0,…,α_5=0,2,8,22,52,114`.
- Saturated `4/h`: surrogate `h·Σ_{k<N}2^{1−k}/(h+A(N−k))` with `N=⌊√h⌋` gives `3.854472, 3.951616, 3.983902, 3.994864` at `h=10²,10³,10⁴,10⁵` (approaching `4` from below; exact sum `Σ2^{1−k}=4` and dominated convergence under `N_h/h→0` prove the limit).

### 3.4 Local-Gaussian and DAG audits

- Local-Gaussian `M(θ,N,s)`: `θ=(0,1/2)`, `N=1/4`, `s=1/20`, `R_*=1` gives `c_{2,k}(R_*)=θ+NR+s=(3/10,4/5)` exactly; average `11/20=0.55 > B_L(13)=0.149213…`.
- With these parameters `max_k|θ_k+NR|=3/4` (not `5/4` as quoted in the inherited reserve report), still `<10/e=3.6788`; `|θ_k|≤1/2`.
- Dependency DAG: 14 nodes, 15 edges, acyclic (topological sort length 14, exact check).

---

## 4. Errata and scope corrections (inherited reports)

| ID | Target | Finding | Correction / impact |
|---|---|---|---|
| E1 | Opening-30 report §3.2 eq. (3.1) and §4 eq. (4.1) | Exact identity is written with `+r_k` after substituting `u_{k+1}−u_k=−A_L−c(δ_k)/u_k+r_k`, inconsistent with its own `(NF1′)` `β=A_L+c/u+r_k` (which gives `−r_k`). Exact rational check: wrong expression minus actual `e_k` equals `2r_k`. | Replace `+r_k` by `−r_k` (or redefine `r_k` as update remainder). All absolute-value bounds and constants are unchanged. |
| E2 | L10 reserve report §2.2 eq. (2.6) | `k_*` formula omits `−log C_r` in the numerator. | Use corrected `k_*^{corr}` including `−log C_r`; exact ceil shifts are `+10` at `C_r=10^{-3}` and `−10` at `C_r=10^3` (parameters `C_{a,1}=2/5,u_0=10^8,ρ=1/2,U_*=10,M=0`). |
| E3 | L10 reserve report §3.2 and minimality table; Opening-30 report §4-§5 phrasing | “Fixed `F` is load-bearing; `(SI+)` necessary for fixed-coefficient CFN” is true only for a **fixed state-space coordinate** `v=u+a(δ)/u`. | For a bounded time-dependent moving coordinate `w_k=u_k+H_k(δ_k)/u_k`, alternating `F_k` and alternating scalar coefficients are absorbed exactly (explicit `H_even=−12δ/7`, `H_odd=−10δ/7`, `B=11/20`); the exact replacement condition is `(BB)`. Scope correction, not a refutation of the fixed-coordinate no-go. |
| E4 | L10 reserve report §3.1 local-Gaussian uniform bound | `max|θ_k+NR|=3/4`, not `5/4`, for the quoted `θ=(0,1/2), N=1/4, R_*=1`. | Use `3/4`; both are `<10/e`; uniform structural bound survives. Editorial/minor. |
| E5 | L10 reserve report §2.1 | Inline `L_g` expression has a duplicated placeholder/typo (`... ? (sharply: ...)`). | Use clean Lipschitz constant `L_g=||ℓ||+2||Q||r` on `B_r` (or `Lip(C)`); no numeric dependency. |

Confirmed (no erratum): sharp cohomology `C_a^+=2/5`, `L_a^+=14/15` and old-bound ratios; exact 4-step orbit bound `0.900665544 ≤ 4.013333333`; corrected `k_*^{corr}`; `4/h` saturation; local-Gaussian values `3/10,4/5` and average `11/20`.

---

## 5. Dependency DAG (machine-checked acyclic)

```
Actual_Wilson_M1 ──> M1_nonhom_expansion ──> Theorem_MBC_normal_form ──> Fatou_barrier
Actual_Wilson_M2 ──> M2_step_contractions ──> Lemma_moving_primitive ──┘
Actual_Wilson_M3 ──> M3_scalar_bounded_primitive ──────────────────────┘
Fatou_barrier ──> Forward_containment (B<=B_L)
              ├─> Two_sided_window   (B=B_L)
              └─> Exit_B_gt_BL       (B>B_L)
M1_nonhom_expansion ──> Physical_E1_obstruction
Open_B_gt_equals_less_BL ──> {Forward_containment, Two_sided_window, Exit_B_gt_BL}
```
14 nodes, 15 edges; exact topological sort succeeds. The **actual-Wilson roots are all `OPEN`**: `Actual_Wilson_M1` (uniform Lipschitz `C_{2,k}` + `O(u^{-2}(1+log u)^M)` remainder from `(ORL)/(LOC2*)`), `Actual_Wilson_M2` (uniform contractions `F_k` in a fixed Banach norm + `O(1/u)` generation from `(F1-lin),(CH2),(B5′)`), `Actual_Wilson_M3` (scalar bounded primitive `(BB)` of `C_{2,k}(0)`), and `Open_B_gt_equals_less_BL` (whether the moving coefficient `B≤B_L`, `=B_L`, or `>B_L`). No circularity: the moving-normal-form theorem consumes only abstract (A1)-(A3); Smith exact shooting and UV transfer are untouched.

---

## 6. What remains `OPEN` for actual 4D SU(2) Wilson

- Uniform-in-`k,history,torus` Lipschitz coefficient family `C_{2,k}` and the order-`g⁴` remainder `O(u^{-2}(1+log u)^{32})` (localized `(ORL)`/`(LOC2*)` reading).
- Uniform contraction `F_k` in a fixed Banach norm and `O(1/u)` generation (or `O(u^{-1}(1+log u)^{M_ψ})`), including the `(F1-lin)`, `(CH2)`, `(B5′)` readings.
- Scalar bounded primitive `(BB)` for `c_{2,k}(0)=c_{2,k}(R_*^G)`: this is strictly weaker than `(SI+)`, and periodic/summable/bounded-mean behaviors would suffice; no proof or computation for the actual block map exists. In particular, exact step-homogeneity of vertices/covariances is no longer the minimal requirement, but `(BB)` itself is not established.
- Whether the moving effective constant `B` satisfies `B≤B_L`, `B=B_L`, or `B>B_L`; literal pointwise `(E1)` in physical `u` additionally requires `C_{2,k}(δ_k)≡B` along the orbit.
- All downstream existence items - literal L10, Smith `E`, `(I1)/(I2)`, UV transfer, mass gap, Clay - remain untouched and `OPEN`.

---

## 7. Reproducibility

Pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, no file reads: `checks.py` prints **45 PASS, 0 FAIL** and writes the full transcript to `checks_output.txt`. It covers: dictionary constants; sharp cohomology and exact 4-step CFN orbit sign audit; `k_*` shift; `4/h` saturation; exact period-2 moving-coboundary identity/bounds/series/perturbed orbit; fixed-vs-moving alternating contraction audit; sharpness and growing-Lipschitz witnesses; scalar classification and harmonic/growing drift; period-3 exact primitive and Decimal orbit; local-Gaussian audit; DAG acyclicity. Model-class counterexamples are finite-dimensional/scalar/local-Gaussian illustrations, not 4D SU(2) Wilson counterexamples.

---

## 8. Exact labels

- **Moving-coboundary lemma, iff classification, Theorem 2.2 normal form, explicit constants `C_H,L_H,C_w`, sharpness/obstruction:** `PROVED` (abstract model class), with exact rational/Decimal certificates.
- **`L_min^{MBC}` sufficiency and Fatou-barrier consequences:** `PROVED-CONDITIONAL` on (A1)-(A3) (abstract) and the inherited barrier lemma; actual Wilson instances `OPEN`.
- **Minimality failures, alternating `F_k`, alternating `θ_k`, harmonic/growing scalar, local-Gaussian values:** `COUNTEREXAMPLE` in stated model classes; finite orbit illustrations `NUMERICAL`.
- **Inherited errata E1-E5:** `PROVED` algebraic/arithmetic corrections.
- **Actual 4D SU(2) Wilson L10, `(SI+)`-replacement verification, `B` relation to `B_L`, mass gap:** `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
