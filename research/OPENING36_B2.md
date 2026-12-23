# report - Opening 36 (B2 Breach-Independent): Borel `t=2` / worldsheet cancellation

**Wave/slot:** report (B2 Breach-Independent, Opening 36) · **Date:** 2026-12-23
**Status:** independent second-method audit; all positive results are 1D/0D toys, exact finite algebra, or conditional logical statements. **Actual 4D SU(2) Wilson / `(H2)` status remains `OPEN`; no Clay/mass-gap claim.**
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No top-tier/a breakthrough; actual 4D SU(2) Wilson `(H2)` remains `OPEN`.** Neither unconditional cancellation nor unconditional persistence of a `t=2` Borel branch in the exact legal-`L` (`L≥8`) finite-torus H2 forms is proved or disproved here. No verified external result changes this.
2. **D1 - Complex-saddle connectivity (`PROVED`, 1D real Laplace integrals).** For `F(β)=∫_R h(x)e^{-βA(x)}dx =∫_0^∞ e^{-βa}ρ_h(a)da`, the exponential Borel transform in `β^{-1}` is *literally* the analytic continuation of the pushforward density `ρ_h(t)` from `a=0`. Along the positive real axis, a physical singularity at `t=a_0>0` requires a **real** critical value at `a_0` (a collision of real roots); a complex critical point with real critical value `2` on another inverse branch does not create a physical `t=2` branch. report's degree-6 toy is certified exactly with rational `p,q`: real critical values `6.835023, 5.938471>2`; `A(x)=2` has exactly two simple real roots; complex pair value `A(z)=2−6.08×10⁻¹⁵ i`. Complex critical values may still cap the disk radius/uniform `(B1)`; they do not supply a positive-ray Stokes jump.
3. **D2 - Constrained spin-sum toys (`PROVED`; one erratum).**
   - One-vertex `m`-gon `C_m`: `Z_m=Σ_j d_j² a_j(β)^m`; `V_2={0,4}`, `V_3={0,4,9/2}`, `V_4={0,4,8}`; `2∉V_m` for `2≤m≤200` plus Niven case elimination; `Z_2=I_1(2β)/β` verified to `<4×10⁻¹⁶`; qualification: `m≥10` has critical values below `2` (`≈2π²/m→0`).
   - U(1) cube-Bianchi toy: complete finite complex critical set `V_cube={0,3,4,6±2√2,8,9,12}`, `2∉V_cube`, nearest `3` at six `±π/3` angles; chart Hessian det `3/16=6·(1/2)^5` confirms report normalization.
   - **Erratum (`COUNTEREXAMPLE`):** the U(1) cube partition formula `Z=(2π)^5e^{-6β}Σ_{n∈Z}I_n(β)^6` (earlier working reports/report wording) is false. The exact Fourier identity is `Z=(2π)^5e^{-6β}Σ_{n_1+⋯+n_6=0}∏ I_{n_i}(β)` (6-fold convolution). Numeric conv/diag ratios: `3.37233` (`β=0.5`), `16.07067` (`β=1`), `109.574` (`β=2`). Finiteness at `β=1` cannot distinguish the two sums.
   - Constraints are not generic: `m` equal holonomies give `t0=2m`; U(1) two-holonomy `θ_1+θ_2=α` gives `t0=4|cos(α/2)|` (equals `2` at `α=2π/3`, entire at `α=π`, `<2` for `α>2π/3`).
