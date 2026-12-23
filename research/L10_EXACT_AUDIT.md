# report - E3 Exploit-Computation: Opening 30 (Literal L10 / E1 / L10-NF)

**Slot:** report (E3 Exploit-Computation, Opening 30) · **Wave:** report · **Date:** 2026-12-23
- `REPORT.md` (this note)
- `checks.py` (pure Python 3 stdlib, exact `Fraction` interval arithmetic) → `checks_output.txt` (**117 PASS, 0 FAIL**)
**Labels:** `PROVED` = exact algebra/arithmetic here; `EXACT-CERTIFIED` = rigorous rational/interval enclosure from `checks.py`; `PROVED-CONDITIONAL` = from explicitly named hypotheses; `NUMERICAL` = float display only; `COUNTEREXAMPLE` = explicit model in a stated toy class; `OPEN`; `ERRATUM` = correction to an inherited table/formula.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged and `OPEN`.** Literal L10, `(E1)`, `(L10-NF)`, `B_eff≤B_L`/`=B_L`, the `(SI+)` step-homogeneity line, `b_j=A_L` lock, `(O4a)-(O4c)`, `(LOC2)`, and the Smith readings remain open. Nothing here proves an actual-Wilson estimate or mass gap; all new identities and certificates are finite algebra / exact rational interval checks in explicit model classes.
2. **ERRATUM to report §6 (`PROVED` / `EXACT-CERTIFIED`).** report's certified barrier `S(h)`, `table_barrier_S.csv`, and `h_min=417` are **invalid**: the script (`w36_239_checks.py:485`) divides the integral tail by `EIV = e`, i.e. uses `poly/(e*x0)` instead of the correct `poly/x0` from `∫_h^∞ x^{-2}(1+\ln x)^M dx = h^{-1} M! Σ_{k=0}^M (1+\ln h)^k/k!`. Correct values for the displayed case (`L=13, M=2, C_F=1`): `S(100)∈[1.876281,1.876281]` (reported 0.764083), `S(300)≈0.844896` (0.323125), `S(1000)≈0.337338` (0.125669), `S(10000)≈0.053174` (0.019588). In particular `2S(1000)≈0.6747>1/2`; the reported pass at `h=1000` is false. The corrected least integer `h_min` with `S_hi(h)<1/4` is **1467** (certified bracket `(1466,1467]`; `S(1466)>1/4`, `S(1467)<1/4`), not 417 and not the crude 1466 threshold alone. This matches report's independent `T2` value `log10 h=3.166` (`h≈1466.8`) for `M=2,L=13`; **report's T2 table is unaffected**.
3. **All other audited inherited numbers reproduce (`EXACT-CERTIFIED`).** report's 8-point constants table (12 decimals), NF4 margins, finite-jet table `M=0..4`, and transient `M=0` threshold row `N_*=1,000,157` pass; report's `V_max≈158.2586` (`158.26`) and density/extensive pass/fail values pass; report's `k_*=4` (`M=0`, float model) reproduces. report's threshold tables T1 (pointwise), T2 (barrier), T3 (auxiliary-torus volume-vs-coupling), T4 (actual-torus volume), T5 (transient visibility) are **independently confirmed to all displayed decimals** by exact interval arithmetic (sample table §3; full intervals in `checks_output.txt`).
4. **New exact CFN normal-form algebra (`PROVED`).** For the scalar CFN model
   `u'=u−A−(B+ℓδ+Qδ²)/u−s/u²`, `δ'=λδ+ψ/u`, with `a(λδ)−a(δ)=ℓδ+Qδ²` and `v=u+a(δ)/u+b(δ)/u²`, the exact `x²` (`x=1/u`) coefficient of `E=v'−v+A+B/v` is
   - for `b=0`: `R₂(δ)=−s+A a(λδ)+a'(λδ)ψ`;
   - with `b(δ)=b₁δ+b₂δ²`, `b₁=r₁/(1−λ)`, `b₂=r₂/(1−λ²)` (`r₁,r₂` the δ/δ² coefficients of `R₂`): the constant invariant **`I₂=−s+a'(0)ψ=−s−ℓψ/(1−λ)`**.
   Hence report §5's leading coefficient `A a(λδ)/v²` is coordinate-dependent: the canonical `b` removes its δ-dependence, leaving the irreducible constant `I₂` (exact rational instance `A=2/5,B=3/2,ℓ=7/5,Q=1/3,λ=1/2,ψ=1/10,s=1/7` gives `b₁=−272/225,b₂=−8/135,I₂=−74/175`; exact rational steps at `u=10³,10⁶` verify `u²e→I₂`). In report's pure quadratic model (`ψ=s=0`), `I₂=0` and the canonical `b` kills the entire `v^{-2}` term, improving the residual to `O(v^{-3})` (verified at `u=10³,10⁶`).
