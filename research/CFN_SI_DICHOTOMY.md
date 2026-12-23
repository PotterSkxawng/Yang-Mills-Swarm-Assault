# report - E1 Exploit-Recent: Opening 30 (Literal L10 / E1 / L10-NF)

**Resolved conditional package for Theorem T with `(SI+)` step-homogeneity, explicit CFN normal-form constants, a sharp non-homogeneity dichotomy, minimal local lemma `L_min^+`, and scale/volume thresholds T1-T6**

**Slot:** report (E1 Exploit-Recent, Opening 30) · **Date:** 2026-12-23
**Labels (strict):** `PROVED` = algebra/arithmetic proved here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses/readings; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite/Decimal/float computation, never gauge evidence; `COUNTEREXAMPLE` = explicit model-class (not actual 4D Wilson unless stated); `OPEN`; `RED FLAG`.

---

## 0. Bottom line

1. **Unconditional literal L10 / `(E1)` / `(L10-NF)` for actual 4D SU(2) Wilson remains `OPEN`.** Nothing here computes the actual Wilson `B_eff`, proves `(O4c)`/`(LOC2*)`/`(CH2)`/`(F1-lin)`/`(SI+)`, or gives a mass-gap/existence/UV-transfer step. The report external survey (through 2026-12-23 04:20Z) supplies no new estimate usable on Opening 30. All actual-Wilson statements below are `PROVED-CONDITIONAL` on the named Smith/Balaban readings plus `(SI+)`.

2. **Theorem T is repaired and audited (`PROVED-CONDITIONAL` on named readings).** report's fatal-as-stated `(SI)` gap is fixed by replacing `(SI)` with `(SI+)`: `G_k≡G`, `b_k≡b` (so Smith Thm 4.24 gives `b=A_L`), `L`/tail transport step-homogeneous, **and full step-homogeneity of the order-`g²` coefficient functional `c_{2,k}≡c_2` (including `ℓ_{0,k}≡ℓ_0`, `Q_{0,k}≡Q_0`)**. With report's quantifier/domain repairs (`δ_0=R_0−R_*^G∈B_r`, uniform-in-`R` `(O4c)` over `R_*^G+B_r`, `(F2)` unused), no further algebra gap was found in report Lemmas 3.1-3.3/Theorem T. The repaired package is `(NF1′)-(NF4)` with one universal constant `B_eff=c_2(R_*^G)`, adapted-norm contraction `ρ<1`, `M_r=32`, `M_ψ=0`, and `B_eff≤B_L` forward containment / `=B_L` two-sided normal-form window / `>B_L` tube exit.

3. **CFN normal form constants, sharpened and audited (`PROVED` algebra + `PROVED-CONDITIONAL` on Theorem T).**
   - For general contraction `F` (`F(0)=0`, `Lip(F)≤ρ<1`) and `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`, the cohomological primitive is `a(δ)=−Σ_{n≥0}[c(F^nδ)−B_eff]` (not `L^nδ` if `F` is nonlinear; report wrote `L^n`), with the **sharper** bounds
     `|a(δ)| ≤ ||ℓ||r/(1−ρ) + ||Q||r²/(1−ρ²)`, `Lip_{B_r}(a) ≤ ||ℓ||/(1−ρ) + 2||Q||r/(1−ρ²)`
     (report used `(1−ρ)` in both Q denominators); both are attained/sharp in the scalar linear model (`checks` §2).
   - Exact CFN decomposition: with `v_k=u_k+a(δ_k)/u_k`, `Δa_k:=a(δ_{k+1})−a(Fδ_k)`, `|Δa_k|≤Lip(a)C_ψ/u_k`, one has **identically**
     `e_k := v_{k+1}−v_k+A_L+B_eff/v_k = r_k + Δa_k/u_k + a_{k+1}(u_k−u_{k+1})/(u_k u_{k+1}) − B_eff a_k/(u_k² v_k)`.
     Hence `|e_k|≤C u_k^{-2}(1+log u_k)^M` with explicit `C` (for `M=0`, `C≤2[C_r+Lip(a)C_ψ+3A_LC_a+|B_eff|C_a]` once `u_{k+1},v_k≥u_k/2`). Checked exactly over `Fraction` on a 4-step adversarial orbit (`max|e|v²=0.945744 ≤ C_pred=4.013333`) and on a 200-step float orbit (`NUMERICAL`).
   - **CFN coordinate uniqueness (`PROVED` in the model class):** if `b(0)=0` and `v^b_k=u_k+b(δ_k)/u_k` yields a uniform fixed-`B` second-order CFN estimate along unperturbed/perturbed orbits, then `B=B_eff` and `b=a` (iterate the contraction; any `B≠B_eff` produces a linearly unbounded coboundary, and any continuous `F`-invariant difference vanishing at `0` is `0` on `B_r`).
   - **Corrected transient layer:** with `δ_k=F^kδ_0+η_k`, `||η_k||≤C_ψ/((1−ρ)u_k)`, `|a(δ_k)−a(F^kδ_0)|≤Lip(a)C_ψ/((1−ρ)u_k)`, and `|a(F^kδ_0)|≤C_{a,1}ρ^k` where `C_{a,1}=||ℓ||r/(1−ρ)+||Q||r²/(1−ρ²)`. The sufficient layer length is
     `k_*^corr=max(0, ceil([log(C_{a,1}u_0) − log C_r − M log(1+log U_*)]/|log ρ|))`.
     report eq. (2.5) omitted the `log C_r` term; the shift is `log C_r/|log ρ|` (tested: `M=0, C_r=10^{∓3}` shifts by `∓10` layers at `ρ=1/2`).