4. **D3 - Exact hypergeometric/log coefficients and stale-constant flag (`PROVED` algebra + `NUMERICAL`).** Exact `Fraction` series to `N=64` independently reproduce `C_ν=(−1)^{ν+1}/π`, `C(R_j)=((−1)^{2j}−1)/π`, `E_u(R_j)=+3/π` (half-integer) or `−8j(j+1)/π` (integer). `R_{1/2}−R_{3/2}` cancels `C,E_u` and has `n²D_n→−61.1126`; `5R_{1/2}−6R_{3/2}+R_{5/2}` cancels log orders `k=0..3` and has nonzero `u⁴log` remainder `A_4≈1.954744×10⁴` (`NUMERICAL`; exact for `k=0,1`). **Stale constant:** old `G_≤10=2R⁴+32R⁸+224R¹⁰` gives `G(1)=258, G'(1)=2504, C=−5008/π, jump 10016 e^{−2β}, z¹=−3756, z²=25662`; corrected `G_≤10=2R⁴+32R⁸+672R¹⁰` gives `G(1)=706, G'(1)=6984, C=−13968/π, jump 27936 e^{−2β}, z¹=−10476, z²=72702` (factor `2.789×`). Cumulative bulk through area 14 `−666704/π` (`4⁴` `−663132/π`); with mixed cost-16 (`−11520/π`, `−10752/π`) `−688976/π` bulk and `−685404/π` on `4⁴`; all terms negative through cost 16. **Do not cite `−5008/π` except as superseded.**
5. **D4 - Legal-torus `a=2` channels (`PROVED` classified sectors; general `OPEN`).** Constant abelian flux exact `A=2` excluded on all shapes (Niven; `M,Q≤120` scan empty; square `L=8`: `19.72336`). 2D U(1) positive rational critical action `≥3`, no `2/Q` lift. Wrapping `{0,π}` cocycle `2ab` (`L=8`: `128`), link star `12`, real constant-link Gram bound `A≥2L⁴` (`L=8`: `8192`). Explicit action-2 saddles exist only on non-legal shapes `(2,2,1,1)`, `(1,1,1,1)`. Legal-`L≥8` non-`{0,π}` real / complex `A_C=2`, atypical infinity, nonlinear coincidences remain `OPEN`.
6. **D5 - Sectorial/consumer quantifier repair (`PROVED` logical/arithmetic; actual-Wilson inputs `OPEN`).** Confirms report Q1-Q3: Q1 rate range `c∈(c_*,c_r]` (`e^{(5−2.7)10}=9.745×10⁹` counterexample at `c=5`); Q2 `(C2)` must exclude accumulation of nonlinear singularities at `2` (`m−n√2`: error `8.666×10⁻⁴` at `n=408` for `n≤500`); Q3 add zero-mode/log separation `(B0)` (`4n_k/logβ_k=1012.87` at `k=5`, `3.772×10¹²` at `k=40`). **New Q4:** B4's compact-window `K_0(β)` does not imply fixed `K` in `C_{B,k}≤1+K/n_k`; need `sup_k K_0(sk)<∞` or a product-summability conclusion (`K_0=e^β` counterexample). **New coverage gap:** on `β_k=sk`, `β_1=0.2575≤0.3637<β_2=0.5150`; strong coupling covers only `k=1`; rungs `k=2..11` (`β_11=2.833`) are uncovered. Provider Thm 4.1 covers only a weak-tail single line (`β_12=3.090`=22.1% of box edge `14`), not full `(H2)_diag` (all `k≥12`, all `0≤β_k≤k+2`, intermediate non-Wilson laws, uniform `C_A,Γ`); bounded-`β_k=2` stress at `c_r=2.7` gives excess `4.97×10⁹` at `k=40`.
7. **External context (report).** No external proof of 4D YM mass gap or of `t=2` cancellation. Current status: Clay unsolved; an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) existence-only, no unique limit/no gap; Shoal issues #8/#11 (Alpöge-Sussman 12,589-module build, standard axioms, SU(2), subsequential, one observable, no gap; Alpöge repo has no licence-cite only, do not copy). New 3D abelian-Higgs/scalar-QED3 gap + Lean (Goldstein-Guevara, Apache-2.0/CC-BY-4.0; `balaban-lean` Apache-2.0) is not 4D pure YM. rStation, arhancanli, Francescato (3D), Yi Yu, Hexagon, Wirkung, Eriksson and 2026-27 full-claim items are `CLAIMED`/unrefereed/no bearing on Opening 36. Tensor-geometry/TRG/twisted/minimal-other items are context only.

