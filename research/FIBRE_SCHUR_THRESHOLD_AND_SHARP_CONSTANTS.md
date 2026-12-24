# Exact fibre-factor constants for weighted coherence and M2, with the Schur threshold versus the fibre margin

**Date:** 2026-12-24. **Status labels:** `PROVED` (finite-dimensional block algebra and exact rational checks), `COUNTEREXAMPLE` (admissible abstract block class), `ERRATUM`, `PROVED-CONDITIONAL` (consumer implication for actual Wilson). **No actual 4D SU(2) Wilson uniform bound, mass gap, or continuum claim is proved here.**

## 0. Summary

Let `T=[[A,C],[C*,D]]>0` on `H_c⊕H_v` be a block operator of the cube chain, with `0≤T≤c0I` for actual cube operators (`c0=(L/n)^4`), `A,D>0`, and
\[
S_V:=D-C^*A^{-1}C,\qquad \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,\qquad W:=n'^2\|C^*A^{-1/2}\|^2,
\]
\[
\alpha_D:=\frac1{\lambda_{\min}(D)},\qquad \alpha_{\mathrm{SDPI}}:=\frac1{\lambda_{\min}(S_V)}=\|T^{-1/2}P_vT^{-1/2}\| .
\]
Here `α_SDPI` is the exact Schur/SDPI threshold (`C_A`-threshold of the split inequality), while `α_D` is the fibre-only threshold.

1. **Exact factorisation (`PROVED`).** With `Y:=A^{-1/2}CD^{-1/2}`, `κ=‖Y‖²` and `W=n'^2‖YD^{1/2}‖²`; hence `n'^2 λ_min(D) κ ≤ W ≤ n'^2 λ_max(D) κ`.
2. **Repaired admissible sharpness (`ERRATUM` + `PROVED`).** The inherited scalar witness `A=1, C=1/n', D=1/n'^2` with `c0=1` has `λ_max(T)=1+1/n'^2>1`, so it is not admissible for `0≤T≤c0I` (the exponential witness similarly fails). Replacing `A=1` by any `a∈(0,1−1/n'^2]` (e.g. `a=1/2`) makes `T` admissible (`0≤T≤I`) while preserving `W=1, κ=1, α_D=n'^2`. Thus the uniform equivalence `(W)⇒M2` on the admissible class holds iff `sup α_D<∞`; the sharp constants are `c0` (for `M2⇒W≤c0K_1`) and `a_0K_W` (for `(W)+(F)⇒κ≤a_0K_W/n'^2`).
3. **Schur threshold versus fibre margin (`PROVED`; sharp `COUNTEREXAMPLE` in the admissible block class).** Exact Loewner domination `(1−κ)D ≤ S_V ≤ D` gives
   \[
   \alpha_D\ \le\ \alpha_{\mathrm{SDPI}}\ \le\ \frac{\alpha_D}{1-\kappa}.
   \]
   The upper bound is an equality for every scalar block. The rational admissible family `T_c=[[1,c],[c,1]]`, `c=(N−1)/N`, `0≤T_c≤2I`, has `α_D=1`, `κ=c²→1`, `α_SDPI=1/(1−c²)=N²/(2N−1)→∞`: uniform fibre margin alone does **not** bound the connection/SDPI threshold; the factor `(1−κ)^{-1}` is sharp. Conversely, bounded `α_SDPI` implies bounded `α_D`.
4. **Exact frontier and Gram-criterion audit (`ERRATUM`).** For `B_c≥0` and `C_A>α_SDPI`, the split inequality `T−T_A/C_A−T_B/C_B≥0` holds iff `C_B≥β(C_A):=‖B_c^{1/2}S_A^{-1}B_c^{1/2}‖`, `S_A=A−C(D−C_A^{-1}I)^{-1}C*`; `inf C_A=α_SDPI` is independent of `B_c`. The scalar-aggregated Gram criterion `(C_A−α)(C_B−β)≥δ²` is sufficient, scalar-exact and worst-case sharp, but not necessary for fixed non-scalar blocks: an explicit rational `4×4` block has `α=1, β=8/7, δ²=4/49` and, at `C_A=2`, `β(2)=6/5<60/49=β+δ²/(C_A−α)`.
5. **Consumer corollary (`PROVED-CONDITIONAL` for actual Wilson).** Fibre margin `α_D≤a_0` plus weighted coherence `W≤K_W` imply `κ≤a_0K_W/n'^2` and, when `a_0K_W<n'^2`,
   \[
   \alpha_{\mathrm{SDPI}}\le\frac{a_0}{1-a_0K_W/n'^2}=a_0+\frac{a_0^2K_W}{n'^2-a_0K_W}.
   \]
   Therefore, for any fixed margin `m>0`, on every rung with `n'^2≥a_0K_W(1+a_0/m)` the separate SDPI-margin hypothesis `α_SDPI≤u−m` of the conditional consumer chain follows with `u=max(1,a_0)+2m`; it is redundant on all sufficiently fine rungs. At `(a_0,K_W,m,n')=(2,1,1/10,16)` the bound `α_SDPI≤256/127` is attained exactly by the admissible scalar block `A=D=1/2, C²=1/512` (`W=1, α_D=2, κ=1/128`).

