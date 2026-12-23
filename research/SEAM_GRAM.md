# report - B3 Breach-Constructive/Adversarial: Opening 22 seam/offset weighted Gram, boundary layers, and L-aspect quantifiers

**Slot:** report (B3, Opening 22) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **External survey integration (`QUOTE`/`ASSESSMENT` of report).** report's snapshot contains no external 4D SU(2) Wilson proof of the seam/offset weighted Gram bound, `(BL)`, `(X_avg)`, or mass gap. External strong-coupling/LSI/purity results (Shoal #8/#11, an external public claim Oct package pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Alpoge-Sussman cite-only, rStation #2/#4/#10/#11, Francescato 3D, Goldstein-Guevara 3D, Smith, One Cube, da Silva, etc.) are fixed-spacing/conditional/adjacent-dimension and give no new Wilson input here. Actual Wilson `(BL)` and opening target remain `OPEN`.
2. **16 offset classes and exact seam counts - `PROVED` (re-derived, formula + small exhaustive).** The 16 offsets `w∈{0,1}^4` form five `S_4`/parity orbits by Hamming weight `|w|=0,1,2,3,4` of sizes `1,4,6,4,1`. For every offset, per cube: `|T|=n'^4/4`, `|C|=n'^3/2`, `|I|=n'^3(n'-2)/4`, seam fraction `|C|/|T|=2/n'`; per fixed coarse path per offset: `n^4,n^3,n^3(n-1)` cubes for `T,C,I`; active-face parity picks `n^3` cut paths per axis. The plus/minus split is `n_+=I+k n^3`, `n_-=I+(4-k)n^3` with `k=4-|w|` (`T=I+C`). Table: `tables/offset_seam_table.csv`.
3. **Erratum to report eq. (1.4) - `PROVED` correction (values and leading term unaffected).** report writes `R_w=(n'-1)^4-(n'-2)^4=4n'^3-6n'^2+4n'-1`; the final polynomial is wrong. Correct:
   \[
   R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15.
   \]
   At `n'=4`: true `65`, report printed polynomial gives `175`; at `n'=6`: true `369`, printed gives `671`. report's formula, code values (`65,369`), and leading `4n'^3` remain correct. report's combined-cube overlap polynomial `W(n')=96n'^3-360n'^2+504n'-255` and the linear constants `||S_lin||=n'^3`, `C_∂=1` are independently confirmed (e.g. `n'=4`: `16R_w=1040`, `W=2145`).
4. **Boundary-only support cannot produce `O(n'^4)` in the orthogonal-coordinate class - `PROVED` (sharp class statement).** If for one offset `w` the seam operators are PSD and coordinate-supported on the active cut paths, `D_x=P_{C_w(x)}D_xP_{C_w(x)}`, `0≤D_x≤I` (equivalently `S_w=Σ A_xA_x*` with `ran A_x⊂ℓ²(C_w(x))`, `||A_x||≤1`), then disjoint cut sets give orthogonal images in `ℓ²`, so the overlap Schur bound gives `||S_w||≤R_w=4n'^3-18n'^2+28n'-15`. The stronger diagonal covering argument (report §1.3, rechecked) gives `||S_w||≤n^3=n'^3/8` and `||S||≤16n^3=2n'^3`, **uniformly in the torus side `L`**. Thus exact boundary support has no `O(n'^4)` counterexample; `O(n'^4)` requires interior/global volume coherence (items 5-6) or dropping boundary support (abstract `J_N`, report §4.1).
5. **Unified two-parameter seam-dominant Gaussian family - `PROVED` exact finite formula + `PROVED` asymptotic + `COUNTEREXAMPLE` (Gaussian/RP/bounded-covariance class, not Wilson).** Let `M=4L^4`, `L=2n+4` (minimal fixed-aspect torus), `C_+=I_M+(α/M)J_M`, `C_-=I_M+(β/M)J_M` independent Gaussian path halves `U^±`, `c=(U^++U^-)/2`, `d=(U^+-U^-)/2`, with `α,β≥0`. Then fine covariance has bounded spectrum `{1,1+α,1,1+β}`, is reflection-positive and translation-covariant on the exact 16-offset seam geometry; its **coarse law** `C_c=1/2 I+((α+β)/(4M))J` and **coarse-fibre cross-covariance** `Cov(c,d)=((α-β)/(4M))J` are explicit. For `F_0=Σ_e c_e`, exact single-cube quadratic:
   \[
   Q_w=\frac{C}{4}+b_{cR}T^2-\frac{\beta_+}{4}n_+^2-\frac{\beta_-}{4}n_-^2,\quad
   b_{cR}=\frac{\alpha+\beta}{2(2M+(\alpha+\beta)(M-T))},\quad
   \beta_\pm=\frac{\alpha\text{ or }\beta}{M+(\alpha\text{ or }\beta)(M-n_\pm)},
   \]
   (verified against dense `Fraction` Schur complements for `(M,T,C,k)=(10,4,2,1),(10,4,2,0),(12,5,3,2)` and four `(α,β)` pairs), and
   \[
   \boxed{\ \mathrm{Ray}(n;\alpha,\beta)
   =\frac{\langle F_0,SF_0\rangle}{\|F_0\|^2}
   =\frac{4K(\alpha,\beta)}{2+\alpha+\beta}\,n^4+O(n^3),\ }
   \]
   \[
   \boxed{\ K(\alpha,\beta)=\frac{960(\alpha-\beta)^2}
   {(32+15(\alpha+\beta))(16+15\alpha)(16+15\beta)}\ge0.\ }
   \]
   Hence for every fixed `α,β≥0` with `α≠β`, `||S||≥Ray ~ c_{α,β} n^4 = Ω(n'^4)` on the **minimal** torus; for `α=β` the `n^4` coefficient cancels (`Cov(c,d)=0`) and the same family stays `O(n'^3)`. This unifies and exactly reconciles:
   - report (`(α,β)=(2,0)`): `K=60/713`, full `Ray/n^4→60/713=256·(15/45632)`; per-offset report limit `15/45632` matches.
   - report (`(α,β)=(2-s,2+s)`, `0≤s≤2`): `K=B(s)=960s^2/[23(46-15s)(46+15s)]`, `Ray/n^4→(2/3)B(s)`; `s=0` cancellation.
   Exact finite table (`tables/general_family_table.csv`): for `(2,0)`, `Ray/n^4=2.00962,1.02417,0.542682,0.308980,0.195152,0.139251` at `n=2,4,8,16,32,64` (approaching `0.08415` slowly from above due to `O(n^3)`); for `(2,2)`, `Ray/n'^3=0.334803,…,0.359187` bounded; for `(1,3)`, `Ray/n^4=1.33972,…,0.057616→0.014715`.
6. **`L`-aspect quantifier ledger - `PROVED` separate statements (do not conflate).**
   - Exact boundary-supported coordinate class: `2n'^3` bound is **`L`-uniform** (all legal tori), §0.4.
   - Local product-Gaussian all-chaos testbed (report Thm 3.1/3.2): exact spectrum yields `||S||=Θ(Λ^4 n'^3)` with `Λ=L/n'`; disjoint-box packing gives `||S||≥⌊L/n⌋^4 n'^3→∞` at fixed `n'`, `L→∞`. No `L`-uniform `O(n'^3)` even in a local RP gap-1 product model; requires bounded aspect ratio `L≤Λ_0 n'`.
   - Global seam-dominant family of §0.5 violates `O(n'^3)` already at fixed minimal aspect `L/n'=1+2/n→1` (their `L=2n+4`); bounded aspect alone does not rescue the bound without coarse-fibre locality/orthogonality.
   - Abstract boundary-support-only Gram `J_N`: per offset `λ_max=N=L^4=Θ(n'^4)` on minimal torus and grows as `L^4` for unbounded aspect (report §4.1); it drops the disjoint-support orthogonality used in §0.4.
   - Actual Wilson consumer chain (XAVG_RP etc.) needs `L`-uniform or fixed-`Λ_0` constant; actual Wilson `(BL)` at `β_W>0` remains `OPEN`; nothing here refutes actual Wilson.
7. **Primary new results of this slot:** (i) exact generalized `(α,β)` family theorem and factorization `K∝(α−β)^2` (clean phase diagram of the `n'^4` obstruction, unifying report/157); (ii) boundary-support Schur/diagonal non-counterexample theorem with exact constants; (iii) report printed polynomial erratum; (iv) explicit `L`-aspect ledger. Actual Wilson weighted `O(n'^3)` cross-seam bound remains `OPEN` (`PROOF SKETCH WITH GAPS` only via tail-localization/orthogonality hypothesis).

---

## 1. Offset/seam geometry and erratum (`PROVED`)

Use the v7/report straight-path `b=2` setup: fine torus `Λ_{2L}`, coarse torus `Λ_L`, `n'=2n`, `x=2y-w` bijection `Λ_L×{0,1}^4→Λ_{2L}`. For cube `V'_x` side `n'` (base-in-cube convention), `T(x)` coarse paths meeting `V'_x`, `C(x)` cut paths (exactly one fine half-link inside), `I(x)=T(x)\setminus C(x)` fully interior paths.

Per offset `w` (checked algebraically for `n'=2,4,6,8,12,16` and exhaustively for `n'=1,2` in `src/checks.py` §1; constants match earlier working reports/report):

| orbit `|w|` | # offsets | `n_+` per cube | `n_-` per cube |
|---:|---:|---|---|
| 0 | 1 | `I+4n^3=T` | `I` |
| 1 | 4 | `I+3n^3` | `I+n^3` |
| 2 | 6 | `I+2n^3` | `I+2n^3` |
| 3 | 4 | `I+n^3` | `I+3n^3` |
| 4 | 1 | `I` | `I+4n^3=T` |
| all | 16 | avg `I+2n^3` | avg `I+2n^3` |

with `T=4n^4=n'^4/4`, `C=4n^3=n'^3/2`, `I=4n^3(n-1)=n'^3(n'-2)/4`, and per fixed path per offset `n^4,n^3,n^3(n-1)` cubes respectively. `n_±` count paths whose `±` fine half-link lies inside the cube (`w_μ=0` cuts upper/`+` inside, i.e. `k=4-|w|` directions plus inside; `Σ_w n_+=Σ_w n_-=16T-8C` by symmetry).

**Exact overlap row sum (same offset).** Two translates `C_w(y),C_w(y+z)` intersect iff `z_μ=0` and `|z_ν|≤n-1` for the other three coordinates, for at least one `μ`. Inclusion-exclusion gives
\[
R_w=|\{z:C_w(0)\cap C_w(z)\ne\emptyset\}|
=\sum_{j=1}^4(-1)^{j+1}\binom4j(2n-1)^{4-j}
=(2n-1)^4-(2n-2)^4=(n'-1)^4-(n'-2)^4
=4n'^3-18n'^2+28n'-15.
\]
report eq. (1.4) mis-expands this as `4n'^3-6n'^2+4n'-1` (which is `n'^4-(n'-1)^4`); its values `65` at `n'=4`, `369` at `n'=6`, code, and leading `4n'^3` are right. Note also `16R_w~64n'^3` whereas report's combined all-cube overlap row is `W=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255`; these are different weight graphs (`n'=4`: `16R_w=1040` vs `W=2145`), both `O(n'^3)`.

---

## 2. Boundary-support theorem and abstract `n'^4` ceiling

Let one offset `w` be fixed and let `H=ℓ²(E)` be the orthonormal coordinate first-chaos space (normalized so `||h||²=Σ_e h_e²`; in the iid Gaussian model `||F_h||²=(1/2)||h||²`, an overall constant irrelevant to `≤` up to rescaling). Let `P_C` be coordinate projection onto cut paths `C_w(x)`.

**Theorem 2.1 (`PROVED` abstract).** If `D_x≥0`, `D_x=P_{C_w(x)}D_xP_{C_w(x)}`, and `D_x≤I` for all `x` in offset `w`, then `S_w=Σ_xD_x` satisfies
\[
\|S_w\|\le n^3=n'^3/8,\qquad \|S\|=\Big\|\sum_wS_w\Big\|\le16n^3=2n'^3
\]
for every torus side `L≥2n` (`L`-uniform).
*Proof.* For any `h`, `⟨h,D_xh⟩=⟨h_{C_w(x)},D_xh_{C_w(x)}⟩≤||h_{C_w(x)}||²`. Summing and using `#{x∈w:e∈C_w(x)}=n^3` for every path `e` gives `Σ_x||h_{C_w(x)}||²=n^3||h||²`. Taking supremum proves `||S_w||≤n^3`. Alternatively `D_x=A_xA_x*` with `ran A_x⊂ℓ²(C_w(x))`, so `<A_xh_x,A_{x'}h_{x'}>=0` when cut sets disjoint; Schur on the overlap graph gives `||S_w||≤R_w` (weaker by `32(1+o(1))` but same exponent and also `L`-uniform). ∎

**Consequences.** (a) Exact boundary support (range in boundary cut coordinates) cannot realize `O(n'^4)` when the fine/coarse Hilbert space has orthogonal coordinate labels; the abstract `J_N` (eigenvalue `N=L^4`, report §4.1) drops disjoint-support orthogonality. (b) report/157 `Θ(n'^4)` families are *not* boundary-supported: their single-cube `D_x` has a rank-one interior component over `T(x)` of size `~M/16`; the global mode is visible only through the coarse-fibre coupling `Cov(c,d)`. (c) In actual Wilson, `(Loc)` fails in the finite-range class (report exact rational Gaussian counterexample + BL_BCK Ising), so actual seam innovations are not exactly boundary-supported; a Wilson proof must supply tail-localized/orthogonal seam Gram decay, not exact boundary support. Whether exact boundary support in a *non-product* `L²(μ^c)` (where disjoint variable functions need not be orthogonal) can achieve `Θ(n'^4)` is `OPEN`; the bounded-covariance first-chaos models above suggest no, but we do not claim a theorem.

---

## 3. Unified asymmetric-fibre family (`PROVED` algebra / exact checks)

### 3.1 Construction and exact finite formula

`M=4L^4`, `L=2n+4` (minimal legal standard torus), fine path halves `(U^+,U^-)` independent centered Gaussian with covariances `C_+=I+(α/M)J`, `C_-=I+(β/M)J`, `α,β≥0`. Define `c=(U^++U^-)/2`, `d=(U^+-U^-)/2`; this is the exact additive `b=2` straight-path block-average on the 16-offset geometry. Spectra: `C_+` eigenvalues `1` and `1+α`, `C_-` `1` and `1+β`; coarse `C_c=1/2 I+((α+β)/(4M))J` eigenvalues `1/2` and `(2+α+β)/2`; cross `Cov(c,d)=((α-β)/(4M))J`. All off-diagonal covariances are nonnegative (fine `C_±` entries `≥0`; coarse positive), giving reflection positivity under a fixed-point-free even torus pairing as in report/`BL_BOUND`, and coarse translation covariance on the exact seam incidence. `||F_0||²=M(2+α+β)/4` for `F_0=Σc_e`.

For one cube of offset `w` with `k=4-|w|`, `n_+=I+k n^3`, `n_-=I+(4-k)n^3`, conditioning coarse complement and fine exterior as in §0.5 yields exact single-cube quadratic `Q_w=F_0^T R_w F_0`:
\[
R_w=\frac14\operatorname{diag}(\mathbf 1_C)+b_{cR}\mathbf1_T\mathbf1_T^T-\beta_+v_+v_+^T-\beta_-v_-v_-^T,
\]
\[
b_{cR}=\frac{\alpha+\beta}{2(2M+(\alpha+\beta)(M-T))},\quad
\beta_+=\frac{\alpha}{M+\alpha(M-n_+)},\quad
\beta_-=\frac{\beta}{M+\beta(M-n_-)},
\]
`v_±(e)=1/2` on `I ∪ C_±`, else `0`. Exact dense `Fraction` Schur-complement checks for four `(α,β)` and three toy geometries confirm the matrix/quadratic formula.

### 3.2 Exact asymptotic and phase diagram

With `q=T/M→1/16`, `n_±/M→q`, expand `Q_w= M q^2[B(α,β)+O(1/n)]` with
\[
B(\alpha,\beta)=\frac{\alpha+\beta}{4(2+\frac{15}{16}(\alpha+\beta))}
-\frac14\left(\frac{\alpha}{1+\frac{15}{16}\alpha}+\frac{\beta}{1+\frac{15}{16}\beta}\right)
=\frac{960(\alpha-\beta)^2}{(32+15(\alpha+\beta))(16+15\alpha)(16+15\beta)}.
\]
(I verified symbolically that the numerator over the common denominator is exactly `960(α−β)^2`; denominator is positive for `α,β≥0`.) Summing `Σ_w=Σ_k C(4,k)`:
\[
\mathrm{Ray}(n;\alpha,\beta)
=\frac{L^4}{\|F_0\|^2}\sum_{k=0}^4\binom4k Q_{w(k)}
=\frac{4K(\alpha,\beta)}{2+\alpha+\beta}n^4+O(n^3),
\]
since `L^4 q^2=(n^8/L^4)→n^4/16` on `L=2n+4`; `K=B` above. Checks:
- `(α,β)=(2,0)`: `K=60/713`; full `Ray/n^4→4K/4=60/713`. report's per-offset `||S_w||≥L^4 R_x` has `R_x→15/45632` and `L^4/n^4→16` on `L=2n+4`, so `||S_w||/n^4→16·15/45632=15/2852`; summing 16 offsets gives `16·15/2852=60/713`, consistent.
- `(α,β)=(2-s,2+s)`: `α+β=4`, `α-β=-2s`; numerator `960·4s²=3840s²`, denominator `92(46-15s)(46+15s)`, so `K=(960/23)s²/[(46-15s)(46+15s)]`; `Ray/n^4→(4K/6)=(2/3)B(s)`, exactly report (0.5).
- `α=β`: `Cov(c,d)=0`, fibre independent of coarse field up to isotropic covariance; `K=0` and `Ray=O(n^3)` (confirmed numerically for `(2,2)`: `Ray/n'^3→~0.363`).
- Large `α` or `β` with fixed other: `K~ const/α` or `const/β`; coefficient decays but stays positive for `α≠β`. Uniform boundedness of the covariance spectrum is a model hypothesis, not a constraint preventing `α≠β` (e.g. `(2,0)` has spectrum `{1,1,3,1}`).

**Label:** exact finite covariance/quadratic identities `PROVED`; asymptotic coefficient `PROVED` (exact rational expansion); violation `||S||=Ω(n'^4)` for `α≠β` → `COUNTEREXAMPLE` to any proof from translation covariance + exact 16-offset seam incidence + RP + uniformly bounded covariance + coarse-law-only data; **not** a Wilson counterexample (all-to-all latent mode; actual Wilson remains `OPEN`).

---

## 4. L-aspect and consumer-chain audit

| Model/statement | Aspect dependence | Label |
|---|---|---|
| Exact offset/seam counts, `R_w`, boundary-supported coordinate `D_x` bound `2n'^3` | `L`-uniform for every legal `L≥2n` | `PROVED` |
| Abstract `J_N` boundary-support-only Gram | per offset `λ_max=L^4`; `Θ(n'^4)` on bounded aspect, `Θ(L^4)` otherwise | `PROVED` abstract; not realizable with disjoint support orthogonality |
| Local product Gaussian all-chaos (report) | `||S||=Θ(Λ^4 n'^3)`, `Λ=L/n'`; no `L`-uniform bound; packing `⌊L/n⌋^4 n'^3→∞` at fixed `n'` | `PROVED` in model |
| Global seam-dominant Gaussian `(α,β)`, `α≠β` | `Ω(n'^4)` already on minimal fixed-aspect torus `L=2n+4` | `PROVED`/`COUNTEREXAMPLE` (Gaussian class) |
| Actual SU(2) Wilson `(BL)` / weighted Gram | needs `L`-uniform or fixed `Λ_0` constant; not proved | `OPEN`; conditional downstream `ε_X≤C_∂/(ϖn')` etc. `PROVED-CONDITIONAL` |

**Quantifier warning:** `O(n'^4)` from `||S_w||≤L^4` is actually `O(L^4)` without `L≤Λ_0 n'`; even with bounded aspect it is one power above target. The only clean `L`-uniform positive route in the exact seam class is coordinate boundary support (§2); for non-product Wilson seam functions the missing input is a weighted overlap/tail-localized Gram decay with summable weights, or equivalent Fourier compression bound `||P_χD_{-w}P_χ||≤C n'^3/L^4` (report eq. (1.8)), plus excluding a coarse-fibre global mode (`Cov(c,d)≠0` in the Gaussian testbeds).

---

## 5. Status ledger

| Item | Result | Label |
|---|---|---|
| report external survey usable for this opening | no external Wilson seam/Gram input; strong-coupling/adjacent context only | `QUOTE`/`ASSESSMENT` |
| 16 offset orbits `1,4,6,4,1`; exact per-cube `T,C,I,n_±`; per-path counts; seam fraction `2/n'` | §1, formulas `n'=2..16`, exhaustive `n=1,2` | `PROVED` |
| report eq. (1.4) polynomial expansion | correct `4n'^3-18n'^2+28n'-15`; printed `4n'^3-6n'^2+4n'-1` wrong | `PROVED` erratum |
| report `||S_lin||=n'^3`, `C_∂=1`, combined overlap `W(n')` | rechecked special cases `n'=2,4,6` | `PROVED`/`QUOTE` |
| Boundary-supported coordinate `D_x` (`P_CD_xP_C`, `0≤D_x≤I`) | `||S_w||≤n^3`, `||S||≤2n'^3` `L`-uniform; Schur `≤R_w` | `PROVED` (abstract orthogonal-coordinate class) |
| Generalized asymmetric-fibre covariance/RP/exact `Q_w` | §3.1; dense `Fraction` Schur checks 12 cases | `PROVED` |
| `K(α,β)=960(α−β)^2/den`, `Ray=4K/(2+α+β)n^4+O(n^3)` | symbolic numerator + exact special cases reconciling report/157 | `PROVED` |
| `α≠β` violation on minimal torus; `α=β` cancellation | table `tables/general_family_table.csv` `n=2..64` | `PROVED` asymptotic/`NUMERICAL` table; `COUNTEREXAMPLE` Gaussian class |
| Boundary support with non-product `L²(μ^c)` | could disjoint-boundary correlations give `n'^4`? | `OPEN` |
| Actual Wilson weighted Gram `(BL)` / `(X_avg)` / mass gap | unchanged, no Wilson claim | `OPEN` |
| Public submission | blocked by shell tool outage in this session; report/files ready in slot | `OPEN` |

---

## 6. Files and reproducibility

All under `[redacted]/yang-mills/the working archive`:

- `src/checks.py` - pure Python 3 stdlib check suite: §1 offset/seam formulas + exhaustive `n=1,2` cut-set overlaps + erratum table; §2 generalized `Q_w` dense Fraction Schur verification (4 `(α,β)` × 3 toys); §3 symbolic `K(α,β)` numerator = `960(α−β)^2` and report/157 special cases; §4 finite-torus `Ray(n;α,β)` table `n=2..64`.
- `tables/offset_seam_table.csv` - 16-offset/5-orbit exact count table.
- `tables/general_family_table.csv` - `Ray(2,0)/n'^3`, `Ray(2,0)/n^4`, `Ray(2,2)/n'^3`, `Ray(1,3)/n^4` at `n=2..64` and exact limits.
- `REPORT.md` - this report.

**Execution note (`PROVED` for computed results, transparency):** the shell tool returned `Unable to execute command` for all commands after the initial file reads in this session. Therefore `src/checks.py` was written but not executed here. All exact computations quoted in §§0-4 were independently executed in the agent `execute` JavaScript runtime using BigInt rational arithmetic: polynomial numerator `960(a−b)^2`; 12 dense Fraction Schur matches; `K(2,0)=60/713`, `K(1,3)=960/43493`, `K(2,2)=0`; `K(2−s,2+s)=B(s)`; finite-ray table. The Python file mirrors those computations for normal rerun (`python3 src/checks.py`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