---

## 1. Complex-saddle connectivity theorem (`PROVED`, 1D)

Let `A:R→[0,∞)` be a real polynomial (or real-analytic proper with finitely many critical values), `A(0)=0`, `h` real analytic with at most polynomial growth, `F(β)=∫_R h(x)e^{−βA(x)}dx`, and for regular values `a>0` let `ρ_h(a)=Σ_{x∈R:A(x)=a} h(x)/|A'(x)|`. Then:

1. `F(β)=∫_0^∞ e^{−βa}ρ_h(a)da`; if `ρ_h(a)∼Σρ_n a^n` at `0`, Watson's lemma gives `F(β)∼Σρ_n n!β^{−n−1}`, so the exponential Borel transform `B(t)=Σ F_n t^n/n!` equals `Σρ_n t^n`, i.e. **`B(t)` is the analytic continuation of `ρ_h(t)` from `a=0`**.
2. If `a_0>0` is a regular value of `A|_R` and `ρ_h` extends analytically along `(0,a_0]` (e.g. no real critical value on `(0,a_0]`), then `ρ_h` is real-analytic near `a_0`; hence the physical branch `B(t)` has **no singularity at `t=a_0`**.
3. A complex critical point `z∈C\R` with real critical value `A(z)=a_0` does **not** by itself create a physical `t=a_0` branch; it can still limit the disk of convergence at `0`/force singularities on other sheets (so it remains relevant to uniform `(B1)` and sectorial disk control), but it does not give the positive-ray Stokes jump.
4. A positive-real physical `t=a_0` branch requires a real root collision (real critical point with `A(x)=a_0` and nonzero weight) or a nonlinear H2 coincidence.

**Exact certificate of the report degree-6 toy (`PROVED` for rational `p,q`).** With `A'(x)=(x+1)(x−1/2)(x−3/2)(x²−2px+q)`, `p=1921441218668364/10¹⁵`, `q=5528609239330051/10¹⁵`, `A(−1)=0`:
- `p²−q=−1.836673<0`: no further real critical points; real critical values `A(−1)=0`, `A(1/2)=6.835023>2`, `A(3/2)=5.938471>2`.
- Complex pair `z=p±i√(q−p²)` has `A(z)=2.000000000000−6.081×10⁻¹⁵ i` (rounded `p,q`; for exact rationals `A(z)−2` is `O(10⁻¹⁴)≠0`-the original "exact to `6×10⁻¹⁵`" is numerical).
- `A(x)−2` signs at `−2,−1,0,1/2,1,3/2,2,3`: `+50.09,−2.00,+3.89,+4.84,+4.37,+3.94,+4.82,+23.08`; exactly two simple real roots of `A(x)=2`, no real critical point at action `2`. Hence physical `B(t)` regular at `t=2`.
- Contrast: `A(x)=2(x²−1)²` has real local maximum at `x=0`, `A(0)=2`; `ρ(a)∼(2−a)^{−1/2}` with lateral jump `√π β^{−1/2}e^{−2β}`. Connectivity (real collision), not complex critical-value existence, is the discriminator.

**4D implication:** the physical integration cycle is `SU(2)^E` inside `(SL_2(C))^E`; the analogue of a real critical value is a unitary-slice critical point with action `2` (plus possible noncompact complexification pinch/atypical contributions). Non-unitary complex constant-link witnesses `A_C=−2L⁴`/`A_C=0` do not automatically couple to the positive-ray Stokes jump, though they may still limit complex-neighborhood analyticity/zero-mode separation.

---

## 2. Constrained spin-sum cancellation (`PROVED` toys; erratum)

### 2.1 One-vertex `m`-gon `C_m`

