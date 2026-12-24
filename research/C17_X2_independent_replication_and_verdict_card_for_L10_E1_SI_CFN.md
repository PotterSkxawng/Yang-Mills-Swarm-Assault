# C17 X2 Adversarial/Red-Team 2: Independent replication and verdict card for literal L10 / (E1) / (SI+) / CFN / transients

**Role:** Campaign C17, Adversarial/Red-Team 2, X2 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md` (this verdict card); `checks.py` (pure Python 3 stdlib, deterministic, reads no candidate code); `checks_output.txt` (**83 PASS, 0 FAIL**, exit 0).
**Labels (strict):** `PROVED` = exact algebra/arithmetic proved and checked here; `PROVED-CONDITIONAL` = from explicitly named hypotheses; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite Decimal/float computation; `COUNTEREXAMPLE` = explicit model class only; `ERRATUM`; `QUOTE`; `OPEN`.
**Scope:** no actual 4D SU(2) Wilson estimate, `(SI+)`, `B_eff`, L10/E1, existence, mass gap, or Clay claim is made or verified here. All finite models are model-class statements, not 4D Wilson counterexamples.

---

## 0. Verdict card (one screen)

| # | Claim / artifact audited | Independent replication result | Verdict |
|---|---|---|---|
| V1 | Constants and scheme algebra: `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)` | Exact rational `(11/3)²(51/121)=17/3`; `cG,c*,γ₂,A_L(3),B_L(3),A_L(13),B_L(13)` reproduce to 15 digits; Smith `g²(1+log(1/g))²⁰` vs target `u^{-2}(1+log u)^M` log10 ratios at `u=10¹⁰⁰`: `141.2988` (M=0), `65.6477` (M=32) | **`PROVED` algebra / `NUMERICAL`** |
| V2 | Smith source locators for `(F1),(F2)`, Lemma 4.34, `(B5′)/Lemma 5.19`, `(CH2)/Lemma 5.21`, Lemma 7.4 | All eight locators reproduce in `smith.txt` at lines 3372, 3375, 3498, 5094, 5109, 5157, 5241, 9561; linearity reading caveat at 3518-3519; line 5378 carries `C_0^T/u_k^0`; stale path `research/raw/smith_ym_2026-11-09.txt` is absent and is still hard-coded by a prior report's script | **`QUOTE` verified; path `ERRATUM` persists** |
| V3 | `(SI)` insufficient; `(SI+)` repair; weakened `(SI+)` fallback | Exact Gaussian model `M(θ,N,s)`: `c_{2,k}(R)=θ_k+NR+s`; parity `θ_even=0,θ_odd=1/2,N=1/4,s=1/20,R*=1` gives `B_eff=3/10` vs `4/5`, minimax `1/4` at `B=11/20`; uniform structural bounds hold. `N_k` fallback model (`N_even=7/20,N_odd=3/20`) has `c_{2,k}(0)=1/20` for all k yet `B_eff=2/5` vs `1/5` and uniform-in-R gap `3/10`; closeness at `R=0` alone is insufficient. Convergent `θ_10=2⁻¹⁰` ratio log10 `21.339` at `u=10¹⁰⁰,M=32` | **`COUNTEREXAMPLE` model class; repaired `(SI+)` must be uniform on the tube / all components** |
| V4 | Sharp cohomology constants and CFN algebra | Exact rational `a(Fδ)−a(δ)=c(δ)−B_eff`; sharpened `C_a=10/3` (old 4), `Lip(a)=14/3` (old 6) at `λ=1/2,‖ℓ‖=‖Q‖=r=1` | **`PROVED`** |
| V5 | **NEW ERRATUM:** A prior report exact CFN identities (3.1) and (4.1) | Exact rational orbit proves (3.1) must read **`−r_k`**, not `+r_k`; corrected `e_k=−r_k+Δa_k/u_k+a_{k+1}(u_k−u_{k+1})/(u_k u_{k+1})−B_eff a_k/(u_k²v_k)`; erroneous RHS differs by `−2r_k≠0`. With step defect `ε_k`, (4.1) must read **`−r_k−ε_k(δ_k)/u_k`**, not `+r_k+ε_k/u_k`; difference `−2(r_k+ε_k/u_k)`. Bounds/conclusions unaffected because absolute values are used | **`ERRATUM` (non-propagating; exact)** |
| V6 | Moving-coboundary CFN (a prior report Theorems 1-4, period-2 rescue, symmetric family, block drift) | Period-2 `a_even=−δ/2, a_odd=−1/4−δ/2, B=11/20` satisfies both coboundary equations and exact moving-CFN trajectory identity. Symmetric `B_L±0.2` tuned orbit (`L=3,h=10,N=2000`) terminates `u_N=9.995982494…` (no exit); physical fixed-`B_L` residual ratios log10 `23.650` (`4.47×10²³`) at `u=10¹⁰⁰`, `114.047` (`1.11×10¹¹⁴`) at `u=10²⁰⁰`. Block-drift table reproduces `h−u_N=0.078,0.152,0.291,0.543,0.971,1.648,2.621,3.878` for `M=4…512` | **`PROVED` algebra + `NUMERICAL`; counterexamples survive** |
| V7 | **NEW ERRATUM / adjudication:** A prior report Theorem 1 uniqueness proof and a prior report "fixed F required" claim | (i) a prior report's uniqueness proof evaluates the coboundary at `δ=0` "using `Ψ_k(0)=0`", but `(M2)` does not assume it and for the Wilson tail `Ψ_k(δ)=B_k(R_*^G+δ)` has `Ψ_k(0)≠0` generally. Statement remains true; corrected proof uses `α_{k+1}(Ψ_k(0))−α_k(0)=(B'−B)+O(u_k^{-1}(1+log u_k)^M)` and boundedness to force linear drift unless `B'=B`. (ii) a prior report's alternating `F_0=δ/2,F_1=δ/4` refutes only a **stationary** coordinate; a prior report's period-2 moving coboundary `a_even=−12ℓδ/7,a_odd=−10ℓδ/7` gives exact fixed-`B` normal form in a time-dependent coordinate (also a prior report §2). Fixed `F` is sufficient for a stationary coordinate, not necessary for the fixed-`B` remainder | **`ERRATUM`/adjudication; statements survive after repair** |
| V8 | Saturated `B_eff=B_L` transient, Gaussian realization, averaged constant | Exact `c_{2,k}=B_L−2^{1−k}` offsets `−2,−1,−1/2,−1/4,−1/8`; minimax `1` at `B=B_L−1`; exact sum `4(1−2^{-K})<4`; Gaussian orbit `R_k=1−2^{-k}` gives `c_k=3/10−2^{-(k+2)}`, `B_eff=3/10`, `Σ|c_k−B_eff|=1/2` (`(1/2)/h` weighted); centered tail constant `3/10`; literal fixed-`B` physical `(E1)` fails for every `B` | **`PROVED` algebra / `COUNTEREXAMPLE` model class** |
| V9 | Thresholds T1, tube pinch, T5, barrier erratum | Decimal bisection reproduces T1 `log10 U*=30.0322424` (L=3) / `29.7934470` (L=13); tube pinch `log10 U_crit=29.8370699`, `r=2.910×10⁻³⁰`; T5 `log10 u=70.8955909`; barrier `h_min=1467` (`S(1466)_lo=0.25007386>1/4`, `S(1467)_hi=0.24997155<1/4`), confirming a prior report's correction of a prior report's `h_min=417` and `S(1000)` (a prior report `0.125669`, true `S(1000)≈0.33745>1/4`). **New minor erratum:** A prior report's table value `S(1000)=0.33733780` is ~1.1e-4 below true `S(1000)≈0.33745` because its direct sum ran `m=0` with `K(h)` and omitted `K(h/2)`; `h_min=1467` from `S_bounds` is independently verified | **`NUMERICAL`/`PROVED` algebra; erratum non-propagating** |
| V10 | Public-copy statement fidelity | `research/L10_E1.md` still uses bare `(SI)` and no `(SI+)`, omits paired-data clause present in agent copy, retains stale `10^40`; `a prior report file` says `62 PASS` and lacks `N_b` cap while agent copy says `61 PASS` and has cap; `research/L10_REGION.md` retains wrong `17/(22π²)`; `OPEN_PROBLEMS.md` item 11 lacks `(SI+)` | **`ERRATUM` list (no the public repository edit by this slot)** |
| V11 | Actual 4D SU(2) Wilson frontier | Literal L10, `(E1)`, `(L10-NF)`, `(SI+)`, `B_eff≤B_L`/`=B_L`, `(O4c)/(LOC2*)`, Smith readings, `E`, `(I1)/(I2)`, UV transfer, mass gap all remain `OPEN` | **`OPEN`** |

`RED FLAG`s: do not cite a prior report (3.1)/(4.1) as exact identities without the sign correction; do not cite a prior report's uniqueness proof without replacing `Ψ_k(0)=0`; do not claim fixed `F` is logically necessary for a fixed-`B` CFN remainder when a bounded moving coboundary is allowed; do not conflate finite-dimensional/local-Gaussian/block-drift models with 4D Wilson counterexamples; do not treat the verified Smith locators as verification of Smith's proofs or of actual-Wilson hypotheses.

---

## 1. Method and independent replication summary

`checks.py` is self-contained pure Python 3 stdlib (`fractions`, `decimal`, `math`, `pathlib`), deterministic, and **does not import or execute any candidate code**. It reads only `smith.txt` and named public/agent text files for locator/fidelity checks. All numbers in the verdict card are printed in `checks_output.txt`.

Sections of `checks.py` (83 PASS, 0 FAIL):

1. **Constants and Smith-order dominance** (14 checks): exact rational identities, decimal constants, `B_L/A_L` invariance, Smith-vs-target log10 ratios `141.2988` / `65.6477`.
2. **Smith source locators / path audit** (11 checks): eight locators + line 5378 + linearity caveat + missing raw path + a prior report script hard-code.
3. **Exact local Gaussian model `M(θ,N,s)`** (14 checks): exact coefficient `c_2(R)=θ+NR+s`, parity model `3/10` vs `4/5`, `N_k` fallback with `c_k(0)=1/20` constant and uniform gap `3/10`, structural bounds, convergent `θ_k=2^{-k}` ratio `21.339`.
4. **CFN algebra, sharp cohomology, corrected identities, moving coboundary** (20 checks): exact cohomology; sharp constants `10/3,14/3`; exact corrected identities and a prior report sign errata; period-2 moving coboundary and exact trajectory; alternating-`F` moving coboundary `−12ℓδ/7, −10ℓδ/7` vs stationary obstruction.
5. **Saturated transients, thresholds, barrier** (17 checks): offsets, minimax, geometric sum, Gaussian orbit, T1/pinch/T5 roots, barrier `S(1000)` and `h_min=1467`, symmetric-family orbit and residual ratios.
6. **Block-drift table** (1 check): all 8 values reproduce to ~0.001.
7. **Statement fidelity / public-copy errata** (7 checks).
8. **New errata audit conclusions** (2 checks; bookkeeping of corrected uniqueness proof).

Not independently re-proved: Smith's proofs of Lemmas 4.33/4.34/5.19/5.20/5.21/7.4; Balaban `(B1)-(B3)`; `(F1-lin)`, `(CH2)`, `(OC)`, `(LOC2*)` readings; `B_eff`; any actual Wilson estimate.

---

## 2. New errata and adjudications in detail

### 2.1 E1 - a prior report exact CFN identities (3.1) and (4.1) have wrong signs (`ERRATUM`, `PROVED`)

With the standard convention of prior reports (`β_{k+1}=A_L+c(δ_k)/u_k+r_k`, `u_{k+1}=u_k−β_{k+1}`), `v_k=u_k+a(δ_k)/u_k`, `Δa_k:=a(δ_{k+1})−a(Fδ_k)` and `a_{k+1}=a_k+c(δ_k)−B_eff+Δa_k`, direct algebra gives
```
e_k := v_{k+1}−v_k+A_L+B_eff/v_k
     = −r_k + Δa_k/u_k + a_{k+1}(u_k−u_{k+1})/(u_k u_{k+1}) − B_eff a_k/(u_k² v_k).   (2.1)
```
A prior report Lemma C states this correctly. A prior report (3.1) instead prints `+r_k` (and its line 120 substitutes `u_{k+1}−u_k=−A_L−c/u_k+r_k`, a sign slip). An exact `Fraction` four-step orbit (`A=1/2,B_eff=11/10,ℓ=1/3,Q=1/5,λ=1/2,ψ=1/2,r_k=(3/7)/u_k²,u0=12,δ0=1/4`) gives `LHS=correct RHS` identically and `LHS−RHS_W37-268=−2r_k≠0`.

With a step defect `c_{2,k}=c(δ)+ε_k(δ)`, the same algebra gives
```
e_k = −r_k − ε_k(δ_k)/u_k + Δa_k/u_k + a_{k+1}(u_k−u_{k+1})/(u_k u_{k+1}) − B_eff a_k/(u_k² v_k).   (2.2)
```
A prior report (4.1) prints `+r_k+ε_k(δ_k)/u_k`; exact orbit checks show `LHS−RHS_wrong=−2(r_k+ε_k/u_k)≠0`. Since all bounds use `|r_k|,|ε_k|` and the Abel-summation sign is immaterial, V6/V8/a prior report Theorem 4.1-4.2 conclusions are unaffected; the displayed "exact identity" claims are false as written and should be corrected in any public text.

### 2.2 E2 - a prior report Theorem 1 uniqueness proof uses an unstated/false `Ψ_k(0)=0` (`ERRATUM`, statement survives)

A prior report Corollary 1.1's Remark argues uniqueness of `B` by "subtracting at `δ=0` (using `F_k(0)=0, Ψ_k(0)=0`)". `(M2)` does not include `Ψ_k(0)=0`, and in the actual Wilson tail `Ψ_k(δ)=B_k(R_*^G+δ)` with `B_k(R_*^G)` generically nonzero (it is only `O(1/u_k)` by CH2). The statement is nevertheless true. Corrected proof: if `(B,a_k,θ_k)` and `(B',a'_k,θ'_k)` are two bounded moving coboundaries with `F_k(0)=0`, `Lip(a_k),Lip(a'_k)≤L_α`, set `α_k:=a'_k−a_k`. Evaluating at `δ=0` gives
```
α_{k+1}(Ψ_k(0)) − α_k(0) = (B−B') + O(u_k^{-1}(1+log u_k)^M),
```
and since `α_{k+1}(Ψ_k(0))=α_{k+1}(0)+O(L_α C_ψ/u_k)`,
```
α_{k+1}(0)−α_k(0) = (B−B') + O(u_k^{-1}(1+log u_k)^M).
```
If `B≠B'`, on any tube orbit of length `N` with `u_k≥U` chosen so the error per step is `<|B−B'|/2` (allowed: the tube lower threshold can be enlarged, or take `u_0=U+2A_LN`), summing gives `|α_N(0)−α_0(0)| ≥ N|B−B'|/2 →∞`, contradicting `sup_k|α_k|≤C_a+C_a'`. Hence `B=B'`. (Checks §8.)

### 2.3 E3 - "Fixed `F` required" in a prior report is too strong; moving-CFN adjudicates (`ERRATUM`/adjudication)

A prior report §0(3)/§4.2 gives `F_0(δ)=δ/2`, `F_1(δ)=δ/4`, fixed `c(δ)=B_eff+ℓδ`, and concludes "fixed contraction map `F`/`(SI+)`'s `L_k≡L,G_k≡G`" is needed for a fixed-`B` CFN remainder. The calculation correctly rules out a **stationary** continuous coordinate `A(δ)` (both `A(δ/2)−A(δ)=ℓδ` and `A(δ/4)−A(δ)=ℓδ` would force `A(δ/2)=A(δ/4)`, hence `A` constant near 0, contradiction). However a prior report's Theorem 1 allows a **bounded moving coboundary** `a_k(δ)` and here
```
a_even(δ) = −12ℓδ/7,    a_odd(δ) = −10ℓδ/7
```
satisfies `a_odd(δ/2)−a_even(δ)=ℓδ` and `a_even(δ/4)−a_odd(δ)=ℓδ` exactly (checked §4). Thus `v_k=u_k+a_k(δ_k)/u_k` has the fixed-`B_eff` CFN normal form for all k. A prior report §2 already notes this 2-periodic rescue. The minimal package `L_min+` (prior reports) should therefore state **uniformly contractive `Lip(F_k)≤ρ<1` plus bounded moving coboundary** (or keep fixed `F` only as a sufficient condition for a stationary coordinate). The bounded-primitive restriction remains essential (block-drift model §6).

### 2.4 E4 - a prior report barrier table `S(1000)` uses a different sum (`ERRATUM`, non-propagating)

A prior report correctly identifies a prior report's bug (`S(h)` divided by `e`; a prior report's `S(1000)=0.125669` vs true `≈0.33745>1/4`, and `h_min=417` invalid). Its corrected `S_bounds` gives the independently verified `h_min=1467`: `S(1466)_lo=0.25007386>1/4`, `S(1467)_hi=0.24997155<1/4`, using `S(h)=K(h/2)+Σ_{m≥1}K(h+dm)`. But its illustrated audit table `S(1000)=0.33733780` is ~1.1e-4 below the true `S(1000)≈0.33745`: that table's direct sum ran `m=0..39` with `K(h+dm)` (including `K(h)`, omitting `K(h/2)`), which is a different sum, although both exceed `1/4` so the qualitative erratum stands. Any public copy should quote `h_min=1467` from `S_bounds` and avoid the inconsistent table value.