5. **Sharp `(SI+)` defect and transient checks (`PROVED`/`EXACT-CERTIFIED`).** report's parity counterexample is reproduced conceptually; the sharp sufficient/necessary weakening of `(SI+)` for a single fixed `c₂` in `(NF1′)` is `sup_{B_r}|c_{2,k}−c₂|≤C' u_k^{-1}(1+\ln u_k)^{M_r}`. Exact checks: `E_k=C/u_k` is absorbed as `C u^{-2}`; a nonzero constant-in-`u` defect `E_k=2^{-10}` at fixed step has ratio `E_k u/(1+\ln u)^{32}>2.18×10^{21}` at `u=10^{100}` and fails uniform `(NF1′)` for every fixed `M`. Transient orbit `c_{2,k}=11/3,14/3,31/6,65/12,…`, exact minimax `inf_B sup_k|c_{2,k}−B|=1`, exact `Σ_{k=0}^{K-1}2^{1-k}=4(1−2^{-K})<4` (`4/h` sharp, correcting report prose `2/h`), scalar orbit-moment criterion (`ℓ(δ₀)=Q(δ₀,δ₀)=0`), and report transverse solution all replay exactly.

---

## 1. Inputs and method

`checks.py` is pure Python 3 stdlib (`fractions.Fraction` only; `math` for non-certified display only). Certificates use an outward-rounded dyadic interval type (`DEN=2^280`), Machin `π` (alternating arctan series, explicit remainder), `ln` via atanh series (`T=16`, explicit geometric remainder) + `ln 2`, and monotonicity/integral comparison bounds for sums of decreasing functions. Every displayed decimal in this report is backed by an exact rational interval endpoint recorded in `checks_output.txt`.

---

## 2. Audit of report §6 barrier (`ERRATUM report`, `PROVED` / `EXACT-CERTIFIED`)

**Integral identity (`PROVED`).** For `M∈Z≥0`, `h>0`, `y=1+ln h`,
```
∫_h^∞ x^{-2}(1+ln x)^M dx = h^{-1} M! Σ_{k=0}^M y^k/k! = h^{-1} Σ_{k=0}^M M!/(M-k)! y^{M-k}.
```
Checked exactly at `M=0` (`=1/h`), `M=1,h=1` (`=2`), `M=2,h=1` (`=5`). For `K(v)=v^{-2}(1+ln v)^M` nonincreasing on `[h/2,∞)` (guard `2(1+ln(h/2))≥M`), `S(h)=C_F[(h/2)^{-2}(1+ln(h/2))^M+Σ_{m≥1}K(h+dm)]`, `d=A/4`, obeys `(1/d)I(h+d) ≤ Σ_{m≥1}K(h+dm) ≤ (1/d)I(h)`.

**report bug.** `the working archive:485` computes `integ = poly/(EIV*x0)` and `tail=(4/A_simple)*integ`, i.e. the integral is divided by `e`. Direct 40-term summation + correct tail gives:

| `h` | Correct `S(h)` (exact interval, L=13, M=2, C_F=1) | `2S(h)` upper | report reported `S / Δ` | Qualitative `Δ<1/2` verdict |
|---:|---|---:|---|---|
| 100 | `[1.87628118, 1.87628118]` | `3.752562` | `0.764083 / 1.528166` | both fail (value wrong) |
| 300 | `[0.84489608, 0.84489608]` | `1.689792` | `0.323125 / 0.646249` | both fail (value wrong) |
| 1000 | `[0.33733780, 0.33733780]` | `0.674676` | `0.125669 / 0.251338` | **report reports pass; corrected `Δ>1/2` (false pass)** |
| 10000 | `[0.05317380, 0.05317380]` | `0.106348` | `0.019588 / 0.039176` | both pass (value wrong) |

**Corrected threshold.** Using exact S bounds (`S_hi(h)=C_F[first+I(h)/d_lo]`, `S_lo(h)=C_F[first+I(h+d_hi)/d_hi]`): `S(417)∈[0.66029515,0.66029515]` (>1/4, so report's `h_min=417` is not a valid certificate); `S(1466)∈[0.25007386,0.25010583]` (lower endpoint >1/4); `S(1467)∈[0.24993961,0.24997155]` (upper endpoint <1/4). Least integer certified `h_min=1467`; root `log10 h≈3.16637`, consistent with report `T2(M=2,L=13)=3.166`. **Action:** replace `table_barrier_S.csv`/§6 numbers and `h_min=417` in any future export; report T2 table and report's synthesized threshold list (which quotes 72.53 for `M=32`, not 417) stand.

---

## 3. Exact certification of report T1-T5 and report/239 inherited tables

Sample of certified intervals (full output in `checks_output.txt`):

| Quantity | Certified interval / value | Inherited source | Match |
|---|---|---|---|
| `c_G=11/(3π²)` | `[0.371511006688…]` (via `A_L(3)/ln3`) | report/239 | yes |
| an earlier working report constants `A_L,B_L`, odd `L=3..25` | all 16 values inside `<1e-11` of printed 12-decimals | report table | yes |
| `T1`, `L=13,M=32,C_r=1` | `log10 u ∈ [29.793447,29.793447]` | report 29.793 | yes |
| `T1`, `L=3,M=32` | `log10 u ∈ [30.0322,30.0322]` | report 30.03 | yes |
| `T1`, `L=13,M=32,C_r=10³/10⁶` | `31.7235 / 33.6221` | report 31.724/33.622 | yes |
| `T2`, `L=13,CF=1,M=32` | `log10 h ∈ [72.525290,72.526159]` | report 72.526 | yes |
| `T2`, `L=13,CF=1,M=2` | `log10 h ∈ [3.166208,3.166393]` | report 3.166 | yes |
| `T3`, `(L,c_ℓ)=(13,32)` | `log10 u ∈ [420.3760,420.3760]` | report 420.376 | yes |
| `T3`, `(3,32),(101,32),(13,100),(13,1000)` | `332.3305, 541.3755, 454.1972, 522.0681` | report table | yes |
| `T4`, `S=2`, `log10 u0_min` | `28.8989` (`log10 N_min=29.2881 L=3, 28.9198 L=13`) | report 28.899 | yes |
| `T4`, `S=3,4,8,16` | `40.1687, 48.1648, 67.4307, 86.6966` | report table | yes |
| `T5`, `M=2..32` | e.g. `1.0913, 4.0592, 11.5171, 20.0951, 29.3881, 39.2073, 49.4428, 60.0225, 70.8956` | report table | yes |
| `NF4` 12 cases (`L=3,13; U=8,16; B=BL−1,BL,BL+1`) | all positive; min margin `≥0.007803` at `(L=3,U=8,B=BL+1)` | report | yes |
| Finite-jet `θ_M M=0..4` | `−1/62,−5/961,−50/29791,−500/923521,−5000/28629151`; fixed points `16/5,31/10`; `B_eff=1/5 vs 1/10` straddle `B_L(13)` | report | yes |
| Transient threshold `β=0,M=0` | least `N=1,000,157` (exact rational solve) | report table | yes |
| `V_max` extensive feedback | `∈[158.25,158.27]` (exact `158.2586…`); `V=158` passes, `V=159` fails | report 158.26 | yes |
| `report k_*` (`M=0`, λ=1/2, u0=200, δ0=0.1) | `k_*=4` (float reproduction, `NUMERICAL`) | report §2.2 | yes |

No other discrepancies found in these inherited tables. `T2` exact intervals rely on the monotone integral bounds; interval widths at `M=0` are larger (`[1.230449,1.255273]`, still containing report's 1.248) while all larger-`M` rows pin the quoted digits.

---

## 4. Exact second-order CFN normal-form invariant (`PROVED`, new algebra)

**Setting.** Scalar model (`E=R`, `x=1/u`):
```
u' = u − A − (B+ℓδ+Qδ²)/u − s/u²,     δ' = λδ + ψ/u,
a(δ)=a₁δ+a₂δ²,  a₁=−ℓ/(1−λ),  a₂=−Q/(1−λ²),   (so a(λδ)−a(δ)=ℓδ+Qδ²),
v = u + a(δ)/u + b(δ)/u²,   b(δ)=b₁δ+b₂δ².
```
This is the exact two-loop/quadratic-cohomology model of report §2.1 and report §5, augmented by the `O(1/u)` generation `ψ` of `(NF2)` and an `O(u^{-2})` remainder `s`.

**Exact series identity (`PROVED` by rational truncated polynomial/series expansion in `checks.py` §S4).** With `E=v'−v+A+B/v`:
- coefficients of `x⁰` and `x¹` vanish identically for every `(b₁,b₂)`;
- the `x²` coefficient is `R₂(δ)+b(λδ)−b(δ)`, where
  ```
  R₂(δ) = −s + A a(λδ) + a'(λδ) ψ
        = [−s+a₁ψ] + [A a₁ λ + 2a₂ λ ψ] δ + [A a₂ λ²] δ²;
  ```
