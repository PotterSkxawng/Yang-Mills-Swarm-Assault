# report - E2 Exploit-Bridge: Opening 30 (Literal L10 / E1 / L10-NF)

**Slot:** report · **Role:** E2 Exploit-Bridge · **Opening 30:** Literal L10 / E1 / L10-NF
**Target:** Theorem T with `(SI+)` step-homogeneity, CFN normal form, transient vs pointwise estimates, minimal local lemma `L_min`, and scale uniformity.
**Date:** 2026-12-23
**Files (all in `the working archive`):** `REPORT.md`; `cfn_bridge_checks.py` (pure Python 3 stdlib); `cfn_bridge_checks.log` (**92 PASS, 0 FAIL**); `consumer_map.csv` (15 nodes, 16 edges).
**Labels (strict):** `PROVED` = algebra/graph/arithmetic verified here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite/float/Decimal check, never 4D gauge evidence; `COUNTEREXAMPLE` = explicit model-class construction, not actual Wilson; `OPEN`; `RED FLAG`.

---

## 0. Bottom line

1. **Unconditional actual 4D SU(2) Wilson literal L10, `(E1)`, `(L10-NF)`, `(SI+)`, `B_eff≤B_L`/`=B_L`, `(L10-NF)` inputs and mass gap remain `OPEN`.** No a candidate result or Clay claim is made. Everything for actual Wilson below is `PROVED-CONDITIONAL` on explicitly listed hypotheses; toy maps are `COUNTEREXAMPLE`/`NUMERICAL` only.

2. **Bridge finding 1 - CFN/`L_min` must be stated under `(SI+)`, and `(SI+)` is necessary for CFN itself, not only for report Theorem T.** report cites Theorem T under `(SI)`; report later proved `(SI)` does not fix the order-`g²` functional `c_{2,k}` across steps (`θ_k` model). I transfer that model to the CFN normal form: at centered tails `δ=0`, the coordinate `v=u+a(0)/u` has no shift if normalized `a(0)=0`, so a fixed-coefficient CFN estimate forces the order-`1/u` coefficient to be the same at even and odd steps; the exact `θ_k` model gives `B_eff(k)=3/10` (even) vs `4/5` (odd), so **no fixed-`B` CFN in any fixed coordinate exists from `(SI)` alone** (`COUNTEREXAMPLE`, §2; exact fractions). Conversely, report's `L_min` clause (L1) already states **one** `c₂(R)=B_*+ℓ₀(R)+Q₀(R,R)` uniform in `k`, so `L_min` is the clean repaired formulation once `(SI+)` is named explicitly (`PROVED-CONDITIONAL`).

3. **Bridge finding 2 - sharp `(SI+)` weakening.** If `c_{2,k}(R)=c₂(R)+γ_k h(R)` with `sup_{B_r}|h|≤M_h` and `|γ_k|≤C/u_k`, the defect `γ_k h(R_k)/u_k` is `≤ C M_h/u_k²` and is absorbed into the `M=32` remainder by `C_r' = C_r + C M_h/(1+\log U_*)^{32}` (`PROVED` algebra; check G1-G2: `δC_r=8.74×10^{-60}` at `U_*=10^{30}`). If instead `γ_k=u_k^{-α}` with `α<1` (e.g. `u^{-1/2}`), or any nonzero `k`-functional independent of `u_k`, the residual ratio `γ_k u_k/(1+\log u_k)^{32}→∞` at fixed step and fixed `B` (`COUNTEREXAMPLE`/`PROVED`; checks F7, G3-G4). `O(1/u_k)` is the sharp asymptotic-homogeneity threshold; exact `c_{2,k}≡c₂` is forced when the functionals do not depend on `u_k` and CFN is required uniformly over shooted histories.

4. **Bridge finding 3 - explicit `L_min+` sufficiency and constants (`PROVED-CONDITIONAL`).** With `(L0) (SI+)`, `(L1)` one-step order-`g⁴`/`M=32` expansion at arbitrary tail, `(L2)` fixed-`F` contraction `Lip(F)≤ρ<1` with `O(1/u)` generation and domain `δ_0∈B_r`, and `(L3)` coefficient match `B_eff=c₂(R_*)=B_L` or `≤B_L`, CFN holds with the explicit cohomology `a(δ)=−Σ_{n≥0}[c₂(F^nδ)−B_eff]`, `C_a=(‖ℓ₀‖r+‖Q₀‖r²)/(1−ρ)`, `Lip(a)≤(‖ℓ₀‖+2‖Q₀‖r)/(1−ρ)`, and a fixed-`B_eff` remainder whose leading terms I display explicitly (§3). The exact equivalence `[uniform second-order estimate in v with B_L] ⇔ B_eff=B_L` survives the repair. The transient layer length is `k_*(u_0)=max(0,⌈[log(Lip(a)r u_0)−M log(1+log U_*)]/|\log ρ|⌉)` for `0<ρ<1` (handle `ρ=0` separately); check D verifies the sharp integer threshold.

5. **Bridge finding 4 - saturated counterexample gallery and tube pinch (§4).** (a) Exact transient model with `B_eff=B_L` exactly: `c_{2,k}=B_L−2^{1−k}` has distinct early values `B_L−2,B_L−1,B_L−1/2,B_L−1/4,…`, so literal fixed-`B` physical-coordinate `(E1)` fails for every `B` while CFN holds and the averaged sum is `≤4/h`; centered tails restore literal `(E1)`. (b) `θ_k` step-dependent model kills CFN from `(SI)` alone. (c) Slow `u^{-1/2}` step dependence defeats `(SI)`-weakenings. (d) **Tube pinch:** with `Q=0, ‖ℓ‖=1, B_eff=0`, `(NF3)&(NF4)` are feasible iff `R_1(U):=C_ψ/((1−ρ)U) ≤ R_2(U):=A_L U/2−C_r U^{-1}(1+\log U)^M`; at normalized `(L=3,C_ψ=1,ρ=1/2,C_r=1,M=32)` equality occurs at `log10 U_crit=29.837`, `r=2.910×10^{-30}`; below it the tube is empty, above it nonempty (`NUMERICAL` root + `PROVED` inequality). (e) Density vs extensive feedback: density `(NF4)` term is `V`-independent; extensive feedback has `V_max=158.26` and fails `V=512` (`COUNTEREXAMPLE` model class).