### 2.5 E5 - statement-fidelity and fallback wording (`ERRATUM`, no public edit)

- a prior report §2.3 and shorthand paraphrases (e.g. A prior report §1, a prior report line 34) say `(SI+)` may be weakened to `|c_{2,k}(0)−c_2(0)|≤C/u_k`. The `N_k` model (`c_k(0)=1/20` constant; `B_eff(k)=2/5` vs `1/5`) refutes closeness at `R=0` alone. The correct condition is `sup_{R∈R_*+B_r}|c_{2,k}(R)−c_2(R)|≤C/u_k` (or exact `c_{2,k}≡c_2`), as a prior report's `(SI++)` and a prior report's `(L0)`/sharpness discussion state.
- Public copies still stale (checked §7): `research/L10_E1.md` (bare `(SI)`, no `(SI+)`, missing paired-data clause, stale `10^40`), `a prior report file` (`62 PASS`, lacks `N_b` cap vs agent `61 PASS` with cap), `research/L10_REGION.md` (`17/(22π²)`), `the public repository/OPEN_PROBLEMS.md` item 11 (no `(SI+)`/transient wording).
- prior reports cite `research/raw/smith_ym_2026-11-09.txt`; that path does not exist. The quoted locators all match `smith.txt`, and a prior report's script hard-codes the missing path (path-patched rerun was 78 PASS per a prior report; this slot did not rerun candidate code).
- Minor: A prior report §2.1 line 86 prints a garbled `L_g` bound (`... + 2||Q_0|| r? (sharply: ||ell||+2||Q_0||r)`); the parenthetical sharp form (with `ell=ell_0+2Q_0(R_*,·)`) is the intended one.