`M_m={U_1⋯U_m=I}⊂SL_2(C)^{m−1}`, `A_m=Σ(1−½trU_i)`, `Z_m=Σ_j(2j+1)²(2I_{2j+1}(β)/β)^m`. Critical values `m−k cosθ`, `k≠0`, `|k|≤m`, `k≡m (mod 2)`, `N_-=(m−k)/2`, `e^{ikθ}=(−1)^{N_-}` (plus `m` if `4|m`).

| m | positive critical values ≤5 | nearest positive |
|---:|---|---:|
| 2 | 4 | 4 |
| 3 | 4, 9/2 | 4 |
| 4 | 4, 8 | 4 |
| 5 | 5(1−cos 2π/5)=3.454915, 7/2, 4 | 3.454915 |
| 6 | 3, 6−2√2=3.171573, 4 | 3 |
| 7 | 2.635571, … | 2.635571 |
| 8 | 2.343146, … | 2.343146 |
| 9 | 2.105600, … | 2.105600 |
| 10 | 1.909830, … | 1.909830 |
| 50 | 0.39426, … | ≈2π²/50 |

- `2∉V_m` for `2≤m≤200`; Niven case elimination rules out `2` for all `m` (`PROVED` toy).
- `Z_2=I_1(2β)/β` matches the fixed spin sum at `β=0.5,1,2,3` to relative error `≤3.9×10⁻¹⁶` (`PROVED` identity + `NUMERICAL`).
- Qualification: `m=2,3,4` nearest nonzero critical value `4` (analytic `|t|<4`, all critical values real); `m≤9` nearest `>2`; `m≥10` has positive critical values `<2` (`2π²/m→0`). Constraints do not generically push singularities above `2`; `t=2` cancellation is exact non-membership `2∉V_m`.

### 2.2 U(1) cube-Bianchi toy and partition-function erratum

Six angles `φ_i∈C/2πZ`, `Σφ_i≡0 (mod 2π)`, `A=Σ(1−cosφ_i)`. Critical `sinφ_i=λ` gives `φ_i∈{a,π−a}`; if `m` angles are `a`, constraint `(2m−6)a+(6−m)π≡0 (mod 2π)` has no solution for `m=3` (`3π≡0` false), otherwise `a=π(2ℓ+m−6)/(2(m−3))∈πQ`. Complete finite complex critical set:
`V_cube={0,3,4,6−2√2,6+2√2,8,9,12}`, `2∉V_cube`, nearest nonzero `3` at all `±π/3` (two nondegenerate local minima; chart Hessian `(1/2)(I+11ᵀ)` det `3/16=6·(1/2)^5`; Gaussian prefactor `(8/√3)(2π/β)^{5/2}e^{−3β}` consistent). Atypical infinity values for the noncompact complexified torus are not classified (`PROOF SKETCH WITH GAPS`).

**Erratum (`COUNTEREXAMPLE`).** Exact Fourier expansion:
`Z(β)=(2π)^5 e^{−6β} Σ_{n_1+⋯+n_6=0} ∏_{i=1}^6 I_{n_i}(β)`,
not `(2π)^5 e^{−6β} Σ_{n∈Z}I_n(β)^6` (stated in earlier working reports; report summary wording). Numeric convolution/diagonal ratios: `3.37233` (`β=0.5`), `16.07067` (`β=1`), `109.574` (`β=2`); at `β→0` convolution tends to `1` giving `Z_A=(2π)^5` (diagonal also tends to `1`, so `β=0`/finiteness alone does not test equality). report critical values and Hessian coefficient are correct.

### 2.3 Constraint non-genericity

