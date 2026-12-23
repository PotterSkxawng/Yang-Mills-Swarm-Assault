# report - B2 Breach-Independent: Opening 30 (Literal L10 / E1 / L10-NF)

**Slot:** report · **Role:** B2 Breach-Independent · **Date:** 2026-12-23

**Labels (strict):** `QUOTE` = cited from audited corpus; `PROVED` = complete algebra/analysis here in the explicitly stated model class; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite float check, never gauge evidence; `COUNTEREXAMPLE` = explicit model-class failure, not 4D Wilson unless stated; `OPEN`; `RED FLAG`.

---

## 0. Bottom line

1. **No unconditional claim about actual 4D SU(2) Wilson.** Literal L10, `(SI+)`, `(L10-NF)`, `(CFN)`, `B_eff≤B_L`/`=B_L`, `(O4c)/(LOC2)`, Smith's named readings, `E`, `(I1)/(I2)`, UV transfer, and mass gap all remain `OPEN`. Every gauge-theoretic implication below is `PROVED-CONDITIONAL` on the repaired report Theorem T inputs (with report's `(SI+)`) or on the black-box `(L10-NF)` package. Every new unconditional result is in an explicit finite-dimensional/scalar or abstract model class and is not gauge theory.

2. **Independent second-method derivation of CFN and sharpened constants (`PROVED`).** Instead of merely reusing the cohomological coordinate `v=u+a(δ)/u`, we construct the scalar **modified Fatou potential**
   `Ψ(u,δ):=Φ_{B_eff}(u)+a(δ)/(A_L u)`,
   prove `Ψ_{k+1}−Ψ_k=−1+O(v_k^{-2}(1+\log v_k)^{M})` directly on the skew product, and verify `Ψ=Φ_{B_eff}(v)+O(v^{-2})`. For linear tail `L` with `‖L‖≤ρ<1` and quadratic feedback `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`, we prove the sharpened vector bounds
   `|a(δ)| ≤ ‖ℓ‖r/(1−ρ) + ‖Q‖r²/(1−ρ²)`,
   `Lip_{B_r}(a) ≤ ‖ℓ‖/(1−ρ) + 2‖Q‖r/(1−ρ²)`,
   improving report's coarse `(‖ℓ‖r+‖Q‖r²)/(1−ρ)` and `(‖ℓ‖+2‖Q‖r)/(1−ρ)` by the factor `1/(1+ρ)` on the quadratic part; scalar rational examples show both bounds are **attained** (`332/45 < 124/15`, `206/45 < 82/15`). We also re-derive the exact CFN leading residual identity `e_j=A_L a(Lδ_j)/v_j²+O(v_j^{-3})` for the exact linear-tail model, and confirm it with exact `Fraction` evaluations.

3. **New sharp step-heterogeneity theorem for `(SI+)` (`PROVED`; `PROVED-CONDITIONAL` in the CFN model).** report showed `(SI)` does not imply step-homogeneity of `c_{2,k}` and repaired it by `(SI+)`: `c_{2,k}≡c_2`. We isolate exactly what replaces `(SI+)` for **containment/pinning** versus for the **fixed-step per-step estimate**:
   - Write `c_{2,k}(δ)=c_2(δ)+ε_k` with fixed `c_2` and deterministic step heterogeneity `ε_k`. Along a tube orbit in the CFN coordinate, the extra drift is exactly `−(1/A_L)Σ_{k<N} ε_k/u_k` plus uniformly bounded `O_{U_*}(1)` remainder. Hence containment/pinning follows from the **weighted summability** condition `sup_N|Σ_{k<N}ε_k/u_k|<∞`, not from pointwise decay `ε_k→0`.
   - **Sharp log-log boundary (`PROVED` in the exact scalar tuned class):** for `ε_k=(1+\log(k+e))^{-α}`, `α>0`, and the exact two-loop-tuned forward family,
     - `α≥1`: `Σ_{k<N}ε_k/u_k` is uniformly bounded (at `α=1` it converges slowly to a finite constant); containment/pinning holds with barrier deficit enlarged by `O(1/A_L)`.
     - `0<α<1`: `Σ_{k<N}ε_k/u_k=Θ((\log N)^{1−α})→∞`, and the tuned orbit exits every fixed tube `{u≥U_*}` for all sufficiently large `N`, even though `ε_k→0`, `b_k≡A_L`, and every structural constant is uniform.
   - **Fixed-step `(E1)`/`(NF1′)` is strictly more fragile:** for every `α>0` and every fixed step `k`, `ε_k>0`; along exact shooting with fixed early `k` and terminal depth `N→∞`, `u_k→∞` and the residual ratio `ε_k u_k/(1+\log u_k)^M→∞` for every fixed `M`. Thus exact `(SI+)` (or `ε_k=O(1/u_k)` with uniform constant) is needed for a fixed-coefficient per-step expansion at *every* step, while a much weaker weighted condition suffices for containment/pinning.
   - **Oscillatory heterogeneity (`PROVED` in scalar class):** if `ε_k=(-1)^k` (or any bounded sequence with bounded partial sums), summation by parts gives `|Σ_{k<N}ε_k/u_k|≤2M/U_*` uniformly; containment holds even though `ε_k` does not converge and absolute summability fails. Thus signed weighted boundedness, not absolute summability, is the right sufficient condition.

4. **Minimal local lemma refinement `L_min^Σ` (`PROVED-CONDITIONAL`; minimality `PROVED`/`COUNTEREXAMPLE` in model classes).** report's `L_min` (fixed `c_2`, contraction, coefficient sign) is sufficient but not minimal for containment: replace `(SI+)` by `(L4Σ)` weighted summability of the step heterogeneity (and, for containment alone, `Lip(F)≤ρ<1` can be replaced by `(NF-sum)` as in report). The independent clauses remain: localized one-step expansion, tail control/summability, and the coefficient inequality/equality `B_eff≤B_L` / `=B_L`. Every omitted clause fails in an explicit model: `ε_k=(1+\log(k+e))^{-α}` with `α<1` kills containment; alternating/step-dependent `c_{2,k}` kills fixed-step `(E1)`; Jordan tail kills spectral-radius-only normal form; finite jets cannot decide `(L3)`; report Gaussian models keep `B_eff` free.

5. **Scale/volume uniformity verified and reproduced (`NUMERICAL` + `PROVED` algebra).** Independent bisection reproduces report's normalized thresholds: T1 pointwise `log10 U_*=30.032` (`L=3`) / `29.793` (`L=13`); T3 auxiliary-torus gate `log10 U_*=332.330` (`L=3,c_ℓ=32`) / `420.376` (`L=13,c_ℓ=32`); T4 actual-torus `log10(4^{16}S^{64})=28.899` (`S=2`), `67.431` (`S=8`); T5 transient visibility `log10 U_*=70.896`. These remain thresholds of the displayed proof/route envelopes, not Wilson dynamics. Our uniformity statement keeps exact `(N,k,torus,history)` uniformity once the data are fixed, but is not numerical volume-uniform below T3/T4 unless localized `(LL1-local)/(LOC2*)` is proved.