---

## 3. Replication confirmations (survival)

1. **Theorem T+ package (`PROVED-CONDITIONAL` on named hypotheses):** the repaired statement in prior reports is internally consistent after the above sign/wording repairs: `(SI+)` (step/torus-homogeneous `G,b,L` and `c_{2,k}≡c_2`, uniformly on the tube, infinite-volume increments) + `(OC)` uniform in `R` + `(F1-lin)` + `(CH2)` + `δ_0=R_0−R_*^G∈B_r` yield `(NF1′)-(NF4)`, `B_eff=c_2(R_*^G)`, adapted-norm contraction `ρ<1`, nonlinear cohomology `a(δ)=−Σ[c(F^nδ)−B_eff]`, CFN in `v=u+a/u`, averaged bound, and the `B_eff≤B_L` / `=B_L` / `>B_L` containment/pinning/exit alternatives via the Fatou barrier. `(F2)` remains unused. All actual inputs stay `OPEN`.
2. **Minimal local lemma and clause independence:** `L_min+` with `(L1+)` one-step quadratic expansion and lock, `(L2+)` fixed-Banach-norm contraction with `O(1/u)` generation (critical exponent p=1), `(L3)` coefficient match, and vector-valued `(T)` transient clause for literal physical `(E1)` survives every drop-one model check. A prior report's strict hierarchy T0<T1<T2<T3 is consistent with the saturated `B_eff=B_L` and Gaussian transient witnesses.
3. **Transients / saturated model:** exact `B_eff=B_L` model fails literal pointwise raw-`u` `(E1)` for every fixed `B`; centered data restore `B_L`; normal-form coordinate restores two-sided window; averaged bound `4/h` sharp; Gaussian fixed-`θ` orbit realizes the same with fixed `c_2` (`3/10−2^{-(k+2)}`) and `(SI+)`-exact data, so `(T)` is logically additional.
4. **Moving-coboundary CFN and block drift:** moving Theorem 1 algebra, `C_v` bound, period-2 rescue, symmetric `B_L±0.2` no-exit tuned orbit, and unbounded primitive block-drift obstruction reproduce numerically/exactly. Symmetric case confirms pointwise `B_eff(k)>B_L` at odd steps does not force exit when the bounded moving coefficient mean equals `B_L`.
5. **Thresholds/barrier:** T1, tube pinch, T5, barrier `h_min=1467` and a prior report bug diagnosis reproduce. T1/pinch/T5 values are normalized route envelopes, not Wilson dynamics.

