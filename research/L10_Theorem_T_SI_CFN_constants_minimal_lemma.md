# report - B1 Breach-Direct: Opening 30 (Literal L10 / E1 / L10-NF)

**Slot:** report (B1 Breach-Direct, Opening 30: Theorem T with `(SI+)`, CFN normal form, transient vs pointwise, minimal local lemma `L_min`, scale/volume uniformity).
**Wave:** report · **Date:** 2026-12-23

---

## 0. Bottom line

1. **Unconditional literal L10 / `(E1)` / `(L10-NF)` / `B_eff` for actual 4D SU(2) Wilson remains `OPEN`.** This slot proves no actual-Wilson estimate and no gap; all actual-Wilson implications are `PROVED-CONDITIONAL` on named Smith/Balaban readings and on `(SI+)`, and `B_eff≤B_L` / `=B_L` remains `OPEN`. The Clay problem remains `OPEN`.
2. **Repaired conditional core - Theorem T\* (`PROVED-CONDITIONAL`).** report's `(SI+)` repair is correct and sufficient once three statement corrections are made: `(i)` `(SI+)` = `G_k≡G`, `b_k≡b` (so `b=A_L` by Smith Thm 4.24), `L_k≡L`, **and** `c_{2,k}≡c_2`; `(ii)` initial domain is `δ_0=R_0−R_*^G∈B_r`, not `R_0∈B_r`; `(iii)` `(OC)` is uniform in `R∈R_*^G+B_r` with `E`-norm controlling `W_1^{old},W_2^{old}`. `(F2)` is unused and may be dropped. The nonlinear cohomology does **not** need `c` quadratic - any Lipschitz `c` with `c(0)=B_eff` works; quadraticity only gives the explicit `ℓ,Q` display.
3. **Clause-minimality of `(SI+)` (`PROVED` / exact `COUNTEREXAMPLE`s).** Independent exact checks reproduce report's parity model (`B_eff=3/10` vs `4/5`; no single `B_eff`; convergent `θ_k=2^{-k}` also fails at fixed `k` once `u_k` exceeds the T5 visibility scale). New exact checks: alternating `b_j` breaks the lock from Thm 4.24 alone (bounded partial sums `{0,1}`); alternating `L_k` with *fixed* `c_2` breaks any **step-independent** CFN coordinate (`A(1/4)` forced to both `3/2` and `1`) but admits a 2-periodic coordinate, so `L`-homogeneity is needed only for a single time-independent coordinate, not for the fixed-`B_eff` remainder.
4. **CFN normal-form constants made explicit (`PROVED`).** In the Theorem T\* tube, `A(δ)=−Σ_{n≥0}[c(L^nδ)−B_eff]`, `v_k=u_k+A(δ_k)/u_k`, and `v_{k+1}=v_k−A_L−B_eff/v_k+e_k`, with
   `|e_k|≤C_e u_k^{-2}(1+\log u_k)^M`, `C_e=C_r+Lip(A)C_ψ+2C_a(A_L+|B_eff|+L_c r+C_r)+2|B_eff|C_a`, and `|e_k|≤C v_k^{-2}(1+\log v_k)^M`, `C=2^{M+2}C_e`. The transient layer is bounded by the corrected explicit `k_*` formula with `||δ_0||/C` (report used implicit `C=1` and `r` in place of `||δ_0||`). Wrong-`B` criterion `(v-estimate with B) ⇔ B=B_eff` verified.
