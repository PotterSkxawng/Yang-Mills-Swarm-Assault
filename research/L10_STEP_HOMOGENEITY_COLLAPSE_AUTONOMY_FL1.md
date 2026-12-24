# Step-homogeneity for literal L10/E1: collapse of literal `(SI+)_as^32`, printed-autonomy audit, and sharp countermodels for C12-L1

## Integrator card

- **Claims and labels.**
  1. **Collapse theorem (`PROVED`).** In the literal u-independent coefficient class used in the seed corpus, `(SI+)_as^M` is equivalent to exact `(SI+)` for every finite `M` (in particular `M=32`): if `c_k(δ),c_2(δ)` do not depend on the coupling `u` and `|c_k(δ)−c_2(δ)|≤C_0 u^{-1}(1+\log u)^M` for arbitrarily large admitted `u`, then `c_k(δ)=c_2(δ)`. The genuine asymptotic hypothesis must be written with u-dependent coefficients, `c_k(δ;u)=c_2(δ)+ε_k(δ;u)`, `|ε_k(δ;u)|≤C_0 u^{-1}(1+\log u)^M`; then `ε_k/u_k` is absorbed into the one-step remainder with `C_r'=C_r+C_0`.
  2. **Rate frontier (`PROVED` algebra / `NUMERICAL` witness).** For `ε_k(u)=C u^{-α}(1+\log u)^β`, absorption `ε_k/u_k=O(u_k^{-2}(1+\log u_k)^{32})` holds iff `α>1`, or `α=1` and `β≤32`. At `α=1,β=33` failure is exactly a factor `1+\log u`; `α<1` fails eventually; `α=0` fails at every fixed step.
  3. **Printed-autonomy audit (`PROVED-CONDITIONAL` on a structural reading; source verdict `ERRATUM`).** Smith's audited TeX (`sec03.tex`, 4022 lines, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`) prints the rescaled unit-lattice setup, step-uniform constants, the same formal fluctuation-integral shape, and infinite-volume increments. It does **not** print `C^{(k)}=C`, `c_{2,k}=c_2`, or `b_j=b` across steps. Full-state autonomy (one autonomous rescaled map on `(u,E)` with the full old effective action as state, analytic `1/u` expansion) therefore remains a **coherent reading, not a printed theorem**. Under that reading, `c_{2,k}≡c_2`, `b_j≡b=A_L` by Smith Theorem 4.24, exact `(SI+)` and a bounded moving coboundary follow with `C_a=L_c r/(1−ρ)`, `L_a=L_c/(1−ρ)`, `C_θ=L_a C_ψ`. Unconditional actual-Wilson `(SI+)` remains `OPEN`.
  4. **Erratum to the seed autonomy proof (`ERRATUM`, non-load-bearing if full autonomy is granted).** The sentence “`b_k≡b` follows from Smith Prop. 4.15 history-uniformity” is false as printed: Prop. 4.15 gives a sequence `b_j` frozen per step `j` and uniform over histories/depth/torus/couplings; Theorem 4.24 gives only the cumulative bound `|Σ_{j<n}(b_j−A_L)|≤E`. Step-independence of `b_j` requires the autonomous full-state reading (or a new printed line). The leading drift is nevertheless harmless for the moving coordinate because Theorem 4.24 supplies a bounded primitive `α_k` with `|α_k|≤E`.
  5. **Sharp non-implication (`PROVED` / `COUNTEREXAMPLE` in the stated scalar model class).** Smith's printed bounds (Prop. 4.9/4.15 and Thm 4.24, with `C_1=1,E=0` and any uniform constants) are compatible with scalar sequences failing exact `(SI+)`, literal `(SI+)_as^32`, and bounded moving coboundaries. Witnesses: `2^{-k}` (bounded moving coboundary exists; literal asymptotic fails), alternating `±1/4` (moving exists; literal fails), harmonic `1/(k+2)` (no moving coboundary for any `B`), block drift `±1` on lengths `2^{j+2}` (no moving coboundary). Hence printed Smith data alone do not imply C12-L1.
