# report - B3 Breach-Constructive/Adversarial: Centered-Feedback Normal Form under (SI+), moving coboundaries, sharp constants, and saturated obstructions for literal L10

**Slot:** report (B3 Breach-Constructive/Adversarial, Opening 30: Literal L10 / E1 / L10-NF).
**Directory (all writes):** `[redacted]/yang-mills/the working archive`.
**Labels (strict):** `PROVED` = algebra/arithmetic proved in this note; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite/float check only; `COUNTEREXAMPLE` = explicit construction in a stated model class (never actual 4D Wilson unless stated); `OPEN`; `QUOTE`; `RED FLAG`.
**Scope discipline:** no actual-Wilson estimate, no `L10`/`(E1)`/`(L10-NF)`/CFN proof for 4D SU(2), no `B_eff`, no mass-gap/existence claim. Every gauge statement below is conditional on the named earlier working reports/report inputs or is a model-class theorem/counterexample.

---

## 0. Bottom line

1. **Status unchanged for actual 4D SU(2) Wilson: literal L10, `(E1)`, `(L10-NF)`, and the centered-feedback normal form (CFN) remain `OPEN`.** No report in report/267 etc. closes the actual step map. Our new results are exact abstract/model-class theorems, sharp constants, counterexamples, and audits of the report/L10 chain.

2. **Main new result - moving-coboundary CFN (`PROVED`, Theorems 1-4, §2-§4).** The stationary `(SI+)` package of report (`c_{2,k} ≡ c_2`, `L_k ≡ L`, `G_k ≡ G`, `b_k ≡ b`) is **sufficient but not necessary** for a fixed-coefficient normal form. The exact condition is a **bounded moving coboundary**:
   `a_{k+1}(F_k(δ)+Ψ_k(δ)) − a_k(δ) = c_k(δ) − B + θ_k(δ)`, `sup_k‖a_k‖_∞ ≤ C_a < ∞`, `‖θ_k‖ = O(u_k^{-1}(1+log u_k)^M)`.
   Then `v_k = u_k + a_k(δ_k)/u_k` obeys the fixed-coefficient map `v_{k+1} = v_k − A_L − B/v_k + e_k`, with **explicit** remainder constant
   `C_v = 4[6A_L(|B|+C_c+C_a) + 2|B|C_a + 2^M(C_r+4C_θ)]` (for `u_k ≥ U_* ≥ max(4,3A_L,4C_a)`).
   The coefficient `B` is unique among bounded moving coboundaries; for periodic `c_k` it equals the period mean, not the pointwise value.

3. **Sharpened stationary cohomology constants (`PROVED`, Theorem 2, §3).** For stationary `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`, `F(0)=0`, `Lip(F)≤ρ<1`:
   `|a(δ)| ≤ ‖ℓ‖r/(1−ρ) + ‖Q‖r²/(1−ρ²)`, `Lip(a) ≤ ‖ℓ‖/(1−ρ) + 2‖Q‖r/(1−ρ²)`.
   These strictly improve report (2.1) (both denominators `1−ρ` for the `Q` term). Example `λ=1/2, ‖ℓ‖=‖Q‖=r=1`: `C_a` old `4 → 10/3`, `Lip(a)` old `6 → 14/3`, both exactly attained at `|δ|=r` (`exact Fraction` checks §2). For nonlinear quadratic `F`, the truncation coboundary identity is exact (`N=8`, §2).

4. **Transient layer corrected; report erratum (`PROVED`/`NUMERICAL`, §4).** The depth `k_*` after which the transient `a(F^kδ_0)` falls below the remainder envelope is
   `k_* = max(0, ceil( log(Lip(a) r u_0 / [C_r(1+log U_*)^M]) / |log ρ| ))`.
   report (2.5) omitted `C_r` (harmless at `C_r=1`, shifts `k_*` to `0` at `C_r=1000` in the test). **Erratum:** report REPORT §2.2 prints `k_*=55` at `u_0=200, M=32`; direct evaluation gives `k_*=0` (transient `1.07×10^{-3}`, `Lip(a)·rem32 ≈ 4.39×10^{21}`), agreeing with report's own script line 127 (`k_*(M=32)=0`) and contradicting the prose.

5. **New counterexamples / rescues (`COUNTEREXAMPLE` + `PROVED`, §5).**
   - **Alternating `θ_k` model (report) is rescued by a period-2 moving coordinate.** With `θ_even=0, θ_odd=1/2`, `N=1/4, s=1/20, R_*=1`, `c_k(δ)=θ_k+3/10+δ/4` has `B_eff(k)=3/10, 4/5` and no stationary `c(δ)` or stationary `a`; yet `a_k(δ)=α_k+βδ` with `β=−1/2`, `α_even=0, α_odd=−1/4` is a bounded period-2 coboundary and yields fixed `B=11/20 = mean(B_eff(k))` (`v²|e|≤0.127` over 200 steps). So report refutes the **stationary** statement of Theorem T under `(SI)`, but not a generalized moving-coordinate CFN; fixed `B` does exist in the larger class.
   - **Symmetric `B_L` family:** choose `θ_even,θ_odd` within report's structural bounds (`max|θ_k|+0.75=1.186<3.68`, `|r_x|≤1.137<10`) so `B_eff(even)=B_L−0.2`, `B_eff(odd)=B_L+0.2`. Moving CFN coefficient is exactly `B_L`; tuned orbit (`L=3,h=10,N=2000`) ends `u_N=9.995982` (`|u_N−h|≈4.0×10^{-3}`), **no exit** despite odd-step `B_eff>B_L`; original-coordinate fixed-`B_L` residual ratios diverge on both parities (`4.47×10^{23}` at `u=10^{100}`, `1.11×10^{114}` at `u=10^{200}`). Hence pointwise `B_eff(k)≤B_L` is **not necessary** for containment/two-sided window; the bounded-coboundary mean `B` is the invariant.
   - **Adapted step-dependent `F_k,c_k`:** `F_0=δ/2,F_1=δ/3`, `a(δ)=δ`, `c_k(δ)=B+(λ_k−1)δ` admits a stationary `a` and fixed `B` even though `F_k,c_k` are step-dependent. `(SI+)` is sufficient, not a literal necessity.
   - **Unbounded primitive block-drift (`COUNTEREXAMPLE`):** scalar model `c_k(δ)=B_L+δ_k` with `δ_k=+1` on blocks of length `M_j=2^{j+2}`, `−1` on the next equal block. Partial sums at `+` block ends equal `M_j→∞`, so no bounded moving coboundary exists for any fixed `B`; tuned terminal deviation `h−u_N` grows monotonically `0.078, 0.152, 0.291, 0.542, 0.970, 1.647, 2.620, 3.877` for `M=4..512`, so no uniform two-sided window/containment. This proves the bounded-primitive restriction is load-bearing, and is the temporal analogue of the report density-vs-extensive volume barrier.