5. **New sharp threshold - the `O(1/u)` generation rate is exactly critical (`PROVED` in the CFN model class).** If `(L2)/CH2` generation is `||Ψ_k||≤C_ψ u_k^{-p}`: `p≥1` yields the `O(u^{-2}(1+\log u)^M)` normal-form remainder, with `p=1` critical; any `p<1` gives `e_k=−2ℓ C_ψ u_k^{-(p+1)}(1+o(1))` in the exact scalar CFN model, whose envelope ratio diverges like `u_k^{1-p}/(1+\log u_k)^M→∞`. Log enhancements `u_k^{-1}(1+\log u_k)^K` are absorbed iff `K≤M`. This sharpens the `(LL3)` clause of report's minimal lemma.
6. **`L_min*` minimal package with exact clause independence (`PROVED-CONDITIONAL` + exact `COUNTEREXAMPLE`s).** (L1) step-homogeneous one-step expansion with `c_2` (or Lipschitz `c(δ)`) and `M=32`; (L2) fixed-Banach-norm contraction `Lip(F)≤ρ<1` with generation `p≥1` (`p=1` critical); (L3) coefficient match `B_eff≤B_L` / `=B_L`. Dropping any clause fails in an explicit model: `θ_k` (L1 homogeneity), `q_t≥1` and Jordan pulse `λI+N_8` (L2 contraction norm), free `B_eff` family (L3), `p<1` model (L2 rate), transient model at `B_eff=B_L` exactly (pointwise original-coordinate clause).
7. **Saturated counterexample at `B_eff=B_L` exactly, done symbolically (`PROVED` over `Q(B_L)`).** `R_{k+1}=½R_k+1`, `β_{k+1}=A_L+(B_L−2+R_k)/u_k`, `R_0=0`: `B_eff=B_L`, `c_{2,k}=B_L−2^{1−k}`, no fixed `B` satisfies literal `(E1)` in raw `u`; centered `R_0=2` restores it; `v=u−2δ/u` restores the fixed-`B_L` normal form for non-centered data; exact averaged partial sums `Σ_{k<N}2^{1−k}=4−4·2^{-N}<4`, `4/h` at `u_k≥h` (`h=50`: `0.08`).
8. **Scale and volume uniformity (`PROVED` model-class theorems + `NUMERICAL` thresholds).** (a) **Volume norm dichotomy:** in localized density/sup norm `B_eff=0.2` independent of `V`; in unnormalized extensive norm `B_eff(V)=0.2V`, crossing `B_L(3)` at `V_c=0.31955`, and `(NF4)` forces `U_*≳V`, so no `V`-uniform `U_*` in an extensive norm. Fixed-`T` winding `B_T=B_∞+ce^{-mT}` defeats literal `(E1)` at fixed `T` (ratios `2.2×10^{23}` at `T=1` and `1.65×10^{21}` at `T=8` for `u=10^{100}`, `M=32`). (b) **Block-factor `L` nonuniformity:** the printed T3 gate `z/16=ln(4L^8c_ℓ^4(z/2)^4)` gives `z=128 ln L+64 ln c_ℓ+O(ln ln)` (leading `L`-exponent **128**; numerical slopes 136.6→135.8→130.5 decrease to 128 from above), with `log10 u = 420.376` (`L=13,c_ℓ=32`), `332.330` (`L=3`), `541.375` (`L=101`), `522.068` (`L=13,c_ℓ=1000`); T4 is exact `u_0≥4^{16}S^{64}` (`log10 N_min=28.92` at `L=13,S=2`; `29.29` at `L=3,S=2`; `67.45` at `S=8`; `86.72` at `S=16`). T1 roots `30.032` (`L=3`), `29.793` (`L=13`); T2 barrier floor `72.5257`; T5 visibility `70.8956`. A model with `C_r(L)=L^{128}` makes T1 grow with `L` (`65.98→110.09→169.96`), proving no all-`L` uniform `U_*` without `L`-uniform constants.
9. **External audit (from report survey, credited):** no external package supplies literal L10, `(SI+)`, `B_eff`, or `L_min` for 4D SU(2) Wilson. an external public claim Oct package (`yang-mills-group/YM` commit `319ecd5…`, Apache-2.0) establishes existence under standard statements, no unique infinite-volume limit and **no mass gap**; an external public claim Nov 15 informal + `arhancanli/yang-mills-mass-gap` (WIP, no licence, cite only) is a conditional one-box reduction (threshold `0.058`, `mass gap NOT proved`), not an L10/second-order input; Alpöge-Sussman (cite only, no licence) is SU(2), subsequential, one observable, no gap; da Silva Jr Zenodo `25508176` (MIT, seed open); Smith Zenodo `24094979` (CC-BY-4.0, Hypothesis 10.16 open); Balaban 1982 / 1984-88 and Shoal issues #8/#11 remain the print/verification backdrop. None closes any input here.

---

## 1. Theorem T\* - repaired conditional core

**Setting (inherited from report / Smith).** `G=SU(2)`, Wilson `u_k=g_k^{-2}`, `u_{k+1}=u_k−β^B_{k+1}`, odd `L≥13`; `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=c_*/c_G²=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)`. Numerically `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897` (`PROVED` identities, `NUMERICAL` values).

