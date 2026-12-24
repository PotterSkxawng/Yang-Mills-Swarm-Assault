# Scalar reduction of step-homogeneity for literal L10/E1: automatic moving coboundaries, sharp scalar criterion, and transients

**Scope and labels.** This report is about the conditional chain for literal L10 / `(E1)` in 4D SU(2) Wilson RG (Theorem T, centered-feedback normal form CFN, and the minimal local lemma). All unconditional results below are exact abstract/model-class theorems with complete proofs, checked by pure-stdlib computation (`checks.py`, 44 PASS / 0 FAIL). Every actual-4D-Wilson statement remains `OPEN` / `PROVED-CONDITIONAL` on the named Smith/Balaban readings; no existence, mass-gap, or Clay claim is made. Labels: `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE` (stated model class only), `ERRATUM`, `NUMERICAL`, `OPEN`.

## 0. Main result

Under the report moving-coboundary hypotheses `(M1)-(M2)` (uniform quadratic one-step expansion with bounded `c_k` and step maps `F_k` contracting by `ρ<1` with `O(1/u)` generation), the **state-dependent part of `c_k` is always a bounded moving coboundary**. Only the scalar sequence `b_k := c_k(0) = c_{2,k}(R_*^G)` can obstruct a fixed-coefficient CFN.

**Theorem A (scalar reduction; `PROVED`, abstract model class).** Assume `(M1)-(M2)` of report with `c_k(δ)=b_k+ℓ_k(δ)+Q_k(δ,δ)`, `sup_k‖ℓ_k‖≤L_1`, `sup_k‖Q_k‖≤L_2`, `C_c:=sup_{k,δ∈B_r}|c_k(δ)|<∞`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`. Put `L_c:=sup_k Lip(c_k)≤L_1+2L_2r`.

1. **Automatic state coboundary.** Define
   `a_k^*(δ) := −Σ_{n≥0}[c_{k+n}(F_{k+n−1}∘…∘F_k δ) − b_{k+n}]` (`F_{k,0}=Id`).
   Then `a_k^*(0)=0`, `|a_k^*(δ)| ≤ L_c r/(1−ρ)`, `Lip(a_k^*) ≤ L_c/(1−ρ)`, and for every `δ∈B_r`
   `a_{k+1}^*(F_kδ+Ψ_k(δ)) − a_k^*(δ) = c_k(δ) − b_k + θ_k^*(δ)`, with `|θ_k^*(δ)| ≤ (L_c/(1−ρ)) C_ψ/u_k`.
2. **Scalar criterion.** There exist bounded `A_k:B_r→R` (`sup_k sup|A_k|≤C_A<∞`, `sup_k Lip(A_k)≤L_A<∞`) and `B_1∈R` satisfying
   `A_{k+1}(F_kδ+Ψ_k(δ)) − A_k(δ) = c_k(δ) − B_1 + θ_k(δ)`, `|θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^M`
   if and only if the scalar partial sums are bounded:
   `sup_{N≥1} |Σ_{k=0}^{N−1}(b_k−B_1)| =: M < ∞`.
   In that case one may take `A_k=α_k+a_k^*`, `α_0=0`, `α_k=Σ_{j=0}^{k−1}(b_j−B_1)`, giving explicit
   `C_A=M+L_c r/(1−ρ)`, `L_A=L_c/(1−ρ)`, `C_θ=L_A C_ψ`.
3. **Explicit CFN and uniqueness.** With the repaired moving-coboundary normalization (allow `sup_k|A_k(0)|<∞`, not `A_k(0)=0`), report Theorem 1 yields `v_k=u_k+A_k(δ_k)/u_k` with
   `v_{k+1}=v_k−A_L−B_1/v_k+e_k`, `|e_k|≤C_v v_k^{-2}(1+\log v_k)^M`,
   `C_v = 4[6A_L(|B_1|+C_c+C_A)+2|B_1|C_A+2^M(C_r+4C_θ)]`
   for `u_k≥U_*≥max(4,3A_L,4C_A)`. The scalar `B_1` is unique when it exists (if `B,B'` both have bounded partial sums `M,M'`, then `|B−B'|N≤M+M'`); hence `B_1 = lim_{N→∞} N^{-1}Σ_{k<N} b_k` (Cesàro mean).
4. **Asymptotic version and locality.** More generally allow `c_k(δ;u)=c_k^0(δ)+ε_k(δ;u)` with `sup|ε_k|≤C_ε u^{-1}(1+\log u)^M`; absorb `ε_k/u=O(u^{-2}(1+\log u)^M)` into `r_k` (`C_r→C_r+C_ε`), then apply 1-3 to `c_k^0` and `b_k^0=c_k^0(0)`. In particular:
   - if `c_k^0≡c_2` (exact `(SI+)`), then `B_1=c_2(0)=B_eff` and the stationary coordinate `a(δ)=a_0^*(δ)` works;
   - if `c_k^0=c_2+O(u_k^{-1}(1+\log u_k)^M)` uniformly on the tube (`(SI+)_asym`), then `a_k^*` is not needed: the mismatch is absorbed by `C_r`, and `B_1=c_2(0)`;
   - if `b_k^0≡B_1` is constant but `ℓ_k,Q_k,F_k` are arbitrary uniformly bounded and `ρ<1`-contracting, **no step-homogeneity of the full functional is required**: `A_k=α_k+a_k^*=a_k^*` gives a fixed-`B_1` moving CFN automatically. Thus full-functional `(SI+)` is strictly stronger than needed.

**Proof.** Convergence of the series defining `a_k^*` follows from `|c_{k+n}(F_{k,n}δ)−b_{k+n}|≤L_cρ^n‖δ‖`; the sum and Lipschitz bounds follow by summing `L_cρ^n r` and `L_cρ^n`. Reindexing gives the exact identity `a_{k+1}^*(F_kδ)−a_k^*(δ)=c_k(δ)−b_k`; replacing `δ` by `F_kδ+Ψ_k(δ)` adds `θ_k^*=a_{k+1}^*(F_kδ+Ψ_k(δ))−a_{k+1}^*(F_kδ)`, bounded by `Lip(a^*)C_ψ/u_k`. With `α_{k+1}−α_k=b_k−B_1` and `A_k=α_k+a_k^*`, the full coboundary identity follows with `θ_k=θ_k^*`; `|θ_k^*|≤L_A C_ψ u_k^{-1}≤C_θu_k^{-1}(1+\log u_k)^M`. report Theorem 1's algebra uses only `sup|A_k|≤C_A` (not `A_k(0)=0`), giving `C_v`. Conversely, if `A_k` is bounded Lipschitz and the coboundary holds, put `α_k=A_k(0)` and evaluate at `δ=0` (using `F_k(0)=0`): `α_{k+1}−α_k=b_k−B_1+θ_k(0)−[A_{k+1}(Ψ_k(0))−A_{k+1}(0)] = b_k−B_1+η_k` with `|η_k|≤C'_θ u_k^{-1}(1+\log u_k)^M+L_A C_ψ/u_k`. For fixed `k` the identity holds for all `u_k≥U_*`; letting `u_k→∞` kills `η_k` (as `b_k,B_1,α_k` are `u`-independent), giving `α_{k+1}−α_k=b_k−B_1` and bounded partial sums. Uniqueness follows by summing the difference over `N`. ∎