---

## 4. Dependency DAG snapshot (consumer bridge)

```
Smith (B1)-(B3)(d), (B5′), (F1-lin), (CH2), (OC) [O4a,O4b+,O4c via LOC2* readings]
  + (SI+) [G≡, b≡, L≡, c_{2,k}≡c_2 uniformly on tube; or bounded moving coboundary]
  + domain δ_0=R_0-R_*^G∈B_r, uniform-in-R OC/norm embedding
      => repaired Theorem T+: (NF1′)-(NF4), B_eff=c_2(R_*^G), CFN v=u+a(δ)/u
  + (L3)= (B_eff=B_L) or <= (B_eff<=B_L) [OPEN actual Wilson]
      => T2 two-sided normal-form window / T1 forward containment
  + (T) transient condition c_2(R_*^G-L^kR_*^G)≡B or centering [OPEN]
      => T3 literal physical-coordinate pointwise (E1)
  + bounded moving coboundary relaxation (periodic/adapted c_k,F_k) => same CFN with B=mean
```
Literal L10/E1 (T3) is strictly stronger than T1/T2 and transient-obstructed in exact block-map models; actual `(SI+)`, `B_eff≤B_L`/`=B_L`, `(T)`, Smith readings, and every existence/mass-gap input remain `OPEN`.