6. **External audit (using report survey as verified metadata; no external input closes this opening).** an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) is an existence-only Lean package with no unique infinite-volume limit and no mass gap; the November informal/related packages do not supply `(SI+)`, `(O4b+)`, `(O4c)`, or `B_eff`. Alpöge-Sussman (no licence; cite only) is existence/subsequential only. Smith Zenodo 24094979 (CC-BY-4.0) is conditional on open Hypothesis 10.16 / one-box defect and does not prove a two-loop step. `arhancanli/yang-mills-mass-gap` (no licence; WIP conditional reduction, threshold `0.058`, small box up to `b≤0.91`, "mass gap NOT proved", internal AI referees only) is a candidate cross-check, not an input. da Silva Jr Zenodo 25508176 (MIT) reduces to an open seed `D_ret(L)≤0.058` for some even `L≥256`. Balaban 1982/1984-88 remain the classical RG source; no primary print verification is added here. Shoal issue #8/#11 confirm statement/replay limits; Clay problem remains `OPEN`. None of these is treated as proof.

---

## 1. Inherited state and exact target (read-only)

### 1.1 Pinned constants (`PROVED` arithmetic / `QUOTE`)

Pinned normalization: `G=SU(2)` fundamental, `u_k=g_k^{-2}=β_W=4x`, odd block factor `L` (`L≥13` in Smith; `L=3` illustrative), recursion `u_{k+1}=u_k−β^B_{k+1}`. Constants (`research/L10_LITERAL.md` §1.1-1.2; report exact intervals; earlier working reports):
```
c_G=11/(3π²),   c_*=17/(3π⁴),   γ₂=c_*/c_G²=51/121,
A_L=c_G log L,  B_L=c_* log L,   B_L/A_L=17/(11π²),
```
with exact rational relation `(11/3)²(51/121)=17/3`. For `L=3`: `A_L=0.408146557324`, `B_L=0.063910560808`; for `L=13`: `A_L=0.952906917896`, `B_L=0.149213105998`. `B_L/A_L` is independent of `L`.

### 1.2 Repaired Theorem T (`QUOTE`/`PROVED-CONDITIONAL`; `OPEN` for actual Wilson)

report Theorem T (`research/L10_E1.md`; agent copy `the working archive`) yields, conditionally on `(B1)-(B3)(d)`, `(B5′)`, `(F1-lin)`, `(CH2)`, `(OC)=((O4a),(O4b+),(O4c) via (LOC2*))` and the repaired hypothesis **`(SI+)`** of report (not `(SI)` alone): there are a localized Banach tail space `E`, a reference `R_*^G`, and constants `r,U_*,ρ<1,C_r,C_ψ,C_ℓ,C_Q` such that with `δ_k:=R_k−R_*^G∈B_r`, `M_r=32`, `M_ψ=0`, for all admitted steps `k` with `u_k≥U_*`:
```
(NF1′) β^B_{k+1} = A_L + [B_eff + ℓ(δ_k) + Q(δ_k,δ_k)]/u_k + r_k,
        |r_k| ≤ C_r u_k^{-2}(1+\log u_k)^{32};
(NF2)  δ_{k+1} = Lδ_k + Ψ_k(δ_k),   Lip(L) ≤ ρ < 1,   ‖Ψ_k(δ)‖ ≤ C_ψ/u_k;
(NF3)  ρ r + C_ψ/U_* ≤ r;   (NF4)  (|B_eff|+‖ℓ‖r+‖Q‖r²)/U_* + C_r U_*^{-2}(1+\log U_*)^{32} ≤ A_L/2.
```
Here `(SI+)` adds full step-homogeneity `c_{2,k}≡c_2` (not only `G_k≡G`, `b_k≡b`, `L_k≡L`), making `B_eff=c_2(R_*^G)` a single step/history/torus-independent constant; report's exact local Gaussian counterexample `θ_k∈{0,1/2}` breaks fixed `B_eff` under `(SI)` alone. report also fixes `δ_0=R_0−R_*^G∈B_r` (not `R_0∈B_r`) and requires uniform-in-`R` `(O4c)`/norm control on `R_*^G+B_r`; `(F2)` is unused.

### 1.3 Three inequivalent targets (`QUOTE`, earlier working reports)

- **(T1) Forward containment `(L10-B)`:** normal-form tube `(NF1′)-(NF4)` plus `B_eff≤B_L`; conclusion `u_N≥h−C_h†` for all `N`.
- **(T2) Two-sided normal-form window:** `B_eff=B_L`, in CFN coordinate `v` (and in physical `u` up to `O(1/h)`); conclusion `|u_N−h|≤C_h†`, `|v_N−h|≤2A_LΔ(h)`.
- **(T3) Literal original-coordinate pointwise `(E1)`:** strictly stronger; requires `c_2(R_k^G)≡B` along the Gaussian orbit (equivalently transient feedback vanishes / centered initial tail), and fails in the exact block-map class when it does not (report Prop. 4.2/§5.1; report §4; report minimax `inf_B sup_k|c_{2,k}−B|=1`).
The 31-node consumer DAG is acyclic; `(E1)` is a terminal node and Smith exact shooting/UV transfer do not consume it (report `PROVED` graph audit). `B_eff≤B_L`/`=B_L` is logically independent of the structural package (report Theorem A1; report finite-jet rational obstruction for `M=0..4`).

### 1.4 CFN theorem inherited (`QUOTE`, report; sharpened here)

report defines `a(δ)=−Σ_{n≥0}[c(L^nδ)−B_eff]` and proves `a(Lδ)−a(δ)=c(δ)−B_eff`, `v_k=u_k+a(δ_k)/u_k` obeys `v_{k+1}=v_k−A_L−B_eff/v_k+e_k` with `|e_k|≤C v_k^{-2}(1+\log v_k)^{32}`, and derives the equivalence `[uniform second-order estimate in v with coefficient B] ⇔ B=B_eff`. Its constants `C_a=(‖ℓ‖r+‖Q‖r²)/(1−ρ)`, `Lip(a)≤L_c/(1−ρ)` are valid but not sharp for quadratic `Q`. report already gives the exact scalar `v^{-2}` leading coefficient; we give the vector constants and an independent potential proof below.

---

## 2. Independent second method: modified Fatou potential and sharp CFN constants

### 2.1 Sharp cohomology bounds (`PROVED`)