4. **Sharp non-homogeneity dichotomy for `(SI+)` (`PROVED` abstract; `PROVED-CONDITIONAL` for Wilson).** Replace exact `(SI+)` by step-dependent `c_{2,k}(R)=c_2(R)+ε_k(R)` (uniform `C^1` bound on `B_r`).
   - **(a) Bounded primitive is harmless for the coarse window and averaged form.** If `M:=sup_{N,orbits}|Σ_{j=0}^{N−1}ε_j(δ_j)|<∞`, Abel summation with monotone weights `w_j=1/v_j` gives the exact bound `|Σ_{j=0}^{N−1}ε_j(δ_j)/v_j| ≤ 2M/v_{N−1} ≤ 2M/h` uniformly in `N`. Therefore in the CFN Fatou coordinate the forcing contributes only an `O(M/(A_L h))` terminal shift independent of `N`: forward containment with `B_eff≤B_L` (resp. two-sided window with `B_eff=B_L`, exit with `>`) survives for sufficiently large `h` with `C_h` enlarged by `O_h(M)`; the averaged bound `limsup_N|Σ_{j<N}(c_{2,j}−B_eff)/u_j|<∞` also survives. Checked exactly on a 24-step rational orbit and by a long float orbit (alternating zero-mean `ε`: `sum=0.0526`; constant mean: `sum=6.27≈log(500)`).
   - **(b) `(SI+)` is sharp for literal pointwise `(E1)`.** If any fixed step `k_0` has `ε_{k_0}(δ_{k_0})≠0` along an admitted shooting history (`u_{k_0}→∞`), then no fixed `B` satisfies literal pointwise `(E1)` in `u`: its residual ratio is `|ε_{k_0}|u_{k_0}/(1+log u_{k_0})^M→∞`. This holds even for summable `ε_k=2^{-k}` (report's convergent perturbation; at `k=10,u=10^{100},M=32`, `log10` ratio `=21.34`).
   - **(c) Nonzero mean / p-periodic case.** If `c_{2,k}` is `p`-periodic in `k` (with contracting `p`-periodic tail cycle), the `p`-step map has CFN with averaged coefficient `B_eff^{(p)}=(1/p)Σ_{s=0}^{p−1}c_{2,s}(R_*)` (exact 2-step expansion checked: residual `O(u^{-2})`), but a nonzero mean produces logarithmic drift `(mean/A_L)log N` that changes containment/exit. In report's alternating `θ_k` model (`θ=0,1/2`), `c_{2,k}` takes `3/10` and `4/5`, average `11/20=0.55>B_L(13)=0.149213`; hence its 2-step averaged coefficient violates the containment criterion, and literal pointwise `(E1)` fails for every `B` regardless.
   - **Refinement of report wording:** `|c_{2,k}−c_2|≤C/u_k` summable does **not** "restore `(NF1′)`" with fixed `B_eff` in general; it restores only the coarse/averaged conclusions above, never fixed-coefficient CFN or literal pointwise `(E1)` unless `ε_k(δ_k)≡0`. Exact step-homogeneity `(SI+)` is necessary and sufficient for fixed-coefficient CFN in `v`.

5. **Minimal local lemma `L_min^+` (`PROVED-CONDITIONAL`; every clause necessary in model classes).** Package: `(L1+)` step-homogeneous one-step quadratic expansion with lock `b_k≡A_L` and remainder `C_ru^{-2}(1+log u)^M`; `(L2+)` fixed-Banach-norm contraction `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)`, `Lip(F)≤ρ<1`, `sup||Ψ_k||≤C_ψ/u_k`, domain `δ_0=R_0−R_*∈B_r`; `(L3)` coefficient matching `B_eff=c_2(R_*)≤B_L` (containment) or `=B_L` (two-sided); `(T)` for literal physical pointwise `(E1)`, either centered `δ_0=0` or Gaussian-orbit constancy `c_2(R_*−L^kR_*)=B`; otherwise state estimates in `v` / averaged form. Drop-one counterexamples verified: non-homogeneous `θ_k` (drop `(L1+)` homogeneity: `3/10,4/5, avg 11/20>B_L`), Smith order-only bound (drop `(L1)` order), `q_t≥1`/Jordan tail (drop fixed-norm `(L2)`), `R_0∈B_r` vs `δ_0∈B_r` off-ball example, extensive-density norm volume drift, free-`B_eff` model `M(θ,N,s)` (drop `(L3)`), and `B_eff=B_L` transient model `R_0=0,c_{2,k}=B_L−2^{1−k}` (drop `(T)`).

6. **Scale/volume thresholds.** T1-T5 of report are independently reproduced to the displayed digits with 80-digit Decimal bisection: T1 `log10 U_*=30.032242` (`L=3`), `29.793447` (`L=13`); T2 `log10 h_†=72.525724` (`L=13,M=32,C_F=1`), with `S(10^{40})=10^{23.8093}` while the pointwise term is `10^{-16.9931}`; T3 `log10 u_vol=332.330/420.376/454.197/541.375`; T4 `log10 u_0^min=28.8989` (`S=2`), `log10 N_min=28.9198`; T5 `log10 u_vis=70.8956`, `log10 N_vis=70.9165`; exit-depth table `log10 C^0(U_*)=29.9163` matches report's `29.92`. **New T6 (depth-torus localization threshold, `PROVED-CONDITIONAL`):** at tower level `k`, torus side in block units is `T/L^k` and the level-`k` localization scale is `ℓ(g_k)=c_ℓ ln(1/g_k)=(c_ℓ/2)\ln u_k`; realizing the infinite-volume localized kernels for all `k≤N` on one finite torus of finest side `T` requires `T/L^k≥ℓ(g_k)` for all `k≤N`. Since `L^k` grows geometrically while `\ln u_k` decreases toward the IR, the worst level is terminal `k=N`:
   `T ≥ T_min(N):=L^N (c_ℓ/2)\ln u_N` (plus minimal `T≥L^N` for a nonempty block lattice).
   For `L=13,c_ℓ=32,h=10^{30}`: `log10 T_min=5.271,9.727,14.183,25.322` and `log10(T_min^4)=21.09,38.91,56.73,101.29` at `N=2,6,10,20` (table for `h=10^{72.5}` also in `thresholds_table.csv`). Thus "constants independent of torus" in Theorem T cannot mean a fixed-torus all-depth statement: the torus volume must grow at least as `L^{4N}\log^4`, and finite-`T` depth is capped at `N_max≈log_L(T/ℓ)`. All-`L` uniformity also fails via T3 (`L^{128}c_ℓ^{64}`) and T6 (`L^N`). **Saturated bounds:** the averaged transient constant `4/h` is sharp (`lim_{h→∞} h Σ_{k<N} 2^{1−k}/u_k^{(h)}=4`; Decimal values `3.620, 3.923, 3.984` at `h=100,10^3,10^4` approaching `4` from below), and the exact model `e(v)=C_rv^{-2}(1+\log v)^M` saturates the `(NF1′)` remainder/Fatou accumulation (`S(h)` scales as `(1/h)\log^M h`).

7. **External audit integrated from report (through 2026-12-23 04:20Z).** No external result closes 4D pure YM or supplies L10/E1/H1/H2/P. Credit: an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap); an external public claim November 15 informal `continuum-yang-mills-theory.pdf`; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` 3D abelian Higgs (Apache-2.0; adjacent lower-dimensional mass-gap only, not 4D pure YM); rStation #2/#4/#10/#11 (AI-generated, unrefereed, no explicit licence, cite only); `arhancanli/yang-mills-mass-gap` (WIP conditional one-box reduction, no licence, "mass gap NOT proved"); da Silva Jr Zenodo `25508176` (MIT; seed `D_ret(L)≤0.058` open); Smith Zenodo `24094979` (CC-BY-4.0; Hypothesis 10.16 / one-box defect open); Balaban 1982/1984-88 classical RG inputs. **Do not conflate thresholds:** `c_*=17/(3π⁴)=0.0581738994…` differs from the `0.058` one-box/seed thresholds in arhancanli/da Silva (difference `1.74×10^{-4}`); `B_L(3)=0.0639106`, `B_L(13)=0.1492131` are different objects (`checks` §9).

8. **Reproducibility:** `python3 w37_268_checks.py` → `checks_output.txt`, **90 PASS, 0 FAIL** (9 sections; exact `Fraction` algebra, 80-digit `Decimal` bisection, read-only locator audit of `the working archive` lines 3372/3498/5094/5109/5241/5378/9561 and `sec03.tex`). All model-class counterexamples are finite-dimensional/local Gaussian illustrations, never 4D SU(2) Wilson counterexamples. **RED FLAG** against citing any toy/conditional statement here as actual Wilson L10 or mass gap.

---

## 1. Exact statements, normalization, and status ledger

Pinned dictionary (`QUOTE` L10 docs / `PROVED` algebra): `G=SU(2)` fundamental, odd block factor `L≥13` (illustrative `L=3`), `S_W=Σ_p(1−½ReTr U_p)`, `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β^B_{k+1}(g_0,…,g_k)` (`sec03.tex:112-119`), and
```
c_G = 11/(3π²),   c_* = 17/(3π⁴),   γ₂ = c_*/c_G² = 51/121,
A_L = c_G log L,  B_L = c_* log L,   B_L/A_L = 17/(11π²).
```
`A_L(3)=0.4081465573235253…`, `B_L(3)=0.0639105608080548…`, `A_L(13)=0.9529069178957410…`, `B_L(13)=0.1492131059978967…`.

| Label | Statement | Scope | Status for actual Wilson |
|---|---|---|---|
| `(E1)` | `β^B_{j+1}=A_L+B_L/u_j+r_{j+1}`, `|r_{j+1}|≤C_*u_j^{-2}(1+\log u_j)^M` | `∀` odd `L`, `∃C_*,M`, `∀N∀j<N∀` torus/infinite-volume increment `∀` admitted history in tube | `OPEN`; strictly stronger than normal form; fails transiently in exact block-map class (`COUNTEREXAMPLE` report §5.1, report §4, verified here) |
| `(E1_eff)` / averaged | `β^B=A_L+c(δ_j)/u_j+r`, `Σ_{j<N}(c(δ_j)−B_eff)/u_j=O(1)` | same | `PROVED-CONDITIONAL` on Theorem T + `(SI+)`; `OPEN` actual Wilson |
| `(L10-NF)` / `(NF1′)-(NF4)` | `β^B_{j+1}=A_L+c(δ_j)/u_j+r_j`, `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`, `|r_j|≤C_ru_j^{-2}(1+\log u_j)^{32}`; `δ_{j+1}=F(δ_j)+Ψ_j(δ_j)`, `Lip(F)≤ρ<1`, `sup_{B_r}||Ψ_j||≤C_ψ/u_j`; `(NF3)`; `(NF4)` | single data tuple independent of `j,N,torus,history`; `δ_0=R_0−R_*∈B_r` | `PROVED-CONDITIONAL` on Smith/Balaban readings + `(SI+)`; `OPEN` actual Wilson |
| `(SI)` | `G_k≡G`, `b_k≡b`, `L` step-homogeneous | all steps/depths/tori/histories | insufficient alone: report `θ_k` model (`COUNTEREXAMPLE`) |
| `(SI+)` | `(SI)` **and** `c_{2,k}≡c_2` (equivalently pure-background vertex/covariance functionals `ℓ_{0,k},Q_{0,k}` step-independent; rescaled step map identical) | same | hypothesis; `OPEN` as printed line; plausible from rescaling autonomy; exact hypothesis of repaired Theorem T |
| CFN (2.3) | `v_k=u_k+a(δ_k)/u_k`, `v_{k+1}=v_k−A_L−B_eff/v_k+e_k`, `|e_k|≤Cv_k^{-2}(1+\log v_k)^{32}` | `a(δ)=−Σ_{n≥0}[c(F^nδ)−B_eff]` | `PROVED-CONDITIONAL` on Theorem T; constants explicit below |
| `L_min^+` | `(L1+)+(L2+)+(L3)+(T)` | single local package | `PROVED-CONDITIONAL`; each clause necessary in model classes |
| `B_eff≤B_L` / `=B_L` | coefficient inequality / equality at `R_*^G` | independent of structural estimates (report Thm A1) | `OPEN`/`CONJECTURE`; not implied by `(O4a-c)+(LOC2)+tail` |
| `B_eff=c_2(R_*^G)` computable | `c_2(R)=c_2(0)+ℓ_0(R)+Q_0(R,R)`; `B_eff` includes Gaussian-determinant tail feedback | actual pinned Balaban scheme | `OPEN`; one-loop/two-loop computation unperformed |
| Existence of `(SI+)` | step-autonomy from lattice/block rescaling | actual finite/infinite Wilson block map | `OPEN`; `PROVED-CONDITIONAL` only as named reading (not printed in Smith) |

---

## 2. Theorem T repaired under `(SI+)`: statement and audit

**Hypotheses (`QUOTE`/named readings).** Fix odd `L≥13`, SU(2). Assume:
- Smith structural `(B1)-(B3)(d)` and `(B5′)` (newer Lemma 5.19);
- `(OC)`: `(O4a)`, `(O4b+)` (`a=6`, conditional on `(A1)-(A3)`/`(H_C)`), `(O4c)` (conditional on `(LOC2*)` and readings `(W),(H),(A),(TL)`, with **uniform-in-`R` `(O4c)` over `R_*^G+B_r`** and `E`-norm embedding `||W^{old}(R)||≤C||R||_E`);
- `(F1-lin)` linear reading of Lemma 4.34 (`||L^m||≤C_ir L^{-αm}`), `(CH2)` Lemma 5.21, **`(SI+)`** as in §1; `(F2)` is redundant (verified in report; Lemma 3.2 proof uses only `(F1-lin),(CH2),(SI/O4c,B5′)` for tail generation).
- Initial data `δ_0:=R_0−R_*^G∈B_r` (not `R_0∈B_r`; pure Wilson `R_0=0` is admissible once `r>||R_*^G||_*`).

**Conclusion (`PROVED-CONDITIONAL`, repaired Theorem T).** There exist a localized Banach tail chart `(E,||·||_*)`, `r>0`, `U_*>0`, `ρ∈[0,1)`, `C_ψ,C_r,C_ℓ,C_Q<∞`, `C_a=(C_ℓ r+C_Q r²)/(1−ρ)`, `R_*^G=Σ_{m≥0}L^mG`, `B_eff=c_2(R_*^G)` (single constant independent of step, depth, history, torus) such that for every admitted history with `u_k≥U_*`, `δ_k∈B_r`:
```
(NF1′) β^B_{k+1} = A_L + [B_eff+ℓ(δ_k)+Q(δ_k,δ_k)]/u_k + r_k,   |r_k|≤C_r u_k^{-2}(1+log u_k)^{32};
(NF2)  δ_{k+1} = Lδ_k + Ψ_k(δ_k),     Lip(L)≤ρ<1,   sup_{B_r}||Ψ_k||_*≤C_ψ/u_k;
(NF3)  ρr + C_ψ/U_* ≤ r;
(NF4)  (|B_eff|+||ℓ||r+||Q||r²)/U_* + C_r U_*^{-2}(1+log U_*)^{32} ≤ A_L/2.
```
Constants are independent of `k,N`, torus and admitted history; `u_0≥…≥u_N≥U_*`. Then:
1. **CFN:** in `v_k=u_k+a(δ_k)/u_k`, `|v_k−u_k|≤C_a/u_k`, and equation (CFN) of §3 holds with `M=32` and explicit remainder constant.
2. **Forward window:** applying L10_LITERAL Lemma 3.4 / Theorem 3.5 to CFN: if `B_eff≤B_L`, the two-loop-tuned forward orbit stays in the tube with terminal `u_N≥h−C_h^†`; if `B_eff=B_L`, `|u_N−h|≤C_h^†`; if `B_eff>B_L`, tube exit for all sufficiently large `N`. Tuning uses `v_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)` or `v_0` with `B_eff`; `u_0=v_0−a(δ_0)/v_0+O(v_0^{-3})`.
3. **Averaged coefficient:** `limsup_N|Σ_{j<N}(c(δ_j)−B_eff)/u_j|<∞`.
4. **Literal pointwise `(E1)`** (fixed `B` in physical `u`): holds along an orbit iff `c_2(R_k^G)=B` for every `k≥0`, where `R_k^G=R_*^G+L^k(R_0−R_*^G)` (report Prop. 4.2); sufficient: `δ_0=0` or vanishing Gaussian-orbit feedback. For pure Wilson `R_0=0`, `R_k^G=R_*^G−L^kR_*^G`. `OPEN` for actual Wilson whether `c_2(R_*^G−L^kR_*^G)` is constant in `k`.

**Audit changes relative to report / report / report:**
- `(SI)` → `(SI+)` (report fatal gap): `c_{2,k}` must be step-independent; without it the `θ_k` model has `B_eff(k)=3/10` vs `4/5`. Our §4 shows exact `(SI+)` is needed for fixed-coefficient CFN and literal `(E1)`, while bounded-primitive non-homogeneity suffices only for coarse window/averaged bound.
- Domain: `δ_0=R_0−R_*^G∈B_r`; pure Wilson fine if `r>||R_*^G||_*`.
- Uniform-in-`R` `(O4c)`/norm embedding required for bounded `ℓ_0,Q_0`; without it `c_2(R)=c_2(0)+ℓ_0(R)+Q_0(R,R)` on the whole ball is not justified.
- `(F2)` unused; may be dropped or kept redundant.
- report cohomology written with `L^nδ`; for nonlinear contraction `F` it must be `F^nδ` (report already uses `F^{∘n}`). Our sharpened constants/identities use `F`.
- report transient layer formula (2.5) missing `log C_r`; corrected in §3.
- No further nonzero gap found in report Lemmas 3.1-3.3/algebra; our exact checks reproduce telescoping, adapted norm, quadratic bounds, transient divergence and saturated `4/h` constant.

---

## 3. CFN normal form: explicit constants, uniqueness, transient layer

### 3.1 Sharp cohomology bounds (`PROVED`)
Let `B_r⊂E`, `F:B_r→B_r` (or `F(0)=0` and `F(B_r)⊂B_r`), `Lip(F)≤ρ<1`, `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)` with `ℓ` bounded linear, `Q` bounded symmetric bilinear, `||ℓ||,||Q||<∞`. Define
```
a(δ) := −Σ_{n=0}^∞ [ c(F^{∘n}(δ)) − B_eff ],     a(0)=0.
```
The series converges uniformly on `B_r`; `Lip(a)≤Lip(c)/(1−ρ)<∞`; and exactly `a(F(δ))−a(δ)=c(δ)−B_eff`. Using `|ℓ(F^nδ)|≤||ℓ||rρ^n`, `|Q(F^nδ,F^nδ)|≤||Q||r²ρ^{2n}`,
```
|a(δ)| ≤ ||ℓ||r/(1−ρ) + ||Q||r²/(1−ρ²) =: C_a^+,
Lip_{B_r}(a) ≤ ||ℓ||/(1−ρ) + 2||Q||r/(1−ρ²) =: L_a^+.
```
Both inequalities are sharper than report's `(||ℓ||r+||Q||r²)/(1−ρ)` and `(||ℓ||+2||Q||r)/(1−ρ)` and are sharp in the scalar linear model `F(δ)=λδ`, `c(δ)=B_eff+ℓδ+Qδ²`, where `a(δ)=−ℓδ/(1−λ)−Qδ²/(1−λ²)` (attained in the scalar derivative/endpoint sense; exact rational checks in `checks_output.txt` §2 including nonlinear `F(δ)=λδ+βδ²` exact telescoping `a_N(Fx)−a_N(x)=c(x)−c(F^Nx)` and tail bound).

### 3.2 Explicit CFN remainder (`PROVED` algebra)
Set `v_k=u_k+a(δ_k)/u_k`, `a_k:=a(δ_k)`, `Δa_k:=a(δ_{k+1})−a(Fδ_k)` so `|Δa_k|≤L_a^+ C_ψ/u_k`. Substituting `u_{k+1}−u_k=−A_L−c(δ_k)/u_k+r_k` and using `a_{k+1}=a_k+[c(δ_k)−B_eff]+Δa_k` gives the exact identity
```
e_k := v_{k+1}−v_k+A_L+B_eff/v_k
     = r_k + Δa_k/u_k + a_{k+1}(u_k−u_{k+1})/(u_k u_{k+1}) − B_eff a_k/(u_k² v_k).        (3.1)