- **Scope.** Abstract difference-equation/algebra theorems, exact scalar model-class counterexamples, and a line-locked source audit. No unconditional 4D SU(2) Wilson `(SI+)`, `B_eff≤B_L`/`=B_L`, literal L10/E1, existence, or mass-gap theorem is claimed. Actual 4D Wilson C12-L1 is `PROVED-CONDITIONAL` on the autonomy/state-chart reading, and `OPEN` unconditionally.
- **Constants.** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=c_*/c_G²=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)`. `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. Remainder order `M=32`; absorption `C_r'=C_r+C_0`; scalar primitive constants `C_a=M_0+L_c r/(1−ρ)`, `L_a=L_c/(1−ρ)`, `C_θ=L_a C_ψ`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (**29 PASS, 0 FAIL**).
- **One-line public summary.** Literal asymptotic step-homogeneity collapses to exact step-homogeneity when coefficients are coupling-independent; full-state autonomy would imply it but is not printed in the source; Smith's printed bounds alone admit exact countermodels, isolating the scalar coefficient step-invariance as the precise failing lemma.
- **Opening exploited.** Seed autonomy reduction, scalar moving-coboundary reduction, and literal `(SI+)_as^32` rate threshold, plus the unaudited source claims that Smith's printed step construction is autonomous and that `b_k≡b` follows from Prop. 4.15.
- **Ledger item moved.** C12-L1: from `OPEN` to `PROVED-CONDITIONAL` on full-state autonomy + `PROVED` collapse theorem + `PROVED` non-implication/obstruction; unconditional actual-Wilson part stays `OPEN` with the precise failing lemma named in §6.

---

## 1. Setting and precise definitions

Fix `G=SU(2)`, odd block factor `L≥13` (`L=3` illustrative), `u_k=g_k^{-2}=β_W`, recursion `u_{k+1}=u_k−β^B_{k+1}`. The one-step expansion on a tube `δ=R−R_*∈B_r` is

```
β^B_{k+1} = b_k + c_k(δ_k)/u_k + r_k,     |r_k| ≤ C_r u_k^{-2}(1+\log u_k)^M,   M=32.   (1.1)
```

The coefficient `c_k` is a bounded uniformly Lipschitz function on `B_r`. Write `B_eff=c_2(R_*^G)` when stationary. The seed alternatives are:

- **Exact `(SI+)`:** `b_k≡b`, `c_k(δ)≡c_2(δ)` for all `k`, and all linearized transport functionals are step-independent; `b=A_L` under Smith Thm 4.24 if `b_k≡b`.
- **Literal `(SI+)_as^M`:** `c_k` and `c_2` are u-independent functions of `δ`, with `sup_δ|c_k(δ)−c_2(δ)| ≤ C_0 u_k^{-1}(1+\log u_k)^M` uniformly in admitted histories and steps.
- **Genuine u-dependent asymptotic:** `c_k(δ;u)=c_2(δ)+ε_k(δ;u)` with `sup_δ|ε_k(δ;u)| ≤ C_0 u^{-1}(1+\log u)^M`, so that `ε_k(δ_k;u_k)/u_k=O(u_k^{-2}(1+\log u_k)^M)` is absorbed into `r_k`.
- **Bounded moving coboundary:** there are bounded `a_k:B_r→R` with `sup_k|a_k|≤C_a<∞`, `sup_k Lip(a_k)≤L_a<∞`, `B∈R`, and `θ_k` with `|θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^M` such that
  `a_{k+1}(F_kδ+Ψ_kδ)−a_k(δ)=c_k(δ)−B+θ_k(δ)`.
  In the scalar (constant-in-`δ`) class this reduces to bounded centered partial sums of `c_k(0)` (the seed scalar-reduction theorems (seed corpus)).