- choosing `b₁=r₁/(1−λ)`, `b₂=r₂/(1−λ²)` (where `r₁,r₂` are the `δ,δ²` coefficients of `R₂`) makes the `x²` coefficient the constant
  ```
  I₂ := R₂(0) = −s + a₁ ψ = −s − ℓψ/(1−λ).
  ```
  It is independent of `b` (the constant part cannot be altered by `b(λδ)−b(δ)`), hence an exact second-order normal-form invariant of the model.

**Exact rational certificate.** Instance `A=2/5, B=3/2, ℓ=7/5, Q=1/3, λ=1/2, ψ=1/10, s=1/7`: `a₁=−14/5, a₂=−4/9`; `R₂` coefficients `r₀=−74/175, r₁=−136/225, r₂=−2/45`; canonical `b₁=r₁/(1−λ)=−272/225`, `b₂=r₂/(1−λ²)=−8/135`; `I₂=−74/175`. Exact one-step rational evaluation at `δ=1/2`: `u²E=−0.4228655450…` at `u=10³` (`|u²E−I₂|=8.40×10⁻⁶`) and `−0.4228571483…` at `u=10⁶` (`|u²E−I₂|=5.47×10⁻⁹`), i.e. `u²E−I₂=O(1/u)`. The `x³` coefficient polynomial is printed in `checks_output.txt` (nonzero, confirming the expansion order).