**Lemma 2.1.** Let `E` be a real Banach space, `L∈End(E)` with `‖L‖≤ρ<1`, `r>0`, `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)` with `ℓ∈E^*`, `Q:E×E→R` bounded symmetric bilinear, `‖ℓ‖≤L_ℓ`, `‖Q‖≤C_Q`. Define
```
a(δ) := −Σ_{n=0}^∞ [ ℓ(L^nδ) + Q(L^nδ,L^nδ) ],     δ∈B_r.
```
Then the series converges uniformly and absolutely on `B_r`, `a(0)=0`, `a(Lδ)−a(δ)=ℓ(δ)+Q(δ,δ)=c(δ)−B_eff`, and
```
C_a^# := ‖ℓ‖r/(1−ρ) + ‖Q‖r²/(1−ρ²)          ≥ sup_{B_r}|a|,
L_a^# := ‖ℓ‖/(1−ρ) + 2‖Q‖r/(1−ρ²)            ≥ Lip_{B_r}(a).
```
**Proof.** Bound `|ℓ(L^nδ)|≤L_ℓ ρ^n r` and `|Q(L^nδ,L^nδ)|≤C_Q ρ^{2n}r²`; sum the geometric series. For Lipschitz:
`|Q(L^nδ,L^nδ)−Q(L^nδ',L^nδ')|=|Q(L^n(δ−δ'),L^n(δ+δ'))| ≤ C_Q ρ^n‖δ−δ'‖·2rρ^n`, then sum `2C_Q r Σρ^{2n}`; add `Σ L_ℓ ρ^n`. Telescoping gives the identity. ∎

**Sharpness (`PROVED`; checks §2).** Take scalar `E=R`, `L=λ` (`ρ=λ`), `c(δ)=B_eff+ℓδ+Qδ²` with `ℓ,Q≥0`, `0<r`. Then `a(r)=−ℓr/(1−λ)−Qr²/(1−λ²)`, so `C_a^#` is attained at `δ=r`; `|a'(r)|=ℓ/(1−λ)+2Qr/(1−λ²)` attains `L_a^#`. At `λ=1/2, ℓ=7/5, Q=1/3, r=2`: sharp `C_a^#=332/45=7.3778` vs report's `124/15=8.2667`; sharp `L_a^#=206/45=4.5778` vs coarse `82/15=5.4667`. Both sharp values equal the actual exact sup/Lipschitz on `[-2,2]` in `checks.py`.

**Remark.** For nonlinear contractions `F` one only has `Lip(F^n)≤ρ^n`, so the quadratic bound loses the `1+ρ` sharpening; the actual `(NF2)` has linear `L`, so Lemma 2.1 applies to Theorem T.

### 2.2 Modified Fatou potential (`PROVED-CONDITIONAL` on repaired Theorem T)

**Proposition 2.2.** Under `(NF1′)-(NF4)` with `(SI+)` and `Lip(L)≤ρ<1`, set
```
v_k := u_k + a(δ_k)/u_k,        Ψ(u,δ) := Φ_{B_eff}(u) + a(δ)/(A_L u),
```
where `a` is from Lemma 2.1. Then for `u_k,u_{k+1}≥U_*/2` and `U_*` large:
1. `|v_k−u_k|≤C_a^#/u_k`, `Ψ(u,δ)=Φ_{B_eff}(v)−B_eff a(δ)/(A_L²u²)+O(u^{-4})`, so `|Ψ−Φ_{B_eff}(v)|≤C/u²`.
2. With `R_k:=a(δ_{k+1})−a(δ_k)−[c(δ_k)−B_eff]`, one has `|R_k|≤L_a^# C_ψ/u_k` and
   ```
   e_k := v_{k+1}−v_k+A_L+B_eff/v_k
        = R_k/u_k + r_k + a(δ_{k+1})(1/u_{k+1}−1/u_k) + B_eff(1/v_k−1/u_k)
        = r_k + R_k/u_k + A_L a(δ_{k+1})/(u_k u_{k+1}) + O(u_k^{-3}),
   ```
   hence `|e_k|≤C v_k^{-2}(1+\log v_k)^{32}` uniformly in step/depth/torus/history.
3. Consequently the scalar potential drift satisfies
   ```
   Ψ_{k+1}−Ψ_k = −1 + O(u_k^{-2}(1+\log u_k)^{32}),
   ```
   and the barrier/tube/pinning conclusions of `L10_LITERAL` Theorem 3.5 hold in both coordinates.

**Proof sketch (complete algebra).** From `a(δ_{k+1})−a(δ_k)=c(δ_k)−B_eff+R_k` and `u_{k+1}=u_k−A_L−c(δ_k)/u_k+r_k`, substitute into `v_{k+1}−v_k`:
```
v_{k+1}−v_k = u_{k+1}−u_k + a(δ_{k+1})/u_{k+1} − a(δ_k)/u_k
 = −A_L−c(δ_k)/u_k+r_k + [a(δ_{k+1})−a(δ_k)]/u_k + a(δ_{k+1})(1/u_{k+1}−1/u_k)
 = −A_L−B_eff/u_k + R_k/u_k + r_k + a(δ_{k+1})(1/u_{k+1}−1/u_k).
```
Use `1/u_{k+1}−1/u_k=(u_k−u_{k+1})/(u_k u_{k+1})=A_L/(u_k u_{k+1})+O(u_k^{-3})` (since `c(δ_k)=O(1)` and `r_k=O(u_k^{-2}log^M)`), and `1/v_k−1/u_k=−a(δ_k)/(u_k² v_k)=O(u_k^{-3})`. This yields the displayed `e_k`; replacing `u_k` by `v_k` in the `O(u_k^{-2}log^M)` bound loses only constants. For `Ψ`: `Φ_{B_eff}(u_{k+1})−Φ_{B_eff}(u_k)` by Lemma 3.3 of `L10_LITERAL` with error `e=r_k` and `ℓ(δ_k)`? Better: use item 2 and `Φ_{B_eff}(v_{k+1})−Φ_{B_eff}(v_k)=−1+Φ'_{B_eff}(v_k)e_k+O(e_k²)`; `Φ'≤2/A_L`, and `e_k=O(v_k^{-2}log^{32}v_k)`; since `Ψ=Φ_{B_eff}(v)+O(v^{-2})`, its drift is `−1+O(v_k^{-2}log^{32}v_k)`. The perturbation `Ψ` is near-identity and equivalent to `Φ_{B_eff}(v)` for barriers since both have derivative `1/A_L+O(u^{-2})`. ∎

**Remark (equivalence).** `Ψ` is a genuine alternative Lyapunov/Fatou potential: it avoids explicitly inverting `v(u,δ)` in the barrier and shows directly that the only effect of the feedback is a scalar coboundary. It agrees with report's CFN coordinate to `O(u^{-2})`; the leading drift error is unchanged.

### 2.3 Exact leading CFN residual (`PROVED`; checks §3)

For the exact linear-tail model `u'=u−A−c(δ)/u`, `δ'=Lδ`, the calculation above simplifies exactly (`R=0,r=0`):
```
e := v'−v+A+B_eff/v = a(Lδ)(1/u'−1/u) + B_eff(1/v−1/u)
   = a(Lδ)(1/u'−1/u) − B_eff a(δ)/(u²v).
```
The first term is `A a(Lδ)/(u u')=A a(Lδ)/u²+O(u^{-3})`, the second is `O(u^{-3})`; since `u=v+O(v^{-1})`,
```
e = A a(Lδ)/v² + O(v^{-3}),        K(δ):=A a(Lδ) is the intrinsic CFN v^{-2} coefficient.
```
`K` is intrinsic to the bounded CFN coordinate: if `a~` is another bounded solution with `a~(0)=0` of `a~(Lδ)−a~(δ)=c(δ)−B_eff`, then `h=a~−a` satisfies `h(Lδ)=h(δ)`; boundedness and `Lip(L)≤ρ<1` force `h` constant, and `h(0)=0` gives `h≡0`. In scalar form `λ,ℓ,Q`:
`K(δ)=−A[ℓλδ/(1−λ)+Qλ²δ²/(1−λ²)]`.
Exact `Fraction` checks at `A=2/5,B_eff=3/2,ℓ=7/5,Q=1/3,λ=1/2,δ∈{1/2,−2/5}` confirm `v²e→A a(λδ)` with errors decaying like `1/v` (`−131/450`, `244/1125`). This shows the quadratic-feedback CFN remainder can be taken with `M_r=0` in the exact model (already noted scalar-wise in report §5), and the leading coefficient is explicit and cannot be improved without changing the target coefficient/coordinate.