The leading sequence `b_k` is handled separately. Smith Thm 4.24 gives `|B_n−A_L n|≤E` with `B_n=Σ_{j<n}b_j`, so `α_k:=B_k−A_L k` satisfies `|α_k|≤E` and `α_{k+1}−α_k=b_k−A_L`. Hence nonstationarity of `b_k` is always removable by the bounded additive shift `α_k` in the moving coordinate `v_k=u_k+α_k+a_k(δ_k)/u_k` (the seed two-scale moving-CFN theorem). It does not obstruct a bounded moving coboundary; only the `c_k` coefficient sequence does.

## 2. Theorem 1 - literal `(SI+)_as^32` collapses to `(SI+)`

**Theorem 1 (`PROVED`).** Let `c_k,c_2:B_r→R` be independent of `u` and suppose there exist `U_*<∞`, `C_0<∞`, `M<∞` such that for every `k≥0`, every `δ∈B_r`, and every admitted history with `u_k≥U_*`,

```
|c_k(δ)−c_2(δ)| ≤ C_0 u_k^{-1}(1+\log u_k)^M.       (2.1)
```

Then `c_k(δ)=c_2(δ)` for every `k` and every `δ∈B_r`. Conversely, exact `(SI+)` implies (2.1) for every `C_0>0`. Thus in the u-independent coefficient class, literal `(SI+)_as^M` is equivalent to exact `(SI+)` for every finite `M`, including `M=32`.

*Proof.* Fix `k` and `δ`. The left side of (2.1) is independent of the admitted history and of `u_k`. For fixed `k`, Smith's admitted/refining trajectory admits histories with arbitrarily large coupling at step `k`: take depth `N→∞` and terminal `h≥h_1` fixed (or scale the initial coupling), so `u_k≥(h+A_L(N−k))/2→∞` along admitted histories. The right side of (2.1) tends to `0` because `u^{-1}(1+\log u)^M→0`. Hence `|c_k(δ)−c_2(δ)|≤0`. The converse takes `C_0` larger than `sup_{k,δ}|c_k(δ)−c_2(δ)|` (or any `C_0>0` when the difference is zero). ∎

**Corollary 1.1 (`PROVED`, absorption of the genuine asymptotic form).** If `c_k(δ;u)=c_2(δ)+ε_k(δ;u)` with `|ε_k(δ;u)|≤C_0 u^{-1}(1+\log u)^M`, then

```
β^B_{k+1}=b_k+c_2(δ_k)/u_k+r_k',   |r_k'|≤(C_r+C_0)u_k^{-2}(1+\log u_k)^M,   (2.2)
```

with the same `M=32` and no change to `B` or `C_v` other than `C_r→C_r+C_0`. This is the form stated in the seed scalar-reduction report §0(4). ∎

**Erratum/scope note.** Equations (3.1) of the seed synthesis report, `(H1)` of the seed heterogeneity report, and §4 of the seed weighted-forcing report write `c_{2,k}(R)` without a `u` argument but bound it by `C_0u_k^{-1}(1+\log u_k)^{32}`. Read literally, that forces exact equality by Theorem 1 and is not a proper asymptotic weakening. The correct reading is the u-dependent form of Corollary 1.1 (or restricting the bound to one chosen trajectory, in which case it is not a uniform tube hypothesis). The rate calculations in those reports are valid for the u-dependent form and are restated in §5.

## 3. Printed-autonomy audit of Smith `sec03.tex`