6. **Bridge finding 5 - transferable averaged coboundary lemma for adjacent openings (§5).** Under `L_min+`, for every `N` and every tube orbit,
   ```
   S_N := Σ_{k<N} (c₂(R_k)−B_eff)/u_k
        = a(δ_N)/u_{N−1} − a(δ_0)/u_0
          − Σ_{j=1}^{N−1} a(δ_j) β_j/(u_{j−1}u_j) − Σ_{k=0}^{N−1} η_k/u_k,
   |η_k|≤Lip(a)C_ψ/u_k,   hence  |S_N| ≤ C_avg/U_*,  C_avg := 3C_a + (2/A_L)Lip(a)C_ψ.
   ```
   This is `PROVED-CONDITIONAL` and **moves Opening 32's candidate weighted tower-sum target** (`Σ(c₂(R_k)−B_eff)/u_k`, e.g. natural `u^{-1}` drift weights) and supports Opening 29's averaged `B_eff=c₂(R_*)` identification; it does **not** give pointwise `(E1)`, `(L1)`, `(I1)/(I2)`, `E`, or mass gap. It is the exact averaged object report mentions, now with explicit constant and acyclic consumer placement (§7, `consumer_map.csv`).

7. **Bridge finding 6 - scale/volume budget (§6).** Even with `L_min+`, the effective `U_*` and `k_*` are thresholded by `C_r(L)` and volume. Using report's printed-route scaling `C_r(L)=L^{128}` (normalized), the T1 threshold jumps `log10 U_* = 66.0, 110.1, 170.0` at `L=3,13,101` (about `64\log_{10}L` leading growth; empirical slope 68.1), so there is **no all-`L` uniformity** under the unlocalized `N_b^6` route. Volume uniformity fails similarly under `T4` `u_0≥4^{16}S^{64}` (`log10 u_0=28.899,67.431,86.697` for `S=2,8,16`). Only localized `(LL1)` without `N_b` factors can make `L_min+` scale/volume-uniform; actual Wilson constants remain unspecified/OPEN.

8. **External comparator audit (verified from report, no new fetch, §8).** No external item in the report window discharges any `L_min+` clause or proves L10, `(SI+)`, CFN, `B_eff≤B_L`/`=B_L`, or mass gap. External conditional reductions cite different open seeds (`0.058`, `2/137`, `1/46`, `1/4097`, `1/48`, `1/69`, `1/450`); these are one-box/purity/seed thresholds, **not** the L10 two-loop tail coefficient. The an external public claim Oct/Nov packages, Alpöge-Sussman, Shoal, Goldstein-Guevara (3D abelian Higgs), Piazza-Shen (2D), Francescato (3D), rStation etc. are explicitly not 4D pure-YM weak-coupling gap proofs.

---

## 1. Exact setting, notation, and statement map

`G=SU(2)` fundamental, Wilson normalization `u_k=g_k^{-2}=β_W=4x`, block factor odd `L≥13` in Smith's actual application (`L=3` illustrative), recursion `u_{k+1}=u_k−β^B_{k+1}(g_0,…,g_k)` (`QUOTE` via report/240/242; locators `sec03.tex:105-119`). Constants (re-verified A1-A6):
```
c_G = 11/(3π²),  c_* = 17/(3π⁴),  γ₂ = c_*/c_G² = 51/121,
A_L = c_G log L,  B_L = c_* log L,  B_L/A_L = 17/(11π²)  (L-independent).
```
Numerically `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`.

**Three inequivalent target statements** (report split, retained):
- **(T1) forward containment `(L10-B)`:** `(NF1′)-(NF4)` with `B_eff≤B_L`; conclusion `u_N≥h−C_{h†}`.
- **(T2) two-sided normal-form window:** `(NF1′)-(NF4)` with `B_eff=B_L` in the normal-form coordinate `v=u+a(δ)/u`.
- **(T3) literal pointwise `(E1)` in original coordinate `u`:** `β^B_{k+1}=A_L+B_L/u_k+r_k`, `|r_k|≤C_*u_k^{-2}(1+\log u_k)^M` for all admitted histories; strictly stronger than T1/T2 and requires the transient clause.

**`(SI+)` (report repair; `PROVED` diagnosis, `OPEN` for actual Wilson).** `(SI)` fixes `G_k≡G`, `b_k≡b`, step-homogeneous `L`, but not the order-`g²` coefficient functional `c_{2,k}(R)`. `(SI+)` adds `c_{2,k}≡c₂` (equivalently step-homogeneity of the pure-background vertex `V` and covariance `C_A`, hence its linear/quadratic parts `ℓ_{0,k},Q_{0,k}`), or asymptotically `|c_{2,k}−c₂|≤C/u_k`.

**Important bridge point on report.** report cites report Theorem T under `(SI)` (pre-report final); read literally, its Theorem T invocation inherits the `θ_k` gap. However its §3 `L_min` clause (L1) explicitly posits a single `c₂(R):=B_*+ℓ₀(R)+Q₀(R,R)` uniform over steps `k`, and (L2) posits a single `F` (not `F_k`) with `Lip(F)≤ρ`, `‖Ψ_k‖≤C_ψ/u_k`. Thus `L_min` already has the repaired `(SI+)` content. **Action:** state `(SI+)` as clause `(L0)` of `L_min+` and carry it into all public prose; do not quote report's CFN under bare `(SI)`.

---

## 2. CFN under the `(SI+)` repair, necessity, and sharp weakening

### 2.1 Repaired Centered-Feedback Normal-Form theorem (`PROVED-CONDITIONAL`)

**Hypotheses (`L_min+`).** There are a Banach space `E`, `R_*∈E`, `r>0`, `U_*≥max(2,2A_L,U_0)` (with `U_0^2≥2C_a` and `v` inside `[u/2,3u/2]`), and constants `B_*,ρ,C_ψ,C_r`, bounded linear `ℓ₀`, bounded symmetric bilinear `Q₀` on `E`-balls such that:
- **(L0) step homogeneity / lock `(SI+)`:** one functional `c₂(R):=B_*+ℓ₀(R)+Q₀(R,R)` applies at every step; `b_k≡A_L`; the leading tail map is a fixed `F`.
- **(L1) one-step marginal expansion at arbitrary admitted tail:** for all admitted steps with `u_k≥U_*`, all histories and tori, and all `R_k=R_*+δ_k` with `δ_k∈B_r`,
  ```
  β^B_{k+1}=A_L+c₂(R_k)/u_k+r_k,      |r_k|≤C_r u_k^{-2}(1+\log u_k)^{M},  M=32.
  ```
- **(L2) contracting tail dynamics with `O(1/u)` generation:** `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)`, `δ_0=R_0−R_*∈B_r` fixed (domain correction of report), `F(0)=0`, `Lip(F)≤ρ<1` (or `≤ρ` after the report adapted norm), `sup_{B_r}‖Ψ_k‖≤C_ψ/u_k`, and closure `ρ r+C_ψ/U_*≤r`, `(NF4): (|B_eff|+‖ℓ‖r+‖Q‖r²)/U_* + C_r U_*^{-2}(1+\log U_*)^{M}≤A_L/2`.
- **(L3) coefficient match:** `B_eff:=c₂(R_*)=B_*+ℓ₀(R_*)+Q₀(R_*,R_*)` equals `B_L` (T2) or satisfies `B_eff≤B_L` (T1).