**Standing hypotheses of Theorem T\*.** Smith `(B1)-(B3)(d)`, `(B5′)`, `(F1-lin)`, `(CH2)`, `(OC)_unif` (`(O4a)`, `(O4b+)`, `(O4c)` with constants uniform over the whole ball `R_*^G+B_r`, plus `‖W^{old}(R)‖≤C‖R‖_E`), and

> **(SI+)** The rescaled step map is step-homogeneous at the relevant orders: `G_k≡G`, `b_k≡b`, `L_k≡L`, and `c_{2,k}≡c_2` (pure-background vertices/covariance and hence `ℓ_{0,k},Q_{0,k}` independent of `k`). By Smith Thm 4.24 (`|B_n−n c_G log L|≤E` for all `n`) one gets `b=A_L`. If only asymptotic homogeneity `|c_{2,k}−c_2|≤C/u_k` with summable `C` is proved, replace `c_2` by `c_2+O(u_k^{-1})`, absorbed in `r_k`; the prototype `G_k≠G`/`c_{2,k}≠c_2` cases are refuted by §2.

`(F2)` is **not used**. `(OC)_unif` replaces report's implicit uniformity (report §3.2). Domain: fix `δ_0=R_0−R_*^G∈B_r` (i.e. `R_0∈R_*^G+B_r`), not `R_0∈B_r`; pure Wilson `R_0=0` is admissible once `r>‖R_*^G‖_*`.

**Conclusion (`PROVED-CONDITIONAL`).** There are `r,U_*>0`, `ρ<1`, constants `C_r,C_ψ,C_a,C` and a bounded linear `ℓ`, bounded symmetric `Q`, and a single `B_eff=c_2(R_*^G)` independent of step/history/torus, such that along every admitted tube orbit with `u_k≥U_*`:
```
β^B_{k+1}=A_L+[B_eff+ℓ(δ_k)+Q(δ_k,δ_k)]/u_k+r_k,   |r_k|≤C_r u_k^{-2}(1+log u_k)^{32},
δ_{k+1}=Lδ_k+Ψ_k(δ_k),   Lip(L)≤ρ<1,   ‖Ψ_k(δ)‖_*≤C_ψ/u_k,
ρr+C_ψ/U_*≤r,   (|B_eff|+‖ℓ‖r+‖Q‖r²)/U_*+C_rU_*^{-2}(1+log U_*)^{32}≤A_L/2.
```
Equivalently, with `c(δ):=B_eff+ℓ(δ)+Q(δ,δ)` (or any Lipschitz `c` with `c(0)=B_eff`), in `v_k=u_k+A(δ_k)/u_k`, `A(δ):=−Σ_{n≥0}[c(L^nδ)−B_eff]`, the CFN normal form of §3 holds. L10_LITERAL Theorem 3.5 then yields: `B_eff≤B_L` ⇒ forward invariant tube/containment; `B_eff=B_L` ⇒ two-sided normal-form window; `B_eff>B_L` ⇒ tube exit for all large depth; `Σ_{j<N}(c(δ_j)−B_eff)/u_j=O(1)` uniformly (`PROVED` algebra).

**What remains open for actual SU(2):** `(SI+)` (in particular `c_{2,k}≡c_2`; plausible by rescaling/AF autonomy but not printed), `(OC)_unif` (`(O4a,b+,c)` reads), `(F1-lin)`, `(CH2)`, and the coefficient `B_eff≤B_L`/`=B_L`. `b_j≡b` lock also remains a reading (C2). No claim about actual Wilson.

---

## 2. Clause-minimality of `(SI+)` (exact checks)

All items are `PROVED` algebra or `COUNTEREXAMPLE` in explicit finite/local Gaussian models (never 4D Wilson counterexamples).