Source audited: `sec03.tex`, 4022 lines, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`. Locators read:

| Lines | What the text prints | What it does not print |
|---|---|---|
| 59-63 | step-`k` objects are written on the unit lattice; bare spacing `η_k=L^{-k}`; torus of step `k` has side `ℓL^{N-k}` | no statement that the step functionals are the same across `k` |
| 124-127 | constants depend only on `G,L`, localization and gauge-fixing parameters; none on step, depth, torus, couplings | uniformity of constants is not equality of functionals |
| 166-188 `(B3)(b)` | `E^{(k+1)}(g_k,U)=log∫dμ_{C^{(k)}(U)}(B) 1_{S_{g_k}}e^{W(g_k,U,B)}`; covariance depends only on the background; for fixed `δ` the old `E_k` enters `W` | `C^{(k)}(U)` is indexed by `k`; no line prints `C^{(k)}=C` or `E^{(k+1)}` step-independent as a functional of the same state |
| 189-219 `(B3)(c),(d)` | Gaussian factor `log Z^{(k)}(U)`; `E^{(k+1)}` second derivative `Π^{(T)}`, limit `Π` on `Z^4`, increment `B_{k+1}=Σ Π_{μν}(x)x_μx_ν` | no step-homogeneity of `Π` or of the Gaussian factor |
| 719-737 Prop. 4.9/4.15 | constants `C_1,E`, coupling-independent numbers `b_j` with `|B_{j+1}(history)−b_j|≤C_1 g_j²(1+\log(1/g_j))^{20}`, cumulative `|B_n−c_G n log L|≤E` | `b_j` is a sequence indexed by `j`; no `b_j=b` line |
| 745-765 | increments are infinite-volume numbers used on every torus; finite-torus kernels have error `O(e^{-κ_Vℓ})` | no step-autonomy line |
| 1161-1168, 1219-1225 | `b_k=lim_{g→0}β(g)` equals the coefficient of `log Z^{(k)}` alone, depends on no coupling, not on depth or torus | does not say independent of the step index `k` |
| 2465-2469 Thm 4.24 | `|B_n−c_G n log L|≤E` for every `n≥0` | only a cumulative bound, not step constancy of `b_j` |

**Verdict (`source audit` / `ERRATUM`).**

1. Full-state autonomy - one fixed rescaled map `T` on `(u,E)`, with `E` the full old effective action on the unit lattice, `C^{(k)}(U)=C(U)` and no explicit step index in the pure-background coefficient functional - is the literal structural reading of the printed construction. It is coherent and sufficient for functional `(SI+)`, but it is **not a printed theorem** in the audited text. The text attaches explicit `k`-labels to `C^{(k)}`, `Δ^{(k)}`, `log Z^{(k)}`, `E^{(k+1)}`, `E^{(j)}` born at step `j`; it never asserts equality across steps.
2. the seed autonomy report Theorem 3's proof step “`b_k≡b` follows from Smith Prop. 4.15 history-uniformity” is an **ERRATUM**: Prop. 4.15 is uniform in histories at fixed `j` and in depth/torus/couplings, while `b_j` remains indexed by `j`. Full autonomy of `T` gives step-independence of both `b_j` and `c_{2,k}`; uniform constants alone do not.
3. the seed weighted-forcing report item 4 says actual Wilson `(SI+)` is `OPEN` only until the absence of explicit `k`-dependence is line-checked. The line-check result is: **absence of `k`-dependence is not printed and not contradicted**; the source uses `k`-indexed symbols whose functional dependence on step is left to the structural reading. Hence it cannot be counted as a printed discharge of C12-L1.

**Theorem 2 (autonomy closure; `PROVED-CONDITIONAL` on the full-state autonomy reading plus named readings).** Assume:

- `(AUT)` the rescaled step map is one autonomous functional `T:(u,E)↦(u−β(u,E), T_E(E))` on the full old effective action `E`; the covariance and background kernels are functionals of `E` and background only, with no explicit step index;
- `(REG)` the `1/u` expansion of `β(u,E)` has coefficient functions `b(E), c_2(E;δ)` independent of `u` beyond the displayed terms, with remainder `O(u^{-2}(1+\log u)^{32})`;
- `(TAIL)` on a tube ball `B_r` around `R_*^G`, `c_2(·;δ)` is uniformly Lipschitz with constant `L_c`, the tail map is `δ_{k+1}=Fδ_k+Ψ_k(δ_k)` with `F(0)=0`, `Lip(F)≤ρ<1`, `sup||Ψ_k||≤C_ψ/u_k`, and `ρr+C_ψ/U_*≤r`.

Then `b_k≡b`, `c_{2,k}≡c_2`, Smith Thm 4.24 gives `b=A_L`, exact `(SI+)` holds at the functional level, and the scalar moving coboundary is bounded with

```
a_k = a* = −Σ_{n≥0}[c_2(F^nδ)−c_2(0)],   C_a=L_c r/(1−ρ),   L_a=L_c/(1−ρ),   C_θ=L_a C_ψ.   (3.1)
```

Including the Smith leading primitive `α_k` (`|α_k|≤E`, `α_{k+1}−α_k=b_k−A_L` when `b_k` is not assumed constant) gives the two-scale moving coordinate `v_k=u_k+α_k+a*(δ_k)/u_k`, fixed coefficient `B=B_eff=c_2(0)` (in `δ`-coordinates around `R_*^G`), and the seed two-scale/heterogeneity CFN recursion. ∎

*Remark.* If one refuses `(AUT)` but grants only step-independence of the `c_2` functional (`c_{2,k}(R)≡c_2(R)`) while allowing `b_j` to vary, exact `(SI+)` in the narrow sense `b_k≡b` fails, but the **bounded moving coboundary/CFN alternative still holds** because `α_k` is bounded by `E` (Smith Thm 4.24). Thus the leading `b` sequence is never the C12-L1 obstruction; the only obstruction is the scalar/tail sequence of `c_{2,k}`.

## 4. Theorem 3 - printed Smith bounds do not imply C12-L1

Let `P(C_1,E)` denote the class of scalar sequences satisfying the printed Smith bounds with `b_k≡A_L`:

```
|β^B_{k+1}−A_L| ≤ C_1 u_k^{-1}(1+½ log u_k)^{20},    |Σ_{j<n}(b_j−A_L)|=0≤E,    c_{2,k}(δ)=ε_k bounded.   (4.1)
```

Take `β^B_{k+1}=A_L+ε_k/u_k`. If `|ε_k|≤1` and `u_k≥1`, then `|ε_k|/u_k≤u_k^{-1}≤u_k^{-1}(1+½log u_k)^{20}`, so every witness below satisfies `P(1,0)` with `c_{2,k}=ε_k` (and `r_k=0` in (1.1) with `c_k=ε_k` bounded). These are exact scalar model-class sequences; they are not claimed to be actual 4D Wilson block maps.

| Witness | Definition | Exact `(SI+)` | Literal `(SI+)_as^32` | Bounded moving coboundary | Note |
|---|---|---|---|---|---|
| constant | `ε_k≡c` | yes | yes | yes (`a=0,B=c`) | baseline |
| summable step | `ε_k=2^{-k}` | no | no | **yes** | `B=0`, `a_k=α_k=2(1−2^{-k})`, `sup|a|=2`; fixed `k=10,u=10^{100}` residual ratio `10^{21.3386}` fails literal asymptotic |
| alternating | `ε_k=(-1)^k/4` | no | no | **yes** | `B=0`, `a_k=S_k∈{0,1/4}`, exact coboundary |
| harmonic | `ε_k=1/(k+2)` | no | no | **no** | `B=0`: `Σ_{j<N}ε_j=H_{N+1}−3/2→∞`; `B≠0`: `−BN` dominates; yet weighted sum `Σ ε_k/u_k` is coarse-harmless (seed weighted-forcing report) |
| block drift | `ε_k=+1` on blocks of length `2^{j+2}`, `−1` on next equal block | no | no | **no** | peak partial sums `2^{j+2}→∞`; `B≠0` linear drift dominates |

**Proof of “no bounded moving coboundary” in the harmonic and block cases.** In the scalar state-independent class, the seed moving-coboundary theorem says a bounded moving primitive exists for coefficient `B` iff `sup_N|Σ_{j<N}(ε_j−B)|<∞`. For `1/(k+2)` and `B=0` the partial sums diverge like `log N`; for `B≠0` they diverge like `−BN`. For block drift and `B=0` the peak partial sums are `2^{j+2}`; for `B≠0` the linear term `−BN` dominates the bounded `ε`-partial sums. ∎

**Corollary 3.1 (`PROVED`).** The strict implication chain in the u-independent scalar class is

```
exact (SI+)  ⇔  literal (SI+)_as^M  ⇒  bounded moving coboundary  ⇒  coarse weighted containment (with extra hypotheses),
```

with both reverse implications false: `2^{-k}` and alternating `±1/4` have a bounded moving coboundary but fail exact/literal `(SI+)`; harmonic `1/(k+2)` and block drift fail bounded moving coboundary while satisfying all printed Smith bounds. Consequently **Smith Prop. 4.15 + Thm 4.24 + uniform structural constants do not imply any of the three C12-L1 alternatives**. ∎

## 5. Exact rate frontier

For the genuine u-dependent defect `ε_k(R;u)=C u^{-α}(1+\log u)^β` (`C>0`), its contribution to the one-step increment is `ε_k/u_k=C u^{-(α+1)}(1+\log u)^β`. It is absorbable into `C_r u^{-2}(1+\log u)^{32}` iff

```
α>1,   or   α=1 and β≤32.       (5.1)
```

At `α=1,β=32`, `ε_k/u_k=C u^{-2}(1+\log u)^{32}` is exactly the target class with `C_r'=C_r+C`. At `α=1,β=33` the ratio to the target is `1+\log u` (`10^{2.3641}` at `u=10^{100}`), diverging. For `α<1` the ratio is `u^{1−α}(1+\log u)^{β−32}→∞` eventually; for `α=0` (including `ε_k=2^{-k}` as a u-independent step defect) it fails at fixed early step because the left side does not vanish as `u_k→∞`. This matches the harmonic-integrability threshold `∫ ω(v)/v dv<∞` of the seed weighted-forcing Theorem 2 for `ω(v)=u^{-α}(1+\log u)^β`. ∎