```
Assume `u_k≥U_*≥3A_L`, `u_{k+1},v_k≥u_k/2` (implied by `(NF4)` and `U_*≥2C_a^+`), `M≥0`. Since `|a_k|≤C_a^+` and `|u_k−u_{k+1}|=|β_{k+1}|≤3A_L/2`,
```
|e_k| ≤ C_r u_k^{-2}(1+\log u_k)^M + L_a^+ C_ψ u_k^{-2} + 3A_L C_a^+ u_k^{-2} + |B_eff|C_a^+ u_k^{-2}
     ≤ C u_k^{-2}(1+\log u_k)^M,
```
with explicit `C = C_r + (2/(1+\log U_*)^M)[L_a^+C_ψ + 3A_LC_a^+ + |B_eff|C_a^+]` (using `2>1` factor to pass from `u_k` to `v_k≥u_k/2`, and `(1+\log u_k)^M≤(1+\log v_k)^M·2^M` if desired; for `M=0`, `C≤2[C_r+L_a^+C_ψ+3A_LC_a^++|B_eff|C_a^+]`). Exact `Fraction` check: `λ=1/2, B_eff=11/10, ℓ=1/3, Q=1/5, r=1/2, A=1/2, C_ψ=1/2, C_r=1/2, U_*=10`, 4 exact steps plus 200-step float orbit: `max|e_k|v_k²=0.945744≤C_pred=4.013333`.

### 3.3 Uniqueness of CFN coordinate (`PROVED` in the stated class)
Suppose `b:B_r→R`, `b(0)=0`, and `v^b_k=u_k+b(δ_k)/u_k` satisfies a uniform fixed-`B'` second-order expansion with the same `A_L`, `|e_k^b|≤C u_k^{-2}(1+\log u_k)^M`. Along the unperturbed contraction (`Ψ_k=0`, `r_k=0`), expand `v^b_{k+1}−v^b_k` and `v^a_{k+1}−v^a_k`; subtracting gives `(B_eff−B')/u_k+[b(δ_{k+1})−b(δ_k)−(a(δ_{k+1})−a(δ_k))]/u_k+O(u_k^{-2})=O(u_k^{-2}(1+\log u_k)^M)`. At fixed step along shooting `u_k→∞`, this forces `B'=B_eff` and `b(Fδ)−b(δ)=a(Fδ)−a(δ)` for all `δ∈B_r`, i.e. `b−a` is `F`-invariant; since `F^nδ→0` by contraction and `b(0)=a(0)=0`, continuity gives `b≡a` on `B_r`. (With admissible perturbations `Ψ_k`, the same follows if the identity holds uniformly for `Ψ=0` in the admissible set; equivalently uniqueness of the bounded coboundary primitive.) Thus CFN coordinate `v=u+a(δ)/u` is canonical, not an arbitrary trick.