**Cohomology (`PROVED` algebra).** Put `c(δ):=c₂(R_*+δ)−B_eff=ℓ(δ)+Q(δ,δ)` and
```
a(δ) := −Σ_{n=0}^{∞} [ c(F^nδ) ].
```
Then `a(0)=0`, the series converges absolutely on `B_r`, and with `C_a:=(‖ℓ‖r+‖Q‖r²)/(1−ρ)`, `Lip(a)≤(‖ℓ‖+2‖Q‖r)/(1−ρ)`:
```
|a(δ)|≤C_a,    a(Fδ)−a(δ)=c(δ),    i.e. a(Fδ)−a(δ)=c₂(R_*+δ)−B_eff.
```
*Proof:* `|c(F^nδ)|≤(‖ℓ‖+‖Q‖r)r ρ^n`; telescoping gives the identity. Exact rational scalar check B1-B5 (`δ↦B_eff+ℓδ+Qδ²`, `Fδ=λδ`, closed form `a(δ)=−ℓδ/(1−λ)−Qδ²/(1−λ²)`, 50-term exact tail).

**Normal form (`PROVED-CONDITIONAL`).** Set `u_{k+1}=u_k−β^B_{k+1}`, `δ_k=R_k−R_*`, `a_k:=a(δ_k)`, `v_k:=u_k+a_k/u_k`. Then, using `δ_{k+1}=Fδ_k+Ψ_k(δ_k)` and `|a(δ_{k+1})−a(Fδ_k)|≤Lip(a)‖Ψ_k‖=:Lip(a)C_ψ/u_k=:E_1/u_k`,
```
v_{k+1}=v_k−A_L−B_eff/v_k+e_k,
e_k = (c(δ_k)+a_k+B_eff) β_{k+1}/(u_k u_{k+1}) + ε_k/u_{k+1} − B_eff a_k/(u_k² v_k) − r_k,   |ε_k|≤E_1/u_k.
```
For `u_k≥U_*` with `U_*²≥2C_a`, `U_*≥2A_L`, `U_*≥2`, one has `v_k∈[u_k/2,3u_k/2]`, `β_{k+1}≤2A_L`, `1/(u_k u_{k+1})≤(9/2)v_k^{-2}`, `(1+\log u_k)^{32}≤2^{32}(1+\log v_k)^{32}`, hence
```
|e_k| ≤ C v_k^{-2}(1+\log v_k)^{32},
C := (9/4)2^{32}C_r + 9A_L K + (9/2)Lip(a)C_ψ + (9/4)|B_eff|C_a,
K := |B_eff|+(‖ℓ‖+‖Q‖r)r+C_a.
```
(`PROVED` algebra; constant is explicit but not optimized. Check C1: numeric orbit `v²|e|/(1+\log v)^{32}=1.22×10^{-34}≤C=9.66×10^7`; the exact zero-forcing orbit gives `v²|e|≤6.6×10^{-35}`.) The coordinate map `(u,δ)↦(v,δ)` is near-identity bi-Lipschitz for `u≥U_*`.

**Transient layer (`PROVED`).** Write `δ_k=F^kδ_0+η_k`, `η_{k+1}=Fη_k+Ψ_k(δ_k)`; from `u_m≥u_k` for `m≤k` and `Lip(F)≤ρ<1`,
```
‖η_k‖ ≤ C_ψ/((1−ρ)u_k),
|a(δ_k)−a(F^kδ_0)| ≤ Lip(a)C_ψ/((1−ρ)u_k),
|a(F^kδ_0)| ≤ Lip(a)rρ^k.
```
So the initial-tail memory in `v` is bounded by `Lip(a)rρ^k/u_k`. For `0<ρ<1` and `M=32`, it is absorbed by the remainder once `k≥k_*(u_0)` with
```
k_*(u_0) := max(0, ⌈ [log(Lip(a)r u_0) − M log(1+\log U_*)] / |\log ρ| ⌉)
```
(use `Lip(a)r‖δ_0‖` instead of `Lip(a)r` if `‖δ_0‖<r`; sufficient since `u_k≤u_0` and `u_k≥U_*`). For `ρ=0` the transient is exactly removed after one step (`k_*=1` if not already absorbable; `0` if absorbable at `k=0`). Check D2/D3 confirm integer sharpness (`k_*=14` in tested `M=4` regime; `k_*=6` exact `M=0,u_0=200,Lip(a)r=0.2`). After the boundary layer `k_*` the normal form is centered-feedback; the layer is genuinely present for non-centered data (§4.1) and is why `L_min+` concludes in `v`, not raw `u`.

**Criterion equivalence (`PROVED-CONDITIONAL`).** Under `L_min+`, along exact-shooting histories with fixed early step `k` and depth `N→∞`, `u_k→∞` and hence `v_k→∞`. If a uniform second-order estimate with fixed `B` holds in `v`: `v_{k+1}=v_k−A_L−B/v_k+O(v_k^{-2}(1+\log v_k)^{32})`, subtracting from CFN gives `(B_eff−B)/v_k=O(v_k^{-2}(1+\log v_k)^{32})`, so `B_eff=B`; conversely `B=B_eff` gives CFN with `M=32`. Thus
```
[uniform second-order one-step estimate in v with B_L]  ⇔  B_eff = B_L.       (2.6-repaired)
```
For initial tail on the attracting profile `δ_0=0` and `B_eff=B_L`, `|a(δ_k)|=O(1/u_k)` gives `v_k=u_k+O(u_k^{-2})`, so physical `u` obeys the same estimate with `B_L`; for pure-Wilson `R_0=0`, literal all-step original-coordinate `(E1)` with fixed `B` holds iff `c₂(R_*−F^kR_*)≡B` for every `k` (equivalently the Gaussian-orbit transient feedback vanishes; with `B=B_L` this forces `B_eff=B_L` and centering). `OPEN` for actual Wilson.

### 2.2 Necessity of `(SI+)` for CFN: `θ_k` model (`COUNTEREXAMPLE`, exact)

report's local Gaussian model `M(θ_k,N,s)` (`\Z^4`, independent Gaussian `φ_x`, site variables `a_x,b_x`, `r_x=1+(θ_k+NR)a_x+b_{x+e}`, `t_x=s a_x b_{x+e}`, `W=gΣrφ+g²Σtφ²`) has exact Gaussian integral giving `c_{2,k}(R)=θ_k+NR+s`. Choose `N=1/4`, `s=1/20`, `R_*=1`, `r=2`, `Fδ=q_tδ` with `q_t=1/2`, and `θ_k=0` (even), `θ_k=1/2` (odd). Then (checks F1-F5):
```
B_eff(k)=c_{2,k}(R_*)=3/10 (even),  4/5 (odd),  |B_eff(even)−B_eff(odd)|=1/2.
```
All structural bounds are uniform (`max|θ_k+NR|=5/4<10/e=3.679`, `|r_x|≤73/64<10`; `(O4a),(O4b+)[a=6],(O4c),(LOC2)`, `G_k≡G`, `b_k≡A_L`, `L=q_t` all k-independent). Yet **no fixed `B` and fixed bounded coordinate `a(δ)` (normalized `a(0)=0`) can give CFN at all steps**: at `δ=0`, `v_k=u_k`; the exact expansion is `β_{k+1}=A_L+c_{2,k}(R_*)/u_k` (no remainder) while fixed-`B` CFN would require `β_{k+1}=A_L+B/u_k+O(u_k^{-2}(1+\log u_k)^{32})`. Along exact shooting with `u_k→∞` at any fixed step of either parity, `|c_{2,k}(R_*)−B|/u_k` divided by `u_k^{-2}(1+\log u_k)^{32}` equals `|B_eff(k)−B|u_k/(1+\log u_k)^{32}`, which diverges for any fixed `M` (for `M=32`, at `u=10^{100}` the `1/4` best-case deviation gives `10^{23.7}`; F6). Hence `(SI+)` is load-bearing for CFN/`L_min+`, not merely for report's algebra.