**Correction to report (ERRATUM).** report §2.1 defines a bounded moving coboundary with `a_k(0)=0` for all `k`. That normalization is inconsistent with its own periodic rescue in §5.1 (`a_odd(0)=α_odd=−1/4≠0`) and is too strong: at `δ=0` (with `F_k(0)=0, Ψ_k(0)=0`) it forces `|b_k−B_1|≤C_θ u_k^{-1}(1+\log u_k)^M` for all `u_k→∞`, hence `b_k≡B_1`, excluding the entire zero-mean periodic class. The proof and all constants survive the repair `sup_k|a_k(0)|<∞`; only the printed normalization clause must be dropped or weakened. The periodic rescue remains exact under the repaired definition (checked exactly).

**Consumer bridge / dependency DAG.** `Smith (B1)-(B3)(d),(B5′),(F1-lin),(CH2),(OC)` with `(O4a),(O4b+),(O4c)/LOC2*` uniform on `R_*^G+B_r`, domain `δ_0=R_0−R_*^G∈B_r`
→ one-step tail tube `(NF1′)-(NF4)` under either `(SI+)`, `(SI+)_asym`, or the weaker scalar hypothesis `(L3^Σ)` of Theorem A
→ CFN in `v` with explicit `C_v`, canonical `B_1` (Cesàro mean of `b_k^0`) → T1 forward containment (`B_1≤B_L`), T2 two-sided normal-form window (`B_1=B_L`), exit (`B_1>B_L`), averaged bound; T3 raw pointwise `(E1)` additionally needs transient condition `(T)`. The graph is acyclic (checked). Remaining roots all `OPEN`: R1 actual Wilson scalar sequence `b_k^0=c_{2,k}^0(R_*^G)` and `B_1`; R2 `(LOC2*)` readings `(W),(H),(A),(TL)`; R3 `(F1-lin),(CH2)`; R4 `B_1≤B_L` / `B_1=B_L`; R5 transient Gaussian-orbit constancy for T3; R6 print verification of Balaban/Smith; R7 finite-torus depth T6 and all-`L` uniformity (report).

## 1. Minimal local lemma (repaired) and clause minimality