| Missing clause | Exact model / identity | Verdict |
|---|---|---|
| `c_{2,k}` not step-homogeneous | report parity model `M(θ_k,N,s)`, `N=1/4,s=1/20,R_*=1`, `θ_k=0` even / `1/2` odd: `c_2^{(k)}(R)=θ_k+NR+s`, `B_eff(k)=3/10` vs `4/5`; uniform bounds `max|θ+NR|=5/4<10e^{-1}`, `|r_x|≤73/64<10`, `G_k≡1/2,b_k≡A_L,L=1/2` constant | No fixed `B_eff`/`c(δ)`; literal `(NF1′)` fails for every `B` and every `M` (`u/(1+ln u)^M→∞`). Convergent `θ_k=2^{-k}` fails too once `u_k` exceeds T5 (`log10 u≈70.9`); envelope masks it at `u=10^{60}`. |
| `b_j` not constant | `b_j=A_L+(−1)^j`: `|Σ_{j<n}(b_j−A_L)|≤1` for all `n` (satisfies Thm 4.24 with `E≥1`) | `b_j` nonconstant; so `b_j≡b` (or equivalent) is needed to get `b=A_L`; if `b_j≡b`, `|n(b−A_L)|≤E ∀n` forces `b=A_L` (`PROVED`). |
| `L_k` not step-homogeneous (with fixed `c_2`) | `L_0=1/2,L_1=1/4`, `c(δ)=B_eff+ℓδ`, `ℓ=1`: a step-independent `A` would satisfy `A(1/2)−A(1)=1` ⇒ `A(1/4)=A(1)+3/2`, but `L_1` gives `A(1/4)=A(1)+1`; contradiction (`PROVED`) | No single step-independent CFN coordinate; **but** 2-periodic `A_even=−12δ/7`, `A_odd=−10δ/7` satisfies both identities exactly, and the fixed-`B_eff` normal-form remainder survives with periodic `A_k`. So `L`-homogeneity is only needed for a time-independent coordinate, not for `B_eff`. |
| `(F2)` omitted | Theorem T proof invokes only `(F1-lin)`, `(CH2)`, `(SI+)`, `(OC)`; `(F2)` is redundant | Drop harmlessly. |
| quadratic `c` vs Lipschitz `c` | Cohomological proof uses only `Lip(c)` and `c(0)=B_eff`; exact check on quadratic `c` gives `A(Lδ)−A(δ)=c(δ)−B_eff` | Quadraticity is only for the explicit `ℓ,Q` display; CFN theorem is robust to any Lipschitz `c`. |

---

## 3. CFN normal-form constants (`PROVED`)

Let `F=L`, `Lip(F)≤ρ<1`, `Lip(c)=L_c=‖ℓ‖+2‖Q‖r`, `C_a=L_c r/(1−ρ)`, `Lip(A)≤L_c/(1−ρ)`, `sup‖Ψ_k‖≤C_ψ/u_k`, `u_{k+1}=u_k−A_L−c(δ_k)/u_k−r_k`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M`.

**Lemma C (explicit CFN remainder).** For `u_k,u_{k+1}≥U_*` with `U_*≥max(2, 4A_L+4C_a+4|B_eff|+4L_c r+4C_r)` and `v_k=u_k+A(δ_k)/u_k`:
```
e_k := v_{k+1}−v_k+A_L+B_eff/v_k
     = −r_k + [A(δ_{k+1})−A(Lδ_k)]/u_k + A(δ_{k+1})(A_L+c(δ_k)/u_k+r_k)/(u_k u_{k+1}) − B_eff A(δ_k)/(u_k² v_k),