### 2.3 Sharp weakening of `(SI+)` (`PROVED` algebra + `COUNTEREXAMPLE`)

Suppose the exact per-step functional is `c_{2,k}(R)=c₂(R)+γ_k h(R)` with `sup_{B_r}|h|=:M_h<∞`.
- If `|γ_k|≤C/u_k` for `u_k≥U_*`, then the extra defect in `β` is `|γ_k h(R_k)|/u_k ≤ C M_h/u_k²`. Absorb into the `M=32` remainder by replacing `C_r` with
  ```
  C_r' = C_r + C M_h/(1+\log U_*)^{32},
  ```
  because `C M_h/u_k² ≤ [C M_h/(1+\log U_*)^{32}] u_k^{-2}(1+\log u_k)^{32}`. The single `c₂` and `B_eff=c₂(R_*)` are retained; CFN holds with `C_r'` (with `δC_r=8.74×10^{-60}` at `U_*=10^{30}`, `C=M_h=1`, G1-G2). This realizes report's parenthetical asymptotic-homogeneity clause exactly.
- If `γ_k=u_k^{-α}` with `0≤α<1` (e.g. `γ_k=u_k^{-1/2}`, or `γ_k=2^{-k}` independent of `u_k`), the defect ratio is `u_k^{1−α}/(1+\log u_k)^{32}→∞` (for `α=1/2`: `log10` ratios `−25.7, 14.7, 59.1` at `u=10^{100,200,300}`, G3; for `γ_k=2^{-10}` at fixed `k=10` and `u=10^{120}`: `10^{38.8}`, F7). No fixed-`B`, fixed-coordinate CFN can hold.
- If `γ_k=u_k^{-α}` with `α≥1`, the ratio tends to `0` (absorbed; G4). Thus `O(1/u_k)` is the exact critical rate within power-law families. For functionals independent of `u_k` (as in the abstract `M(θ,N,s)` class), fixed-`k` shooting makes `u_k→∞`, so any nonzero `γ_k` fails; exact step homogeneity is then forced.

---

## 3. `L_min+`: minimal local lemma, constants, and downstream consumer meaning

> **`L_min+` (`PROVED-CONDITIONAL`; `OPEN` for actual Wilson).** On the actual straight-path SU(2) Wilson block step there exist a real Banach tail chart `(E,‖·‖)`, reference `R_*`, constants `r>0`, `U_*`, `ρ∈[0,1)`, `C_ψ,C_r,C_ℓ,C_Q<∞`, a fixed linear `F` with `Lip(F)≤ρ`, bounded `ℓ: E→R`, bounded symmetric bilinear `Q:E×E→R`, such that `(L0)-(L2)` and `(L3)` hold uniformly in depth `N`, step `k`, torus, and history, with `δ_0=R_0−R_*∈B_r`. For `(L3)=`: `B_eff=B_L` gives CFN in `v`, the T2 two-sided normal-form window, and physical-coordinate `(E1)` when centered; for `(L3)≤`: `B_eff≤B_L` gives T1 forward containment. For T3 (literal physical-coordinate pointwise `(E1)`): add `(T)` `B_eff=B_L` and `c₂(R_*−F^kR_*)≡B_L` for all `k≥0`.

**Minimality (existing plus this bridge).**
- Without `(L0)/(SI+)`: `θ_k` model satisfies `(L1)` with `k`-dependent `c_{2,k}` and all structural bounds but no fixed CFN (`COUNTEREXAMPLE`, §2.2). So `(L0)` is necessary; in report's notation `(L1)` already bundles it, but naming `(SI+)` avoids the pre-report gap.
- Without `(L1)`'s order: Smith's displayed `O(u^{-1}(1+\tfrac12\log u)^{20})` cannot even define the `u^{-2}(1+\log u)^{32}` remainder; ratio `10^{141.3}` (`M=0`) or `10^{65.6}` (`M=32`) at `u=10^{100}` (report, report erratum prose `2^{1−k}`, `4/h`).
- Without `(L2)`: report Theorem A2 exact local Gaussian models with `q_t≥1` satisfy structural/`LOC2` bounds and fail contraction; `q=0` feedback gives `O(u^{-1})` history dependence; report Jordan-tail `L_M=λI+N_M` shows spectral radius `<1` is insufficient-uniform fixed-Banach contraction `‖L‖≤ρ<1` or `(NF-sum)` is required.
- Without `(L3)`: report Theorem A1 `M(θ,N,s)` has free `B_eff` with all structural bounds; `B_eff=B_L+1` exits, `=B_L` pins, `<B_L` drifts upward. `B_eff−B_L` is scheme-invariant under admissible `u`-reparametrizations (`PROVED` algebra, report §5.2); `(SM)` two-loop scheme matching reduces `(L3)=` to a bounded perturbative computation, not proved here (`OPEN`).
- Without `(T)`: saturated `B_eff=B_L` model §4.1 defeats literal physical-coordinate fixed-`B` `(E1)` for every `B`; centered initial tail restores it.

**Clause status for actual Wilson (all `OPEN`):**
| Clause | Existing conditional source | Open root |
|---|---|---|
| `(L0) (SI+)` | report repair; L_min (L1) already single `c₂` | not printed; step homogeneity |
| `(L1)` order-`g⁴` / `M=32` expansion | `(ORL)` order-raising report §5.1; `(O4a),(O4b+),(O4c)` + `LOC2*` | localized `(LL1)` without `N_b^6`/`N_b≤g^{-1/8}`; print readings |
| `(L2)` tail contraction/generation | report `(F1-lin)`, `(CH2)`, adapted norm report S1 | `(F1-lin)`,`(CH2)` readings, `L`-uniform constants; do not use `(F2)` (unused) |
| `(L3)` `B_eff≤B_L`/`=B_L` | scheme invariance, `(SM)` route | independent coefficient input; no structural implication (report A1/A2) |
| `(T)` transient centering | report Prop. 4.2 | actual Gaussian-orbit feedback vanishing `OPEN`; `B_eff=B_L` alone insufficient |