---

## 3. What `(SI+)` really does: step heterogeneity, weighted summability, sharp threshold

report proved `(SI)` is insufficient for a fixed `c(δ)`: its local Gaussian model with `θ_k=0` even, `1/2` odd has `B_eff(k)=3/10` or `4/5`, all structural bounds uniform, and no fixed `B_eff` works. They also noted a convergent `θ_k=2^{-k}` still fails the fixed-step `O(u^{-2}log^M)` expansion at fixed `k`. The following independent model-class analysis answers the natural follow-up: **which weakening of `(SI+)` still suffices for containment/pinning, and where is the sharp boundary?** All statements here are `PROVED` in the stated model class and `PROVED-CONDITIONAL` for the full CFN/tail setting.

### 3.1 Model Hε and exact drift identity

Fix `A=A_L`, `B=B_L`, and fixed data satisfying report `(L1)`, `(L2)` with `B_eff=B_L` and cohomology primitive `a` for `c_2(δ)=B_L+ℓ(δ)+Q(δ,δ)`. Replace the fixed step coefficient by
```
c_k(δ) := c_2(δ) + ε_k,        ε_k∈R deterministic,   |ε_k|≤C_ε,
u_{k+1} = u_k − A − c_k(δ_k)/u_k + r_k,      |r_k|≤C_r u_k^{-2}(1+\log u_k)^{M_r},
δ_{k+1} = Lδ_k+Ψ_k(δ_k),                     Lip(L)≤ρ<1, ‖Ψ_k‖≤C_ψ/u_k.
```
Thus `b_k≡A_L`, `(NF2)-(NF4)` data are unchanged, and only the pure-background coefficient functional `c_{2,k}(0)` is allowed to vary by `ε_k`; `ε_k≡0` is exactly `(SI+)` in this normalization.

**Proposition 3.1 (heterogeneous CFN identity; `PROVED`).** Set `v_k=u_k+a(δ_k)/u_k`. Then with `e_k` the fixed-c residual of Proposition 2.2,
```
v_{k+1}−v_k = −A − B/v_k − ε_k/u_k + e_k,     |e_k|≤C v_k^{-2}(1+\log v_k)^{M},   M=32.
```
In particular, along any tube orbit (`u_k≥U_*`, `δ_k∈B_r`),
```
Φ_B(v_N) = Φ_B(v_0) − N − (1/A) Σ_{k=0}^{N−1} ε_k/u_k + E_N,       |E_N|≤C^0(U_*),
```
with `C^0(U_*)` independent of `N,h,δ_0` (the sum of `|e_k|` is bounded by a convergent series using the backward linear lower bound for `u_k`).

**Proof.** Re-run the Proposition 2.2 algebra with `c(δ_k)` replaced by `c_2(δ_k)+ε_k`: the `c_2` part cancels against `a(δ_{k+1})−a(δ_k)` exactly as before, leaving `−B/u_k−ε_k/u_k+R_k/u_k+r_k+a(δ_{k+1})(1/u_{k+1}−1/u_k)`. Subtract `B/u` vs `B/v` etc. gives the formula. Sum the one-step Fatou bound of `L10_LITERAL` Lemma 3.3; the error terms sum to `O(Σ u_k^{-2}(1+\log u_k)^M)≤C^0(U_*)<∞` because along a tube `u_j ≥ U_*+(A/2)(N−j)` (from `(NF4)` decrement `∈[A/2,3A/2]`). ∎

**Corollary 3.2 (effective coefficient, `PROVED`).** For an orbit of model Hε, the *only* `N`-dependent order-`1` effect of the step heterogeneity is the weighted scalar sum
```
S_N := Σ_{k=0}^{N−1} ε_k/u_k.
```
In particular:
- If `S_N` is unbounded above (`+∞`), then under the tuned family `v_0=Φ_B^{-1}(Φ_B(h)+N)` the orbit exits every fixed tube for all large `N` (same barrier contradiction as Theorem 3.5(3), with `B` unchanged and `D=0`).
- If `sup_N|S_N|≤C_h<∞`, the barrier of `L10_LITERAL` Lemma 3.4 goes through with `Δ(h)` replaced by `Δ(h)+2C_h/A`, giving containment and pinning for `h≥h†(C_h,data)` uniformly in `N`.
- If `S_N→−∞`, the identity forces `Φ_B(v_N)→+∞` along any tube orbit, so terminal pinning `|v_N−h|≤C` fails; containment alone may still hold if the orbit remains in the tube.
- If `S_N→S_∞` finite, containment/pinning hold for large `h` with the enlarged barrier, and the terminal location is shifted by `O(S_∞)`, independent of `N` once `N` is large.

**Minimal sufficient conditions for `sup_N|S_N|<∞` (`PROVED`).**
(a) `Σ_{k≥0}|ε_k|<∞` (since `u_k≥h` in the intended tube); (b) more generally `ε_k` with bounded partial sums `M:=sup_K|Σ_{k<K}ε_k|<∞` and `1/u_k` monotone along the orbit: summation by parts gives `|S_N|≤2M/U_*` (since `w_k=1/u_k` increases and `w_k≤1/U_*` along a tube; with target near `h`, `≤2M/h` up to transient). This includes non-decaying alternating `ε_k=(-1)^k`. (c) `ε_k=O(1/u_k)` uniformly (asymptotic homogeneity) gives `|S_N|≤CΣ1/u_k²≤C'/U_*`. Note condition (a) is not necessary; condition (b) is signed, not absolute.

**Necessity in the scalar model (`PROVED`).** For `δ=0`, `r_k=0`, `B=B_L`, `ε_k≥0`, the identity becomes exact up to the `Φ_B` `u^{-2}` term:
`Φ_B(u_N)=Φ_B(u_0)−N−(1/A)S_N+C_mΣu_k^{-2}+O(Σu_k^{-3})`, with `|S_N|`; if `S_N→∞` and the orbit remained in `{u≥U_*}` for all `N`, then at `N→∞` the LHS is bounded below on `[U_*,∞)` while RHS `→−∞`, contradiction. Thus `sup_N S_N<∞` is necessary and sufficient for containment (given `ε_k≥0`) in this scalar class; for pinning with sign-changing `ε_k`, `sup_N|S_N|<∞` is necessary along admitted tube orbits by the same identity (else some subsequence makes `Φ_B(u_N)−Φ_B(h)` unbounded in absolute value, violating pinning).