### 3.4 Transient layer and corrected `k_*` (`PROVED`)
Write `δ_k=F^{∘k}(δ_0)+η_k`; then `η_{k+1}=F(δ_k)+Ψ_k(δ_k)−F(F^{∘k}δ_0)` has `||η_{k+1}||≤ρ||η_k||+C_ψ/u_k`, and since `u_m≥u_k` for `m≤k`,
```
||η_k|| ≤ C_ψ/((1−ρ)u_k),   |a(δ_k)−a(F^{∘k}δ_0)| ≤ L_a^+ C_ψ/((1−ρ)u_k),
|a(F^{∘k}δ_0)| ≤ C_{a,1}ρ^k,   C_{a,1}:=||ℓ||r/(1−ρ)+||Q||r²/(1−ρ²).
```
The initial-tail memory in `v_k−u_k=a(δ_k)/u_k` is below the CFN remainder `C_r u_k^{-2}(1+\log u_k)^M` whenever `C_{a,1}ρ^k u_0 ≤ C_r(1+\log U_*)^M` (using `u_k≤u_0`), i.e. for
```
k ≥ k_*^corr(u_0) := max(0, ceil([log(C_{a,1}u_0)−log C_r−M log(1+\log U_*)]/|log ρ|)).       (3.2)
```
This corrects report (2.5), which compared `Lip(a)r u_0` to `(1+\log U_*)^M` without `log C_r` and used the weaker `(1−ρ)` bound for Q. The `log C_r` shift `log_2(1000)≈9.97→10` layers is confirmed exactly in checks (`M=0, ρ=1/2`: `k_*` 21→31 for `C_r=10^{-3}` and 21→11 for `C_r=10^3`). Non-centered initial data generically has nonzero memory up to this layer; `δ_0=0` or `δ_0` in `ker a` removes it.