**What `L_min+` adds beyond report/240/242/244.** It fuses report's `(SI+)` repair into the CFN theorem and `L_min`; gives the explicit residual decomposition and constant `C`; records the sharp `O(1/u_k)` weakening threshold and the `θ_k` counterexample transferred to CFN; and (with §5/§6) provides the averaged transfer lemma, tube existence criterion, and consumer map. It does not prove any actual-Wilson clause.

---

## 4. Transient vs pointwise and saturated counterexample gallery

All models below are finite-dimensional/scalar `COUNTEREXAMPLE`s in stated model classes; none is 4D SU(2) Wilson.

### 4.1 Exact saturated transient model with `B_eff=B_L` exactly (`COUNTEREXAMPLE` + `PROVED`)

Take `R_{k+1}=λR_k+G`, `R_0=0`; `β_{k+1}=A_L+(B_0+ηR_k)/u_k`, `u_{k+1}=u_k−β_{k+1}`; `λ=1/2,G=1,η=1`, so `R_*=2`, `R_k=2(1−2^{-k})`, `B_eff=B_0+2`. Choose `B_0:=B_L−2` so `B_eff=B_L` exactly. Then `δ_k=R_k−R_*=−2^{1−k}`, `c₂(δ)=B_eff+δ`, and
```
c_{2,k}=B_L−2^{1−k}:  B_L−2, B_L−1, B_L−1/2, B_L−1/4, B_L−1/8, B_L−1/16, …   (E1-E2 exact).
```
- For every fixed candidate `B`, some early `k` has `|c_{2,k}−B|≥1/2` (min-max over `k=0,1`; E5 exact). At any fixed step with `c_{2,k}≠B`, original-coordinate residual divided by `u_k^{-2}(1+\log u_k)^{32}` equals `(c_{2,k}−B)u_k/(1+\log u_k)^{32}→∞` (E6: at `u=10^{20,40,60,100}` log10 ratios `−33.2,−22.7,−8.3,+24.7` for `k=0,B=B_L`). Hence **literal `(E1)` fails for every `B` even though `B_eff=B_L` exactly**.
- Averaged sum: `Σ_{k<N}|c_{2,k}−B_L|/u_k ≤ (1/h)Σ_{k≥0}2^{1−k}=4/h`; finite partial absolute sum exact `15/4` (E3-E4). Numerical orbit with `u_0=1000`, `40` steps: `Σ|c_{2,k}−B_L|/u_k=0.00400163≤4/min u_k=0.00406638` (E8).
- Centered orbit `R_0=R_*=2` (`δ_0=0`): `c_{2,k}=B_L` for all `k`; physical `(E1)` with `B=B_L,M=0` holds identically (E7).
- Normal form: `a(δ)=−2δ`; `v_k=u_k+a(δ_k)/u_k`; residual is `O(u_k^{-2})`; numerically `max v_k²|e_k|=0.8158` over 100 steps (E10), order-one and consistent in size with the leading `(2B_L−δ_0)β/u_k²≈0.87` term of the decomposition in §2.1 (not an exact asymptotic equality at finite `u_0`).
- Erratum retained from report/242: `|c_{2,k}−B_eff|=2^{1−k}`, `Σ≤4/h` (not `2^{-k}`, `2/h`).

### 4.2 `θ_k` step-dependent model (`COUNTEREXAMPLE`, §2.2)
Defeats fixed-`B` CFN from `(SI)` alone (`B_eff` 3/10 vs 4/5); details and checks F1-F6. Also convergent `θ_k=2^{-k}` fails at fixed `k` for any fixed `B` (`10^{38.8}` ratio at `k=10,u=10^{120}`, F7).

### 4.3 Slow `u`-dependent step deviation (`COUNTEREXAMPLE`/`PROVED`, §2.3)
`γ(u)=u^{-1/2}` diverges (`log10` ratios `−25.7,14.7,59.1`, G3); `γ(u)=u^{-1},u^{-3/2}` absorbed (G4). Confirms critical `O(1/u_k)` boundary.

### 4.4 Tube-pinch saturation (`NUMERICAL` root + `PROVED` criterion)

With `Q=0` and `L_ℓ:=‖ℓ‖>0`, `(NF3)` is `r≥R_1(U):=C_ψ/((1−ρ)U)` and `(NF4)` is `r≤R_2(U)` where
```
R_2(U) := (U/L_ℓ)[ A_L/2 − |B_eff|/U − C_r U^{-2}(1+\log U)^M ].
```
A nonempty tube exists iff `R_1(U)≤R_2(U)`. At normalized `L_ℓ=1`, `B_eff=0`, `L=3` (`A_L=0.4081465573`), `C_ψ=1`, `ρ=1/2`, `C_r=1`, `M=32`, this is
```
C_ψ/((1−ρ)U) + C_r U^{-1}(1+\log U)^M ≤ A_L U/2;
```
equality occurs at `log10 U_crit=29.837` with `r_*=R_1=R_2=2.910×10^{-30}` (relative residual `7.9×10^{-15}`, H8); at `U_crit/1.01` the gap is negative (infeasible), at `1.01U_crit` positive (feasible), H9. (If `L_ℓ=0` there is no `r` upper bound; feasibility is just the T1-type condition `|B_eff|/U+C_rU^{-2}(1+\log U)^M≤A_L/2`.) This is the saturated boundary of the `L_min+` tube: the `M=32` remainder and `O(1/u)` generation force astronomically large `U_*` and pinching radius; it is a proof-envelope boundary, not a Wilson dynamical statement.

### 4.5 Volume density vs extensive feedback (`COUNTEREXAMPLE` model class)

Density feedback `c₂(δ)=B_eff+(1/V)Σ_x ηδ_x` has `(NF4)` term `(0.05+0.01·1)/8=0.0075` for every `V=1,8,64,512` (H10). Extensive feedback `B_eff+Σ_x ηδ_x` requires `(|B_0|+Vηr)/U_*≤A_L/2`; at `U_*=8,η=0.01,r=1,B_0=0.05,L=3`, `V_max=158.26` (H11), passes `V=64` (`0.086<0.204`) and fails `V=512` (`0.646>0.204`, H12). Any volume-uniform `L_min+` must use the localized density/sup norm (as in `(LOC2*)`/`(O4c)`), not total-action/extensive norms.

---

## 5. Transferable lemma: averaged coboundary bound (`PROVED-CONDITIONAL`)