## 6. Shortest complete proof chain for C12-L1 and the precise failing lemma

**Route A (functional autonomy).**

```
Smith/Balaban printed readings (B1)-(B3)(d),(B5'),(O4a,b+,c),(LOC2*),(F1-lin),(CH2)
  + AUT-full: one autonomous rescaled step functional T on full state (u,E),
              no explicit step dependence, analytic 1/u expansion
  + TAIL: invariant ball B_r, Lip(F)≤ρ<1, sup||Ψ_k||≤C_ψ/u_k
  => c_{2,k}≡c_2, b_k≡b=A_L (Thm 4.24)
  => exact (SI+) at functional level
  => bounded moving coboundary (3.1) with B=B_eff=c_2(0), C_a=L_c r/(1−ρ), L_a=L_c/(1−ρ), C_θ=L_a C_ψ
  + B_eff≤B_L or =B_L  seed CFN theorems, T1/T2; + transient clause => literal raw (E1).
```

**Route B (scalar, no full autonomy).** Assume uniform Lipschitz `c_k` on `B_r`, a contraction `F_k` with `ρ<1` and `O(1/u)` generation `Ψ_k`, and the scalar bounded-partial-sum condition

```
(C_const)  ∃B∈R:  M_0:=sup_{N≥1}|Σ_{j=0}^{N-1}(c_j(0)−B)| < ∞.      (6.1)
```