- `m` equal holonomies: `B S_m(t)=₂F₁(1/2,1/2;1;t/(2m))`, nearest `t0=2m`, `C=−1/π`; `E_k(t0)=k((1/2)_k/k!)²→1/π` (`E(200)=0.317912` vs `1/π=0.318310`); at `t=2`, `E_k(2)=E_k/m^k`; no `t=2` branch for `m>1`, dyadic pass iff `m>c_*/2=1.345856`.
- U(1) two-holonomy: `Z=e^{−2β}I_0(2cos(α/2)β)`, `t0=4|cos(α/2)|`; equals `2` at `α=2π/3`, entire at `α=π`, `<2` for `α>2π/3`.

---

## 3. Exact hypergeometric/log coefficients and stale constants

`B S_ν(t)=₂F₁(ν+½,½−ν;1;t/2)`, `a+b=1`, `u=1−t/2`:
`B S_ν(t)=Σ_k [A_k(ν)log u+B_k(ν)]u^k`, `A_k(ν)=C_ν(ν+½)_k(½−ν)_k/(k!)²`, `C_ν=(−1)^{ν+1}/π`.
Exact `Fraction` series `S_ν=Σ b_k z^k`, `b_k=(ν+½)_k(½−ν)_k/(k!2^k)`, checked `ν=1..6,k≤12`; `A_1(S_1)=−3/(4π)`.

With `D_n=n2^n[z^n]f/n!`, `D_n=Σ_{k≥0}(−1)^{k+1}A_k/C(n−1,k)` asymptotically (analytic `u^k` terms are polynomials of degree `k`). Exact `R_j=S_{2j+1}/S_1` series to `N=64` with exact rational Lagrange extraction:

| `R_j` | `C` extracted | `((−1)^{2j}−1)/π` | `E_u` extracted | exact |
|---|---:|---:|---:|---:|
| `R_{1/2}` | −0.636615 | −0.636620 | 0.95490 | 0.95493 (`+3/π`) |
| `R_1` | −0.000019 | 0 | −5.09286 | −5.09296 (`−16/π`) |
| `R_{3/2}` | −0.636488 | −0.636620 | 0.95430 | 0.95493 |
| `R_2` | −0.000936 | 0 | −15.27363 | −15.27887 (`−48/π`) |
| `R_{5/2}` | −0.632547 | −0.636620 | 0.92013 | 0.95493 |

Finite-spin combinations: `R_{1/2}−R_{3/2}` cancels `C,E_u` and `n²D_n→−61.1126` (report `−61.1139`). `5R_{1/2}−6R_{3/2}+R_{5/2}` cancels `C,E_u` exactly (`5−6+1=0`); at `n=64` `D_n=1.40×10⁻³, nD_n=8.98×10⁻², n²D_n=5.75, n³D_n=3.68×10², n⁴D_n=2.355×10⁴`; exact extrapolation `n⁴D_n→1.954744×10⁴`; first four log orders cancel (`k=2,3` `NUMERICAL`) and nonzero `u⁴log` persists (`NUMERICAL`).

**Stale constant reconciliation (`PROVED` arithmetic).** `R=I_2/I_1=1−3z/2+3z²/8+3z³/8+63z⁴/128+…` (`S_2/S_1`):

| quantity | old `2R⁴+32R⁸+224R¹⁰` (superseded) | corrected `2R⁴+32R⁸+672R¹⁰` |
|---|---:|---:|
| `G(1)` | 258 | 706 |
| `G'(1)` | 2504 | 6984 |
| `C_num=−2G'(1)` | −5008 | −13968 |
| lateral jump | `10016 e^{−2β}` | `27936 e^{−2β}` |
| `[z¹]G` | −3756 | −10476 |
| `[z²]G` | 25662 | 72702 |
| `C(log(1+G))` | `−5008/(259π)` | `−13968/(707π)` |

Bulk `c_R=(2,32,672,616,22784)` at area `4,8,10,12,14` → `C_num=−2A c_R=−16,−512,−13440,−14784,−637952`; cumulative `−666704/π` bulk; `4⁴` cumulative `−663132/π` (area 12 `1233/2`, area 14 `22656`); mixed cost-16 `−93312·(10/81)=−11520/π` and `−917504·(3/256)=−10752/π`; totals `−688976/π` bulk, `−685404/π` `4⁴`. All negative; no sign cancellation through cost 16. Stale `−5008/π` differs by factor `2.7891×`.