---

## 5. External inputs / source claims

Source locators were re-read from the local extracted Smith text (`smith.txt`, 9 Nov 2026 source, Zenodo 24094979, CC-BY-4.0; unrefereed, conditional on Hypothesis 10.16 / one-box defect seed). Balaban 1982/1984-88 DOIs (`10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`) remain the classical conditional trust base. No external downloads were made in this slot; per a prior report's verified survey, the external public October package (`yang-mills-group/YM` pin `319ecd5…`, Apache-2.0) is existence-only (no unique infinite-volume limit, no mass gap), Alpoge-Sussman is cite-only/no licence, arhancanli is no-licence WIP ("mass gap NOT proved"), da Silva Jr Zenodo 25508176 (MIT) and Smith Zenodo 24094979 (CC-BY-4.0) have open seeds, and Goldstein-Guevara/Francescato are lower-dimensional. None supplies `(SI+)`, `B_eff`, L10/E1, or a 4D Wilson mass gap.

---

## 6. Reproducibility and submission

From `the working archive`:
```
python3 checks.py
```
→ `checks_output.txt`: **SUMMARY PASS=83 FAIL=0** (exit 0). No candidate code imported/executed; no shared file or `the public repository` edited. Public package submitted through `the submission tool --wave the current campaign --slot this report --theme existence` (report plus `checks.py`/`checks_output.txt` as public-safe extras); integrator owns review, manual commit and push.

**Final status labels:** verified `PROVED` exact algebra/identities and model-class `COUNTEREXAMPLE`s as listed; `NUMERICAL` thresholds/threshold reproductions; new `ERRATUM`s E1-E5 (non-propagating except required sign/wording fixes before public export); repaired conditional package `PROVED-CONDITIONAL` on named readings; actual 4D SU(2) `(SI+)`, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, `(L10-NF)`, Smith readings, `E`, `(I1)/(I2)`, UV transfer, and mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