**`L_min^red` (`PROVED-CONDITIONAL` sufficiency; `OPEN` for actual Wilson).** On a localized Banach tail chart `(E,‖·‖_*)`, ball `B_r`, reference `R_*`:
- **(L1^0)** `β^B_{k+1}=A_L+c_k^0(δ_k)/u_k+r_k`, `c_k^0(δ)=b_k^0+ℓ_k^0(δ)+Q_k^0(δ,δ)` with uniform `L_1,L_2<∞`, plus absorbable `u`-dependence `|ε_k(δ;u)|≤C_εu^{-1}(1+\log u)^{32}` with `|r_k|,|ε_k|/u≤C_ru^{-2}(1+\log u)^{32}`;
- **(L2)** `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖_*≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`, `δ_0∈B_r`;
- **(L3^Σ) scalar bounded primitive:** `∃B_1,M<∞` with `sup_N|Σ_{k<N}(b_k^0−B_1)|≤M`;
- **(L4)** coefficient criterion `B_1≤B_L` (T1) or `B_1=B_L` (T2);
- **(T)** transient clause for raw physical `(E1)`: `δ_0=0` or `c_2^0(R_*^G−L^kR_*^G)≡B_1`.

Sufficiency is Theorem A + report Corollary 1.1. Minimality (`COUNTEREXAMPLE`s in stated model classes): drop order in (L1) → Smith `O(u^{-1}\log^{20}u)` beats target (ratio `10^{65.65}` at `u=10^{100}`); drop contraction → Jordan tail `λI+N_8` (`ρ_spec=1/2`, `Lip=1.5>1`); drop `p≥1` generation → scalar CFN `p=1/2` diverges at large `u`; drop (L3^Σ) → block drift (`b_k=B_L±1` on blocks `2^{j+2}`; partial sums `M_j→∞`, tuned terminal deviation `0.078→3.877`) or harmonic `b_k=1/(k+1)` (partial sums `H_N→∞`); use pointwise `b_k≤B_L` instead of scalar `B_1` → periodic `B_L±0.2` model has odd-step `b_k>B_L` yet `B_1=B_L` and no exit; drop (T) → saturated `B_eff=B_L` transient model below. `(SI+)`/`(SI+)_asym` are special cases: exact `(SI+)` gives stationary `a`; `(SI+)_asym` absorbs scalar mismatch; both imply (L3^Σ).

**Sharp rate.** If `b_k^0−B_1=const·u_k^{-α}(1+\log u_k)^β`, then `(b_k^0−B_1)/u_k` is absorbable into `u_k^{-2}(1+\log u_k)^M` iff `α>1`, or `α=1,β≤M`; `α=1,β=33` fails by factor `1+\log u_k`; `α=1/2` fails eventually (at `u=10^{100}` still only `10^{-25.65}` because of the log power); `α=0` fails at every fixed step (e.g. `θ_k=2^{-k}` gives `log10` ratio `21.34` at `k=10,u=10^{100},M=32`). Thus `u_k^{-1}(1+\log u_k)^{32}` is exactly the boundary.

## 2. Transients and saturated `B_eff=B_L`

Model `R_{k+1}=½R_k+1`, `R_0=0`, `c_2(R)=B_0+R`, `B_0=B_L−2`: `R_*=2`, `B_0=B_L`, fixed function `c_2` (exact `(SI+)`), and along the orbit `c_{2,k}=B_L−2^{1−k}`. Exact partial sums `Σ_{k<N}2^{1−k}=4−4·2^{−N}<4`, so the averaged bound `4/h` is sharp (at `h=50`: `4/h=0.08`; actual weighted sum `0.079677`). `inf_B sup_k|c_{2,k}−B|=1`. The normal-form coordinate `v=u−2δ/u` removes the transient for every `δ_0`; nevertheless raw physical `(E1)` fails for **every** fixed `B`: at fixed `k=0`, gap `2` gives ratio `10^{24.65}` at `u=10^{100}, M=32`; if `B≠B_L` the tail gap dominates. Centered `R_0=R_*=2` gives `c_{2,k}≡B_L` and raw `(E1)` with `B=B_L,M=0`. This separates scalar step-homogeneity (Theorem A, satisfied with `B_1=B_L` since `c_k(0)=B_L`) from transient raw-coordinate obstruction (clause (T)).

## 3. State map and external literature (concise)