---

## 4. Legal-torus `a=2` membership channels

| channel | exact result | label |
|---|---|---|
| constant abelian flux `A=MQ(1−cos 2πn/M)` | exact `A=2` excluded all shapes by Niven (`cos=1−2/(MQ)∈{−1,−1/2,0,1/2,1}`, `MQ∈{1,2,4}`, phase impossible; `M,Q≤120` scan empty); square `L=8` `A=19.72336` | `PROVED` |
| 2D U(1) lifts | rational positive critical action `≥3` (`κ=1:≥4`, `0:≥4`, `1/2:≥3`, `−1/2:≥3.5`, `−1:≥4`); no `2/Q` | `PROVED` |
| wrapping `{0,π}` cocycle | support `ab`, action `2ab`; legal `L=8`: `128`; exact 2 iff `a=b=1` | `PROVED` cocycle weight |
| local `{0,π}` link star | support `6`, action `12` on `L≥3` | `PROVED`/`QUOTE` |
| real constant-link non-flat | Gram proof `F=Σ sin²φ_ij≥1` → `A=V·2F≥2V`; `L=8`: `8192`; exact 2 iff `V=1` | `PROVED` |
| explicit 2D SU(2) `L=2` single-`−I` | action `2` on `(2,2,1,1)`, lifts to `2L_3L_4` (`128` on `(2,2,8,8)`); not legal `L⁴` | `PROVED` critical value; not legal witness |
| legal `L≥8` non-`{0,π}` real/complex `A_C=2`, atypical infinity, nonlinear coincidences | not excluded, not exhibited | `OPEN` / `PROOF SKETCH WITH GAPS` |

Constant-link real `L=1` spectrum `{0,2,4,9/2,6,8,10,21/2,32/3}` (quoted complete); complex witnesses `A_C=−2L⁴` (`−8192` at `L=8`) and near-flat `A_C=0` (`NUMERICAL`) are on non-unitary slice/far from `2`; constant-link complex `f=2/L⁴` open.

---

## 5. Sectorial/consumer quantifier repair