**Consequences.**
1. **Sharpens report §5.** Their `e = A a(λδ)/v²+O(v^{-3})` is correct only for the uncorrected coordinate `v=u+a/u`; under the canonical `v=u+a/u+b/u²` the δ-dependent part of `A a(λδ)` is a coboundary and is removed. Only `I₂` survives at order `v^{-2}`.
2. **Pure quadratic model (`ψ=s=0`).** Then `I₂=0` and the canonical `b` gives `E=O(v^{-3})`; exact rational test at `u=10³,10⁶` gives `u²E=2.596×10⁻⁴, 2.615×10⁻⁷` (i.e. `O(u^{-3})`). For report's parameters (`A=2/5,B=3/2,ℓ=7/5,Q=1/3,λ=1/2`), uncorrected `x²` coefficient at `δ=1/2` is `A a(λ/2)=−131/450`, while canonical `b₁=−28/25,b₂=−8/135` kills it.
3. **With generation (`ψ≠0`) and generic `s≠0`**, `I₂` is nonzero unless `s=−ℓψ/(1−λ)`; thus an `O(1/u)` tail generation generically forces a nonzero `v^{-2}` remainder coefficient even after optimizing the `1/u²` coordinate. This is model-class algebra, not a Wilson computation.

---

## 5. Transient, pointwise, and `(SI+)` sharpness checks (`PROVED` / `EXACT-CERTIFIED`)