**Lemma (Averaged CFN coboundary).** Assume `(L0)-(L2)` of `L_min+`, a tube orbit `δ_k=R_k−R_*∈B_r`, `u_k≥U_*`, `u_{k+1}=u_k−β_{k+1}` with `β_{k+1}∈[A_L/2,3A_L/2]` along the tube (e.g. from `(NF4)`), and `a` as in §2.1. Define `η_k:=a(δ_{k+1})−a(Fδ_k)`, so `|η_k|≤Lip(a)C_ψ/u_k`. Then for every `N≥1`:
```
S_N := Σ_{k=0}^{N−1} (c₂(R_k)−B_eff)/u_k
     = a(δ_N)/u_{N−1} − a(δ_0)/u_0
       − Σ_{j=1}^{N−1} a(δ_j) (u_{j−1}−u_j)/(u_{j−1}u_j)
       − Σ_{k=0}^{N−1} η_k/u_k,
```
and consequently
```
|S_N| ≤ C_avg/U_*,    C_avg := 3C_a + (2/A_L)Lip(a)C_ψ.
```
**Proof (`PROVED` algebra).** `c₂(R_k)−B_eff=c(δ_k)=a(Fδ_k)−a(δ_k)=[a(δ_{k+1})−a(δ_k)]−η_k`. Summing with weight `1/u_k` and applying summation by parts to the first sum:
`Σ_{k=0}^{N−1}(a_{k+1}−a_k)/u_k = a_N/u_{N−1}−a_0/u_0+Σ_{j=1}^{N−1}a_j(1/u_{j−1}−1/u_j)`, and `1/u_{j−1}−1/u_j=−(u_{j−1}−u_j)/(u_{j−1}u_j)=−β_j/(u_{j−1}u_j)`. The boundary terms and interior sum are each bounded by `C_a/U_*` (interior: `C_a Σ_{j=1}^{N−1}β_j/(u_{j−1}u_j)=C_a(1/u_{N−1}−1/u_0)≤C_a/U_*`). For the forcing sum, `Σ_{k=0}^{N−1}1/u_k² ≤ (2/A_L)Σβ_{k+1}/(u_k u_{k+1})=(2/A_L)(1/u_0−1/u_N)≤2/(A_L U_*)` using `β_{k+1}≥A_L/2`. Sum gives `C_avg/U_*`. ∎

**Checks.** Exact toy model E8: `S_N=0.00400163≤4/min u_k`; sharp toy bound `4/h` is attained in the geometric model (E3-E4). In the scalar quadratic cohomology exact identities B1-B4 verify the ingredients.

**Downstream movement (explicit).**
- **Opening 29 (`C2_UNIFORM` / `c₂∞=B_eff`):** provides the depth-uniform averaged control of `c₂(R_k)−B_eff` with explicit `C_avg/U_*` once `(L0)-(L2)` holds; complements the pointwise attractor `B_eff=c₂(R_*)=c₂^loc((I−M_0)^{-1}R_G)` identification. It does **not** evaluate `B_eff` or prove `B_eff≤B_L`.
- **Opening 32 (weighted `(I1')_varpi` / sequential martingale):** candidate transferable lemma for any weighted tower sum `Σ_{k<N} w_k(c₂(R_k)−B_eff)/u_k` with `w_k=O(1)` (the natural `u^{-1}` drift weight): the transient cancels telescopically and only `O(C_avg/U_*)` boundary terms remain. This moves the **weighted tower-sum sub-target** from “no transferable estimate” to `PROVED-CONDITIONAL` on `L_min+`; it does **not** prove `(I1')`, the density floor, `d_C≤5` subtraction, or channel power `σ`.
- **Opening 31 / 33 / 34 and UV/mass-gap chain:** no implication. The lemma does not touch `SHOOT`, `UV_TRANSFER`, `MASS_GAP_SEED_E`, `VOLUME_P0`, `(I1)/(I2)`, `(CB0)`, or mass gap; it does not replace pointwise `(E1)`.

---

## 6. Scale and volume uniformity budget

The `L_min+` constants are uniform in depth `N`, step `k`, torus, and history *once fixed*, but their numerical sizes and existence thresholds depend strongly on `L`, volume, and `M=32`. From report (re-verified in checks H):

| Threshold | Meaning | Value/growth |
|---|---|---|
| `T1` | pointwise `C_r U^{-2}(1+\log U)^M=A_L/4` | `log10 U_*` = 30.032 (`L=3,M=32`), 29.793 (`L=13`); M=0: 0.496/0.312 (H2-H3) |
| `T2` | accumulated barrier `S(h)=1/4` | `log10 h≈72.53` (`L=13,M=32`, report) |
| `T3` | printed-route gate `N_b≤g^{-1/8}` | `log10 u≈420.38` (`L=13,c_ℓ=32`); scales `L^{128}c_ℓ^{64}\log^{64}` |
| `T4` | actual torus `u_0≥4^{16}S^{64}` | `log10 u_0=28.899,67.431,86.697` for `S=2,8,16` (H7) |
| `T5` | transient visibility `|Δ_0|=1,M=32` | `log10 u≈70.90` (report) |

**New budget check under T3 scaling (H4-H6).** Set the normalized unlocalized constant `C_r(L)=L^{128}` (capturing the dominant `L^{128}` of `T3`; `c_ℓ` factors only worsen it). Solving the T1-type equation `C_r(L)U^{-2}(1+\log U)^{32}=A_L/4` gives
```
L=3:   log10 U_* = 66.0,   L=13: 110.1,   L=101: 170.0;
log10 U_* − 64 log10 L varies only slowly; empirical slope (170.0−66.0)/(log10 101−log10 3)=68.1.
```
Asymptotically `ln U_* = 64 ln L + O(\log\log L)` (since `2 ln U_*≈32 ln\ln U_*+\ln(4C_r/A_L)` and `\ln C_r=128\ln L`). Hence no `L`-uniform numerical threshold can be claimed under the printed `N_b^6` route; the proof-envelope `U_*` is `L`-dependent and grows like `L^{64}`. Similarly `T4` gives explicit volume nonuniformity at fixed `u_0`: `u_0≥4^{16}S^{64}` means allowed side `S_max=(u_0/4^{16})^{1/64}`; at `u_0=10^{40}` this is only `S_max=10^{(40-9.633)/64}=10^{0.474}=2.98` (and fails at fixed `S` as `S` grows). The only escape is localized `(LL1)` without `N_b` factors.

**Volume/norm.** Density feedback keeps `(NF4)` `V`-uniform; extensive feedback fails above `V_max=158.26` at toy parameters (H10-H12). A total-action-only formulation has a volume barrier; the localized density norm of `(LOC2*)` is required. This is the same volume/norm point recorded in report, now connected explicitly to `L_min+` `(L2)` constant `r` and `(NF3)-(NF4)`.

**Honest uniformity statement.** For fixed finite `L`, `S`, `U_*` data, the abstract `(NF)`/CFN theorem is uniform in `N,k,history,torus`; it is **not** numerically uniform over unbounded `L`, `S`, or below the `M=32` thresholds without localized `(LL1)` and `L`-uniform constants. Actual Wilson `C_r,C_F,c_ℓ` remain unspecified/OPEN.

---

## 7. Consumer chain, adjacent openings, and what downstream target moves