- **Q1 (`PROVED`):** single-rate `B3` at `c_r` yields only `c∈(c_*,c_r]`; explicit `F=F_B+Me^{−c_rβ}` at `(c_r,c,β)=(2.7,5,10)` gives excess `9.745×10⁹`. Repair wording or strengthen B3 for all `c_r<c_1`; non-load-bearing for one-rung target.
- **Q2 (`COUNTEREXAMPLE` to finite-sum `(C2)`):** `m−n√2` approximates `2` (`8.666×10⁻⁴` at `n=408` for `n≤500`; `3.589×10⁻⁴` at `n=985` for `n≤2000`), never equals `2`. Replace by neighborhood analyticity of the full nonlinear continued Borel expression (no finite coincidence/pole/zero/limit point at `2`); complex/negative input singularities not excluded (`A_C=−2` toy).
- **Q3 (`PROOF SKETCH`/repair):** add `(B0)` zero-mode/log decomposition before pure-power Borel transform; `log Z=−(9V−3)/2 logβ+log logβ+log c_Λ+O(1/logβ)`. Tower `k=5,10,20,40`: `V_min/β_k=2.358×10⁸,1.097×10¹⁴,6.009×10²⁵,3.632×10⁴⁹`; `4n_k/logβ_k=1012.87,8660.6,5.118×10⁶,3.772×10¹²`.
- **Q4 (new, `PROVED` logical/arithmetic):** B4's `K0(β)` finite on compact windows does not give fixed `K` in `C_{B,k}≤1+K/n_k`; need `sup_k K0(sk)<∞` or reward product summability. `K0(β)=e^β`: `K0(sk)/(4n_k)=1.416×10⁻²→3.382×10⁻⁹`, so `∏C_{B,k}<∞` but no fixed `K`. Bounded-`β_k=2` stress (`c_r=2.7`, `k=40`: `4.97×10⁹`; `c_r=10`, `k=40`: `2.27×10³`) shows no fixed exponential rate covers `[0,k+2]`.
- **New coverage gap:** tuned line `β_k=sk`, `s=log2/c_*=0.2575118`: `β_1=0.2575≤0.3637<β_2=0.5150`; strong coupling covers only `k=1`; `k=2..11` (`β_11=2.833`) lie in the uncovered crossover window. Provider tail gives only `k≥k_0` along one line (`β_12=3.090`=22.1% of `14`; `β_40=10.300`=24.5% of `42`), one Wilson block map, uniform `(B0)-(B4)`, not full `(H2)_diag` (all `k≥12`, `0≤β_k≤k+2`, all even `L_{0,k}`, all intermediate non-Wilson laws `μ^{(j)}`, uniform `C_A,Γ`).
- **Restricted consumer:** define `(H2)_diag^tail(s,k_0,C_A,Γ)` along `β_k=sk`, `k≥k_0`, diagonal Cor-166 tori, `(H1)` adapted to tuning, split inequality with intermediate laws included. Conditional implication `[(B0)+(B1)-(B4), c_r>c_*, sup_k K0(sk)<∞] ⇒ (H2)_diag^tail` plus separate finite-rung treatment; actual-Wilson inputs remain `OPEN` (B3/B4 target-adjacent all-`f` estimates; intermediate non-Wilson laws uncovered). No logical cycle in B1-B4; `(C1)/(C2※)` removes only one singularity.

---

## 6. External progress context (report, `FACT`/`QUOTE`)

- Clay YM page "Unsolved"; KITP statements 3/4 validate existence-statement fidelity only (release not endorsement).
- an external public claim Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files/submission): Wightman QFT from 4D Wilson lattice for every simple compact G; **no unique infinite-volume limit and no mass gap**.
- Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 isolated rerun/second party) and #11 (V-5 Alpöge-Sussman average build ~9h54m, 12,589 modules, standard axioms; SU(2), one observable, subsequential, no gap); 38/45 map closed.
- Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (push 2026-11-21; **no licence-cite only, do not copy**; 12,591 Lean files; SU(2), subsequential, one observable, OS axioms, AF; more Lean promised but absent; authors say not vetted).
- Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0): 3D abelian Higgs/scalar-QED3 subsequential gap, reflection positivity, non-free 4-point, Lean 396 files/≈194k lines no sorry; **not pure 4D YM**, no uniqueness/rotation invariance claimed. `balaban-lean` (S. Armstrong, Apache-2.0) reusable template.
- Unrefereed/no-bearing: rStation 20 AI preprints; Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2; arhancanli/yang-mills-mass-gap (WIP conditional, no licence, "mass gap NOT proved"); Yi Yu Zenodo 25530047 (SU(3) β=6 fixed spacing, no licence); One Cube v7; v4 Preprints v4 (v5 DOI 404); da Silva/Maloney/Rémondière/George/Agience conditional open seeds; Meurice TRG; Misumi R²×T²; Piazza-Shen 2D LSI; Shen anisotropic semi-strong; Nissim U(N) 't Hooft; Wirkung/umpolungfish/Eriksson/math-commons/sym flood; tensor geometry. None closes `E/H1/H2/P` or `t=2`.

---

## 7. Status table, files, checks