### 3.2 Sharp log-log threshold (`PROVED` in exact scalar tuned class; `PROVED-CONDITIONAL` in Hε)

**Theorem 3.3.** Let `A=A_L>0`, `B=B_L>0`, `h≥1`, and for `α>0` set
```
ε_k := (1+\log(k+e))^{-α} > 0   (k≥0),      u_{k+1} := u_k − A − (B+ε_k)/u_k,
u_0 := u_0^{(N)} := Φ_B^{-1}(Φ_B(h)+N)       (two-loop-tuned initial value).
```
Then for every fixed tube lower bound `U_*` large (e.g. `U_*≥2B/A+2`) and fixed `h`:
1. **`α≥1` (bounded drift; containment/pinning).** If the orbit remains in `{u≥U_*}` through `N`, then
   ```
   S_N = Σ_{k=0}^{N−1} ε_k/u_k ≤ C_α(U_*)/A
   ```
   uniformly in `N`. Consequently, for `h` above a fixed barrier floor `h†(α,U_*,data)`, the tuned orbit stays in the tube for every `N` and `|Φ_B(u_N)−Φ_B(h)|≤Δ(h)+2C_α/(A²)`; in particular `|u_N−h|≤C_h` uniformly in `N`. At `α=1`, `S_N` converges slowly to a finite limit (numerically `S_{4000}≈1.23` for `A=A_L(3),B=B_L(3),h=20`, strictly below `1/A≈2.45`), so the terminal offset is an `O(1)` shift, not a divergence.
2. **`0<α<1` (unbounded drift; tube exit for all large `N`).** If the orbit remains in `{u≥U_*}` through `N`, then
   ```
   S_N ≥ c_α (log N)^{1−α} → ∞       (c_α>0).
   ```
   Hence for every fixed `U_*` (`h` fixed, `U_*` large), and all sufficiently large `N`, the tuned orbit exits `{u≥U_*}` at some step `k≤N`. In particular no uniform forward containment holds even though `ε_k→0`, `b_k≡A_L`, and every stepwise bound is uniform.
3. **Fixed-step pointwise estimate (`(E1)`/`(NF1′)`) breaks for every `α>0`.** For each fixed `k`, `ε_k>0`. Along exact-shooting histories with terminal `h` and depth `N→∞`, `u_k→∞` at fixed `k`, and
   ```
   | ε_k/u_k | / [ u_k^{-2}(1+\log u_k)^M ] = ε_k u_k/(1+\log u_k)^M → ∞
   ```
   for every fixed `M` and every fixed candidate `B` (the `B`-dependent residual adds a constant numerator). Thus no fixed-coefficient per-step `O(u^{-2}(1+\log u)^M)` estimate in the original or CFN coordinate holds for all steps unless `ε_k=0` identically (or `ε_k=O(1/u_k)` with uniform constant, which is compatible with fixed-step `u_k^{-2}` estimates).

**Proof of Theorem 3.3.**
- *Part 1 (`α≥1`).* Assume `u_j≥U_*` for `j≤N` with `U_*` large so `U_*²>B+1` and `U_*≥B/A`. Since `u_{j+1}=u_j−A−(B+ε_j)/u_j`, each decrement is `≥A` (`B+ε_j>0`); hence backwards `u_j=u_N+Σ_{m=j}^{N−1}(A+(B+ε_m)/u_m) ≥ U_*+A(N−j)`. Split `S_N` at `j=⌊N/2⌋`:
  - For `j≤N/2`: `u_j≥U_*+A(N−j)≥A N/2`, so `Σ_{j≤N/2} ε_j/u_j ≤ (2/(AN))·N = 2/A` (using `0<ε_j≤1`).
  - For `j>N/2`: `j≥N/2`, so `ε_j≤(1+\log(N/2+e))^{-α}=:E_N`; and `Σ_{j>N/2}1/u_j ≤ Σ_{m=1}^{N/2}1/(U_*+A m) ≤ (1/A)(1+\log(1+N/(2U_*)))`. The product `E_N(1/A)\log(1+N/(2U_*))` is bounded uniformly in `N≥2` for every `α≥1` (for `α=1` it tends to `1/A`; for `α>1` it tends to `0`); for `N<2` finitely many cases give a uniform constant. Hence `S_N≤C_α(U_*)/A`. The barrier of Lemma 3.4 with extra deterministic drift `(1/A)S_N` (summable bound `C_α/A²`) yields containment/pinning for `h≥h†(C_α,data)`.
- *Part 2 (`0<α<1`).* Assume tube holds through `N`. Let `u_j^0` be the unperturbed orbit (`ε≡0`) from the same `u_0`. On `[U_*,∞)` with `U_*²>B+1`, both `f(u)=u−A−B/u` and `f_j(u)=u−A−(B+ε_j)/u` are increasing, and `f_j≤f`; induction gives `u_j≤u_j^0`. The unperturbed orbit satisfies `Φ_B(u_j^0)=Φ_B(h)+N−j` and stays `≥h`; its decrement is `A+B/u_j^0≤A+B/h≤3A/2` for `h≥2B/A`, so backwards `u_j^0=h+Σ_{m=j}^{N−1}(A+B/u_m^0)≤h+2A(N−j)` (for `N−j≥1`, with `h` absorbed into a constant `C_0(h,A)`). Hence `u_j≤h+2A(N−j)≤C_0(1+N−j)` for `j≥N/2`, and for `j∈[N/2,N]`, `ε_j≥c(\log N)^{-α}` (`c>0`, for `N≥4`). Therefore
  ```
  S_N ≥ c(\log N)^{-α} Σ_{j=N/2}^{N−1} 1/[h+2A(N−j)]
       ≥ c'(\log N)^{-α} Σ_{m=0}^{N/2} 1/(h+2A m)
       ≥ c''(\log N)^{-α} · (1/(2A)) log(1+ (A/h)N)
       ≥ c''' (\log N)^{1−α} → ∞.
  ```
  Since `Φ_B(u_N)=Φ_B(h)−(1/A)S_N+O_h(1)` along a tube orbit (Part 3.1 identity for `δ=0`), for `N` large the RHS becomes `<Φ_B(U_*)`, contradiction to `u_N≥U_*` and monotonicity of `Φ_B` on `[U_*,∞)`. Thus exit occurs. ∎
- *Part 3.* Direct formula; `u/(1+\log u)^M` is eventually increasing to `∞` for every fixed `M≥0`. ∎

**Oscillatory corollary (`PROVED` in scalar class).** If `ε_k=(-1)^k` (or any bounded sequence with partial sums `|Σ_{j<K}ε_j|≤M`), summation by parts with `w_k=1/u_k` monotone along the tube gives `|S_N|≤2M/U_*` uniformly; hence containment/pinning for `h` large. This holds even though `ε_k` has no limit and `Σ|ε_k|/u_k` may diverge (in the `(-1)^k` case weighted absolute sum diverges like `(1/A)\log N` if `ε_k=1` but signed sum bounded). Numerically at `A=A_L(3),B=B_L(3),h=20,N=4000`: `max|S_N|=0.02652 < 2/U_*=0.1`; `S_N` oscillates and stays bounded. **Thus the correct condition is signed weighted boundedness `(SUMM)`, not pointwise convergence or absolute summability.**