---

## 4. Sharp non-homogeneity dichotomy for `(SI+)` (`PROVED` abstract; `PROVED-CONDITIONAL` on Theorem T)

Assume `(NF2)` with step-independent `F,Ψ_k`, and
```
c_{2,k}(R) = c_2(R) + ε_k(R),     c_2(R)=B_eff+ℓ(R)+Q(R,R),
sup_{k≥0} sup_{R∈B_r} (|ε_k(R)|+|Dε_k(R)|) ≤ 1.
```
The marginal expansion is `β_{k+1}=A_L+[c_2(R_k)+ε_k(R_k)]/u_k+r_k`. Keep the homogeneous primitive `a(δ)` of `c_2`. The exact identity (3.1) acquires one extra term `+ε_k(δ_k)/u_k`:
```
e_k = r_k + ε_k(δ_k)/u_k + Δa_k/u_k + a_{k+1}(u_k−u_{k+1})/(u_k u_{k+1}) − B_eff a_k/(u_k² v_k).      (4.1)
```

### Theorem 4.1 (bounded primitive; `PROVED`)
If `M:=sup_{N≥1, admitted tube orbits}|Σ_{j=0}^{N−1}ε_j(δ_j)|<∞`, then for all `N` with `v_0≥…≥v_{N−1}≥h`, putting `E_k:=Σ_{j=0}^{k−1}ε_j(δ_j)` (`E_0=0`) and `w_j:=1/v_j` monotone increasing, Abel summation gives
```
Σ_{j=0}^{N−1} ε_j(δ_j)/v_j = E_N w_{N−1} − Σ_{k=1}^{N−1} E_k (w_{k−1}−w_k),
|Σ_{j=0}^{N−1} ε_j(δ_j)/v_j| ≤ M w_{N−1} + M(w_{N−1}−w_0) ≤ 2M/h.                                       (4.2)
```
(Exact rational check on 24-step orbit: alternating `ε=±1/10`, `M=1/10`, bound holds at every `N`; float orbit with `u_0=5000` gives zero-mean sum `0.0526=O(1/h)` vs constant-mean `6.266≈log 500`.) Consequently the Fatou coordinate of `v` satisfies `|Φ(v_N)−Φ_hom(v_N)|≤2M/(A_Lh)+o(1/h)` uniformly in `N`: CFN holds with bounded forcing `ε_k(δ_k)/v_k` whose cumulative effect is `O(M/(A_Lh))`. Hence:
- if `B_eff≤B_L`, forward containment (`u_N≥h−C_h^†`) survives with `C_h^†` enlarged by `O_h(M)` (explicit: `O(2M/A_L²h)` in `Φ`, hence `O(M/(A_L h))` in `v`);
- if `B_eff=B_L`, the two-sided normal-form window survives with enlarged `C_h^†`;
- if `B_eff>B_L`, tube exit persists;
- the averaged bound `limsup_N|Σ_{j<N}(c_{2,j}(δ_j)−B_eff)/u_j|<∞` survives (by (4.2) and `u_j≥c v_j`).

### Theorem 4.2 (pointwise sharpness; `PROVED` in model class)
Suppose there is an admitted exact-shooting history with `u_k→∞` at each fixed step `k` as depth `N→∞`, and the total coefficient `c_2(δ_k)+ε_k(δ_k)` is not identically equal to a fixed constant `B` at every step. Then for every fixed `B` there is a fixed step `k_0` with `c_2(δ_{k_0})+ε_{k_0}(δ_{k_0})≠B`, and at that step
```
[β^B_{k_0+1}−A_L−B/u_{k_0}] / [u_{k_0}^{-2}(1+\log u_{k_0})^M]
  = [c_2(δ_{k_0})+ε_{k_0}(δ_{k_0})−B]·u_{k_0}/(1+\log u_{k_0})^M + O(1) → ±∞.
```
In particular, if some fixed step `k_0` has `ε_{k_0}(δ_{k_0})≠0` on that history and the total coefficient is not identically constant, no fixed `B` satisfies literal pointwise `(E1)`. Even the summable perturbation `ε_k=2^{-k}` breaks literal pointwise `(E1)` at every fixed `k` where `ε_k≠0` (report; verified `log10` ratio `21.34` at `k=10,u=10^{100},M=32`; if a candidate `B` matches step 10 it fails at step 11 and every later step). Therefore exact `(SI+)` cannot be weakened for fixed-coefficient CFN in `v` or for literal `(E1)`.

### Corollary 4.3 (p-periodic case; `PROVED` algebra)
Let `p≥1` and `c_{2,k}=c_{2,k+p}`; assume the `p`-periodic tail orbit `R_k` is fixed (`δ_k=0`) or contracting uniformly with `p`-step contraction `ρ^p<1`. Summing `p` consecutive steps,
```
u_{k+p}−u_k = −pA_L − [Σ_{s=0}^{p−1} c_{2,k+s}(R_{k+s})]/u_k + O(u_k^{-2}(1+\log u_k)^M).
```
Since `u_{k+s}=u_k−A_Ls+O(1/u_k)`, `1/u_{k+s}=1/u_k+O(u_k^{-2})`. Thus the `p`-step map is CFN with drift `A_p=pA_L` and averaged coefficient functional `c^{(p)}(R):=(1/p)Σ_{s=0}^{p−1}c_{2,k+s}(R)`; the per-step-normalized coefficient at the attractor is `B_eff^{(p)}=(1/p)Σ_s c_{2,s}(R_*)`. If the cycle average differs from `B_L`, containment/exit is governed by `B_eff^{(p)}` (not by any single step); in all cases, literal pointwise fixed-`B` `(E1)` still requires all `c_{2,k+s}(δ_{k+s})` equal `B`.
**report model:** `c_{2,even}=3/10`, `c_{2,odd}=4/5`, `B_eff^{(2)}=11/20=0.55 > B_L(13)=0.149213`; the 2-step expansion residual at `u=100` is `−4.044×10^{-5}=O(u^{-2})` (exact Fraction check). So the alternating model fails even 2-step averaged containment for `L=13`; and its pointwise `(E1)` fails for every fixed `B`.

**Interpretation.** `(SI+)` is the exact hypothesis for fixed-coefficient CFN. The *maximal harmless weakening* for the coarse conclusions `(T1) containment / (T2) two-sided window / averaged bound` is bounded primitive `Σ ε_k` (zero-mean oscillations and summable perturbations included); a nonzero mean is fatal to the coarse thresholds; any nonzero fixed-step perturbation is fatal to literal pointwise `(E1)`. This settles the "Theorem T with `(SI+)` step-homogeneity" question: no stronger hypothesis is needed for the conditional theorem, and the alternatives fail sharply.

---

## 5. Minimal local lemma `L_min^+` and minimality witnesses