- **Exact transient orbit / minimax / average.** `λ=1/2,G=1,R₀=0`: `R_k=2(1−2^{-k})`, `c_{2,k}=B₀+R_k`: `c_0..c_3=11/3,14/3,31/6,65/12`, `B_eff=B₀+2`. For `β:=B−B₀`, `max(|β|,|2−β|)≥1` for all real `β`, so `inf_B sup_k|c_{2,k}−B|=1` (attained at `β=1`); exact checks for five rational `β`. `Σ_{k=0}^{K-1}2^{1−k}=4(1−2^{-K})<4`; `|c_{2,k}−B_eff|=2^{1−k}`, so the weighted sum at terminal floor `h` is `4/h` (report prose `2/h` erratum confirmed; report/242 already note this). Centering `R₀=R_*` gives constant `c_{2,k}=B_eff`.
- **Scalar orbit-moment condition.** For `L=λI` and `c₂(δ)=B_eff+ℓ(δ)+Q(δ,δ)`, `c₂(λ^kδ₀)=B_eff+λ^kℓ(δ₀)+λ^{2k}Q(δ₀,δ₀)`; constancy for all `k` is equivalent (for `λ∈(0,1)\{0}`) to `ℓ(δ₀)=0` and `Q(δ₀,δ₀)=0` (determinant `λ(λ−1)≠0`). Exact checks: report's transverse witness `ℓ=(1,−1),Q=0,δ₀=(1,1)` satisfies `ℓ(L^kδ₀)=0` for `k=0..11`; `ℓ=(1,0),δ₀=(1,1)` fails at `k=1`.
- **Sharp `(SI+)` defect criterion (`PROVED` in this scalar class).** Suppose at step `k` the coefficient functional is `c_{2,k}=c₂+E_k`.
  - If `sup_{B_r}|E_k| ≤ C' u_k^{-1}(1+\ln u_k)^{M_r}`, then the `(NF1′)` residual receives `E_k/u_k ≤ C' u_k^{-2}(1+\ln u_k)^{M_r}`, absorbed into `C_r`. Exact check: `E_k=C/u_k` gives extra `C/u²`.
  - If `E_k` is any nonzero constant at a fixed step `k` (for example report's `θ_k=2^{-k}` at any fixed `k`), then at fixed `k` along exact shooting `u_k→∞`, `|E_k/u_k| / [u_k^{-2}(1+\ln u_k)^M] = |E_k| u_k/(1+\ln u_k)^M→∞` for every `M<∞`. Exact interval check: `E_k=2^{-10}`, `M=32`, `u=10^{100}` → ratio `>2.18×10^{21}`.
  Thus the exact sharp weakening of `(SI+)` is **summable-in-`u_k` defect** `O(u_k^{-1}(1+\ln u_k)^{M_r})` (exact `c_{2,k}≡c₂` is the special case `E_k=0`); pointwise-vanishing in `k` alone (e.g. `2^{-k}`) is not sufficient for uniform `(NF1′)` across all shot histories. This refines report §2.3 without changing its verdict.

---

## 6. Scale/volume saturation and `(NF3)` slack (`PROVED` / `EXACT-CERTIFIED`)

- **Density vs extensive feedback (report toy).** With `U_*=8, η=1/100, r=1, B_eff=0.05, L=3`: density feedback `(B_eff+ηr)/U_*=0.0075` for all `V`; extensive feedback `(B_eff+Vηr)/U_*` passes for `V=1,8,64` (`0.0075,0.01625,0.08625 ≤ A_L/2≈0.20407`) and fails at `V=512` (`0.64625`); exact `V_max=(A_L U_*/2−B_eff)/(ηr)=158.2586…` (certified in `[158.25,158.27]`; `V=158` passes, `V=159` fails). Confirms report's 158.26 and the need for a localized density tail norm.
- **`(NF3)` slack** `r−ρr−C_ψ/U_*` at `r=2,C_ψ=1,U_*=10`: `9/10, 1/10, −1/10` for `ρ=1/2, 9/10, 1` respectively - positive for `ρ<1`, negative at `ρ=1` (saturation boundary).
- **Finite-torus/extensive caveat:** unchanged from report/240; no actual-Wilson volume dependence is claimed.

---

## 7. Minimal local lemma, blockers, and honest status

Synthesizing report/240/241/242/244 with the exact checks above, the minimal local lemma for `(L10-NF)` remains (all actual-Wilson clauses **`OPEN`**):
- **(LL1-local)** localized one-step order-`g⁴` Wick/kernel bounds with no `N_b` factor and no `N_b≤g^{-1/8}` gate, uniform in step/history/`L` (replaces unlocalized T3/T4 volume thresholds);
- **(LL2)** linear transport `‖𝓛^m‖≤C_ir L^{-αm}` with a single fixed adapted localized norm (uniform `ρ<1`, not merely spectral radius; report Jordan barrier);
- **(LL3)** `O(1/u)` generation `‖B_k‖≤C_T/u_k` and tail closure `(NF3)-(NF4)`;
- **(LL4)** scale lock `b_j=A_L` **plus** `(SI+)` full step-homogeneity `c_{2,k}≡c₂`, or its sharp summable defect `sup_{B_r}|c_{2,k}−c₂|≤C u_k^{-1}(1+\ln u_k)^{M_r}` (§5);
- **(L3)** independent coefficient matching `B_eff=c₂(R_*^G)≤B_L` (containment) or `=B_L` (two-sided normal form); not implied by structural bounds (report Theorem A; finite-jet obstruction rechecked);
- **transient clause** for literal original-coordinate pointwise `(E1)`: `c₂(R_k^G)=B` for all `k` along the Gaussian orbit (equivalently `ℓ,Q` vanish on the Krylov orbit in the diagonalizable scalar/multi-mode model), otherwise only `(NF1′)-(NF4)`/normal form/averaged `(E1_eff)` is available.

**Blockers/open:** no actual-Wilson `(LL1-local)`, `(LL2)` reading `R_F1`, `(LL3)` readings `R_CH2`/`R_B5P`, `(LL4)` `(SI+)`, `(L3)` `B_eff≤B_L`/`=B_L`, or transient-freedom proof is supplied here. Thresholds under the printed unlocalized route remain dominated by T3 (`~10^{420}` normalized) and T4 (`u_0≥4^{16}S^{64}`); T2 `M=32` root `10^{72.526}` and T5 `10^{70.896}` are confirmed but are proof/envelope thresholds, not claims about Wilson dynamics. The report correction changes only an auxiliary certificate (`h_min` 417→1467) and does not improve or worsen any actual-Wilson theorem.

---

## 8. Reproduce

```
cd [redacted]/yang-mills/the working archive
python3 -u checks.py > checks_output.txt
```
Output: **TOTAL: PASS=117 FAIL=0**. Sections: S1 constants; S2 barrier audit/erratum; S3 exact T1-T5/T4 thresholds; S4 exact second-order CFN invariant; S5 transient/orbit/`(SI+)`; S6 volume saturation/`(NF3)`; S7 inherited table audits; S8 summary.

**Red flags.** (i) Do not cite this report as proof of any 4D SU(2) Wilson estimate, literal L10, `(E1)`, `(L10-NF)`, `B_eff≤B_L`/`=B_L`, `(SI+)`, or mass gap. (ii) Do not propagate report's §6 numbers or `h_min=417`; use corrected `h_min≈1467` and report T2. (iii) Do not cite the scalar CFN model identities (`I₂`, `b`-correction) as Wilson computations; they are exact finite-dimensional/normal-form algebra only. (iv) All threshold decimals are certified intervals only for the normalized displayed constants (`C_r=C_F=1`, etc.); actual Smith/Balaban constants are unspecified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