`consumer_map.csv` records 15 nodes/16 edges; checks I1-I6 confirm acyclic topological order, no path from `T1/T2/T3` to `SHOOT`, `UV_TRANSFER`, `MASS_GAP_SEED_E`, or `VOLUME_P0`, and the required ancestry (`SI_PLUS`, `L1_ORL`, `L2_TAIL`, `L3_COEFF` → `LMIN` → `CFN`; `T3_E1` consumes `T2_WINDOW` + `TRANSIENT` and feeds no L10 target; `AVG_COBOUND` exists as a transferable side node).

| Adjacent opening / consumer | Exact relation | What this bridge moves / does not move |
|---|---|---|
| **Opening 28** (O4c/LOC2, complex-B holomorphy, 23-pairing) | Upstream of `L1_ORL`: supplies `(O4c)`/`(LOC2*)` localization, 23-pairing `F₂`, order-`g⁴` `(ORL)` route | `L1_ORL` consumes Opening 28 when it lands; L10/CFN adds no new O4c proof. Does not move O4c itself. |
| **Opening 29** (`c₂∞=B_L`, history, tail attractor) | `OPEN_29_ATTRACTOR → L3_COEFF` (`B_eff=c₂(R_*)` identification); CFN + coboundary lemma give averaged history control | Moves the **averaged coefficient/attractor sub-target** (`Σ(c₂(R_k)−B_eff)/u_k=O(1/U_*)`); does not identify `B_eff` or prove equality/inequality. |
| **Opening 30** (this opening; literal L10/E1/L10-NF) | `LMIN → CFN → T1_CONTAIN` (`B_eff≤B_L`) / `T2_WINDOW` (`B_eff=B_L`); `T3_E1` needs `TRANSIENT` | Moves **T1 forward containment** and **T2 two-sided normal-form window** to a clean conditional theorem under `L_min+`; T3 remains strictly stronger and transient-obstructed (`OPEN`). |
| **Opening 31** (`p=0/p<4` dilation defect, endpoint saturation) | Independent root `VOLUME_P0`; no edge to/from L10/CFN in the audited chain | Does **not** move `(R_p)/(CB0)` or volume-bypass; keep item separate (report §6). |
| **Opening 32** (R10 weighted `(I1')_varpi`) | Candidate edge `AVG_COBOUND → OPEN_32_WEIGHTED_SUM` only | Moves a **weighted tower-sum sub-target** conditionally via §5; does not move full `(I1')`, density floor, `d_C≤5` subtraction, or channel power. |
| **Opening 33** (`I1/I2` OPE, Ward/F3 reconstruction) | No edge; orthogonal open inputs | No move toward `(I1)/(I2)` or scalar reconstruction. |
| **Opening 34** (UV-OS transfer, Balaban print locks) | `SHOOT` and `UV_TRANSFER` are independent roots; `LMIN` consumes print readings conditionally | Does not discharge `(B1)-(B3)`, `(B5′)`, `(F1-lin)`, `(CH2)`, `(LOC2*)`, `(A1)-(A3)`; UV transfer/`E` unchanged. |
| **Opening 39** (existence package/Lean/statement fidelity) | `L_min+` `(L0)-(L3),(T)` is a precise formalization/statement target | Recommend public/Lean statement use `(SI+)`, `L_min+`, `PROVED-CONDITIONAL` labels and separate T1/T2/T3; no Lean build here. |
| **Mass gap / `E` / `p=0`** | Independent roots; no L10 ancestry (report DAG and checks I2-I3) | Not moved; no a candidate result/Clay claim. |

**Public wording recommendation.** Replace any unqualified “literal `(E1)` follows from Theorem T” with: “Under `L_min+` - local one-step order-`g⁴` expansion `(L1)`, contracting tail dynamics with `O(1/u)` generation `(L2)`, `(SI+)` step homogeneity `(L0)`, and coefficient match `(L3)` - CFN gives (T1) forward containment if `B_eff≤B_L`, (T2) the two-sided two-loop normal-form window in `v` if `B_eff=B_L`; literal physical-coordinate pointwise `(E1)` additionally needs transient centering `c₂(R_*−F^kR_*)≡B_L`. The averaged coboundary bound is uniform in depth with explicit `C_avg/U_*`; all actual-Wilson clauses remain OPEN.”

---

## 8. External comparator audit (verified from report survey; no new fetch)

All external items below were verified in `the working archive` (snapshot 2026-12-23 04:20Z); checks J1 verify the key phrases are present. No external result is used as a proof input; unlicensed sources are cited only, no files copied.