> **`L_min^+` (single local package; `HYPOTHESIS/OPEN` for actual Wilson).** Fix a localized Banach tail chart `(E,||·||_*)`, a ball `B_r`, and `R_*∈E`. Assume:
> - **(L1+) One-step expansion with step-homogeneous quadratic coefficient.** There are `A_L,B_*,C_r,M<∞`, bounded `ℓ_0`, symmetric bounded `Q_0`, with `b_k≡A_L` (or Smith lock + `(SI+)`) and `c_2(R):=B_*+ℓ_0(R)+Q_0(R,R)` such that uniformly over admitted steps/histories/tori, for `R∈R_*+B_r`,
>   `β^B_{k+1}=A_L+c_2(R_k)/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M` (here `M=32`).
> - **(L2+) Fixed-Banach-norm contraction with `O(1/u)` generation.** `δ_k:=R_k−R_*`, `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)`, `F(0)=0`, `Lip(F)≤ρ<1` in `||·||_*`, `sup_{B_r}||Ψ_k||_*≤C_ψ/u_k`, `δ_0∈B_r`, and `(NF3)` `ρr+C_ψ/U_*≤r`. (Uniform operator/semigroup norm, not spectral radius or pointwise decay; report Jordan-tail counterexample.)
> - **(L3) Coefficient matching.** `B_eff:=c_2(R_*)=B_*+ℓ_0(R_*)+Q_0(R_*,R_*)` satisfies `B_eff≤B_L` (forward containment) or `B_eff=B_L` (two-sided normal-form window).
> - **(T) Transient clause for literal physical pointwise `(E1)` (only if that stronger statement is required).** Either `δ_0=0` (centered initial tail), or `a(δ_0)=0`, or along the Gaussian orbit `c_2(R_*−L^kR_*)=B` for all `k≥0`; otherwise the conclusion is CFN in `v` and the averaged/`(NF1′)-(NF4)` statement in `u`, not fixed-`B` physical `(E1)`.

**Sufficiency (`PROVED-CONDITIONAL` on `L_min^+`).** `(L1+)+(L2+)` ⇒ Theorem T `(NF1′)-(NF4)` with `B_eff=c_2(R_*)` and CFN (3.1)-(3.2) (using adapted norm Lemma 3.1 of report, e.g. `m_0>ln C_ir/(α ln L)`, `ρ=C_ir^{1/m_0}L^{-α}`); adding `(L3)` with `≤` gives forward containment, with `=` gives two-sided window; adding `(T)` gives literal pointwise `(E1)` in physical `u`. Averaged bound holds for `(L1+)+(L2+)` without `(L3)`.

**Minimality (`COUNTEREXAMPLE` in stated model classes; each clause non-redundant):**

| Dropped clause | Witness (exact/checked here or cited) | Failure |
|---|---|---|
| `(L1+)` step-homogeneity of `c_2` | report `M(θ_k,N,s)`, θ_k even 0/odd 1/2 | `B_eff(k)=3/10` vs `4/5`; no fixed `c(δ)`; average `11/20>B_L`; literal `(E1)` fails |
| `(L1)` order `g⁴` | Smith Prop 4.15 `O(u^{-1}(1+½log u)^{20})` ratio to `u^{-2}(1+log u)^M` | diverges for every `M` (`10^{141.3}` at `M=0`, `10^{65.6}` at `M=32`, `u=10^{100}`) |
| `(L2+)` fixed-Banach-norm contraction | report Thm A2 `q_t≥1`; report Jordan tail `λI+N_M` (`spec<1`, `Lip>1`) | no `Lip(F)≤ρ<1`; normal-form primitive blows up `(1−λ)^{-M}` |
| `(L2+)` domain `δ_0∈B_r` (using `R_0∈B_r`) | report off-ball rational example `r=1,||R_*||=0.8,||R_0||=0.9` | `||δ_0||` up to `1.7>r`; `(NF1′)` not justified |
| `(L2+)` localized density norm (volume) | report §6.1 extensive norm `B_eff(V)=B_0+VηR_*`; report density vs extensive | crosses `B_L` at finite `V`; no volume-uniform `(NF4)` |
| `(L3)` coefficient matching | report Thm A1 `M(θ,N,s)` free `B_eff` straddling `B_L` | exit/pin/drift all occur with identical structural constants |
| `(T)` transient clause for physical `(E1)` | saturated model `R_0=0`, `B_eff=B_L` (`B_0=B_L−2`), `c_{2,k}=B_L−2^{1−k}` | literal `(E1)` fails for every fixed `B` despite `B_eff=B_L`; centered `R_0=R_*=2` restores; averaged bound sharp `4/h` |
| `(L1)` lock `b_k=A_L` (Smith cumulative only) | alternating `b_j=A_L+(−1)^jδ` (report) | cumulative `|B_n−A_Ln|≤δ` but per-step fixed coefficient fails |

No clause is redundant; `L_min^+` is minimal among packages delivering `(NF1′)-(NF4)` + CFN + coefficient window, with the transient clause strictly additional for literal `(E1)`.

---

## 6. Scale/volume thresholds T1-T5 and new T6

All roots below are recomputed independently with 80-digit `Decimal` bisection (`checks` §7); labels `NUMERICAL` for decimal values, `PROVED` for defining inequalities and integral comparison bounds. Normalized constants `C_r=C_F=C_ℓ=1` unless stated; actual Smith/Balaban constants are unspecified so values are normalized thresholds, not Wilson dynamics.

| Threshold | Definition | Value (`L=13` unless noted) |
|---|---|---|
| **T1** pointwise `(NF4)` | root `M ln(1+z)−2z=ln(A_L/(4C_r))`, `z=ln u` | `log10 U_*=30.032242` (`L=3`), `29.793447` (`L=13`), `M=32,C_r=1` |
| **T2** fixed-window barrier `S(h)=1/4` | `S(h)=C_F[(h/2)^{-2}(1+\ln(h/2))^M+Σ_{m≥1}[h+dm]^{-2}(1+\ln(h+dm))^M]`, `d=A_L/4`; exact integral `∫_h∞v^{-2}(1+\ln v)^M dv=h^{-1}M!Σ_{k=0}^M y^k/k!`, `y=1+\ln h` | `log10 h_†=72.525724` (`M=32,C_F=1,L=13`); at `10^{40}`: `S=10^{23.8093}`, pointwise remainder `10^{-16.9931}` |
| **T3** auxiliary-torus gate `N_b≤g^{-1/8}` | root `4L^8c_ℓ^4(z/2)^4=e^{z/16}`, `z=\ln u` | `log10 u_vol=332.330` (`L=3,c_ℓ=32`), `420.376` (`L=13,32`), `454.197` (`L=13,100`), `541.375` (`L=101,32`) |
| **T4** actual-torus UV gate `N_b(k)≤u_k^{1/16}` | `u_0≥4^{16}S^{64}`, `N_min≥4^{16}S^{64}/A_L` | `log10 u_0=28.8989`, `log10 N_min=28.9198` (`S=2,L=13`); worst at UV `k=0` |
| **T5** transient visibility `|Δ_0|e^{-z}(1+z)^M=C_r` | `M=32,|Δ_0|=C_r=1` | `log10 u_vis=70.8956`, `log10 N_vis=70.9165`; exit-depth `log10 C^0(U_*)=29.9163`, `log10(A_L²C^0/δ)=29.87,30.87,31.87` for `δ=1,0.1,0.01` |
| **T6 (new)** depth-torus localization | `T ≥ T_min(N)=L^N(c_ℓ/2)\ln u_N` (worst at terminal `k=N`); minimal `T≥L^N` | `L=13,c_ℓ=32`: for `h=u_N=10^{30}`, `log10 T_min=5.271,9.727,14.183,25.322` and `log10(T_min^4)=21.09,38.91,56.73,101.29` at `N=2,6,10,20`; for `h=10^{72.5}`: `5.655,10.110,14.566,25.706` (`T^4: 22.62,40.44,58.26,102.82`); minimal block lattice `log10(L^{10})=11.139` |