| Item | Result | Label |
|---|---|---|
| 1D Laplace Borel = pushforward density; physical positive-ray singularity requires real critical value | theorem + proof | `PROVED` |
| report degree-6 toy certificate | real critical values `6.835,5.938>2`; two simple real roots of `A=2`; complex pair `A(z)=2−6e−15i` | `PROVED` rational p,q; complex value `NUMERICAL` |
| Real saddle toy `2(x²−1)²` | physical `t=2` branch from real max action 2; jump `√π β^{−1/2}e^{−2β}` | `PROVED` toy |
| `C_m` m-gon | `V_2={0,4}`, `V_3={0,4,9/2}`, `V_4={0,4,8}`; `2∉V_m` `m≤200` + Niven; `Z_2=I_1(2β)/β` | `PROVED` toy + `NUMERICAL` |
| `C_m` qualification | `m≥10` values `<2` (`2π²/m→0`) | `PROVED`/`NUMERICAL` |
| U(1) cube-Bianchi | complex critical set `{0,3,4,6±2√2,8,9,12}`, `2∉V`, nearest `3`; Hessian chart `3/16=6/32` | `PROVED` finite; atypical infinity `OPEN` |
| U(1) cube partition | `Σ_n I_n^6` FALSE; correct `Σ_{Σn_i=0}∏I_{n_i}`; ratio 16.07067 at β=1 | `COUNTEREXAMPLE`/erratum |
| Constrained Bessel/two-holonomy | `t0=2m`; `t0=4|cos α/2|` (2/entire/<2) | `PROVED` + `NUMERICAL` |
| Hypergeometric log coeffs | `A_k=C_ν(a)_k(b)_k/(k!)²`; `C(R_j)=((−1)^{2j}−1)/π`; `E_u=+3/π` half-int, `−8j(j+1)/π` int | `PROVED` + `NUMERICAL` |
| Finite-spin combos | `R_{1/2}−R_{3/2}`: `C,E_u=0`, `n²D→−61.1126`; combo 5/−6/1: cancels `k=0..3`, `A_4≈1.954744e4` | `PROVED` leading; `NUMERICAL` higher |
| Stale `−5008/π` vs `−13968/π` | old 258,2504,−5008,10016,−3756,z²25662; corrected 706,6984,−13968,27936,−10476,z²72702; cum 14 −666704/−663132; +mixed16 −688976/−685404 | `PROVED` arithmetic |
| Legal-torus channels | flux exact 2 excluded; 2D U(1) min≥3; wrap 2ab; star 12; const-link `2L⁴`; L=8 min 12, flux 19.72, const 8192 | `PROVED` classified sectors |
| Legal-torus general `a=2` | non-`{0,π}` real/complex `A_C=2`, atypical infinity, nonlinear H2 | `OPEN` |
| Q1-Q4/consumer | Q1 `c∈(c_*,c_r]`; Q2 accumulation; Q3 `(B0)`; Q4 `sup_k K0(sk)<∞`; tuned line strong coupling only k=1; M1-M7; bounded-β stress | `PROVED` logical; actual inputs `OPEN` |
| Actual 4D SU(2) H2 `t=2` | neither unconditional cancellation nor persistence; conditional on repaired (C1)+(C2※), B0-B4 | `OPEN`/`PROVED-CONDITIONAL` |
| Clay mass gap | open | `OPEN` |

**Reproducibility.** `checks.py` (pure Python 3 stdlib, deterministic, ~1 s) → `checks_output.txt`: **67 PASS / 0 FAIL, ALL CHECKS PASSED** (sections A constants/errata; B hypergeometric extraction; C constrained toys/U(1) cube; D connectivity toy; E legal-torus channels; F quantifier repairs). Public package: this report plus `research/report.py` and `research/report.txt`.

**Limits.** All new positive results are 1D/0D toys, exact finite algebra, or conditional logical statements; none proves any actual 4D SU(2) Wilson step. report `p,q` are 15-digit decimals (exact rational treatment shifts complex critical value from exactly 2 by `O(1e−14)`; connectivity conclusion unaffected). Area 12/14/mixed cost-16 counts are quoted from report (arithmetic independently checked). U(1) cube atypical values at infinity are not classified. report external items are context only and none supplies a proof of Opening 36 or `(H2)`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