Then the seed scalar-reduction theorem (equivalently the seed moving-coboundary theorem) constructs the bounded moving primitive `a_k(δ)=α_k−Σ_{n≥0}[c_{k+n}(F_{k+n-1}∘…∘F_kδ)−c_{k+n}(0)]`, with `C_a=M_0+L_c r/(1−ρ)`, `L_a=L_c/(1−ρ)`, `|θ_k|≤L_a C_ψ/u_k`, and yields fixed-`B` CFN. No step-homogeneity of `F_k,ℓ_k,Q_k` is needed.

**Precise failing lemma for actual 4D SU(2) Wilson (`OPEN`).**

> **Failing lemma FL-1.** On the rescaled unit-lattice state space containing the full old effective action `E_k` (or on any reduced tube chart that carries the background coefficients entering the old-tail quadratic term), the pure-background two-loop coefficient functional `c_{2,k}` is step-independent, `c_{2,k}≡c_2`, or at least its scalar sequence `c_{2,k}(R_*^G)` has uniformly bounded centered partial sums (`C_const`).

Status of FL-1: **not proved and not refuted** in the audited printed corpus. Smith's TeX does not print it; uniform constants do not imply it (Theorem 3); full-state autonomy would imply the functional version (Theorem 2) but is a structural reading of the printed construction, not a theorem line. If FL-1 is granted (or line-locked) together with the named readings and tail chart, C12-L1 closes conditionally by Route A or B; if FL-1 is refused, actual-Wilson C12-L1 remains `OPEN` and no printed Smith estimate can close it. This is the exact gate, not a generic disclaimer.