**Relation to report.** report Theorem 2 proves the same `α≥1` vs `α<1` threshold for a *tail-dependent* feedback `δ_k=(1+\log(k+e))^{-α}` with `δ_{k+1}=ρ_kδ_k`, `ρ_k→1` (uniform contraction failing). Our Theorem 3.3 is an independent second-method analogue for *direct step heterogeneity* `ε_k` in the coefficient `c_{2,k}(0)`, with exact `(SI+)` being the `ε_k≡0` special case. Both share the harmonic/log critical threshold because the drift is `Σ ε_k/u_k` and `u_k` grows linearly backwards along the tuned family. Neither theorem proves anything about actual Wilson `c_{2,k}`.

---

## 4. Minimal local lemma `L_min^Σ` and refined minimality

report's `L_min` (`L1` fixed `c_2`, `L2` contraction+generation, `L3` coefficient matching) is sufficient for CFN normal-form containment/pinning, and earlier working reports add the transient clause for literal `(E1)`. Our model-class analysis refines what is minimal when `(SI+)` is weakened to step heterogeneity:

> **`L_min^Σ` (for the repaired conditional closure; `OPEN` actual Wilson).** Fix odd `L≥13` (or `L≥3` in models). Assume:
> **(L1Σ)** There are a Banach tail space `E`, ball `B_r`, reference `R_*`, constants `A_L>0`, `B_cur∈R`, bounded `ℓ,Q`, `C_r,M<∞`, and deterministic `ε_k` with `|ε_k|≤C_ε`, such that for all admitted steps `k` with `u_k≥U_*`, `δ_k:=R_k−R_*∈B_r`:
> `β^B_{k+1}=A_L+[c_2(δ_k)+ε_k]/u_k+r_k`, `c_2(δ)=B_cur+ℓ(δ)+Q(δ,δ)`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M`, with `b_k≡A_L`.
> **(L2)** `δ_{k+1}=Lδ_k+Ψ_k(δ_k)`, `Lip(L)≤ρ<1`, `‖Ψ_k‖≤C_ψ/u_k`, `(NF3)-(NF4)` hold uniformly (or replace contraction by weighted feedback summability as in report Lemma 1.1 for containment only).
> **(L3)** Coefficient matching: `B_eff:=c_2(R_*)` satisfies `B_eff≤B_L` (T1 containment) or `B_eff=B_L` (T2 pinning).
> **(L4Σ)** Weighted heterogeneity summability: `sup_N|Σ_{k<N}ε_k/u_k|<∞` along admitted tube orbits (sufficient: `ε_k≡0` [exact `(SI+)`], or `sup_K|Σ_{k<K}ε_k|<∞`, or `ε_k=O(1/u_k)`); and for literal per-step `(E1)`/`(NF1′)` in a fixed coordinate, require `ε_k≡0` (or `ε_k=O(1/u_k)` with uniform constant).
> Then:
> - `(L1Σ)+(L2)+(L3)+(L4Σ)` with `B_eff=B_L` implies T2 (pinning in CFN coordinate, and in physical `u` up to `O(1/h)`), and with `B_eff<B_L` implies T1 containment; constants uniform in `N,k,torus,history`.
> - If `(L4Σ)` fails by `S_N→+∞` (with `ε_k` nonnegative or otherwise along a tube), T1/T2 fail (Theorem 3.3(2)).
> - If only T1 containment is wanted, `(L2)` contraction can be replaced by the `(NF-sum)` weighted feedback condition of report Lemma 1.1; contraction is needed for the uniform CFN coordinate/normal-form theorem.

**Minimality / non-redundancy (`PROVED`/`COUNTEREXAMPLE` in stated classes).**
1. **Clause (L3) is independent of all structural/analytic bounds** (`COUNTEREXAMPLE` report exact Gaussian `M(θ,N,s)`, certified in report: `B_eff` free while all structural/`LOC`/normal-form bounds hold; finite jets at Wilson point cannot decide it, exact rational `M=0..4`).
2. **Clause (L4Σ) cannot be replaced by pointwise `ε_k→0`** (`COUNTEREXAMPLE` Theorem 3.3(2) with `0<α<1`: `ε_k→0`, all uniform bounds, yet exit for large `N`). This sharpens report's convergent-`θ_k` observation to a containment-level failure and locates the exact `α=1` boundary.
3. **Literal pointwise `(E1)` needs stronger than (L4Σ):** alternating `ε_k=(-1)^k` satisfies `(L4Σ)` and containment holds, yet fixed-step `(E1)` fails at every step because `ε_k≠0`; conversely `ε_k=O(1/u_k)` satisfies both containment and fixed-step `O(u^{-2})` expansion. This separates the two quantifier targets.
4. **Uniform contraction cannot be replaced by spectral radius `<1` for a dimension-uniform CFN constant** (`COUNTEREXAMPLE` report Jordan tail `L_M=λI+N_M`: `spec=λ<1` but `sup|a|=((1−λ)^{-M}−1)/λ`, `|a(e_M)|=(1−λ)^{-M}`; our sharp Lemma 2.1 also requires `‖L^n‖≤ρ^n` with one norm).
5. **Tail sum closure / `O(1/u)` generation is necessary for the tube** (report q=0 obstruction; report sharp threshold `α≥1` for non-uniform contraction).
Thus the only genuinely new analytic *and* coefficient inputs for actual Wilson remain the same open roots: localized `(LL1-local)` (removing `N_b^6`/T3/T4), print-checked `(B5′)/(F1-lin)/(CH2)/(LOC2*)`, exact `(SI+)` `c_{2,k}≡c_2` (or a proved weighted summability replacement), and `B_eff≤B_L`/`=B_L`. Our theorem does **not** discharge any of them for Wilson; it tells the integrator exactly how much of `(SI+)` is actually needed for each target.

---

## 5. Scale/volume uniformity and saturated checks

### 5.1 Threshold hierarchy reproduced (`NUMERICAL` for roots; definitions `PROVED` algebra)

Using the displayed proof envelopes audited in report and `checks.py` §5:
| Threshold | Defining inequality | Independent value |
|---|---|---|
| T1 pointwise `(NF4)` | `C_r u^{-2}(1+\ln u)^{32}=A_L/4` (`C_r=1`) | `log10 u=30.032` (`L=3`), `29.793` (`L=13`) |
| T2 accumulated barrier | `2S(h)=1/4` (`L=13,M=32,C_F=1`) | `log10 h≈72.53` (report; not recomputed here) |
| T3 auxiliary-torus `N_b≤g^{-1/8}` gate | `4L^8 c_ℓ^4(\ln u/2)^4=e^{\ln u/16}` | `log10 u=332.330` (`L=3,c_ℓ=32`), `420.376` (`L=13,c_ℓ=32`) |
| T4 actual-torus UV gate | `u_0≥4^{16}S^{64}` | `log10 u_0=28.899` (`S=2`), `67.431` (`S=8`) |
| T5 transient visibility | `u^{-1}(1+\ln u)^{32}=1` (`|Δ_0|=C_r=1`) | `log10 u=70.896` |

T2 is quoted from report's exact integral bound; T1/T3/T4/T5 roots are independently re-solved and agree to displayed precision. These are **proof/route thresholds**, not dynamical claims: T3/T4 arise only from the unlocalized `N_b≤g^{-1/8}` route; T1/T2/T5 from the crude `M=32` remainder and displayed barrier sum. Localized `(LL1-local)` with no `N_b` factor removes T3/T4; lowering `M` moves T1/T2/T5 by many orders of magnitude (e.g. T1 `log10 U_*` drops from `29.8` at `M=32` to `1.69` at `M=4`, `0.31` at `M=0` for `L=13`; report table).

### 5.2 Uniformity statement (`PROVED-CONDITIONAL`; `OPEN` for actual Wilson constants)

Conditional on `(L1Σ)-(L4Σ)` with fixed data `(A_L,B_L,U_*,r,ρ,C_ψ,C_r,M,ε_k,...)`:
- constants are **logical-uniform** in depth `N`, step `k≤N`, tower/torus, and admitted history; `h†,C_h†` depend only on data, `h`, `δ_0` and the weighted heterogeneity bound `C_h^S` (not `N`);
- this is **not** numerical uniformity in unbounded `L,torus size,volume` unless the analytic constants are themselves `L,S`-uniform. report showed T3 scales as `L^{128}c_ℓ^{64}\log^{64}`, T4 as `S^{64}`, and Smith Prop. 4.32 has a volume-exponential `e^{32E_*S^4}` displayed constant; hence any claim of uniform-in-volume/tower constant without localized estimates is unsupported;
- our heterogeneity bound at `α=1` (`S_N≤C/A` uniformly in `N`) is uniform in `N` for each fixed `h,U_*`; at `α<1` failure is uniform (exit for all large `N`) but the exit depth scales like `N≳exp((C/U_*)^{1/(1−α)})`, astronomically slow near `α=1`.

### 5.3 Saturated counterexamples (`COUNTEREXAMPLE` in model classes; not Wilson)

1. **Critical heterogeneity `α=1` / subcritical `α<1`:** exact scalar model of Theorem 3.3. Numerically for `A_L(3),B_L(3),h=20,N=4000`: `α=0.5` gives `S_N=3.759` and growing (`S_{2000}=3.321`); `α=1` gives `S_N=1.233` with decreasing doubling increments; `α=1.5,2` give `0.413,0.139` bounded; `ε_k=1` at fixed `k` has residual ratio `ε_k u/(1+\log u)^{32}` exceeding `2.2×10^{24}` by `u=10^{100}`. This realizes the threshold and saturates the barrier estimate at `α=1` (a finite nonzero terminal shift is unavoidable, but pinning with `h`-dependent constant survives).
2. **Oscillatory `ε_k=(-1)^k`:** `max|S_N|=0.0265≤2/U_*` at `N=4000`, containment holds while fixed-step `(E1)` fails; shows signed bounded partial sums suffice and absolute summability is not necessary.
3. **CFN constant saturation:** rational scalar example `λ=1/2, ℓ=7/5,Q=1/3,r=2` attains both `C_a^#=332/45` and `L_a^#=206/45`, and exact residual coefficient `K=A a(λδ)` (`−131/450` at `δ=1/2`, `244/1125` at `δ=−2/5`) is nonzero; any claimed CFN bound below these is false in this model class.
4. **Step-homogeneity step-dependence (report):** `θ_k∈{0,1/2}` local Gaussian model satisfies all structural bounds and `(SI)` but has no fixed `B_eff`; combined with Theorem 3.3 (`ε_k→0` still exits for `α<1`) this shows `(SI+)` cannot be relaxed to `(SI)` or to pointwise convergence.
5. **Finite-jet / free-coefficient / transient / Jordan / volume toys** from report/239/240 remain valid model-class counterexamples; none is a 4D Wilson counterexample.