**Scope.** Items 1-5 are exact operator algebra valid for every positive block, hence for every rung of an actual Wilson tower; the consumer statement is conditional on the named open Wilson uniform inputs. Actual 4D SU(2) Wilson uniform fibre margin, weighted coherence, coarse excess, and realization of the sharp abstract families by an actual cube operator remain `OPEN`.

## 1. Proof of the comparison and sharpness

Put `Y=A^{-1/2}CD^{-1/2}`. Then `Y*Y=D^{-1/2}C*A^{-1}CD^{-1/2}`, so `κ=‖Y‖²`; and `YD^{1/2}=A^{-1/2}C`, so `W=n'^2‖YD^{1/2}‖²`. Bounding `λ_min(D)≤‖D^{1/2}u‖²/‖u‖²≤λ_max(D)` proves the sandwich `n'^2 λ_min(D)κ≤W≤n'^2λ_max(D)κ`.

For the Schur comparison, `S_V=D^{1/2}(I−Y*Y)D^{1/2}`. Since `0≤Y*Y≤κI`, congruence by `D^{1/2}` gives `(1−κ)D≤S_V≤D`. Taking `λ_min` and inverting gives `α_D≤α_SDPI≤α_D/(1−κ)`. Every scalar block has `S_V=d(1−κ)` identically and attains the upper equality. The family `T_c=[[1,c],[c,1]]` (`0<c<1`) satisfies `0≤T_c≤(1+c)I≤2I`, `A=D=1`, `C=c`, so `α_D=1`, `κ=c²`, `α_SDPI=1/(1−c²)`; with `c=(N−1)/N`, `α_SDPI=N²/(2N−1)>N/2→∞` while `α_D=1`. A non-scalar strict intermediate case is `A=I_2, D=diag(1,2), C=diag(1/2,1)` (`0≤T≤3I`): `S_V=diag(3/4,1)`, `κ=1/2`, `α_D=1<α_SDPI=4/3<2=α_D/(1−κ)`.

The exact split frontier is the Schur-complement identity `T−T_A/C_A−T_B/C_B≥0 ⇔ C_A>α_SDPI, C_B≥β(C_A)` with `β(C_A)=‖B_c^{1/2}(A−C(D−C_A^{-1}I)^{-1}C*)^{-1}B_c^{1/2}‖`; the upper bound `β(C_A)≤β+δ²/(C_A−α_SDPI)` is exact for scalar blocks and can be strict otherwise (rational counterexample in §0.4).

## 2. Consumer implication

From `W≥n'^2λ_min(D)κ`, `κ≤α_DW/n'^2≤a_0K_W/n'^2`. Then `α_SDPI≤α_D/(1−κ)≤a_0/(1−a_0K_W/n'^2)` whenever `a_0K_W<n'^2`. If `n'^2≥a_0K_W(1+a_0/m)`, the excess `a_0^2K_W/(n'^2−a_0K_W)` is at most `m`, so `α_SDPI≤a_0+m≤max(1,a_0)+m=u−m` with `u=max(1,a_0)+2m`. The bound `256/127` at `(2,1,1/10,16)` is attained by the admissible rank-one scalar block `A=D=1/2, C²=A/n'^2=1/512`.

## 3. Reproducibility

All claims are checked by pure standard-library exact rational arithmetic (deterministic, no external packages). The check suite executes 90 assertions with 0 failures: admissibility/inadmissibility of all witnesses against `0≤T≤c0I`; repaired admissible sharpness; `c0`-optimal scalar family; strict intermediate multi-channel block; unbounded-gap family `T_c` for `N=2,3,4,5,10,100`; exact Gram-frontier counterexample and scalar equality; consumer sample and tight block. The exact fractions quoted in this report are the values asserted by those checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