**T6 derivation (`PROVED-CONDITIONAL`, geometric/localization).** At tower level `k` the physical torus side `T` (finest units) is `T/L^k` in level-`k` block units. Smith's auxiliary torus/infinite-volume local kernels at level `k` have localization scale `ℓ(g_k)=c_ℓ\ln(1/g_k)=(c_ℓ/2)\ln u_k` (Smith `sec03.tex:1203`); to identify the finite-torus increment with the infinite-volume increment uniformly for every `k≤N`, one needs `T/L^k ≥ ℓ(g_k)`, i.e. `T ≥ L^k(c_ℓ/2)\ln u_k`. Since `L^k` increases geometrically while `\ln u_k` decreases along the flow (`u_{k+1}≤u_k−A_L/2` in the tube), the ratio `L^k\ln u_k` is increasing in `k` (explicitly `ln(L^{k+1}\ln u_{k+1})−ln(L^k\ln u_k)=\ln L+\ln(\ln u_{k+1}/\ln u_k)`; the second term is `−O(A_L/(u_k\ln u_k))`, negligible vs `\ln L` for `u_k≥U_*≥3A_L`), so the worst case is terminal `k=N`. Thus `T_min(N)=L^N(c_ℓ/2)\ln u_N`. This is an IR/tower-level counterpart to T4's UV gate: T4 constrains the finest level, T6 the coarsest. **Consequences:** (i) no all-depth statement on a fixed finite torus `T`: maximum depth is `N_max≈\log_L(T/ℓ)`; (ii) "constants independent of torus" in Theorem T must be read with `T≥T_min(N)`; constants are independent of `T` for `T` above that floor, and the infinite-volume increment definition avoids T6; (iii) finite-volume volume must grow at least as `T^4≥L^{4N}(c_ℓ/2)^4\ln^4 u_N`; (iv) all-`L` uniformity fails from T3 (`L^{128}c_ℓ^{64}`) and T6 (`L^N`); the honest statement is uniform in `N,k,torus,history` for each fixed `L` and `T≥T_min(N)`, with constants depending on `L` (and on `M=32` via T1/T2/T5).

**Saturated checks (`NUMERICAL`/`PROVED`).** The exact model `R_{k+1}=½R_k+1, R_0=0, β_{k+1}=A+(B_0+R_k)/u_k` has `c_{2,k}=17/3−2^{1−k}`, averaged transient sum sharp: for exact shooting with terminal `h` and depth `N_h` chosen so `u_N=h` with `N_h/h→0`, `h·Σ_{k<N_h}2^{1−k}/u_k→4` from below (Decimal `3.6202, 3.9227, 3.9842` at `h=10^2,10^3,10^4`); this proves the `4/h` averaged constant of earlier working reports/240 is optimal (no smaller uniform constant as `h→∞`). The saturated remainder map `e(v)=C_rv^{-2}(1+\ln v)^M` attains the T1/T2 envelope; the Fatou accumulation integral matches T2's `S(h)`, and a legal `(NF1)` toy can exceed any fixed narrow window once `S(h)>1/4` (report §6.1). These are model-class statements, not Wilson dynamics.

---

## 7. Dependency chain, report external integration, and credit ledger

### 7.1 Dependency frontier (audited, acyclic; extends report 31-node graph)
```
Smith (B1)-(B3)(d), (B5')  +  (O4a),(O4b+)[(A1)-(A3)], (O4c)[(LOC2*): (W),(H),(A),(TL)]
   + (F1-lin),(CH2)  +  (SI+) [b_j≡A_L, G_k≡G, L, c_{2,k}≡c_2]
   + uniform-in-R (O4c), domain δ_0=R_0-R_*^G∈B_r
        => repaired Theorem T: (NF1')-(NF4), CFN, B_eff=c_2(R_*^G)
   + (L3) B_eff<=B_L => T1 forward containment; =B_L => T2 two-sided normal-form window; >B_L => exit
   + (T) transient condition/centering => T3 literal original-coordinate pointwise (E1)
   + bounded-primitive non-homogeneity => coarse T1/T2/averaged only (Theorem 4.1)
   + p-periodic non-homogeneity => p-step CFN averaged B_eff^(p) (Cor. 4.3)
```
Remaining actual-Wilson roots (all `OPEN`): **R1** `(SI+)` exact step-homogeneity (`c_{2,k}≡c_2`; not printed in Smith; rescaling-autonomy reading); **R2** `(LOC2*)` from print or `(W),(H),(A),(TL)` line-by-line; **R3** `(F1-lin),(CH2)` readings (newer Smith text; `(F2)` optional); **R4** compute/bound `B_eff≤B_L` or `=B_L` (independent of R2-R3 by report Thm A1/A2, report); **R5** transient Gaussian-orbit feedback constancy (only for literal T3); **R6** print verification of Balaban/Smith and `(A1)-(A3)`; **R7** finite-torus T6/dept-h uniformity and all-`L` uniformity (new scale caveat). Smith exact shooting (`SHOOT`) and UV transfer consume no L10 input; `E` and `p=0` volume residual are independent roots. No circularity was introduced; our additions consume only model-class identities and named readings.