---

## 6. External audit (report verified metadata; no external input)

All external items below are treated as untrusted/claimed unless explicitly metadata-verified; credits as required by report README and report report. **No external item supplies a new estimate closing `(SI+)`, `(L10-NF)`, `B_eff`, `E`, `(H1)`, `(H2)`, or `P`.**

| Source (verified metadata) | What it actually establishes / claims | Bearing on Opening 30 |
|---|---|---|
| **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, `submissions/openai-20261028/submission` (Apache-2.0; 9,477 Lean files) | Committee-validated Lean construction of Wightman QFT from 4D Wilson lattice for compact simple `G`; README/committee state **no unique infinite-volume limit, no mass gap** | Existence/statement-fidelity architecture only; no `(SI+)`, `(O4b+)`, `(O4c)`, `B_eff`, or mass-gap input. Cite commit + Shoal #8. |
| **an external public claim Nov 15 informal / related packages** (`an external public claim-informal-20261115`, `an external public claim-YM-20261104`, QCD, chiral) | Informal continuum construction / related submissions; Shoal notes related-work status, Nov 4 matching row has unproved ghost-loop equality in Lean | No L10 input; do not conflate existence or related work with mass gap. |
| **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5) | Independent rerun/verification protocol; Alpöge-Sussman build `12,589` modules, standard axioms, SU(2), one observable, subsequential, no mass gap; map not a proof | Verification/statement-fidelity context only; no gap/L10 input. Cite URL/issues. |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; 12,591 Lean files) | SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms, asymptotic freedom; no gap | Existence comparison only; do not copy files; no L10 input. |
| **Smith** Zenodo `24094979` (CC-BY-4.0; updated 2026-12-04) | Conditional construction; gap conditional on Hypothesis 10.16; sufficient one-box defect `D_N(h;ℓ0)≤2/137` open; Lean companion; unrefereed | Source of the named Smith readings already audited in earlier working reports/report; no new step-homogeneity or `B_eff` value; remains conditional/`CLAIMED`. |
| **`arhancanli/yang-mills-mass-gap`** (created 2026-12-22; commits through `8e419872`; **no licence → cite only**) | WIP conditional reduction relative to an external public claim Nov 15; threshold `0.058`; Lean step-a threshold `1/46`; small box `2×4³` SU(2) up to `b≤0.91`; "mass gap NOT proved"; internal AI referees only; claimed obstructions (uniformity, Higgs phase, θ=π, odd topological charge) | Candidate cross-check for one-box/purity discussions only; not a proof or estimate for L10/E/H1/H2/P; do not copy. |
| **da Silva Jr** Zenodo `25508176` (MIT; 2026-12-21/22) + SYLforge | Lean reduction to seed `D_ret(L)=2 log Z(L×(2L)^3)−log Z((2L)^4)≤0.058` for some even `L≥256`; seed OPEN; standard axioms | Conditional sibling only; no L10 input. |
| **Balaban 1982/1984-88** (CMP DOIs verified in report) | Classical constructive RG inputs behind Smith/Balaban package; Balaban Theorem 2 proof unpublished in some places | Inherited source; no independent primary-print verification here; actual Wilson readings remain `OPEN`/`PROOF SKETCH WITH GAPS`. |
| **Goldstein-Guevara** scalar QED3 / 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) | Rigorous 3D abelian-Higgs continuum+Hardy gap+Lean formalization (396 files, no sorry), not pure 4D YM | Method/Lean template only; not 4D YM; no L10 input. |
| **Francescato** 3D SU(2) Wilson (Hexagon 2612.00919v3, 2612.03348v2, CC-BY-4.0), **rStation** 20 AI preprints, **One Cube** v7, **v4 six-author**, **Agience/Sessford**, **George**, **Maloney**, **Rémondière**, **Yi Yu Zenodo 25530047**, other flood/claims | Adjacent/lower-dimensional or conditional/unrefereed claims; none proves 4D pure-YM mass gap or L10 step-homogeneity | `CLAIMED`/no-bearing; cite only where unlicensed; do not treat as proof. |