**Proved/conditional internal state.** `Theorem T + (SI+)` (`PROVED-CONDITIONAL` on named readings): repaired domain `δ_0=R_0−R_*^G∈B_r`, uniform-in-`R` `(O4c)`, `(F2)` unused; `(SI+)_asym` (tube-uniform `O(u_k^{-1}(1+\log u_k)^{32})`) suffices with same `M_r=32`; CFN explicit constants and moving-coboundary CFN (report/268, with normalization erratum above); scalar reduction Theorem A removes full-functional step-homogeneity; transient saturated model exact; thresholds T1-T6 certified (T1 `log10 U_*≈29.793` at `L=13`, `30.032` at `L=3`, `M=32,C_r=1`; T5 `70.896`; T2/3/4/6 in report/270). **Open:** actual Wilson `(SI+)`/scalar condition, `B_1≤B_L`/`=B_L` (two-loop coefficient), `(LOC2*)`, `(F1-lin)`, `(CH2)`, transient orbit constancy, print verification. **External:** report survey (2026-12-23 04:05Z snapshot) finds no external L10/`(SI+)`/`B_eff` input: an external public claim October package (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) gives Wightman existence from Wilson lattice, explicitly no uniqueness/mass gap/all-orders MS-bar matching; Shoal issues #8/#11 confirm verification/statement limits; Alpöge-Sussman cite-only no licence; Smith Zenodo 24094979 CC-BY-4.0 conditional with open Hypothesis 10.16; Balaban 1982/1984-88 print inputs unverified; `arhancanli` (no licence, cite-only) and da Silva Jr (MIT) use unrelated one-box threshold `0.058` (distinct from `c_*=0.058173899…`, `B_L(13)=0.149213`); Goldstein-Guevara QED3/Apache-2.0, Francescato 3D SU(2) Hexagon CC-BY-4.0, rStation (AI-generated, cite URLs), Yi Yu Zenodo 25530047 (no licence, cite-only), Balaban-lean/Apache-2.0, humanise-yang-mills/CC-BY-4.0, KITP statements 3/4, Clay "Unsolved" - none supplies 4D weak-coupling L10.

**Top three concrete attacks.**
1. **Compute the scalar sequence `b_k=c_{2,k}(R_*^G)` and its center `B_1` for the pinned Balaban step (highest value).** Theorem A shows the full functional `c_{2,k}(R)` is not needed for fixed-CFN: compute only `c_2^loc(R_*^G)` along the Gaussian-determinant orbit, test bounded partial sums (or `O(u_k^{-1}(1+\log u_k)^{32})` convergence), and determine `B_1` by finite-depth enclosure. If `b_k` has bounded partial sums with center `≤B_L`, T1 follows without exact `(SI+)`; if center `>B_L`, exit; if `=B_L`, T2.
2. **Prove/refute the scalar condition from rescaled Smith/Balaban data (`R1`).** Extract from the print/locators whether the sequence `b_k^0` is Cesàro-bounded, whether the mismatch is `O(u_k^{-1}(1+\log u_k)^{32})` uniformly on the tube, or whether only pointwise convergence `b_k→B` holds. Pointwise convergence without a rate is insufficient for fixed CFN (harmonic `1/(k+1)` has unbounded partial sums), while weighted summability `Σ(b_k−B)/u_k` still controls containment (report log-log boundary). Keep the lock `b_k≡A_L` exact separately: a `b_k` shift enters at `O(u_k^{-α})` and is not absorbable unless `α≥2`/exact.
3. **Decouple transient test (`R5`):** compute `c_2(R_*^G−L^kR_*^G)` for `k=0,1` on the same pinned map. If nonconstant, raw physical `(E1)` (`T3`) is false for actual Wilson even if `B_1=B_L`, while CFN T1/T2 survive; public text must state `(E1)` in `v` or with transient qualification. Red-team: fix report `a_k(0)=0` wording before export; do not cite model-class results as 4D Wilson counterexamples.

## 4. Reproducibility

`checks.py` (pure Python 3 stdlib: `fractions`, `math`; deterministic; reads no files) → `checks.log`: **44 PASS, 0 FAIL**. Sections: S0 constants/T1/T5 roots; S1 report erratum (`a_odd(0)=−1/4`, exact periodic coboundary, divergence of `O(u^{-1}\log^{32})` gap); S2 automatic state coboundary exact over `Q`, bounds `|a^*|`, `Lip`, full periodic scalar reduction exact; S3 partial-sum criterion/harmonic/block drift, `(SI+)_asym`, sharp rate boundary including `θ_k=2^{-k}` and `α=1/2`; S4 400-step moving-CFN simulation with explicit `C_v` (`max v²|e|=0.5987≤57.34`, `M=0`, `max|e|=5.99×10^{-7}`); S5 saturated `B_L−2^{1−k}`, exact partial sums `4−4·2^{-N}`, `4/h`, raw ratio `10^{24.65}`, minimax `1`; S6 minimality witnesses and DAG acyclicity. All `NUMERICAL` displays are finite sanity checks; exact identities are rational. No actual 4D Wilson estimate, `(SI+)`, `B_1≤B_L`, or mass gap is proved here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