### 7.2 External audit (report snapshot 2026-12-23 04:20Z; read-only)
- **No external development closes 4D pure Yang-Mills or supplies `E/H1/H2/P` or L10 inputs.** Clay status remains Unsolved; KITP 3rd (Nov 9)/4th (Nov 25) statements validate existence statement/fidelity, not uniqueness or gap.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Wightman QFT from 4D Wilson lattice, **no unique infinite-volume limit, no mass gap**. `an external public claim-YM-20261028`/`-20261104`, `an external public claim-informal-20261115` (`continuum-yang-mills-theory.pdf`), QCD/chiral are related/other; none gives L10. **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed: replay/verification protocol; Alpoge-Sussman SU(2), one observable, subsequential, no gap; never say "half solved" (frozen statement satisfied by free field; humanise PR #339 free-field control).
- **Alpoge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy): 12,591 Lean files; subsequential, SU(2), one observable; no gap.
- **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, no sorry, standard axioms) + Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0): 3D abelian Higgs/scalar QED3 gap in Higgs phase; **not pure 4D YM**; methodology/`balaban-lean` template only.
- **Conditional reductions (all open inputs, none L10):** Smith Zenodo `24094979` (CC-BY-4.0; Hypothesis 10.16 / defect `2/137` open); One Cube v7 `2610.00341v7` (one averaged cube estimate open); v4 six-author `10.20944/preprints202611.1282.v4`/`4Y-M` (v5 DOI 404); `arhancanli/yang-mills-mass-gap` (no licence, WIP, threshold 0.058, Lean one-box 1/46, small box 2×4³ up to b≤0.91, "mass gap NOT proved", internal AI referees only); da Silva Jr Zenodo `25508176` (MIT; seed `D_ret(L)≤0.058` for even L≥256 open); SYLforge; Rémondière `24287758`; Maloney `24628312`; George `23227070`; Agience/entroptics; rStation #2/#4/#10/#11 (AI-generated, unrefereed, no explicit licence, cite only; strong-coupling/purity comparators only); Francescato 3D SU(2) Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0; 3D only).
- **Classics/adjacent:** Balaban 1982/1984-88 RG (DOIs verified in report); Osterwalder-Seiler 1978; Shen-Zhu-Zhu CMP 2023; Piazza-Shen `2610.35286` (2D SU(N) LSI all couplings); Shen `2611.39042` (anisotropic semi-strong); Misumi `2612.00849` (R²×T² 't Hooft flux, not R⁴); Nissim `2510.22788` (U(N) large-N); Adhikari-Cao Ann. Probab. 2025; Yi Yu Zenodo `25530047` (certified SU(3) plaquette bounds β=6, exact rational certificates, no continuum/gap, no licence → cite only).
- **Avoid conflation:** arhancanli/da Silva threshold `0.058` is a one-box/doubling seed seed, not our two-loop coefficient `c_*=17/(3π⁴)=0.0581738994…` (difference `1.74×10^{-4}`) nor `B_L(3)=0.0639106`, `B_L(13)=0.1492131`; our `checks` §9 records this. Full-claim flood (wirkung-research/ym4d-all13, umpolungfish, Eriksson Programme, FujoJTOP, etc.) has no independent verification; `Jacobsen 2506.00284` withdrawn; mirrors of our public repo are not corroboration.

### 7.3 Credit lines
Credit an external public claim (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; `an external public claim-informal-20261115`), Shoal (`shoal/yang-mills-mass-gap`, issues #8/#11), Alpoge-Sussman (cite only, no licence), KITP statements 3/4, M. Goldstein & A. Guevara (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0), S. Armstrong `balaban-lean`/`yang-mills-informalization` (Apache-2.0), Hairer et al. `humanise-yang-mills` (CC-BY-4.0), Cohen "One phase or many?" (cite), bharathsrivats/fisher-lorentz-formalization (Apache-2.0), ColinBundschu/mass-gap (Apache-2.0), AIdevsmartdata/yang-mills-lean-statement (Apache-2.0), A. Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0), P. M. Aronow & P. Lopatto Hexagon 2610.00512v1 (CC-BY-4.0), T. Grover arXiv:2611.07400, an external public claim Haldane gap (cite), Y. Meurice arXiv:2612.06189, H. Shen arXiv:2611.39042, J. Piazza & H. Shen arXiv:2610.35286, R. Nissim arXiv:2510.22788, T. Misumi arXiv:2612.00849, rStation papers (cite URLs, no copying), arhancanli/yang-mills-mass-gap (no licence, cite only), Yi Yu Zenodo 25530047 (no licence, cite only), Smith Zenodo 24094979 (CC-BY-4.0), da Silva Jr Zenodo 25508176 (MIT), Rémondière Zenodo 24287758 (CC-BY-4.0), Maloney Zenodo 24628312 (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0), SYLforge, One Cube v7 (CC-BY-4.0), v4 six-author Preprints 202611.1282.v4/`anaxia-research/4Y-M` (MIT), Balaban 1982/1984-88, Osterwalder-Seiler 1978, and report for the global survey. All external claims are `CLAIMED`/unrefereed unless peer-reviewed as noted in report; none is used as a proof input here.

---

## 8. Reproducible checks

From `[redacted]/yang-mills/the working archive`:
```
python3 w37_268_checks.py
```
Output saved in `checks_output.txt`: **90 PASS, 0 FAIL**. Sections:
1. Exact constants/identities (`γ₂=51/121`, `B_L/A_L=17/(11π²)` independent of `L`, 80-digit values).
2. Nonlinear cohomology: exact linear telescoping on 5 rational points; sharp `|a|`, `Lip(a)` bounds (`C_a^+=2/5` vs old `13/30`, `L_a^+=14/15`); nonlinear contraction `F=λx+βx²` exact finite telescoping at 4 points + tail bound.
3. Explicit CFN remainder: exact `Fraction` 4-step tube orbit (all conditions, exact decomposition identity (3.1), `max|e|v²=0.945744≤C_pred=4.013333`), plus 200-step float sanity orbit (`NUMERICAL`).
4. Coordinate uniqueness algebra; transient `η_k` and `|a(δ_k)−a(F^kδ_0)|` bounds exact; `C_{a,1}` bound; corrected `k_*` shifts by `log_2 C_r` (`21↔31/11`).
5. Non-homogeneity: exact rational Abel bound `≤2M/h` over 24-step orbit; zero-mean vs constant-mean float sums (`0.0526` vs `6.266`); alternating `θ_k` model values `3/10,4/5`, average `11/20>B_L(13)`, exact 2-step residual `−4.044×10^{-5}=O(u^{-2})`.
6. Saturated models: exact `c_{2,k}=17/3−2^{1−k}`; `c_{2,0..3}`; `h·Σ2^{1−k}/u_k` approaching `4` from below (`3.6202,3.9227,3.9842` at `h=10^2,10^3,10^4`); convergent `θ_k=2^{-k}` fixed-step `log10` ratio `21.34` at `k=10,u=10^{100},M=32`.
7. T1-T5 recomputed by 80-digit Decimal bisection (all match report to displayed digits); exit-depth table; T6 depth-torus table.
8. Read-only locator audit: `smith.txt` 24,084 lines; keywords at lines 3372 `Fading`, 3498 `Lemma`, 5094 `linearly`, 5109 `5.19`, 5241 `5.21`, 5378 `CH2`, 9561 `7.4`; `sec03.tex` 4,022 lines with Prop. 4.15 region.
9. External arithmetic: `c_*≠0.058`, `B_L(3)≠0.058`, `B_L(13)≠0.058`.

**Limits / red flags.** No actual 4D SU(2) Wilson input is proved; no `(SI+)`, `(LOC2*)`, `(O4c)`, `(CH2)`, `(F1-lin)`, `B_eff≤B_L`/`=B_L`, transient constancy, print verification, Lean build, L10, existence, UV transfer or mass gap is claimed. All counterexamples/models are finite-dimensional/local-Gaussian/model-class statements, not 4D Wilson counterexamples. T1-T6 are thresholds of displayed proofs/routes with normalized constants, not dynamical Wilson lower bounds. report external content is cited from its survey and not independently re-fetched here. `RED FLAG` against citing model-class results, `4/h` sharpness, or T1-T6 as actual Wilson proofs.

---

## 9. Verdict summary

| Claim | Label |
|---|---|
| Theorem T under `(SI+)` with report repairs; `(NF1′)-(NF4)`, `B_eff=c_2(R_*^G)`, forward/two-sided/exit criteria | `PROVED-CONDITIONAL` on named Smith/Balaban readings + `(SI+)`; actual Wilson `OPEN` |
| Sharp cohomology bounds, exact CFN decomposition (3.1), explicit `C`, CFN coordinate uniqueness, corrected `k_*^corr` | `PROVED` algebra; exact `Fraction` checks |
| Non-homogeneity dichotomy: bounded primitive harmless for coarse window/averaged (`≤2M/h`); nonzero fixed-step kills pointwise `(E1)`; nonzero mean/p-periodic drift & averaged CFN | `PROVED` abstract; `PROVED-CONDITIONAL` on Theorem T; `COUNTEREXAMPLE` in model classes for sharpness |
| Minimal local lemma `L_min^+`; each clause necessary | `PROVED-CONDITIONAL`; minimality `PROVED` in model classes |
| T1-T5 roots reproduced | `NUMERICAL` (80-digit Decimal) / `PROVED` inequalities |
| New T6 depth-torus localization threshold `T≥L^N(c_ℓ/2)\ln u_N` | `PROVED-CONDITIONAL` geometric/localization + `NUMERICAL` table; actual Wilson `OPEN` |
| `4/h` averaged constant sharp; saturated remainder model | `PROVED` limit / `NUMERICAL`; model classes only |
| External report survey: no new L10/E1/H1/H2/P input; credit/0.058 distinction | `FACT`/`CLAIMED` from report; no overclaim |
| Unconditional literal L10 / `(E1)` / `(L10-NF)` / 4D SU(2) mass gap | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