**Audit verdict (`PROVED` metadata/assessment).** report's survey confirms no external source supplies the missing Wilson `(SI+)`, localized one-loop estimate, or coefficient sign/equality. External results do not change any `OPEN` status in this report. Citation constraints observed: no Licence material copied; Alpöge (no licence) and arhancanli (no licence) and rStation/Yi Yu (no explicit licence) cited only, never copied.

---

## 7. Checks and reproducibility

From `[redacted]/yang-mills/the working archive`:
```
python3 checks.py        # pure Python 3 stdlib; writes checks_output.txt
```
Observed: **`TOTAL: 45 PASS, 0 FAIL`**, `exit=0`. Sections:
1. **Constants (4 checks):** exact rational `(11/3)²(51/121)=17/3`; `c_*/c_G=17/(11π²)`; `B_L/A_L` independent of `L` for `L=3,13`; numeric `A_L,B_L`.
2. **Sharp CFN cohomology (16 checks):** exact `Fraction` identity `a(λδ)−a(δ)=ℓδ+Qδ²` on 13 rational points; sharp `C_a^#=332/45<124/15` attained at `δ=r`; sharp `L_a^#=206/45<82/15` attained; vector rational-grid inequality in 2D with non-scalar diagonal `L=diag(1/2,−1/3)`.
3. **CFN exact residual (10 checks):** exact `Fraction` evaluations for `e=v'−v+A+B/v` vs `A a(λδ)/v²` at `u=10^3,10^4,10^5` (relative error decays like `1/v`); limit `v²e→A a(λδ)` at `u=10^8`; closed forms `−131/450`, `244/1125`.
4. **Heterogeneity threshold (8 checks):** tuned scalar orbits at `A_L(3),B_L(3),h=20,N=4000` for `α=0.5,1,1.5,2`; `α<1` growth/doubling; `α≥1` bounded; `α=1` doubling increments decreasing at `N=1000,2000,4000,8000` (`S=1.035,1.141,1.233,1.314`; increments `0.1057,0.0922,0.0807`); alternating `ε_k=(-1)^k` bounded `max|S_N|=0.02652<0.1`; fixed-step ratio `u/(1+\log u)^{32}` reaches `2.23×10^{24}` at `u=10^{100}`.
5. **Scale thresholds (7 checks):** independent bisection/closed-form reproduction of T1 (`30.032,29.793`), T5 (`70.896`), T3 (`332.330,420.376`), T4 (`28.899,67.431`).

**Scope of checks.** Exact arithmetic checks are `PROVED` for the stated rational/symbolic instances. Float orbit tables and threshold roots are `NUMERICAL` illustrations, not gauge evidence and not certified interval enclosures (except where the defining inequalities are proved analytically in the report). No Lean build, no print copy of Smith/Balaban, and no actual 4D SU(2) Wilson RG estimate is audited or proved here.

---

## 8. Verdict, OPEN items, and red flags

**Verdict (`PROVED`/`PROVED-CONDITIONAL`).** The opening-30 conditional chain is internally consistent after report's `(SI+)` repair: under `(SI+)` the CFN theorem (report), its sharpened potential/constant version (this report), the T1/T2/T3 stratification (report), and the scale thresholds (report) hold conditionally with uniform constants once data are fixed. Our new independent result is the **step-heterogeneity dichotomy**: exact `(SI+)` is sufficient, but for containment/pinning one only needs weighted summability `sup_N|Σ ε_k/u_k|<∞`; pointwise `ε_k→0` is insufficient with sharp boundary `ε_k=(1+\log(k+e))^{-α}` (containment for `α≥1`, tube exit for `0<α<1`), while fixed-step `(E1)`/`(NF1′)` requires `ε_k≡0` (or `ε_k=O(1/u_k)`). Oscillatory bounded-partial-sum heterogeneity is harmless for containment though non-decaying. All these are model-class/conditional statements only.

**What remains `OPEN` for actual 4D SU(2) Wilson (unchanged):**
- exact step-homogeneity `(SI+)` `c_{2,k}≡c_2` (or a proved weighted-summability replacement) and the statement lock `b_j≡A_L`;
- localized one-step order-`g⁴`/kernel Wick bounds `(LL1-local)` without `N_b^6`/`N_b≤g^{-1/8}` gates, and print verification of `(B5′)`, `(F1-lin)`, `(CH2)`, `(LOC2*)`/`(W,H,A,TL)`, `(A1)-(A3)`;
- the coefficient inequality/equality `B_eff≤B_L` or `B_eff=B_L` (actual Wilson `B_eff`, `ℓ`, `Q`, `R_*^G` uncomputed; finite jets insufficient);
- for literal pointwise `(E1)`, the transient condition `c_2(R_k^G)≡B` (or centered initial tail); otherwise only `(NF1′)-(NF4)`/CFN/averaged form;
- downstream `(O4c)`, `(LOC2)`, Smith `E`, `(I1)/(I2)`, UV transfer, `p=0` volume bypass, mass gap. Clay problem remains `OPEN`.

**Red flags.** (1) Do not cite this report's scalar/models, thresholds, or Newton/Lagrange algebra as a 4D Wilson proof or a breakthrough claim. (2) Do not state `Theorem T` unconditionally or without `(SI+)`; `(SI)` alone is false for fixed `B_eff` (report). (3) Do not replace `(SI+)` by pointwise `ε_k→0` for containment claims: Theorem 3.3(2) gives exit with `α<1`. (4) Do not state literal pointwise `(E1)` from `(L1Σ)-(L4Σ)` alone; alternating heterogeneity satisfies containment and fails fixed-step `(E1)`. (5) Do not cite report's coarse constants as sharp; sharp values are `C_a^#`,`L_a^#` above. (6) Do not cite report's `k_*`/`U_*` numerical values without noting report's threshold hierarchy and `U_*≈10^{30}` for `M=32` (not `10^{40}`). (7) `M=32` thresholds T1-T5 are proof envelopes, not Wilson dynamics. (8) All external claims remain `CLAIMED`; respect no-licence/cite-only sources.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