|e_k| ≤ C_e u_k^{-2}(1+\log u_k)^M,   C_e := C_r+Lip(A)C_ψ+2C_a(A_L+|B_eff|+L_c r+C_r)+2|B_eff|C_a,
|e_k| ≤ C v_k^{-2}(1+\log v_k)^M,      C := 2^{M+2} C_e.
```
*Proof (`PROVED` algebra).* Exact telescoping as displayed; `|A(δ_{k+1})−A(Lδ_k)|≤Lip(A)C_ψ/u_k`; `|A(δ_{k+1})|≤C_a`; `|A_L+c/u_k+r_k|≤A_L+|B_eff|+L_c r+C_r` for `u_k≥1`; `u_ku_{k+1}≥u_k²/2`, `v_k≥u_k/2`; finally `u_k≤2v_k` and `(1+\log u_k)^M≤2^M(1+\log v_k)^M`. ∎

Exact/numeric checks: quadratic cohomology `A(Lδ)−A(δ)=c(δ)−B_eff` exact over `Q` (`C_a=16`, `Lip(a)=13` in test model); worst-case 15-step orbit with `M=8` has `max |e|u²(1+\log u)^{-M}=0.700≤C_e=201.06` and `max |e|v²(1+\log v)^{-M}=0.7001≤C=2^{10}C_e=205880.9` (`NUMERICAL` verification of an analytic bound). Criterion: if `B≠B_eff`, `|B_eff−B|/v_k` dominates `C v_k^{-2}(1+\log v_k)^M` for large `v_k`; so the uniform fixed-`B` `v`-estimate holds iff `B=B_eff`. Checked in the model at `v=10^{40}` (`0.3/v > 10^4·16·v^{-2}(1+\ln v)^8`).

**Transient layer (`PROVED`).** Decompose `δ_k=L^kδ_0+η_k`, `‖η_k‖≤C_ψ/((1−ρ)u_k)`. Then
`|A(δ_k)−A(L^kδ_0)|≤Lip(A)C_ψ/((1−ρ)u_k)`, `|A(L^kδ_0)|≤Lip(A)ρ^k‖δ_0‖`.
The second contribution in `v_k` is absorbed into `C u_k^{-2}(1+\log u_k)^M` **with no depth condition**; the initial-tail contribution is absorbed once
```
k ≥ k_*(u_0) := max(0, ceil([ log(Lip(A)‖δ_0‖ u_0) − log C − M log(1+log U_*) ] / |log ρ|)).
```
This corrects report eq. (2.5), which used `Lip(A) r u_0/(1+\log U_*)^{32}` implicitly with `C=1` and `r` in place of `‖δ_0‖`. Equivalently, after `k_*` the coordinate is centered-feedback with remainder `C`; the boundary layer is real for non-centered initial data (saturated model §5).

---

## 4. Sharp threshold: `p=1` is critical for the generation rate (`PROVED`)

**Theorem P.** Let `|e_k|≤C v_k^{-2}(1+\log v_k)^M` be the CFN target, with `F=L` contraction `ρ<1`, `c` Lipschitz, and generation `‖Ψ_k‖≤C_ψ u_k^{-p}` (`0<p≤1`). Write `A(δ)=−Σ[c(L^nδ)−B_eff]` and `ΔA_k:=A(δ_{k+1})−A(Lδ_k)`.
- If `p≥1` (or `p=1` with log power `K≤M`), then `|e_k|≤C'u_k^{-2}(1+\log u_k)^M`.
- If `p<1`, then in the exact scalar CFN model (`L=1/2`, `c(δ)=B_eff+ℓδ`, `ℓ≠0`, `Ψ_k=C_ψu_k^{-p}`, `u_{k+1}=u_k−A_L−c(δ_k)/u_k`),
  `e_k = −2ℓ C_ψ u_k^{-(p+1)}(1+o(1))`, so `|e_k|u_k²/(1+\log u_k)^M ∼ 2|ℓ|C_ψ u_k^{1-p}/(1+\log u_k)^M → ∞`.

*Proof (`PROVED`).* The only new term is `ΔA_k/u_k`; `|ΔA_k|≤Lip(A)C_ψu_k^{-p}` gives the upper bound. For the lower bound `A(δ)=−2ℓδ`, `ΔA_k=−2ℓ(δ_{k+1}−λδ_k)=−2ℓC_ψu_k^{-p}` exactly; the remaining terms are `O(u_k^{-2}(1+\log u_k)^M)+O(u_k^{-3})`. ∎

Checks: exact rational one-step at `u=1000` gives `|e|u²=2.004` (limit `2=2|ℓ|C_ψ`); asymptotic log-ratio `ln2+(1−p)ln u−32ln(1+ln u)` is `+301.8` (`p=0`), `+51.8` (`p=1/2`), `−100.5` at `ln u=500` (`p=1`, decreasing in `ln u`; bounded ratio on orbit); `p=1` log^1 is absorbed in `M=32` (`max ratio 1.6×10^{-14}` on the short orbit), and `u^{-2}\log^K\le u^{-2}\log^M` iff `K≤M`. This makes report's `(LL3)` rate sharp: `O(1/u_k)` is not a convenience but the critical exponent for the `O(u^{-2}\log^M)` normal form.

---

## 5. `L_min*`, clause independence, saturated counterexample