| External source (credit/licence) | Verified status | Bearing on Opening 30 / `L_min+` |
|---|---|---|
| **Shoal** `shoal/yang-mills-mass-gap`, issues #8, #11; <https://shoal.club/shoal/yang-mills-mass-gap> | Open verification project, not a proof; #8 V-2 isolated rerun modes; #11 V-5 Alpöge build 12,589 modules ~9h54m, standard axioms, SU(2), one observable, subsequential, no mass gap | Verification/statement-fidelity protocol only; no L10, `(SI+)`, `B_eff` input |
| **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`, 9,477 Lean files) | Wightman QFT from Wilson lattice; no unique infinite-volume limit, no mass gap (README/committee; KITP statements 3-4 not endorsement); free-field control `humanise` PR #339 | Existence statement architecture only; **no L10 second-order step / CFN / `B_eff`** |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (license **None**; cite only, do not copy) | 12,591 Lean files; SU(2) only, subsequential, one renormalized Lagrangian density observable, OS axioms, no mass gap; Shoal #11 full build; authors say not satisfactorily vetted | Existence comparison only; no gap/L10 input |
| **arhancanli/yang-mills-mass-gap** (license None; cite only) | WIP conditional reduction relative to an external public claim Nov 15; threshold **0.058**; Lean step-a threshold **1/46**; small box `2×4³` SU(2) up to `b≤0.91`; "mass gap NOT proved"; internal AI referees only | Seed/one-box linear-condition reduction; **not** the L10 two-loop tail functional; no `(SI+)`, CFN, or actual-Wilson `B_eff`; candidate cross-check only |
| **da Silva Jr** Zenodo `25508176` (MIT); **SYLforge** spectral-tests; **Rémondière** `24287758` v1.3.2 (CC-BY-4.0); **George** `23227070` (CC-BY-4.0); **Maloney** `24628312` (CC-BY-4.0) | Lean 4 reduction to seed `D_ret(L)=2logZ(L×(2L)^3)−logZ((2L)^4)≤0.058` for some even `L≥256`; seed OPEN; 10,172 modules built; SYLforge says 4D gap remains open. George purity bootstrap `1/4096`→gap `log2/n`; Maloney SU(3) `1/48`; Rémondière doubling criterion | One-box/purity seed thresholds, not `L_min+`; no localized `(L1)`/CFN input; orthogonal open seeds |
| **Smith** Zenodo `24094979` (CC-BY-4.0; updated 2026-12-04; Lean companion 132 tracked results; unrefereed) | Conditional gap on Hypothesis 10.16; sufficient one-box defect `D_N(h;ℓ_0)≤2/137` OPEN | Conditional sibling; does not prove L10/`(SI+)`/CFN or `B_eff`; useful only as statement/shape comparator |
| **rStation** papers #2/#4/#10/#11/#20 (AI-generated, unrefereed, no explicit licence; cite URLs only) | Claimed 4D SU(2) LSI/Bakry-Émery `β_W<1/8` (#2) and `<9/56≈0.161` (#11), total purity `1−Q≤1/69` (#4), Dobrushin `β<1/9` (#10), all fixed-spacing/strong coupling + purity certificates | Strong-coupling/LSI/purity constants only; not weak-coupling L10, no L_min clause; unverified external claims |
| **Goldstein-Guevara** 3D abelian Higgs / scalar QED3, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); `balaban-lean` (Apache-2.0) | 3D abelian Higgs, Lean full no hypotheses; not pure 4D YM | Lower-dimensional constructive-RG/Lean template; **not** a 4D pure-YM proof or L10 input |
| **Piazza-Shen** arXiv:2610.35286 (2D SU(N) LSI all couplings); **Francescato** Hexagon `2612.00919v3`/`2612.03348v2` (3D SU(2), unrefereed, arithmetic hypotheses); **Misumi** arXiv:2612.00849 (`R²×T²` flux); **Nissim** 2510.22788; **Grover** 2611.07400 | 2D/3D/twisted-tube/large-N/purity-bootstrap results, none 4D weak-coupling R⁴ | Method templates only; no L10/`L_min+` discharge |
| **Balaban 1982/1984-88**; **an external public claim Nov packages / informal 15 Nov**; **v4 six-author** `10.20944/preprints202611.1282.v4`; **One Cube** Hexagon `2610.00341v7`; **Yi Yu** Zenodo `25530047` (no licence) | Balaban sources for `(B1)-(B3)` printed inputs (not print-verified here); an external public claim/One Cube/v4 have no gap or open one-box estimates; Yi Yu certified 4D SU(3) plaquette bounds at `β=6`, no continuum/gap | Only Balaban points toward `(B1)-(B3)`; no closure of any `L_min+` clause; `B_eff` uncomputed |

**Comparator verdict (`PROVED` from report facts; `OPEN` for any claim they close L10).** All conditional thresholds `0.058`, `2/137`, `1/46`, `1/4097`, `1/48`, `1/69`, `1/450`, `1/4096`, `0.91` concern one-box/purity/seed quantities or finite-volume plaquettes-not the L10 two-loop tail functional `c₂(R)`, `B_eff≤B_L`/`=B_L`, or `(SI+)`. No external source in the report window supplies an actual-Wilson input to `L_min+`. Credit and licence lines above must accompany any public citation; unlicensed repos (Alpöge-Sussman, arhancanli, rStation, Yi Yu) are cite-only and no files were copied.

---

## 9. Reproducibility, verdict card, and limits

**Run (from `[redacted]/yang-mills/the working archive`):**
```
python3 cfn_bridge_checks.py > cfn_bridge_checks.log
```
Result in `cfn_bridge_checks.log`: **SUMMARY PASS=92 FAIL=0**, exit 0, pure Python 3 stdlib (`fractions`, `math`, `decimal`, `pathlib`). Sections: A constants/normalization; B exact rational cohomology; C CFN residual bound; D transient layer `k_*`; E saturated `B_eff=B_L` transient model + averaged bound + normal-form residual; F `θ_k` counterexample to CFN from `(SI)` alone; G sharp `(SI+)` `O(1/u_k)` weakening; H scale/volume thresholds, tube pinch, density vs extensive feedback; I consumer DAG acyclicity/ancestry + writes `consumer_map.csv`; J verification of report comparator phrases (read-only).

**Verdict card.**
- **`PROVED` (algebra/graph/arithmetic):** exact cohomology identity/constants; explicit CFN residual decomposition and `C` bound; exact transient model coefficients `B_L−2^{1−k}`, divergence for every fixed `B`, averaged `4/h`; `θ_k` values `3/10` vs `4/5` and structural bounds; `O(1/u_k)` absorption algebra and power-law critical rate; tube existence inequality; consumer graph acyclic/no-circularity.
- **`PROVED-CONDITIONAL`:** repaired CFN theorem under `L_min+` / `(SI+)`; criterion `v`-estimate with `B_L ⇔ B_eff=B_L`; centered physical `(E1)`; averaged coboundary lemma `|S_N|≤C_avg/U_*`; T1/T2 conditional implications and transfer to Opening 29/32 weighted sub-targets; T4/T1 scaling laws.
- **`COUNTEREXAMPLE` (model classes only):** `θ_k` step-dependent model vs fixed-`B` CFN; saturated transient `B_eff=B_L` model vs literal `(E1)`; slow `γ=u^{-1/2}`/`2^{-k}` step dependence; extensive-feedback volume failure (`V_max=158.26`); tube pinch at `U_crit`.
- **`NUMERICAL`:** T1 roots (`30.032/29.793`; `66.0/110.1/170.0` under `L^{128}`), T4 table, tube-pinch point `log10 U_crit=29.837`, normalized toy orbits/residuals; normalized constants only, not Wilson dynamics.
- **`OPEN` (actual Wilson):** all `L_min+` clauses `(L0)-(L3)` and transient `(T)`; literal L10/`(E1)`/`(L10-NF)`/`(SI+)`; localized `(LL1)` without `N_b^6`; `(B5′)`, `(F1-lin)`, `(CH2)`, `(LOC2*)`, `(A1)-(A3)` print readings; `B_eff≤B_L`/`=B_L`/scheme matching; `(I1)/(I2)`, `SHOOT`, `UV_TRANSFER`, `E`, `p=0`, mass gap.

**Limits / red flags.**
- No actual 4D SU(2) Wilson estimate or gap is proved here; all `M(θ,N,s)`, `θ_k`, `γ(u)`, transient and tube-pinch models are finite-dimensional/algebraic illustrations, never gauge counterexamples.
- report was written before report's `(SI+)` repair; do not cite its CFN under bare `(SI)`. Its `L_min` (L1) is already single-`c₂`; state `(SI+)` explicitly as `(L0)` in public use.
- `B_eff` alone is scheme-dependent; `B_eff−B_L` is invariant under admissible `u→u+a\log u+O(1)` reparametrizations; pin `u=1/g²=4x` when quoting constants.
- Literal pointwise physical-coordinate `(E1)` is strictly stronger than CFN and fails transiently even with `B_eff=B_L`; do not conflate T1/T2/T3.
- All thresholds `T1-T5` and `U_crit` are proof-envelope/root values with normalized unspecified constants, not dynamical claims about Wilson; localized `(LL1)` is necessary for scale/volume uniformity.
- External comparators are unverified/unrefereed where stated; cite-only sources are not copied; no external item closes any `L_min+` clause.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