6. **Minimal local lemma `L_min*` (§6).** Four-clause package: `(L1)` one-step quadratic expansion with lock `b_k≡A_L`; `(L2)` contracting tail dynamics with `O(1/u)` generation and domain `δ_0∈B_r`; `(L3)` **bounded moving coboundary** (stationary `(SI+)` is the special case `a_k≡a`); `(L4)` coefficient inequality `B≤B_L` (containment) or `B=B_L` (two-sided normal-form window). Sufficiency `PROVED-CONDITIONAL`; every clause has an explicit model-class necessity witness (table §6.2). `B_eff≤B_L` remains `OPEN` for actual Wilson and is logically independent of the structural package.

7. **`(SI+)` repair and remaining gaps in Theorem T (§7).** Under report's `(SI+)`, report Theorem T's proof goes through once the domain is fixed to `δ_0=R_0−R_*^G∈B_r`, uniform-in-`R` `(O4c)`/norm control on `R_*^G+B_r` is assumed for bounded `ℓ_0,Q_0`, `(F2)` is noted unused, and `(SI+)` is stated as a hypothesis (it is not printed in Smith/Balaban). The literal pointwise `(E1)` in physical coordinate `u` remains strictly stronger and transient-obstructed (an earlier working report Prop. 4.2; report saturated `B_eff=B_L` model); `(SI+)` does **not** give physical `(E1)` without centering/transient-freedom.

8. **Scale/volume uniformity (§8).** Thresholds T1-T5 of report are unaffected qualitatively: our sharper constants shift only constant factors (`C_a,C_v` by `<2`), hence threshold `log10` shifts `<0.3-0.6` decades; dominant T3 (`10^{420}` unlocalized `N_b≤g^{-1/8}` gate) and T4 (`4^{16}S^{64}`) remain. T1 reproduced `log10 u=29.7934`; T2 reproduced `log10 h=72.526`. No all-`L`, all-volume uniformity without localized `(LL1)` and `L`-uniform constants; block-drift shows an additional uniform-in-depth requirement (bounded coboundary primitive).

9. **External audit (§9).** an external public claim Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; Wightman QFT from Wilson lattice for every simple compact G; **no unique infinite-volume limit, no mass gap**), an external public claim Nov 15 informal notes, `arhancanli/yang-mills-mass-gap` (no licence; cite only; WIP conditional reduction threshold 0.058, "mass gap NOT proved", internal AI referees only), da Silva Jr Zenodo 25508176 (MIT; seed open), Smith Zenodo 24094979 (CC-BY-4.0; Hypothesis 10.16 open), Balaban 1982/1984-88, Shoal issues #8/#11, and Alpoge-Sussman (cite only, no licence) supply **no** `B_eff`, `(SI+)`, `(O4b+)`, `(LOC2*)`, or L10 proof. Details/credits in §9.

10. **Submission status:** private inbox submission via `the release process/submit_public.py --wave report --slot report` (see §11). No the public repository file edited by this slot.

---

## 1. Exact setting and what is being audited

Pinned dictionary (`PROVED` algebra; `QUOTE` inherited from `research/L10_LITERAL.md`, `research/L10_E1.md`, `research/report.md`): `G=SU(2)`, Wilson normalization `u_k=g_k^{-2}=β_W=4x`, odd block factor `L≥13` in Smith (illustrative `L=3`), recursion `u_{k+1}=u_k−β^B_{k+1}(g_0,…,g_k)`,
```
c_G = 11/(3π²),   c_* = 17/(3π⁴),   γ₂ = c_*/c_G² = 51/121,
A_L = c_G log L,  B_L = c_* log L,   B_L/A_L = 17/(11π²).
```
`A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897` (checks §1).

**Three distinct statements (report split, retained):**
- `(T1)` forward containment `(L10-B)`: normal-form tube with coefficient `B≤B_L`, conclusion `u_j≥U_*` for `0≤j≤N` and `u_N≥h−C_h†`, uniform in `N`.
- `(T2)` two-sided normal-form window: same with `B=B_L`, conclusion `|u_N−h|≤C_h†` (in the normal-form coordinate `v`; in `u` add `O(1/u_N)`).
- `(T3)` literal pointwise `(E1)` in physical coordinate `u` for all admitted histories: strictly stronger than `(T1)/(T2)`; needs the transient condition `c₂(R_k^G)≡B` (an earlier working report Prop. 4.2) or centering; `COUNTEREXAMPLE` in the exact block-map class when transient feedback is nonzero (§5.4).

**CFN = Centered-Feedback Normal Form (`research/report.md` §2):** under Theorem T's `(NF1′)-(NF2)`, `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`, a coboundary `a(δ)=−Σ_{n≥0}[c(F^nδ)−B_eff]` gives `v=u+a(δ)/u` with `v_{k+1}=v_k−A_L−B_eff/v_k+e_k`, `|e_k|≤C v_k^{-2}(1+log v_k)^{32}`. report predates report's `(SI)`→`(SI+)` repair, so its inherited line "`B_eff` is step-independent under `(SI)`" inherits that gap; under `(SI+)` it is repaired. We extend CFN to moving coboundaries and sharpen its constants.

---

## 2. Moving-coboundary CFN theorem (`PROVED`)

### 2.1 Abstract hypotheses (model class)

Let `E` be a real Banach space, `B_r={δ∈E: ‖δ‖≤r}`. For each admitted step `k≥0` (with `u_k≥U_*`) suppose:
```
(M1)  β^B_{k+1} = A + c_k(δ_k)/u_k + r_k,   u_{k+1}=u_k−β^B_{k+1},
      c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ),   |r_k| ≤ C_r u_k^{-2}(1+log u_k)^M,
      sup_k ‖ℓ_k‖ ≤ L1,  sup_k ‖Q_k‖ ≤ L2,  C_c := sup_{k,δ∈B_r}|c_k(δ)| < ∞;
(M2)  δ_0∈B_r,  δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k),  F_k(0)=0,  Lip(F_k)≤ρ<1,
      sup_{B_r}‖Ψ_k‖ ≤ C_ψ/u_k,   ρ r + C_ψ/U_* ≤ r.
```
Here `c_k` includes the bounded constant part; in the report notation centered at `R_*^G`, `δ=R−R_*^G` and `c_k(δ)=B_eff+…`.

**Definition (bounded moving coboundary).** There are `B∈R`, functions `a_k:B_r→R`, and errors `θ_k` with
```
a_k(0)=0,   sup_k sup_{B_r}|a_k| ≤ C_a < ∞,   sup_k Lip(a_k) ≤ L_a < ∞,
a_{k+1}(F_k(δ)+Ψ_k(δ)) − a_k(δ) = c_k(δ) − B + θ_k(δ),
|θ_k(δ)| ≤ C_θ u_k^{-1}(1+log u_k)^M      for all δ∈B_r, u_k≥U_*, k.
```
Stationary CFN (`a_k≡a`, `F_k≡F`, `c_k≡c`) is the special case; the term `θ_k=O(1/u)` is exactly the Lipschitz error `a(Fδ+Ψ)−a(Fδ)` generated by `Ψ_k`, which after division by `u_{k+1}` becomes `O(u^{-2}log^M u)`.