**Definition (`L_min*`, single-step/local package).** On a Banach tail space `E` with reference `R_*`:
- **(L1)** Uniform step-homogeneous one-step expansion: `β^B_{k+1}=A_L+c_2(R_k)/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^{32}`, with one `k`-independent `c_2(R)=B_*+ℓ_0(R)+Q_0(R,R)` (or Lipschitz `c(δ)` around `R_*`).
- **(L2)** Fixed-Banach-norm contraction: `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)`, `δ_k=R_k−R_*`, `F(0)=0`, `Lip(F)≤ρ<1` in `‖·‖_*`, `sup_{B_r}‖Ψ_k‖_*≤C_ψu_k^{-p}` with `p≥1` (`p=1` critical; `p=1` log^K allowed iff `K≤32`), `ρr+C_ψ/U_*≤r`.
- **(L3)** Coefficient match at the attracting profile: `B_eff:=c_2(R_*)=B_*+ℓ_0(R_*)+Q_0(R_*,R_*)` satisfies `B_eff≤B_L` (containment) or `=B_L` (two-sided normal-form window).

**Sufficiency:** `PROVED-CONDITIONAL` (Lemma C + L10_LITERAL Theorem 3.5). **Clause independence (`COUNTEREXAMPLE`, exact model classes):**

| Clause dropped | Model | Failure |
|---|---|---|
| L1 homogeneity `c_{2,k}≡c_2` | parity `θ_k` model | no fixed `B_eff`, §2 |
| L2 contraction (fixed norm) | report `q_t≥1` tail map; Jordan `L=½I+N_8` (`spec<1`, `‖L^7‖_∞=17.086`, `‖L^{20}‖_∞=12.385`, `‖L^{80}‖_∞=3.5×10^{-13}`) | no one-step contraction / peak feedback; spectral radius alone insufficient |
| L2 generation rate `p≥1` | scalar CFN `p=1/2` model | §4 divergence |
| L3 coefficient | report `M(θ,N,s)`: `c_2(R)=θ+NR+s`; `θ=0`→`3/10`, `θ=1/2`→`4/5`, arbitrary `B_eff` straddling `B_L(3)` within `|θ|≤0.5` | opposite containment verdicts with identical structural bounds |
| pointwise original-coordinate conclusion | saturated `B_eff=B_L` model below | literal `(E1)` fails for every fixed `B` unless centered / vanishing transient feedback |

**Saturated counterexample at `B_eff=B_L` exactly (`PROVED`, exact symbolic over `Q(B_L)`).** `R_{k+1}=½R_k+1`, `R_0=0`, `β_{k+1}=A_L+(B_0+R_k)/u_k` with `B_0=B_L−2`, so `R_*=2`, `B_eff=B_L`, and `c_{2,k}=B_L−2^{1−k}` (`B_L−2, B_L−1, B_L−1/2, …`, all distinct from `B_L`). For any fixed `B`: if `B=B_L`, step `k=0` residual `2/u_0` beats `u_0^{-2}(1+\log u_0)^{32}` for large `u_0`; if `B≠B_L`, the tail gap `|B_L−B|/u_k` beats it (`ratio≥2.2×10^{23}` at `u=10^{100}`). Centered `R_0=2` gives `c_{2,k}=B_L` all `k`. Normal form `v=u−2δ/u` (`A(δ)=−2δ`) obeys the fixed-`B_L` map for all non-centered data. Exact partial sums `Σ_{k<N}2^{1−k}=4−4·2^{-N}<4`, so `Σ_{k<N}|c_{2,k}−B_eff|/u_k≤4/h` at `u_k≥h` (`h=50`: `0.079677<0.08`). Thus even proving `B_eff=B_L` does not yield literal raw-coordinate `(E1)`; state it in `v`, or add `c_2(R_*^G−L^kR_*^G)≡B_L`, or use the averaged bound.

---

## 6. Scale and volume uniformity

### 6.1 Volume-norm dichotomy (`PROVED` in model class)

Translation-invariant tail on `V` blocks, `λ=½`, per-site `G_0=1`, `η=1/10`, `R_*^{block}=2`.

| Norm | `R_*^G` | `B_eff(V)` | Volume behavior |
|---|---|---|---|
| localized density/sup norm (`θ=0`) | `2` | `0.2` | `V`-independent; `(NF3)-(NF4)` constants `V`-uniform |
| unnormalized extensive sum norm (`θ=1`) | `2V` | `0.2V` | crosses `B_L(3)` at `V_c=B_L(3)/0.2=0.31955`; `V=4` gives `0.8>B_L(3)`; `(NF4)` requires `U_*≳2|B_eff|/A_L∝V` |

Consequence: any volume-uniform statement must use a localized density/sup norm (or a normalized local coefficient functional); an extensive norm creates a volume barrier for `(L3)`/`(E1)`.