## 7. Reproducibility

`python3 checks.py > checks.log` (pure Python 3 stdlib: `fractions`, `math`, `hashlib`; deterministic; reads no files) gives **SUMMARY PASS=29 FAIL=0**. Sections: S0 exact/numeric constants `c_G,c_*,γ₂,A_L,B_L`; S1 collapse of literal `(SI+)_as^32` (RHS `10^{-24.3489}` at `u=10^{100}`, even `C_0=10^6` cannot sustain a unit defect) and exact absorption `ε/u=u^{-2}(1+\log u)^M`; S2 exact `2^{-k}` partial sums and bounded primitive `α_k=2(1−2^{-k})`, fixed-step residual `log10=21.3386`; S3 harmonic partial sums `4.440899` at `N=128`, `6.510151` at `N=1024`, no `B`; S4 block-drift peaks `[4,4,8,8,16,16,32,32,64,64,128,128]` returning to `0`; S5 alternating exact moving coboundary; S6 strict hierarchy table; S7 rate frontier and `β=33` factor `1+\log u`; S8 `P(1,0)` compatibility of all witnesses; S9 source hash/line metadata. Finite float values are display-only; exact identities are rational.

## 8. Exact labels and verdict

| Claim | Label |
|---|---|
| Theorem 1 collapse `(SI+)_as^M ⇔ (SI+)` in u-independent class; Corollary 1.1 absorption of u-dependent form with `C_r'=C_r+C_0` | `PROVED` |
| Rate frontier `α>1` or `α=1,β≤32`; `β=33` factor `1+\log u`; `α<1`/`α=0` failures | `PROVED` algebra / `NUMERICAL` finite witnesses |
| Source audit: Smith prints rescaled unit lattice, uniform constants, per-step `b_j`, cumulative Thm 4.24; does not print `C^{(k)}=C`, `c_{2,k}=c_2`, or `b_j=b` | line-locked source verdict |
| seed autonomy reports claim `b_k≡b` from Prop. 4.15 history-uniformity | `ERRATUM` (non-load-bearing under full autonomy; leading drift harmless via Thm 4.24 bounded primitive) |
| Theorem 2 autonomy ⇒ `c_{2,k}≡c_2`, `b=A_L`, exact `(SI+)`, bounded moving coboundary with (3.1) | `PROVED-CONDITIONAL` on full-state autonomy reading + tail chart + named readings |
| Theorem 3 scalar witnesses `2^{-k}`, alternating, harmonic, block drift satisfy printed `P(1,0)` but fail alternatives | `PROVED` / `COUNTEREXAMPLE` in scalar model class |
| FL-1 (functional step-invariance or scalar bounded partial sums for actual Wilson) | `OPEN`; precise failing lemma |
| Actual 4D SU(2) Wilson `(SI+)`/`(SI+)_as^32`/bounded moving coboundary, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, mass gap | `OPEN` unconditionally; conditional closure only via FL-1/autonomy reading |

## Credits and scope limitations

Internal inputs: the six seed reports and check suites; audited Smith TeX `sec03.tex`; C2_RG/C2_ATTRACTOR context. External: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; unrefereed, conditional; Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers DOI `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; no unlicensed material copied. All gauge-theory statements beyond the line-locked source audit remain conditional on the named Smith/Balaban readings; no actual-Wilson counterexample, top-tier/a candidate result, existence, or mass-gap result is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