### 2.2 Theorem 1 (moving-CFN reduction; `PROVED`)

Assume `(M1)-(M2)` and a bounded moving coboundary with data `(B,a_k,θ_k)`. Set
```
v_k := u_k + a_k(δ_k)/u_k.
```
If `U_* ≥ max(4, 3A, 4C_a)` and `(M1)` holds with the step-size margin (ensured when `(|B|+C_c+C_a)/U_* + C_v U_*^{-2}(1+log U_*)^M ≤ A/2`, e.g. from `(NF4)` with `C_v` below), then along every tube orbit:
```
|v_k−u_k| ≤ C_a/u_k,      u_k/2 ≤ v_k ≤ 2u_k,
v_{k+1} = v_k − A − B/v_k + e_k,
|e_k| ≤ C_v v_k^{-2}(1+log v_k)^M,
C_v := 4[ 6A(|B|+C_c+C_a) + 2|B|C_a + 2^M(C_r+4C_θ) ].
```
In particular `(v,δ)↦(u,δ)` is a near-identity bi-Lipschitz map on the tube (`∂v/∂u=1+O(u^{-2})`), and the normal-form map has the fixed coefficient `B` independent of `k`.

*Proof.* From `(M1)` and the margin, `u_k−u_{k+1}=A+O(1/u_k)∈[A/2,3A/2]`, so for `u_k≥U_*≥3A`, `u_{k+1}≥u_k/4`, and `u_k,v_k` comparable. Using the coboundary with `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`:
```
v_{k+1}−v_k = u_{k+1}−u_k + a_{k+1}(δ_{k+1})/u_{k+1} − a_k(δ_k)/u_k
 = −A − c_k(δ_k)/u_k − r_k + [a_k(δ_k)+c_k(δ_k)−B+θ_k(δ_k)]/u_{k+1} − a_k(δ_k)/u_k
 = −A − B/u_k + B(1/u_k−1/u_{k+1}) + (c_k(δ_k)+a_k(δ_k))(1/u_{k+1}−1/u_k)
   + θ_k(δ_k)/u_{k+1} − r_k.
```
Now `|1/u_{k+1}−1/u_k| = |u_k−u_{k+1}|/(u_k u_{k+1}) ≤ (3A/2)/(u_k·u_k/4) = 6A/u_k²`; `|θ_k/u_{k+1}| ≤ 4C_θ u_k^{-2}(1+log u_k)^M`; `|r_k|≤C_r u_k^{-2}(1+log u_k)^M`; and replacing `B/u_k` by `B/v_k` costs `|B||v−u|/(u_k v_k) ≤ 2|B|C_a/u_k²`. Collecting gives `|e_k| ≤ [6A(|B|+C_c+C_a)+2|B|C_a+(C_r+4C_θ)(1+log u_k)^M] u_k^{-2}`. Since `u_k/v_k≤2`, `u_k^{-2}≤4v_k^{-2}` and `(1+log u_k)^M ≤ 2^M(1+log v_k)^M` (using `u_k≤2v_k`), yielding `C_v`. ∎