**Finite-torus winding (`PROVED` algebra).** If `B_T=B_∞+ce^{-mT}` (`c=0.2,m=0.7`), at fixed `T` the residual is `δ_T/u_k=O(u_k^{-1})`, whose ratio to `u_k^{-2}(1+\log u_k)^{32}` is `δ_Tu_k/(1+\log u_k)^{32}→∞` (at `u=10^{100}`: `2.22×10^{23}` for `T=1`, `1.65×10^{21}` for `T=8`; `δ_8/δ_1=e^{-4.9}`). A torus-independent `B_L` with `M=32` is compatible only with the infinite-volume increment definition, not fixed-`T` finite-torus coefficients.

### 6.2 Block-factor `L` nonuniformity (`PROVED` exponents; `NUMERICAL` roots/table)

From Smith's unlocalized `(O4a)/(O4b+)` gate `N_b≤4L^8c_ℓ^4\log^4(1/g)≤g^{-1/8}` (`sec03.tex:1203`), with `z=\ln u`, `\log(1/g)=z/2`:
`z/16 = ln(4L^8c_ℓ^4(z/2)^4)`, so the threshold `z_*(L,c_ℓ)=128\ln L+64\ln c_ℓ+64\ln\ln u+O(1)` (leading `L`-exponent **128**; exact T3 values and slopes in `checks.log`). Table of independent bisection roots (all match report to display precision):

| Threshold / input | `log10 u` (or `log10 N_min`) | Check |
|---|---:|---|
| T1 `C_r u^{-2}(1+\ln u)^{32}=A_L/4`, `L=3` / `L=13`, `C_r=1` | `30.032` / `29.793` | PASS |
| T1 `C_r=10^3`, `L=13` | `31.724` (shift `+1.930`) | PASS |
| T2 barrier `S(h)=1/4` via exact integral bounds `(S6)`, `L=13` | `72.5257` (lower/upper bound roots equal to `<10^{-2}` dec) | PASS |
| T3 `L=13,c_ℓ=32` / `L=3,32` / `L=101,32` / `L=13,1000` | `420.376` / `332.330` / `541.375` / `522.068` | PASS |
| T3 slopes `d z/d ln L` (13→26, 26→52, 10^6→10^12) | `136.62 → 135.84 → 130.54`, decreasing to `128` from above | PASS |
| T4 `u_0≥4^{16}S^{64}`: `log10 N_min` `(S=2,L=13)` / `(S=2,L=3)` / `S=8` / `S=16` | `28.92` / `29.29` / `67.45` / `86.72`; `u_0(2S)/u_0(S)=2^{64}` exact | PASS |
| T5 visibility `u/(1+\ln u)^{32}=1` | `log10 u=70.8956` | PASS |

**No all-`L` uniformity from printed constants (`PROVED` scaling + `NUMERICAL`).** If the one-step remainder constant carries the printed route's `C_r(L)≈L^{128}`, the T1 floor grows like `log10 u~(64/\ln10)\ln L`, giving `65.98, 110.09, 169.96` at `L=3,13,101`. Therefore any all-`L` uniform `U_*` requires a localized `(O4a)/(O4b+)` proof with `L`-uniform constants (report `(LL1)`); the localized route removes T3/T4 but is not proved here.

**Saturation of tube inequalities (`PROVED` exact).** `(NF3)` is an equality at `U_*=C_ψ/((1−ρ)r)` (`ρ=0.9,r=2,C_ψ=1`: `U_*=5`), fails below and holds above; `(NF4)` boundary at `U_*=10^{40}`, `M=32`, `C_r=1` gives `rem=1.016×10^{-17}` and `B_eff=(A_L/2−rem)U_*`.

---

## 7. External audit and credit (no external input closes L10)

- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), submission `submissions/openai-20261028/submission`: tree 9,477 Lean files / 9,508 blobs, README states Wightman QFT from 4D Wilson lattice for every compact simple `G`, **no unique infinite-volume limit and no mass gap**; committee 3rd/4th statements validate existence under standard statements and explicitly deny gap/uniqueness. No L10 second-order flow theorem or `(SI+)` input. Cite an external public claim + Shoal issue #8 (V-2). `an external public claim-YM-20261028` (`3456e5e`) and Nov 15 informal `continuum-yang-mills-theory.pdf` are cited only.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy): SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms, no gap. Shoal issue #11 (V-5) statement table; no L10/`B_eff`.
- **`arhancanli/yang-mills-mass-gap`** (created 2026-12-22, commits through `8e419872`; **no LICENSE file → cite only**; WIP, internal AI referees): conditional reduction relative to an external public claim Nov 15, threshold `0.058` (SU(2); Lean `step-a` one-box threshold `1/46`; small box `2×4³` up to `b≤0.91`), explicitly "mass gap NOT proved". Its claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, Higgs phase `D≥2.30`, `θ=π`, odd topological charge) and Theorem 7 correlation-length target `σ<4.03` are **different** (one-box/IR) inputs, not a substitute for L10/`(SI+)`/`B_eff`; treat all as `CLAIMED` external.
- **Smith** Zenodo `24094979` (CC-BY-4.0, single version updated 2026-12-04): conditional on Hypothesis 10.16; one-box defect `≤2/137` open; Lean companion 132 tracked results. Its Theorem 4.24 lock and Prop. 4.15 `O(u^{-1}\log^{20}u)` bound are the internal inputs used above; no external verification.
- **da Silva Jr** Zenodo `25508176` (MIT): Lean reduction to seed `D_ret(L)≤0.058` for some even `L≥256`; seed OPEN. **Maloney** `24628312`, **Rémondière** `24287758`, **George** `23227070`, Agience/Sessford: conditional one-box/purity reductions with open weak-coupling/large-volume inputs; not L10.
- **rStation** (20 AI-generated preprints, unrefereed, no explicit licence; cite URLs only), **Hexagon/Francescato 3D SU(2)** (`2612.00919v3`, `2612.03348v2`, CC-BY-4.0), **Goldstein-Guevara 3D scalar QED3** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`/`2611.00369v2`), **bharathsrivats** area-law Lean (Apache-2.0), **Grover** `arXiv:2611.07400`, **Piazza-Shen** `2610.35286`, **Misumi** `2612.00849`: strong-coupling/3D/purity/one-box comparators only; no 4D L10/`B_eff`.
- **Balaban 1982/1984-88**, **Balaban-Imbrie-Jaffe 1985**: RG inputs/balaban-lean (Apache-2.0) are print-unverified at the reading points; Smith's Theorem 2 proof (two-loop flow) remains unpublished (`research/L10_STATUS.md`).
- **report survey** (`the working archive`, snapshot 04:20Z): confirms **no external result closes `E`, `(H1)`, `(H2)`, `P`**, let alone L10/`(SI+)`; its credit ledger and license constraints are followed here. `research/HOW_THEY_SOLVED_IT.md` playbook: no shortcut replaces the two-loop scheme-matching/`(ORL)+(LOC2)` computation.

---

## 8. Reproducibility

```
cd [redacted]/yang-mills/the working archive
python3 checks.py        # writes checks.log
```
Result: **100 PASS, 0 FAIL** (pure Python 3 stdlib: `fractions`, `math`). Sections: S0 constants/exact identities; S1 `(SI+)` parity model, `θ_k=2^{-k}`, `L_k` obstruction & periodic coordinate, alternating `b_j`; S2 cohomology exact, explicit `C_e/C` numerical bound, criterion, transient `k_*`; S3 `p=1` criticality (exact, asymptotic log-ratios, finite one-step), `q_t≥1`, Jordan pulse, free `B_eff`; S4 symbolic `B_eff=B_L` saturated model, partial sums, centered/normal-form, volume dichotomy, winding; S5 T1/T2/T3/T4/T5 roots, integral identity `(S6)`, T3 `L`-scaling slopes, `C_r(L)=L^{128}` nonuniformity, `(NF3)/(NF4)` saturation.

**Limits / RED FLAGs.** Every actual-Wilson claim is `OPEN`/`PROVED-CONDITIONAL` on the named Smith/Balaban readings and `(SI+)`; all counterexamples are finite-dimensional/local Gaussian/scalar model-class statements, never 4D Wilson counterexamples. `M=32` thresholds are enormous (T1 `10^{29.8}`, T2 `10^{72.5}`, T3 `10^{420}`, T4/S^64, T5 `10^{70.9}`), so logical uniformity is not numerical small-coupling control. No print verification of Balaban/Smith, no Lean build, no mass-gap/existence claim, no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
