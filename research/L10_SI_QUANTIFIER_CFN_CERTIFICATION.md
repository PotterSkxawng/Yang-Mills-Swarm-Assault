# Quantifier collapse of asymptotic `(SI+)`, exact moving-coboundary characterization, and certified CFN testbed

**Role:** Computation/Certification 3 (E3), Campaign C17 (Literal L10, `(E1)`, `(SI+)`, transient control, CFN, minimal local lemma).
**Deliverables:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (**56 PASS, 0 FAIL**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (strictly model-class unless an explicit conditional Wilson statement is named).

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: literal L10, `(E1)`, `(L10-NF)`, `(SI+)`, `B_eff≤B_L`/`=B_L`, and the mass gap remain `OPEN`.** Nothing below proves an actual Wilson step estimate, a two-loop coefficient value, or a breakthrough result.
2. **Main new theorem - quantifier collapse of uniform asymptotic `(SI+)` (`PROVED` in the abstract CFN class).** If the step functionals `c_{2,k}` are fixed (history-independent) quadratic functionals on the tube and a tube-uniform bound
   `sup_{δ∈B_r}|c_{2,k}(δ)−c_2(δ)| ≤ C_0 u_k^{-1}(1+\log u_k)^M` with `C_0` independent of history/depth holds for every admitted tube step, then taking tube orbits with fixed `δ_0` and `u_0→∞` at fixed step `k` forces `c_{2,k}≡c_2` on `B_r` (whenever the tail contraction has nonzero scalar/injective image). Thus the "asymptotic `(SI+)`" weakening is **equivalent to exact `(SI+)`**, not strictly weaker, under uniform-in-history quantification over fixed functionals. The absorption algebra in earlier reports is valid, but the claimed strict weakening is a quantifier error. A genuinely non-exact weakening exists only if the step coefficient is allowed to depend on the current coupling, e.g. `c_{2,k}(δ;u_k)=c_2(δ)+γ/u_k`, which is simply an order-`u_k^{-2}` remainder term (absorbed by `C_r'=C_r+|γ|`) and does not alter the order-`u_k^{-1}` coefficient.
3. **Main new structural theorem - exact moving-coboundary iff (`PROVED` in the abstract/conditional CFN class).** Fixed-coefficient CFN in a bounded near-identity coordinate `v_k=u_k+a_k(δ_k)/u_k` (`sup_k(|a_k|+\mathrm{Lip}\,a_k)<∞`) is equivalent to the exact moving coboundary
   `a_{k+1}(Lδ)−a_k(δ)=c_k(δ)−B`, with unique `B`; this strengthens the sufficiency of the moving-CFN theorem to necessity. In a **stationary** coordinate `a_k≡a`, it forces `c_k(δ)` independent of `k` (exact `(SI+)`). In a **moving** coordinate it allows genuinely step-dependent `c_k`, with exact offset criterion: for `c_k=c+\varepsilon_k`, a bounded moving primitive exists iff some `β` makes the partial sums `Σ_{j<n}(\varepsilon_j−β)` bounded. This resolves the apparent conflict between the moving-CFN periodic rescue and stationary `(SI+)` necessity: both are correct in their own coordinate classes.
4. **Exact offset gallery (`PROVED`/`COUNTEREXAMPLE`, model class).** Periodic offsets with mean `m` are rescued by a bounded periodic primitive with `B=B_{\rm eff}+m` (nonzero mean below/above `B_L` gives containment/exit; symmetric around `B_L` gives no exit). Summable `ε_k=2^{-k}` is rescued by the bounded moving primitive `α_k=−2^{1−k}` even though raw pointwise `(E1)` still fails at every fixed `k` where `ε_k≠0`. Block-drift offsets `+1` on doubling blocks then `−1` admit **no** bounded primitive for any `β` (proved exactly for all slopes `β`).
5. **Transient control and saturated model certified exactly.** For `R_{k+1}=½R_k+1`, `R_0=0`, `c_2(R)=B_0+R`, `B_0=B_L−2`: `B_{\rm eff}=B_L`, `c_{2,k}=B_L−2^{1−k}`, `inf_B sup_k|c_{2,k}−B|=1` attained at `B=B_L−1`, centered initial data gives `c_{2,k}≡B_L`, and `Σ_{k<K}2^{1−k}=4(1−2^{-K})<4` (`4/h` sharp). The exact CFN residual identity for the normal-form coordinate `v=u−2δ/u` is verified over `Q`.
6. **Certified reproduction suite (`56 PASS, 0 FAIL`).** Exact rational `Fraction` checks, a certified Machin interval for `π`, exact bivariate polynomial Gaussian integration, a finite-group `Z_2` (Rademacher) testbed, a finite-box factorized volume check, exact finite-matrix Jordan/adapted-norm tests, model-class counterexamples, moving-coboundary identities, transient algebra, and numerical reproduction of thresholds `T1-T5` (including the corrected `M=2` barrier `h_min=1467`).
7. **Errata exposed.** (i) The exact Gaussian local model has `β=A_L+(θ+NR+s)/u+s/u²`; a prior report's "no remainder" omitted the nonzero `+s/u²` term (non-load-bearing for divergence; order-`u^{-2}` is inside the allowed remainder). (ii) Several prior reports' "uniform `O(1/u_k)` asymptotic `(SI+)` is a strict weakening" is corrected by Theorem A above; public wording must say either exact `(SI+)` for a stationary coordinate, bounded moving coboundary for a moving coordinate, or a coupling-dependent order-`u^{-2}` remainder. (iii) The stationary-vs-moving ambiguity in "exact `(SI+)` necessary for CFN in `v`" is resolved in item 3.

---

## 1. Setting and model class

Work in the scalar/one-dimensional CFN model class with `u_k=g_k^{-2}>0`, odd block scale absorbed into
`A_L=c_G\log L>0`, `B_L=c_*\log L>0`, where `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=c_*/c_G²=51/121`, `B_L/A_L=17/(11π²)`. The recursion is
```
u_{k+1} = u_k − A_L − c_k(δ_k)/u_k − r_k,      |r_k| ≤ C_r u_k^{-2}(1+\log u_k)^M,
δ_{k+1} = L δ_k + Ψ_k(δ_k),                     Lip(L) ≤ ρ < 1,  ||Ψ_k(δ)|| ≤ C_ψ/u_k,
```
with `δ_k∈B_r`, `c_k` bounded quadratic (or bounded Lipschitz) on `B_r`, and constants uniform in step `k`, depth, history. A `(SI+)`-homogeneous model is the special case `c_k≡c` (and `L,Ψ_k` as stated), with `B_eff=c(R_*)` after centering `δ=R−R_*`.

**Stationary CFN** means there is a bounded `a:B_r→R` such that `v_k=u_k+a(δ_k)/u_k` obeys
`v_{k+1}=v_k−A_L−B/v_k+e_k`, `|e_k|≤C v_k^{-2}(1+\log v_k)^M`.
**Moving CFN** allows `a_k` with `sup_k(||a_k||_∞+Lip(a_k))≤C_a<∞`.

---

## 2. Theorem A - quantifier collapse of uniform asymptotic `(SI+)` (`PROVED`)

**Theorem A.** Assume the recursion above with `L=λ∈R`, `0<|λ|<1`, fixed step functionals `c_k` (quadratic on `B_r`, uniformly bounded coefficients, independent of history), and constants `C_0<∞` independent of `u_0,δ_0,k`. Suppose for every admitted tube history starting at any `u_0≥U_*`, `δ_0∈B_r`, and every step `k` with `u_j≥U_*` for `j≤k`,
```
sup_{δ∈B_r} |c_k(δ)−c_2(δ)| ≤ C_0 u_k^{-1}(1+\log u_k)^M.             (A1)
```
Then `c_k≡c_2` on `B_r` for every `k≥0`.

**Proof.** Fix `k≥0` and `δ_0∈B_r`. For `u_0` large, run the recursion for `k` steps (with no terminal condition needed: `(NF2)-(NF3)` keep `δ_j∈B_r` and `u_j≥u_0−(3A_L/2)k≥U_*`). Since `u_j≥(1/2)u_0` and `||Ψ_j||≤C_ψ/u_j=O(1/u_0)`, induction gives
`δ_k(u_0,δ_0) = λ^k δ_0 + O(1/u_0)` and `u_k(u_0)=u_0−kA_L+O(1/u_0)→∞`.
By continuity of `c_k−c_2`, (A1) at step `k` gives
`|c_k(λ^kδ_0)−c_2(λ^kδ_0)| = lim_{u_0→∞}|c_k(δ_k(u_0,δ_0))−c_2(δ_k(u_0,δ_0))| ≤ lim C_0 u_k^{-1}(1+\log u_k)^M = 0`.
For `0<|λ|<1`, as `δ_0` ranges over `B_r`, `λ^kδ_0` ranges over an open interval around `0`; a quadratic polynomial vanishing on an open interval is identically zero, so `c_k≡c_2` on `B_r`. ∎

**Remarks.**
1. The same argument applies to fixed step-indexed linear contractions `L_k` and births `G_k` (linear/affine dependence in `δ` reduces the difference to a polynomial identity on an open ball). For `λ=0`, the `k=0` conclusion still holds on all `B_r`; at `k≥1` only tails near the attracting orbit are visited, so the statement should be read on the reachable closure (or with `λ≠0`).
2. If the bound (A1) is only enforced along **one fixed history** with a constant `C_0` depending on that history/initial `u_0`, then it is not a uniform hypothesis and gives no theorem uniform in depth/history. This was a recurring ambiguity in earlier wording.
3. If instead the step coefficient is allowed to depend on the current coupling (`c_k(δ;u_k)`), exact equality is not forced. The genuine asymptotic weakening is
   `c_k(δ;u_k)=c_2(δ)+e_k(δ;u_k)` with `|e_k(δ;u_k)|≤C_0 u_k^{-1}(1+\log u_k)^M`.
   Then in `β` the extra term is `e_k/u_k=O(u_k^{-2}(1+\log u_k)^M)`, absorbed into `C_r` with `C_r'=C_r+C_0`. This is just an order-`u_k^{-2}` remainder, not a change of the order-`u_k^{-1}` coefficient; in particular `B_eff=c_2(R_*)` is unchanged.
4. **Exact check model for non-exactness:** take `c_k(δ;u)=B+\ell δ+Qδ²+\gamma/u` with `\gamma≠0`. Then
   `β=A_L+(B+\ell δ+Qδ²)/u+\gamma/u²`, and `|\gamma|u^{-2}≤|\gamma|u^{-2}(1+\log u)^M` for `M≥0`. This satisfies the corrected coupling-dependent reading with `C_r'=C_r+|\gamma|` and `B_eff=B`. It cannot be written as a history-independent `c_k(δ)` plus a uniform `O(1/u_k)` defect without forcing `\gamma=0` by Theorem A.

**Counterexamples to wrong readings.** A fixed nonzero defect `\varepsilon=1/100` violates (A1) for `M=32` at `u=10^{100}` with `log_{10}` ratio `22.35`; `u/(1+\log u)^{32}` is increasing for `u>e^{31}` and diverges. A convergent sequence `\varepsilon_k=2^{-k}` still violates the raw fixed-step envelope for every fixed `k` with `\varepsilon_k≠0` (at `k=10,u=10^{100}`, `log_{10}` ratio `21.34`), even though a bounded moving coordinate rescues CFN (§4).

---

## 3. Theorem B - exact moving-coboundary characterization (`PROVED` in the abstract class)

Let `a_k:B_r→R` satisfy `a_k(0)=0`, `sup_k(||a_k||_∞+Lip(a_k))≤C_a<∞`. Let `v_k=u_k+a_k(δ_k)/u_k`.

**Theorem B (necessity and sufficiency).**
1. *(Sufficiency, moving-CFN.)* If there are `B,θ_k` with
   ```
   a_{k+1}(Lδ+Ψ_k(δ)) − a_k(δ) = c_k(δ) − B + θ_k(δ),   |θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^M,   (B1)
   ```
   uniformly on tube orbits, then for `U_*` large enough,
   ```
   v_{k+1}=v_k−A_L−B/v_k+e_k,   |e_k|≤C_v v_k^{-2}(1+\log v_k)^M,
   C_v=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_θ)],
   ```
   with `C_c=sup_{k,δ}|c_k(δ)|`. This is the explicit moving-CFN reduction (re-derived in exact rational checks).
2. *(Necessity.)* Conversely, suppose `L=λ∈(0,1)` (scalar; or Banach with `λ` a nonzero scalar plus bounded quadratic families), `c_k` are bounded quadratic/Lipschitz, and fixed-`B` CFN holds uniformly along all tube orbits:
   `v_{k+1}=v_k−A_L−B/v_k+e_k` with `|e_k|≤C_v v_k^{-2}(1+\log v_k)^M`.
   Then the exact coboundary
   ```
   a_{k+1}(λδ)−a_k(δ)=c_k(δ)−B,     δ∈B_r,                              (B2)
   ```
   holds for every `k`; moreover `B` is unique among bounded moving primitives.
3. *(Stationary corollary.)* If `a_k≡a`, then (B2) forces `c_k(δ)=a(λδ)−a(δ)+B` independent of `k`; hence exact `(SI+)` is necessary and sufficient for stationary fixed-coefficient CFN.

**Proof of necessity.** Multiply the CFN difference identity by `u_k`: from `v_{k+1}−v_k+A_L+B/v_k=e_k` and `u_{k+1}=u_k−A_L−c_k/u_k−r_k`, using `a_{k+1}(δ_{k+1})/u_{k+1}=a_{k+1}(δ_{k+1})/u_k+O(u_k^{-2})` (bounded `a`), one obtains
Precisely, after multiplying the one-step equation by `u_k` and using boundedness of `a_{k+1},a_k,c_k,r_k,e_k`:
`a_{k+1}(δ_{k+1})−a_k(δ_k)−c_k(δ_k)+B = O(u_k^{-1}(1+\log u_k)^M) + O(u_k^{-1}) → 0`
as `u_k→∞` along any sequence of tube histories. Fix `k,δ_0` and let `u_0→∞` as in Theorem A; then `δ_k→λ^kδ_0` and `δ_{k+1}→λ^{k+1}δ_0`, so continuity gives
`a_{k+1}(λ·λ^kδ_0)−a_k(λ^kδ_0)=c_k(λ^kδ_0)−B`, i.e. (B2) on `λ^kδ_0`. Varying `δ_0∈B_r`, this is an open interval around `0`; both sides are Lipschitz, hence equal on all `B_r`. Uniqueness: if `(B,a)` and `(B',a')` both satisfy (B2), setting `δ=0` gives `(a_{k+1}(0)−a_k(0))−(a'_{k+1}(0)−a'_k(0))=B'−B` for every `k`; boundedness of primitives forces `B'=B`. ∎

**Corollary B1 (exact offset criterion).** Let `c_k(δ)=c(δ)+ε_k` with `c(0)=B_*`. Writing `a_k(δ)=a(δ)+α_k` for a stationary primitive `a` of `c−c(0)`, (B2) at `δ=0` is `α_{k+1}−α_k=c(0)+ε_k−B`. A bounded solution `α_k` exists iff there is `β∈R` such that
```
sup_{n≥1} |Σ_{j=0}^{n-1} (ε_j−β)| < ∞,        with B=c(0)+β.           (B4)
```
- Periodic `ε` with mean `m`: `β=m`, periodic centered primitive; `B=B_{\rm eff}+m`.
- Summable `ε`: `β=0`, `α_k=−Σ_{j≥k}ε_j`; e.g. `ε_k=2^{-k}` gives `α_k=−2^{1−k}`.
- Block drift `ε=+1` on blocks of length `M_j=2^{j+2}`, then `−1` on the next equal block: no `β` works. At plus-block ends `S_{+}=M_j` and `N_{+}=3·2^{j+2}−8`; at pair ends `S=0`, `N_{\rm pair}=2^{j+4}−8`. For `β=0`, `S_+−βN_+=M_j→∞`; for `0<β<1/3`, `S_+−βN_+=2^{j+2}(1−3β)+8β→+∞`; for `β=1/3`, pair endpoint deviation `βN_{\rm pair}→∞`; for `β>1/3`, plus deviation `→−∞` and pair deviation `→+∞`; for `β<0`, `S_+−βN_+→+∞`. Hence no bounded primitive exists (`COUNTEREXAMPLE`, scalar class).

**Resolution of the the prior campaign stationary/moving conflict.** The statement "exact `(SI+)` is necessary for fixed-coefficient CFN in `v`" is true if `v=u+a(δ)/u` uses one stationary `a`; the periodic-rescue counterexample uses a genuinely moving `a_k` and changes `B` to the period mean. The statement "no fixed bounded coordinate `a(δ)` exists from `(SI)` alone" (stationary) and the moving-CFN rescue are therefore compatible. Likewise, a nonzero-mean periodic layer with mean above `B_L` exits in the moving coordinate with `B=mean`; with mean equal to `B_L` (symmetric `B_L±0.2` family) there is no exit, proving pointwise `B_{\rm eff}(k)≤B_L` is not necessary for containment.

---

## 4. Transient control and saturated `B_eff=B_L` (`PROVED`/exact arithmetic)

Exact model (`λ=1/2`, `G=1`, `R_*=2`, `c_2(R)=B_0+R`, `B_0=B_L−2`):
```
R_{k+1}=½R_k+1, R_0=0:   R_k=2(1−2^{-k}),   c_{2,k}=c_2(R_k)=B_L−2^{1−k}.
```
- `c_2` is fixed in `k`, so exact `(SI+)` holds; `B_eff=c_2(R_*)=B_L`.
- Early values `B_L−2, B_L−1, B_L−1/2, B_L−1/4,...`, all distinct. `inf_B sup_{k≥0}|c_{2,k}−B|=1`, attained at `B=B_L−1`; no fixed `B` gives literal physical-coordinate `(E1)` because for any `B` some fixed step has `|c_{2,k}−B|≥1` and the ratio `|c_{2,k}−B|u_k/(1+\log u_k)^M→∞` along exact shooting.
- Centered data `R_0=R_*=2` give `c_{2,k}≡B_L` and physical `(E1)` with `B=B_L,M=0`.
- Normal form `a(δ)=−2δ` gives `a(½δ)−a(δ)=δ=c(δ)−B_L`, `v=u−2δ/u`; exact residual identity over `Q`:
  `e=v_{k+1}−v_k+A_L+B_L/v_k = B_L(1/v_k−1/u_{k+1}) + (c+a)(1/u_{k+1}−1/u_k)` (with `u_{k+1}=u_k−A_L−c/u_k`), verified at rational data (`v²|e|≈0.133<1`).
- Partial sums `Σ_{k=0}^{K-1}2^{1−k}=4(1−2^{-K})<4`; hence weighted average bound `Σ|c_{2,k}−B_eff|/u_k≤4/h` at tube floor `u_k≥h`, sharp as `h→∞` (dominant terms have `u_k/h→1`).

---

## 5. Minimal local lemma `L_min^qc` and clause independence

> **`L_min^qc` (`PROVED-CONDITIONAL` sufficiency; `OPEN` for actual Wilson).** On a localized Banach tail chart `(E,||·||_*)`, ball `B_r`, reference `R_*`:
> - **(L0) Order-`1/u` step structure.** Either (stationary) one fixed quadratic `c_2(R)=B_*+\ell_0(R)+Q_0(R,R)` for all `k`, `b_k≡A_L`; or (moving/coarse) a bounded moving coboundary `a_k` with `sup_k(||a_k||_∞+Lip(a_k))<∞`; uniform fixed-functional `O(1/u_k)` asymptotic defects are equivalent to exact equality by Theorem A and are not a weaker clause. Coupling-dependent order-`u^{-2}` terms are absorbed into `(L1)`.
> - **(L1) One-step expansion.** `β^B_{k+1}=A_L+c_2(R_k)/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M` (`M=32`), plus lock `b_k≡A_L` (or `|b_k−A_L|≤C u_k^{-2}(1+\log u_k)^M`; a slower `b_k−A_L` enters directly and fails).
> - **(L2) Fixed-Banach contraction with `O(1/u)` generation.** `δ_{k+1}=Lδ_k+Ψ_k(δ_k)`, `Lip(L)≤ρ<1`, `sup_{B_r}||Ψ_k||≤C_ψ/u_k`, `δ_0=R_0−R_*∈B_r`, `(NF3) ρr+C_ψ/U_*≤r`. Convergence in spectral radius alone is insufficient.
> - **(L3) Coefficient match.** `B_eff=c_2(R_*)≤B_L` (forward containment) or `=B_L` (two-sided normal-form window); `>B_L` gives tube exit.
> - **(T) Transient clause (only for literal physical pointwise `(E1)`).** Either centered (`δ_0=0`), or `c_2(R_*−L^kR_*)≡B` for all `k≥0`; otherwise the conclusion is CFN in `v`/`v_k` and the averaged/`(NF1′)-(NF4)` statement.

**Clause independence / witnesses (`COUNTEREXAMPLE` model class unless noted).**

| Clause dropped/weakened | Witness | Failure |
|---|---|---|
| `(L0)` stationary homogeneity (keeping `(SI)` only) | `θ_k` parity model `M(θ_k,N,s)`, `N=1/4,s=1/20,R_*=1`, `θ` even `0`, odd `1/2`: `B_eff=3/10` vs `4/5` | no stationary `c` or fixed `B_eff`; ratio diverges; moving primitive exists with mean `11/20` |
| origin-only convergence `c_{2,k}(0)=c_2(0)` | `N_k` fallback model `N_e=7/20,N_o=3/20`: `c_{2,k}(0)=1/20` all `k`, `B_eff=2/5` vs `1/5`, ref `3/10`, uniform gap `3/10` | tube-uniform condition fails; no fixed `B_eff` |
| uniform fixed-functional `O(1/u_k)` asymptotic `(SI+)` | Theorem A | collapses to exact `(SI+)` on reachable tube; not strictly weaker |
| moving-coboundary boundedness | block-drift offsets §3 | no bounded primitive any `B`; terminal/window fail |
| `(L1)` order | Smith order-only `O(u^{-1}\log^{20}u)` vs `u^{-2}(1+\log u)^M` | ratio diverges (`10^{141.3}` at `M=0`, `10^{65.6}` at `M=32`, `u=10^{100}`) |
| `(L2)` fixed-Banach norm | Jordan `J_m(1/2)` (`spec<1`, `||J_3||=3/2>1`), `q_t≥1` model | no one-step contraction/tube constant |
| `(L3)` coefficient | `M(θ,N,s)` free `B_eff` straddling `B_L` | containment/pin/exit verdict changes with identical structural bounds |
| `(T)` transient | saturated `B_eff=B_L` model §4 | physical pointwise `(E1)` fails every fixed `B`; normal form survives |
| stationary `a(δ)` vs moving `a_k` | period-2 `θ_k` and convergent `2^{-k}` models (§3) | stationary impossible, bounded moving CFN holds; physical `(E1)` still fails for `2^{-k}` |

---

## 6. Certified testbed and reproduction (`56 PASS, 0 FAIL`)

`checks.py` is pure Python 3 stdlib (`fractions`, `math`; deterministic, reads no files). `checks.log` records every PASS/FAIL. Sections:
- **S0:** certified `π` interval by Machin alternating series (`width 2.7×10^{-38}`), exact rational `γ₂=51/121`, `(11/3)²(51/121)=17/3`; decimal `c_G,c_*,A_L(3),B_L(3),A_L(13),B_L(13)`.
- **S1 (Gaussian local model `M(θ,N,s)`, exact bivariate series mod `(a²,b²)`):** `A_1=t+r²/2`, `A_2=t²+r²t`, `A_3=4/3t³+2r²t²`; mixed derivatives `A_1:θ+NR+s`, `A_2:s`, `A_3:0`; exact closed form `log Z`; exact `β` expansion `(θ+NR+s)/u+s/u²` (c3=s); finite-box factorized volume `N_b=1,16` leaves per-site coefficients unchanged. **Erratum:** "no remainder" omits `s/u²≠0`.
- **S2 (finite-group `Z_2` Rademacher field):** `E[φ²]=E[φ⁴]=1`, exact `log Z=e^{g²t}\cosh(gr)`; `c_2=θ+NR+s` is universal (same as Gaussian), while the `g⁴` mixed coefficient is `−c` instead of `+s` - an exact finite-group testbed separating leading `(SI+)` physics from remainder universality.
- **S3 (exact finite matrices):** `J_3(1/2)` has spectral radius `1/2<1` but `||J_3||_∞=3/2>1`, exact powers `(J^n)_{0,2}=C(n,2)2^{-(n-2)}`; `M=[[0,2],[0,1/4]]` has `||M||=2`, exact `||M^n||=2^{3-2n}`, while `D^{-1}MD=[[0,1/2],[0,1/4]]` has norm `1/2` (adapted norm).
- **S4:** exact `θ_k` parity values `3/10,4/5`; origin-only fallback values `2/5,1/5,3/10`, uniform gap `3/10`; exact structural bounds (`|r_x|<10`, derivative bound `<10/e`).
- **S5:** fixed-defect ratio divergence `22.35` (`log10` at `u=10^{100},M=32`); monotonicity of `u/(1+\log u)^{32}`; coupling-dependent defect absorption exact.
- **S6:** period-2 `θ_k` moving coboundary exact over `Q` (`B=11/20`, `sup|a_k|=5/4`); symmetric `B_L±0.2` exact bounded coboundary with mean `B_L`; convergent `2^{-k}` bounded primitive `α_k=−2^{1−k}` exact over `Q`; block-drift partial sums and deviations exceed `100` by `j=6` for `β∈{0,1/3,1/2,−1/2,1}` with exact endpoint formulas.
- **S7:** saturated model `c_{2,k}=B_L−2^{1−k}` exact, minimax `1` at `B_L−1`, centered constant, partial sum `4(1−2^{-K})`, exact CFN residual identity over `Q`.
- **S8:** sharp cohomology constants `C_a^\#=332/45<124/15`, `L_a^\#=206/45<82/15`, attained; exact quadratic and nonlinear-`F` telescoping; moving-CFN explicit `C_v` identity over `Q`; `k_*^{corr}` shift by `log_2 C_r`.
- **S9:** numerical reproduction `T1` `log10 U*=30.032242 (L=3)/29.793447 (L=13)`, `T5=70.895591`, `T3=420.3760`, `T4=28.8989`; corrected barrier `M=2,L=13`: `S(1000)=0.3375>1/4` (the old reported pass is false), `S(1466)>1/4>S(1467)`, root `log10 h≈3.1664`.

All checks are finite exact algebra or float/display numerics; none is an actual 4D Wilson estimate.

---

## 7. Dependency DAG and actual-Wilson status

```
Smith/Balaban (B1)-(B3)(d), (B5'); (O4a),(O4b+), (O4c)[(LOC2*): (W),(H),(A),(TL)];
(F1-lin),(CH2); uniform-in-R (O4c); domain delta_0=R_0-R_*^G in B_r
        |
        +-- (L0-static) fixed c_2 (exact (SI+)): stationary CFN v=u+a(delta)/u, B_eff=c_2(R_*)
        |        or (L0-move) bounded moving coboundary a_k: moving CFN v_k=u+a_k(delta)/u, unique B
        |        [uniform fixed-functional O(1/u_k) "asymptotic (SI+)" == exact (SI+) by Thm A]
        |
        +-- (L1) O(u^{-2}(1+log u)^32) one-step expansion + lock b_k=A_L
        +-- (L2) fixed-Banach contraction + O(1/u) generation + (NF3)
                => (NF1')-(NF4), CFN, averaged bound, coordinate uniqueness, transient layer k_*
        +-- (L3) B_eff<=B_L => T1 forward containment; =B_L => T2 normal-form window; >B_L => exit
        +-- (T) c_2(R_*^G - L^k R_*^G) == B for all k, or centered delta_0=0
                => T3 literal physical-coordinate pointwise (E1)
```

**Actual Wilson roots remain `OPEN`:** `(SI+)`/bounded moving coboundary for the actual block map; `(O4c)/(LOC2*)` and readings; `(F1-lin),(CH2)`; computation/bound `B_eff≤B_L` or `=B_L`; transient Gaussian-orbit feedback `c_2(R_*^G−L^kR_*^G)`; Smith `E`, `(I1)`, `(I2)`, UV transfer, and mass gap. The Clay problem remains `OPEN`.

**External credit (no new external input closes L10):** prior survey record only; the external public package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence-only, no uniqueness/gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Smith Zenodo 24094979 (CC-BY-4.0, conditional on Hypothesis 10.16); Balaban 1982/1984-88 printed RG inputs; Alpöge-Sussman (no licence, cite only). No external material is copied.

---

## 8. Labels and reproducibility

| Claim | Label |
|---|---|
| Theorem A quantifier collapse of uniform fixed-functional asymptotic `(SI+)` | `PROVED` in scalar/abstract CFN model class |
| Theorem B moving coboundary necessity/sufficiency; stationarity forces exact `(SI+)`; offset criterion (B4) | `PROVED` in abstract CFN model class |
| Coupling-dependent `c_k(δ;u_k)=c_2+γ/u_k` absorption; `C_r'=C_r+|γ|` | `PROVED` algebra |
| Periodic/summable/block-drift model galleries, saturated transient model, `4/h` sharpness | `PROVED`/`COUNTEREXAMPLE` in stated model classes |
| `L_min^qc` and clause independence | `PROVED-CONDITIONAL` sufficiency; `COUNTEREXAMPLE` model-class minimality |
| Certified suite `56 PASS, 0 FAIL` | exact arithmetic / `NUMERICAL` thresholds |
| Actual 4D SU(2) Wilson literal L10 `(E1)` `(SI+)` `B_eff` mass gap | `OPEN` |

Reproduce from the report directory: `python3 checks.py > checks.log` (observed `SUMMARY PASS=56 FAIL=0`, exit `0`; pure stdlib, deterministic, no file reads).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