**Corollary 1.1 (`PROVED-CONDITIONAL` on `(M1)-(M2)` + moving coboundary).** The barrier/Fatou lemmas (`L10_LITERAL` Lemmas 3.3-3.4, Theorem 3.5) apply to `v_k`: with the two-loop-tuned initial value `u_0+a_0(δ_0)/u_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)` and `h≥h†(data)`,
- if `B≤B_L`: forward containment `u_j≥U_*` for `0≤j≤N`, `u_N≥h−C_h†`, uniform in `N`;
- if `B=B_L`: two-sided `|v_N−h|≤2A_LΔ(h)`, hence `|u_N−h|≤2A_LΔ(h)+C_a/h`;
- if `B>B_L`: exit from `{u≥U_*}` for all sufficiently large `N`.
All constants are uniform in `N,k`, torus, and history inside the tube. (For actual Wilson these remain conditional on Theorem T's readings plus a moving coboundary; the coboundary is `OPEN` in general, supplied by `(SI+)` or weaker `(L3)` below.)

**Remark (scheme invariance and uniqueness of `B`).** Under a near-identity coordinate change `v=u+a_k(δ)/u`, the order-`1/u` coefficient transforms by the coboundary `a_{k+1}(F_kδ)−a_k(δ)`; `B` is therefore invariant under changing the bounded moving primitive `a_k`. More formally, if two bounded moving coboundaries have coefficients `B,B'`, subtracting at `δ=0` (using `F_k(0)=0, Ψ_k(0)=0`) gives `α_{k+1}−α_k = (B'−B) + O(u_k^{-1}log^M u_k)` for bounded `α_k=a_k(0)`; partial sums over `k` are bounded only if `B'=B` (the `O(u^{-1}log^M)` term is summable). Thus `B` is canonical. This extends the static scheme invariance of report §5.2 (independently rechecked with exact Laurent arithmetic in checks §1: under `u=y+c_0+c_1/y+c_2/y²+c_3/y³`, the map `y'=y−A−B/y+…` has the same `A,B`).

---

## 3. Sharpened stationary cohomology constants (`PROVED`)

### 3.1 Theorem 2

Let `E` be a Banach space, `B_r` a closed ball, `F:B_r→B_r` with `F(0)=0`, `Lip(F)≤ρ<1`, `ℓ∈E^*`, `Q` a bounded symmetric bilinear form, `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`. Define
```
a(δ) := −Σ_{n=0}^∞ [ℓ(F^nδ) + Q(F^nδ,F^nδ)].
```
Then the series converges uniformly and absolutely on `B_r`, `a(0)=0`, and
```
a(Fδ)−a(δ) = c(δ)−B_eff              (δ∈B_r),
|a(δ)| ≤ ‖ℓ‖ r/(1−ρ) + ‖Q‖ r²/(1−ρ²),
Lip_{B_r}(a) ≤ ‖ℓ‖/(1−ρ) + 2‖Q‖ r/(1−ρ²).
```
*Proof.* `|ℓ(F^nδ)|≤‖ℓ‖ρ^n r`, `|Q(F^nδ,F^nδ)|≤‖Q‖ρ^{2n}r²`; summing and telescoping gives the identity and the `|a|` bound. For `δ,δ'∈B_r`, `|F^nδ−F^nδ'|≤ρ^n‖δ−δ'‖` and `|F^nδ+F^nδ'|≤2rρ^n`; hence
```
|ℓ(F^nδ)−ℓ(F^nδ')| ≤ ‖ℓ‖ρ^n‖δ−δ'‖,
|Q(F^nδ,F^nδ)−Q(F^nδ',F^nδ')| = |Q(F^nδ−F^nδ', F^nδ+F^nδ')| ≤ 2‖Q‖rρ^{2n}‖δ−δ'‖.
```
Summing gives the Lipschitz bound. ∎

**Comparison with report (2.1).** report used `C_a≤(‖ℓ‖r+‖Q‖r²)/(1−ρ)` and `Lip(a)≤(‖ℓ‖+2‖Q‖r)/(1−ρ)`. The `Q` terms are improved by a factor `(1−ρ)/(1−ρ²)=1/(1+ρ)`; for `ρ` close to 1 this tends to `1/2`. The bounds are sharp for scalar linear `F(δ)=λδ`: `a(δ)=−ℓδ/(1−λ)−Qδ²/(1−λ²)`, and at `δ=±r` both bounds are attained. Exact `Fraction` checks for four `(λ,ℓ,Q,r)` tuples and the example `λ=1/2, ℓ=Q=r=1`: old `C_a=4 → 10/3`, old `Lip=6 → 14/3` (checks §2). For nonlinear quadratic `F(δ)=λδ+μδ²`, the exact truncation identity `a_N(Fδ)−a_N(δ)=c(δ)−c(F^{N+1}δ)` holds with `a_N=−Σ_{n=0}^N[c(F^nδ)−B_eff]` (`N=8`, exact `Fraction`, residual `0`; checks §2).

### 3.2 Stationary CFN corollary (`PROVED-CONDITIONAL`)

Under `(M1)` with `c_k≡c`, `F_k≡F`, `Ψ_k` with `sup‖Ψ_k‖≤C_ψ/u`, take `a` from Theorem 2. Then `|a|≤C_a`, `Lip(a)≤L_a` as above, and
`a(Fδ+Ψ_k(δ))−a(δ) = c(δ)−B_eff + θ_k(δ)` with `|θ_k(δ)|≤L_a C_ψ/u_k`.
Theorem 1 applies with `M_θ=M` if `C_ψ` term is converted (`|θ_k|≤C_θ u_k^{-1}(1+log u_k)^M`; if `M=32`, `C_θ=L_a C_ψ`). This recovers report's CFN theorem with explicit `C_a,L_a,C_v` and no unspecified constants, conditional on the stationary `(NF1′)-(NF2)` hypotheses (in particular on `(SI+)` for actual Wilson).

---

## 4. Transient layer `k_*`, corrected formula, and report erratum

### 4.1 Lemma 3 (transient layer; `PROVED`)

Assume stationary `F` with `Lip(F)≤ρ<1`, `a` as in Theorem 2, and `(M2)` with `Ψ_k` generation. Decompose `δ_k=F^kδ_0+η_k`. Since `η_{k+1}=F(η_k)+Ψ_k(δ_k)` and `u_m≥u_k` for `0≤m≤k` along a forward tube orbit,
```
‖η_k‖ ≤ Σ_{m=0}^{k−1} ρ^{k−1−m} C_ψ/u_m ≤ C_ψ/((1−ρ)u_k).
```
Therefore
```
|a(δ_k)−a(F^kδ_0)| ≤ Lip(a) C_ψ/((1−ρ)u_k),
|a(F^kδ_0)| ≤ Lip(a) r ρ^k.
```
In the `v`-map, the first term divided by `u_k` is `O(u_k^{-2})` and absorbed into `C_r`; the second term `Lip(a)rρ^k/u_k` is absorbed into `C_r u_k^{-2}(1+log u_k)^M` once `Lip(a)rρ^k u_k ≤ C_r(1+log u_k)^M`. Since `u_k≤u_0` and `u_k≥U_*`, the sufficient condition is
```
ρ^k ≤ C_r (1+log U_*)^M / (Lip(a) r u_0),
k ≥ k_* := max(0, ceil( log( Lip(a) r u_0 / [C_r(1+log U_*)^M] ) / |log ρ| )).      (4.1)
```
After `k_*` the CFN map has no transient at order `1/u`; before `k_*` the transient is potentially visible. If `δ_0=0`, then `|a(δ_k)|≤Lip(a)C_ψ/((1-ρ)u_k)`, so `v_k=u_k+O(u_k^{-2})` and physical `u_k` satisfies the fixed-`B_eff` estimate directly for all `k` (with `M` as in the remainder). If `B_eff=B` and `δ_0=0`, physical and normal-form statements agree.

**Checks (§4):** for the toy `λ=1/2, ℓ=Q=r=1, C_r=1, M=0, u_0=200, δ_0=1`, direct orbit gives transient-freedom at `k=7`; sufficient formula (4.1) with `U_*=10` gives `k_*=10` (with `U_*=1` also `10`); `C_r=1000` reduces formula `k_*` to `0`, showing the missing `C_r` in report (2.5) matters at general `C_r`. At `M=32, u_0=200`, `transient=1.067×10^{-3}` while `Lip(a)·rem32=4.387×10^{21}`, so `k_*=0`.

### 4.2 Erratum to `research/report.md` §2.2

report §2.2 states: "Numerically (`m` model, `λ=1/2`, `u_0=200`, `δ_0=0.1`) `k_*=55` with the transient `2.0×10^{-18}` below the `M=32` scale". The corrected criterion shows `k_*=0` already at `k=0` for `M=32` at `u_0=200` (remainder envelope enormous); report's own `checks.py` line 122-127 says "at `M=32` the remainder bound is already huge at `u0=200`: transient is below scale at `k=0`" and prints `k_*(M=32)=0`; its `k_*` in `1..20` is for `M=0`. The report prose `k_*=55` is a mis-transcription (erratum; non-load-bearing). The script's `M=0` direct hit `k_*=7` matches our direct computation under the same model (checks §4; the script's `7` matches).

report (2.5) also omitted `C_r`; (4.1) corrects this (and uses the sharper `Lip(a)` of Theorem 2 if desired).

---

## 5. Saturated models, moving-coboundary rescue, and obstructions (`PROVED`/`COUNTEREXAMPLE`)

All models in this section are finite-dimensional/local or scalar toy models; they are **not** 4D SU(2) Wilson counterexamples.

### 5.1 report alternating `θ_k` model: stationary failure, moving rescue

Model `M(θ,N,s)` of earlier working reports (local Gaussian class): `r_x=1+(θ_k+NR)a_x+b_{x+e}`, `t_x=s a_xb_{x+e}`, `W=gΣr_xφ_x+g²Σt_xφ_x²`, exact `c_{2,k}(R)=θ_k+NR+s`. Choose `N=1/4, s=1/20, R_*=1, q=1/2, δ_0=0`, `θ_even=0`, `θ_odd=1/2`:
```
B_eff(even)=3/10, B_eff(odd)=4/5,   c_k(δ)=B_eff(k)+δ/4.
```
- Stationary failure: `c_0(δ)−c_1(δ)=−1/2` for all `δ`; if fixed `F(δ)=qδ` and fixed `a` solved `a(qδ)−a(δ)=c_k(δ)−B`, LHS would be independent of `k`, contradiction. Hence no stationary `c` and no stationary `a,B`; this confirms report's counterexample to Theorem T as **stated with fixed `c(δ)` and fixed `a(δ)`**.
- Moving rescue (`PROVED`, exact rational checks §5a): set
  `a_k(δ)=α_k+βδ`, `β=N/(q−1)=−1/2`, `α_even=0`, `α_odd=−1/4`, `B=11/20=mean(B_eff(k))`.
  Then `a_{k+1}(qδ)−a_k(δ)=c_k(δ)−B` exactly for both parities (`a_{k+1}(qδ)−a_k(δ)=α_{k+1}−α_k+(βq−β)δ=(B_k−B)+Nδ`), and `sup_{|δ|≤2}|a_k|=5/4<∞`. Theorem 1 gives `v_{k+1}=v_k−A_L−11/20/v_k+O(v^{-2})`; 200-step float orbit has `max v²|e|=0.126`. Thus a fixed coefficient `B` **does** exist in the moving-CFN class; the correct invariant is the bounded-coboundary coefficient `B=mean`, not a stationary `B_eff(k)`.

### 5.2 Symmetric `B_L` family: pointwise `B_eff(k)>B_L` does not force exit

Keep `N=1/4,s=1/20,R_*=1,q=1/2,δ_0=0`, choose `θ_even,θ_odd` so `B_eff(even)=B_L−0.2`, `B_eff(odd)=B_L+0.2` (thus mean `B_L`):
```
θ_even = B_L(3) − 0.30 − 0.2 = −0.436089...,   θ_odd = B_L(3) − 0.30 + 0.2 = −0.036089...
```
Both satisfy report's structural bounds: `max|θ_k|+0.75=1.186<A_0e^{-δ_0}=3.679`, `|r_x|≤1+(1.186+1)/16=1.1366<A_0=10` on `|a_x|,|b_x|≤1/16`. Moving coordinate period 2: `a_k(δ)=α_k+βδ`, `β=−1/2`, `α_even=0, α_odd=−0.2`, coefficient `B=B_L(3)` exact coboundary (max numeric error `1.1×10^{-16}`). Checks (§5b):
- tuned forward orbit (`L=3,h=10,N=2000`, exact two-loop-tuned `u_0` via `Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)`, `δ_k=0.3·2^{-k}`) ends at `u_N=9.995982` (`|u_N−h|=4.018×10^{-3}`) - **no exit**, uniform terminal window, despite `B_eff(odd)=B_L+0.2>B_L`.
- original-coordinate fixed-`B_L` residual ratio `|B_eff(k)−B_L|u/(1+log u)^{32}` diverges on both parities (`4.47×10^{23}` at `u=10^{100}`, `1.11×10^{114}` at `u=10^{200}`) - literal physical pointwise `(E1)` fails.
**Consequence (`COUNTEREXAMPLE` to a strengthened claim):** pointwise `B_eff(k)≤B_L` is not necessary for containment/two-sided window if a bounded moving coboundary with mean `B≤B_L` exists. The earlier working reports conditional frontier should use the coboundary coefficient `B`, not the pointwise `B_eff(k)`. (The actual Wilson step is `OPEN`; `(SI+)` is a clean sufficient condition giving stationary `c`, so `B=b_eff`.)

### 5.3 Adapted step-dependent `F_k,c_k` with stationary `a` (`PROVED`)

Let `F_0(δ)=δ/2`, `F_1(δ)=δ/3` (both Lip `<1`), `a(δ)=δ` (stationary), and `c_k(δ)=B+(λ_k−1)δ` with `B=2/5`, `λ_0=1/2, λ_1=1/3`. Then `a(F_kδ)−a(δ)=(λ_k−1)δ=c_k(δ)−B` exactly for both parities (checks §5c). So `F_k,c_k` are genuinely step-dependent yet a stationary `a` and fixed `B` exist. `(SI+)` (which fixes `F,c` themselves) is sufficient but not necessary even for a stationary moving-coordinate representation; the exact requirement is the cocycle equation `a(F_kδ)−a(δ)=c_k(δ)−B`.

### 5.4 Stationary transient obstruction with `B_eff=B_L` (inherited/saturated; report §4)

Model `R_{k+1}=½R_k+1`, `R_0=0`, `β_{k+1}=A_L+(B_0+R_k)/u_k`, `B_0=B_L−2`. Then `R_*=2`, `B_eff=B_0+2=B_L`, `c_{2,k}=B_eff+δ_k`, `δ_k=−2^{1−k}`, `c(δ)=B_eff+δ` stationary (`ℓ=1,Q=0`), `a(δ)=−2δ`, and `v=u−2δ/u` obeys `v_{k+1}=v_k−A_L−B_L/v_k+O(v^{-2})`. Yet in physical coordinate every fixed `B` fails at some `k`: ratio `|c_{2,k}−B|u/(1+log u)^{32}→∞` for every fixed `M` at fixed `k` (report Prop. 4.2; exact Fractions `c_{2,k}=B_L−2,B_L−1,B_L−1/2,B_L−1/4`). Averaged bound `Σ|c_{2,k}−B_eff|/u_k≤4/h` (not `2/h` on `k≥0`; see report/244 erratum). Centered `R_0=R_*=2` restores physical `(E1)` with `B=B_L`. Confirms `(T1)/(T2)` (normal-form) vs `(T3)` (physical pointwise) separation.

### 5.5 Unbounded primitive block-drift (`COUNTEREXAMPLE` in scalar abstract model)

Take scalar model `δ_kδ` absent (`ℓ=Q=0`), `c_k(δ)=B_L+δ_k` with `A=A_L(3)`, `B=B_L(3)` and a bounded sequence `δ_k`:
- block pairs of length `M_j=2^{j+2}`: `δ_k=+1` on `[s_j,s_j+M_j)`, then `−1` on `[s_j+M_j,s_j+2M_j)`, with `s_j=Σ_{i<j}2M_i`.
At `+` block ends, `Σ_{k<N}δ_k=M_j→∞`; at full-pair ends return to `0`. The coboundary equation at `δ=0` forces `α_{k+1}−α_k=δ_k+(B_L−B)+O(1/u_k)`; for `B=B_L`, `α` at `+` block ends equals `M_j→∞`, so no bounded moving primitive exists; for `B≠B_L`, a linear drift `(B_L−B)k` makes it unbounded too. Thus **no fixed `B` admits a bounded moving coboundary**. Checks (§5d): tune `u_0` for pure-`B_L` flow to hit `h=50` at each `N` equal to the end of the `+` block; simulate `u_{k+1}=u_k−A_L−(B_L+δ_k)/u_k`: terminal deviation `h−u_N` grows monotonically with block size
```
M_j :   4      8      16     32     64     128    256    512
h−u_N: 0.078  0.152  0.291  0.542  0.970  1.647  2.620  3.877
```
(roughly `(1/A_L)log(1+A_LM_j/h)`, unbounded). For large `j`, containment below `U_*` fails as well. This shows the bounded-primitive condition is genuinely necessary for uniform depth/terminal conclusions; it is the temporal counterpart of report's density-vs-extensive volume barrier (localized density norm vs extensive norm). Not a Wilson counterexample.

### 5.6 Classification table (models)

| Model | stationary `c`? | stationary `a`? | bounded moving `a_k`? | fixed-`B` CFN in `v`? | physical pointwise fixed-`B`? |
|---|---|---|---|---|---|
| stationary linear `F`, `c=B_eff+ℓδ+Qδ²`, centered `δ_0=0` | yes | yes | yes | yes, `B=B_eff` | yes |
| report transient `B_eff=B_L` model (§5.4) | yes | yes | yes | yes, `B=B_L` | **no** (transient) |
| report `θ_k` alternating (§5.1) | **no** | **no** | yes (period 2) | yes, `B=mean=11/20` | **no** |
| symmetric `B_L±0.2` family (§5.2) | no | no | yes (period 2) | yes, `B=B_L` | no; no exit |
| adapted `F_k,c_k` (§5.3) | no | yes | yes | yes, `B=2/5` | no for uncentered/transient |
| block drift `δ_k`, unbounded primitive (§5.5) | no | no | **no** | **no uniform** | no; uniform window fails |

---

## 6. Minimal local lemma `L_min*`

### 6.1 Statement (`PROVED-CONDITIONAL` sufficiency; `OPEN` for actual Wilson)

Fix a real Banach space `E`, ball `B_r`, `u`-recursion `u_{k+1}=u_k−A_L−β^B_{k+1}`, `δ_k=R_k−R_*`. The **minimal moving-coboundary local lemma** assumes for all admitted steps `k` with `u_k≥U_*`, `δ_k∈B_r`:
- **(L1) one-step quadratic expansion with lock:** `β^B_{k+1}=A_L+c_k(δ_k)/u_k+r_k`, `c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ)`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^M`, `sup_k‖ℓ_k‖≤L1`, `sup_k‖Q_k‖≤L2`, `C_c<∞`; here `A_L` is the fixed leading coefficient (so `b_k≡A_L`; via Smith Thm 4.24 + lock). `M=32` in the Smith route.
- **(L2) contracting tail dynamics with `O(1/u)` generation:** `δ_0∈B_r`, `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`.
- **(L3) bounded moving coboundary:** there are `B∈R`, `a_k:B_r→R`, `θ_k` with `a_k(0)=0`, `sup_k|a_k|≤C_a<∞`, `sup_k Lip(a_k)≤L_a<∞`, `a_{k+1}(F_k(δ)+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ)`, `|θ_k(δ)|≤C_θ u_k^{-1}(1+log u_k)^M`.
- **(L4) coefficient inequality:** `B≤B_L` (forward containment) or `B=B_L` (two-sided normal-form window); plus step margin `(|B|+C_c+C_a)/U_*+C_vU_*^{-2}(1+log U_*)^M≤A_L/2` and `U_*≥max(4,3A_L,4C_a)`.

**Sufficiency (`PROVED-CONDITIONAL` on (L1)-(L4)).** Theorem 1 gives the fixed-`B` CFN map; Corollary 1.1 with `L10_LITERAL` Lemmas 3.3-3.4/Theorem 3.5 gives forward containment for `B≤B_L`, two-sided normal-form window for `B=B_L`, exit for `B>B_L`; all constants are uniform in `N,k,torus,history` inside the tube. For actual Wilson, `(L1)` reduces to `(O4a)+(O4b+)+(O4c)+(LOC2*)`/named readings (or localized `(LL1)` of report), `(L2)` to `(F1-lin),(CH2)` + adapted norm (report requires fixed-Banach-norm operator bound, not spectral radius), `(L3)` to `(SI+)` (a stationary special case) or a proved moving coboundary, and `(L4)` is the independent coefficient computation. `(F2)` is unused (report §3.3).

### 6.2 Necessity / minimality witnesses (all model-class)

| Clause dropped/weakened | Explicit witness | Consequence |
|---|---|---|
| order in (L1) | Smith Prop. 4.15 alone gives `O(u^{-1}(1+½log u)^{20})`; ratio to `u^{-2}(1+log u)^{32}` grows (an earlier working report §3; `10^{65.6}` at `u=10^{100}` for `M=32` inherited arithmetic) | no `1/u` coefficient definable |
| (L2) contraction / fixed-Banach bound | report Thm A2 exact local Gaussian models with `q_t≥1`; report Jordan tail `λI+N_M` has `Lip` blow-up despite spectral radius `<1` | tail tube/normal-form constant fails |
| (L3) moving coboundary | block-drift model §5.5 (`c_k(δ)=B_L+δ_k`, bounded `δ_k` with unbounded primitive) | no bounded moving `a_k`; uniform terminal window/containment fails (`h−u_N→log M_j`) |
| stationary vs moving in (L3) | alternating `θ_k` model §5.1 and symmetric `B_L±0.2` §5.2 | stationary `c,a` fail, yet bounded moving coboundary with `B=mean` succeeds; `(SI+)` strictly stronger than needed |
| step-homogeneity of `c` (report `(SI)` alone) | `θ_k=0/1/2` model | no stationary `B_eff`, stationary Theorem T fails; moving CFN rescues mean `B` only if bounded primitive |
| (L4) coefficient | report Thm A1 exact local Gaussian family `M(θ,N,s)` with free `B_eff` (`B_eff=B_L+1` exits at `k=19990, u_N=0.996`; `B_eff=B_L` pins `u_N=19.99677`; `B_eff=B_L−0.2` drifts to `22.898` at `h=20,N=20000,L=3`) | containment/exist verdict changes; structural package cannot fix `B` |
| transient condition for physical `(E1)` | report saturated `B_eff=B_L` model §5.4 | `(L1)-(L4)` with stationary `a,B=B_L` hold, yet no fixed `B` works pointwise in `u` without centering / `c₂(R_k^G)≡B` |

### 6.3 Relation to report `L_min`

report `L_min` (L1)-(L3) is the stationary special case (`c_k≡c₂`, `a_k≡a`, `B=B_eff=c₂(R_*)`) and remains valid conditionally, **provided** its step-independent `c₂` is supplied (under `(SI+)` or as an explicit hypothesis; report showed `(SI)` alone does not supply it). `L_min*` strictly weakens `(L1)`'s step-independence and `(L3)` to a bounded moving coboundary, and makes explicit the `C_r,C_θ,C_a` margin and domain `δ_0∈B_r`; it also separates `(L3)` (normal-form invariant `B`) from the transient set (`δ_0=0` / Gaussian-orbit condition) needed only for physical pointwise `(E1)`.

---

## 7. Audit of Theorem T, `(SI+)`, and remaining gaps

1. **`(SI)` gap and `(SI+)` repair (an earlier working report, confirmed).** L10_E1 §3.1 `(SI)` fixes `G_k≡G`, `b_k≡b`, `L_k≡L` but not the order-`g²` coefficient functional `c_{2,k}(R)`. The `θ_k=0/1/2` Gaussian model satisfies all listed structural bounds uniformly and `G_k,b_k,L` constant, yet `B_eff(k)=3/10` vs `4/5`; no fixed `c(δ),B_eff` stationary exists. Add `(SI+)`: pure-background vertex/covariance (hence `c_{2,k}≡c_2`, `ℓ_{0,k}≡ℓ_0`, `Q_{0,k}≡Q_0`) step-independent; then `B_eff=c₂(R_*^G)` is a single constant and Theorem T's proof goes through. The repaired hypothesis is itself an `OPEN` reading of rescaling invariance (not printed in Smith/Balaban; plausible but unproved). Our moving-CFN results show a weaker bounded moving coboundary suffices if one states the theorem with step-dependent `c_k`; the exact cost is bounded primitives (block drift fails).
2. **Domain/quantifier fix (an earlier working report §3.1).** Theorem T writes `R_0∈B_r`; must be `δ_0=R_0−R_*^G∈B_r`, i.e. `R_0∈R_*^G+B_r`, with the history quantifier restricted to tube histories (then forward invariance from `(NF2)-(NF3)`). Pure Wilson `R_0=0` is fine once `r>‖R_*^G‖_*`.
3. **Uniform-in-`R` `(O4c)`/embedding (an earlier working report §3.2).** Boundedness of `ℓ_0,Q_0` on `R_*^G+B_r` needs uniform-in-`R` `(LOC2*)` bounds and `‖W^{old}(R)‖≤C‖R‖_E`; add to `(OC)`/`E`. The agent report copy includes the paired-data (activity + linked marginal coefficient + lift) clause; the integrated `research/L10_E1.md` copy is stale (omits it; report/244).
4. **`(F2)` unused; `(CH2)`/`(B5′)` readings.** `(F2)` (Lemma 4.33) is not used in Lemma 3.2/Theorem T; `(F1-lin)` reading (`smith.txt:3518-3519`), `(B5′)` Lemma 5.19, `(CH2)` Lemma 5.21, `(O4a),(O4b+)` on `(A1)-(A3)`, `(O4c)` on `(W),(H),(A),(TL)` are named/read conditions, not discharged; see report residual ledger. No circularity: 31-node DAG acyclic (report).
5. **Literal `(E1)` vs normal form.** Under `(SI+)` + `(L1)-(L2)` + coefficient `B=B_L`, one gets `(T2)` in `v` and `(T1)` with `B≤B_L`, not physical pointwise `(E1)`; physical `(E1)` needs `c₂(R_*^G−L^kR_*^G)≡B` (or `δ_0=0`), `OPEN` for actual Wilson. `B_eff` remains uncomputed; `B_eff−B_L` is scheme-invariant under `u→u+a log u+O(1)`; static scheme-matching `(SM)` reduces `B_eff=B_L` to a two-loop matching computation, not proved (report §5.2; our Laurent check confirms invariance).
6. **report mL_min/CFN status.** Its `L_min`/CFN conditional formulas are correct once stationary `>=c_2` is assumed; its inherited reference to Theorem T under `(SI)` must be read with `(SI+)`; errata: `k_*=55` prose vs `0` at `M=32` (its own script), missing `C_r` in (2.5), non-sharp `C_a,Lip(a)` (improved in Theorem 2).

---

## 8. Scale and volume uniformity

Inherited thresholds (report; normalized constants `C_r=C_F=1,L=13,M=32` where applicable):
```
T1 pointwise (NF4):      log10 u = 29.79     (reproduced 29.7934; u^{-2}(1+ln u)^{32}=A_L/4)
T2 accumulated barrier:  log10 h = 72.53     (reproduced 72.526 via exact integral bound S(h)=1/4)
T3 auxiliary torus N_b<=g^{-1/8}: log10 u = 420.38  (L=13,c_l=32; scales L^{128}c_l^{64}log^{64})
T4 actual-torus UV:      u_0 >= 4^{16} S^{64}  (log10 u_0=28.90 at S=2; worst at k=0)
T5 transient visibility: log10 u = 70.90 (M=32; 1 unit transient beats envelope only above)
```
Our sharpened `C_a,Lip(a)` reduce `C_a` and `k_*` by constant factors (`(1+ρ)^{-1}` on `Q`-parts; e.g. `C_a 4→10/3`, `Lip 6→14/3` at `ρ=1/2`), shifting T1/T2 `log10` thresholds by `<0.3-0.6` decades at fixed `C_r,C_F`; T3/T4 dominate and are unchanged. `C_v` `764/9≈84.89` in the normalized toy is far larger than actual `max v²|e|≤0.69`, so our explicit constant is safe but nonoptimal; improving it is cosmetic for logical thresholds (`C_r` factor shifts `log10` by `½log10 C_r`).

- **All-`L` uniformity:** no all-`L` bound unless `C_r(L),C_F(L),c_l(L)` stay bounded; even then T3 grows as `L^{128}`; only fixed finite `L` gives `L`-dependent constants.
- **Volume:** any volume-uniform statement needs the localized density tail norm (report density feedback vs extensive `∑ηδ_x`, `V_max=158.26` toy; `(O4c)` exponential localization makes `c₂` a density); block-drift §5.5 is the temporal analogue: uniform depth requires bounded moving primitive, not merely pointwise bounded `c_k`.
- **All thresholds are proof/route envelopes, not dynamical lower bounds for Wilson**; T3/T4 disappear only with localized `(LL1)` (no `N_b` factor / no `N_b≤g^{-1/8}` gate) along `(LOC2*)`, which remains `PROOF SKETCH WITH GAPS`.
- **Saturated examples:** report saturated barrier toy (`h=2` terminal error `0.300>0.25` vs `h≈273` `0.176<0.25`); our block-drift table; report transient `B_eff=B_L` model; symmetric `B_L±0.2` no-exit model. All are toy/model class only.

---

## 9. External audit (from report survey + HANDOFF; no new downloads)

All external claims below are `CLAIMED`/`UNREFEREED` unless marked; none is used as a proof input.

- **an external public claim October package** - `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25; folder `submissions/openai-20261028/submission`), **Apache-2.0**: 9,477 Lean files/9,508 blobs; Wightman QFT from 4D Wilson lattice for every simple compact G; **does not prove unique infinite-volume limit or mass gap** (README, KITP committee statements, Shoal #8/#11). Useful only for statement/consumer architecture and verification protocol; supplies no L10/CFN/B_eff input. Credit an external public claim, pin commit, Apache-2.0.
- **an external public claim November 15 informal** (`an external public claim-informal-20261115/continuum-yang-mills-theory.pdf`) and **`arhancanli/yang-mills-mass-gap`** (created 2026-12-22, commits through 2026-12-23 `8e419872`; **no licence file → cite only, do not copy files**): WIP conditional reduction relative to an external public claim Nov 15; threshold `0.058` (SU(2); Lean `step-a` `1/46`; small box `2×4³` up to `b≤0.91`); README explicitly "mass gap NOT proved"; internal AI referees only; claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, Higgs phase `D≥2.30`, `θ=π` `D≥4log(4/3)`, odd topological charge prob `≥0.34`) are candidate cross-checks, not inputs. No bearing on our `(L1)-(L4)` except as comparator box criteria.
- **da Silva Jr, Zenodo 25508176** (2026-12-21; **MIT**): Lean 4 reduction to seed `D_ret(L)=2log Z(L×(2L)³)−logZ((2L)⁴)≤0.058` for some even `L≥256`; seed `OPEN` along weak-coupling trajectory; 10,172 modules build, standard axioms (`propext`, `Classical.choice`, `Quot.sound`). Conditional one-box reduction only; no L10/CFN estimate.
- **Smith, Zenodo 24094979** (updated 2026-12-04; **CC-BY-4.0**): conditional construction; mass gap conditional on Hypothesis 10.16; sufficient one-box defect `D_N(h;ℓ0)≤2/137` open; 132 Lean companion results; unrefereed. Our L10/Balaban/Smith statements are inherited from the audited internal TeX/extracted text (`sec03.tex`, `smith.txt`), not re-verified against print; see report/244 locator audit.
- **Balaban 1982/1984-88** classic constructive RG (DOIs verified in report: `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`): background for `(B1)-(B3)` and block-map architecture; no direct `B_eff`/L10 computation; print-verification gaps remain `OPEN`.
- **Alpoge-Sussman** `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (commit `3932084a`; **no licence → cite only, do not copy**): SU(2) only, subsequential, one renormalized Lagrangian-density observable; Shoal #11 full build 12,589 modules ~9h54m, standard axioms, no mass gap.
- **Shoal** `https://shoal.club/shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5): open verification project; closed issues verify isolated rerun/build/statement limits, not a gap proof. Credit Shoal, issue numbers, commits/PRs.
- **Other report window items** (rStation #2/#4/#10/#11/#20 AI-generated unrefereed, no explicit licence cite only; Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` Apache-2.0 + `balaban-lean` Apache-2.0 - 3D not 4D; Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; Piazza-Shen 2D LSI arXiv:2610.35286; Misumi R²×T² arXiv:2612.00849; Nissim U(N) arXiv:2510.22788; Yi Yu Zenodo 25530047 no licence; `humanise-yang-mills` CC-BY-4.0 PR #339 free-field control; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0 strong-coupling area law; `ColinBundschu/mass-gap` Apache-2.0; `AIdevsmartdata/yang-mills-lean-statement` Apache-2.0): none supplies `B_eff`, `(SI+)`, `(O4b+)`, `(LOC2*)`, or L10; all labelled `CLAIMED`/comparator only. All full-claim flood/withdrawn items (Wirkung, umpolungfish, Eriksson, Jacobsen withdrawn, etc.) are `NO-BEARING`/`RED FLAG`.
- **Conclusion of external audit:** no new external estimate changes the actual-Wilson `OPEN` status of literal L10/`(E1)`/CFN or the coefficient `B_eff`.

---

## 10. Files, checks, reproducibility, and limits

From this directory:
```
python3 cfn_breach_checks.py
```
Output in `cfn_breach_checks.log`: **SUMMARY PASS=58 FAIL=0** (pure Python 3 stdlib: `fractions`, `math`; no external files). Sections:
1. Constants & exact rational identities; Laurent scheme change exact through `O(y^-4)` (`d0=−A`, `d1=−B` invariant in two random rational tuples).
2. Sharpened cohomology: exact scalar identities/bounds for four `(λ,ℓ,Q,r)`; `C_a 4→10/3`, `Lip 6→14/3`; exact nonlinear quadratic truncation identity (`N=8`, residual `0`) and contraction.
3. Explicit `C_v=764/9`; exact rational toy orbit (`v²|e|≤84.89`, `u|v−u|≤10/3`, attained); 200-step float orbit (`max v²|e|=0.052`); physical `u²|res|=22` growth.
4. `k_*` direct `7`, formula `10` (`U_*=10`); `C_r` correction `k_*: 10→0` at `C_r=1000`; `M=32,u0=200` gives `k_*=0` and erratum vs `k_*=55`.
5. `θ_k` alternating exact moving coboundary `B=11/20`; symmetric `B_L±0.2` exact coboundary, structural bounds, tuned orbit `u_N=9.995982` (`h=10,N=2000`), original-coordinate residual ratios diverge; adapted `F_k,c_k` stationary `a`; block-drift unbounded primitive and terminal deviation table.
6. Formal Fatou coefficients `d1=−3/2,d2=5/6,d3=−17/36,d4=73/240`, exact cancellation through `x^{11}`.
7. Threshold `T1 log10 u=29.7934`, `T2 log10 h=72.526`, `S(1e40)=6.446×10^{23}`.

**Limits / red flags.** No proof of `(O4a),(O4b+),(O4c),(LOC2*)`, tail contraction `(F1-lin),(CH2)`, `(SI+)`, `B_eff≤B_L`/`=B_L`, actual Wilson `(L1)-(L4)`, literal L10, Smith `E`, `(I1)/(I2)`, UV transfer, or mass gap. All toy/counterexample models are finite-dimensional/scalar/local-Gaussian classes, not 4D SU(2) Wilson RG. Thresholds T1-T5 are route/proof-envelope values, not dynamical lower bounds. earlier working reports/report readings are from extracted TeX/text, not print-verified. Do not describe moving-CFN rescue of periodic `θ_k` as proving Theorem T under `(SI)`; it only shows the larger moving-coordinate class has a fixed mean coefficient, while the stationary statement (`c(δ)` fixed, `a(δ)` fixed) fails under `(SI)`. Do not convert any model check into an actual-Wilson claim.

---

## 11. Public submission status and credits

Submission prepared via the private inbox (never editing `the public repository`):
```
python3 the release process/submit_public.py --wave report --slot report \
  --title "Centered-feedback normal form under (SI+): moving coboundaries, sharp constants, and L10 obstructions" \
  --summary "Opening 30 B3: moving-coboundary CFN theorem, sharp cohomology constants, transient-layer erratum, periodic-rescue and block-drift counterexamples; literal L10 for actual Wilson remains OPEN." \
  --theme existence --src the working archive --dest research/report.md \
  --results-note "report: moving-coboundary CFN (bounded moving coboundary iff fixed-coefficient normal form up to transient), sharp cohomology constants 1/(1-rho^2), k_* C_r erratum; periodic theta_k rescued with mean B; block-drift shows bounded primitive is necessary; actual-Wilson L10 still OPEN."
```
(Exact command/status recorded in final reply; if the submission script is unavailable, this report and checks remain in the slot directory.)

**Credits (external, accurate):** Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), and an external public claim Nov 15 informal `an external public claim-informal-20261115`; L. Alpoge and E. Sussman, `Yang--Mills-LLM-experiment` (cite only, no licence, no files copied); KITP Yang-Mills Working Group statements 3-4; Smith, Zenodo 24094979 (CC-BY-4.0); Balaban 1982/1984-88; da Silva Jr, Zenodo 25508176 (MIT); `arhancanli/yang-mills-mass-gap` (no licence; cite only); M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); A. Francescato, Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); J. Piazza & H. Shen arXiv:2610.35286; T. Misumi arXiv:2612.00849; R. Nissim arXiv:2510.22788; Yi Yu Zenodo 25530047 (no licence); rStation papers (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, cite only); `hairer/humanise-yang-mills` (CC-BY-4.0); S. Armstrong `scottnarmstrong/yang-mills-informalization` and `balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0); internal corpus earlier working reports/earlier working reports/report..244/report/291/294 and report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
