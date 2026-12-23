# report - B2 Breach-Independent: Opening 23 (H2 without uniform BL and low-D separators)

**Slot:** report (B2 Breach-Independent, Opening 23) · **Date:** 2026-12-23
**Method note (independent B2):** Prior report/169 used direct fine-state enumeration, transfer-matrix sums, and a block-flip involution. Here the independent method is an exact **rank-one fibre / character-projection representation** of the cube innovation `D_x` in the 1D Ising product-block model. Conditioned on the coarse exterior `c_{T^c}`, only the single product character `C_T = ∏_{y∈T(x)} c_y` couples to the two fine boundary spins. This yields a closed formula for the single-cube contraction for all `L,n,β`, a new uniform-in-`L,n` `(X_avg)` theorem, and an all-`L,n` proof of the exact rank formula. Exact rational certificates are also supplied for the 2D Z2 tube.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **NEW `PROVED` theorem (1D Ising product-block, uniform normalized `X_avg`):** For periodic 1D Ising at every `β>0` on `2L` fine sites with block products `c_y=σ_{2y}σ_{2y+1}`, cube side `n'=2n` (proper cube), every cube `x` satisfies
   \[
   D_x \preceq R_x (I-P_T),\qquad
   R_x=\frac{b^2(1-a^2)(1-c^2)}{(1-b^2c^2)(1-a^2b^2)}
   =y^p\frac{S_m(y)S_q(y)}{S_{p+q}(y)S_{m+p}(y)}\le \min\{\tanh^2\beta,\;2/3\},
   \]
   with `y=t^2=tanh²β`, `S_k(y)=1+…+y^{k-1}`, and
   - aligned/even cube `x=0`: `(m,p,q)=(n,n+1,L-n-1)`;
   - offset/odd cube `x=1`: `(m,p,q)=(n+1,n,L-n)`.
   Hence `S=Σ_xD_x ≤ ε_X A` with `ε_X ≤ 2/3` **uniformly in all `L,n` and all `β>0`** (and `ε_X ≤ tanh²β` for fixed `β`). The constant `2/3` is sharp as a supremum over `(L,n,β)` (`n=1`, odd cube, `L→∞`, then `β→∞`; `R→ y(1+y)/(1+y+y²)` with `y→1`). This closes the explicit report `OPEN` item "uniform ρ²<1 for all L,β" and corrects the finite-`L=6` impression `5/9` (the true supremum over all `L` is `2/3`; report's "max ρ²<0.6" was limited to its tested `L≤6, β≤3` grid).
2. **NEW `PROVED` all-`L,n` rank formula:** `rank(D_x)=2^{L-|T(x)|}` for every `β>0`, `L`, and cube `x` (each exterior coarse fibre contributes exactly one rank-one direction, along `C_T`). This proves the report rank counterexample `rank(D_x)=8>q²=4` uniformly in `L,n`, not only at tested finite sizes. The finite-boundary-rank reduction `rank≤q²` in `1D2D_THEOREM` Thm 3/2(5) is therefore false for all `L≥n+1`.
3. **All-`L` BL divergence consolidation (`PROVED`, quoted report/169; independently rechecked):** for the same model, `||S|| ≥ ⟨F,S_LF⟩` grows linearly in `L` for every `β>0,n≥1` (`F=∏_yc_y`): report gives exact all-`L` limit `q_n(t)>0`; report gives an explicit involution lower bound `⟨F,SF⟩ ≥ Lc(β)>0` for `n=1`. Our independent rank-one formula reproduces the exact rational values `⟨F,S_LF⟩/L` at `L=4,6,8` (e.g. `x=1/2, n=1`: `0.117996371853, 0.118297684179, 0.118301405123`, matching report to all digits). Thus literal `L`-uniform `(BL)` fails in 1D Ising for every `β>0,n≥1`.
4. **`PROVED` separation of `(BL)` from normalized `(X_avg)`:** combining items 1 and 3 gives a fully rigorous all-`L` separation in one local, gapped, RP Ising model: `||S||→∞` linearly in `L` while `(X_avg)` holds with `ε_X≤min(tanh²β,2/3)<1` uniformly in `L,n`. Therefore `(BL)` is strictly stronger than `(X_avg)`; any failure of the BL route does not refute `(X_avg)`, and the BL-based sufficient chain `(BL)+(BP_f)+(F)+(D)⇒H2` cannot be a necessary condition for the normalized layer. Whether the **full** uniform-in-`L` H2 constants `C_A,C_B` remain bounded for 1D Ising is NOT proved here (report §0.2: exact H2 at `M=8` and `L`-independent magnetization lower bounds are finite/numerical, `HT*` is conditional); this stays `OPEN` and is stated as such.
5. **Exact rational certificates for the 2D Z2 gauge tube (`TOY`, exact arithmetic):** at `Lx=4` and `Lx=6`, `Ly=2`, cube `n'=2`, `m=tanhβ=1/2`, an independent pure-Python exact orbit/forest construction gives rational matrices `S,A,W` with exact PSD (LDL^T) certificates proving
   \[
   \varepsilon_X=\frac{16}{273},\qquad \|S\|=\frac{L_x\cdot 32}{273},
   \]
   i.e. `‖S‖=128/273` (`Lx=4`) and `192/273=64/91` (`Lx=6`), with rational equality witnesses; `ε_X` is identical at both lengths while `‖S‖` scales linearly. This upgrades the earlier working reports tube observations from float64 eigensolves to exact rational certificates at two lengths (independent code; our `16/273`, `128/273`, `192/273` match their float tables to printed precision).
6. **Gaussian separator recheck (`PROVED` exact finite check):** the report all-`L` gap proof for the 1D full-`L²` product-Gaussian block-average model was independently rechecked exhaustively: `S(a)≤A(a)/(2n+1)` over all `2^L` binary occupation patterns for `n=1,2,3`, `L≤12` (12976 patterns, 0 violations), and `ε_X=1/(n'+1)` with `‖S‖≥floor(L/(n+1))→∞` is quoted/verified.
7. **Actual 4D SU(2) Wilson status unchanged (`OPEN`):** `(BL)`, `p=1 (X_avg)`, weak-coupling/tuning `(F),(BP_f),(D)`, and `(H2)_diag` remain `OPEN`; no top-tier/a candidate result actual-Wilson claim is made. The minimal-torus no-bypass algebra (`C_∂≤B(2+8/n')^4≤256B`) and general-aspect bound `C_∂≤B(2L/n')^4` are quoted from report/169/171 and unchanged.

---

## 1. Rank-one fibre reduction and closed-form single-cube contraction (`PROVED`)

### 1.1 Exact structure of one cube

Let the fine torus be `Z/(2L)` with Ising weight `∝∏_y e^{β c_y}e^{β c_yτ_yτ_{y+1}}`, where `c_y=σ_{2y}σ_{2y+1}∈{±1}`, `τ_y=σ_{2y}`; `t=tanhβ∈(0,1)`, `y=t²`. Fix a cube `V'_x` of side `n'=2n` and let `T=T(x)` be the set of coarse blocks meeting it; `P_T=E_{\mu^c}[·|c_{T^c}]`, `M_x=U^*P'_xU`, `D_x=(I-P_T)M_x(I-P_T)`.

**Lemma 1.1 (`PROVED`, gauge reduction).** *Conditioned on `c_T` and `c_{T^c}`, the joint law of the two boundary fine spins `z=(z_1,z_2)` depends on `c_T` only through `C_T=∏_{y∈T}c_y`.*

*Proof.* On each signed `τ`-edge segment crossing `T` and its complement, the change of variables `τ'_y=ε_yτ_y` with `ε_y=∏_{i<y}c_i` gauges all `c_y` signs in `T` to `+1`; the only leftover signs multiply the boundary spins `z_1,z_2` and the product is `C_T`. Summing interior `τ` variables with transfer matrix `T_β=[[e^β,e^{-β}],[e^{-β},e^β]]` leaves only products `z_1z_2` and `C_Tz_1z_2`. ∎

Consequences (`PROVED`):
- On each exterior fibre `c_{T^c}=const`, the coarea `g_x=(I-P_T)F` is a mean-zero function of `c_T`; `P'_x(g_x∘c)` can only depend on `c_T` through `C_T`. Hence `D_x` has rank one on each fibre, and `rank(D_x)=2^{L-|T(x)|}` (one dimension per exterior coarse configuration; positivity for `β>0`), proving the exact all-`L,n` rank formula.
- Evaluating the correlation ratio between `C_T` and `u=z_1z_2` gives the closed-form contraction.

**Theorem 1.2 (closed-form contraction; `PROVED`).** *For aligned cube `x=0` let `(m,p,q)=(n,n+1,L-n-1)`; for offset cube `x=1` let `(m,p,q)=(n+1,n,L-n)` (if `q=0`, `R_x=0`). Then*
\[
D_x\preceq R_x(I-P_T),\qquad
R_x=\frac{y^p S_m(y)S_q(y)}{S_{p+q}(y)S_{m+p}(y)},\qquad
S_k(y)=1+y+\cdots+y^{k-1},
\]
*and `R_x` is independent of the exterior coarse configuration `c_{T^c}`.*

*Derivation summary.* Summing the `c_T` variables with fixed product `C_T` gives the prior weight `(1+C_Tt^m)`; the boundary likelihood gives `(1+C_Tu\,t^p)(1+ut^q)` (with `m=|T|`, `p+q=L`, `m+p=2n+1`). With `a=t^m,b=t^p,c=t^q`, the `2×2` joint law `P(C,u)∝(1+Ca)(1+Cub)(1+uc)` has determinant numerator `4b(1-a²)(1-c²)`, marginals `p_C^+p_C^-=(1-a²)(1-b²c²)/(4(1+abc)²)`, `p_u^+p_u^-=(1-c²)(1-a²b²)/(4(1+abc)²)`, and hence correlation ratio
\[
R=\frac{\det(P)^2}{p_C^+p_C^-p_u^+p_u^-}=\frac{b^2(1-a^2)(1-c^2)}{(1-b^2c^2)(1-a^2b^2)}
=y^p\frac{S_m S_q}{S_{p+q}S_{m+p}}.
\]
∎

### 1.2 Uniform bound and sharpness (`PROVED`)

Write `y=t²∈(0,1)`. Since `S_q/S_{q+p}≤1` and `b²≤t²`, `R≤t²=tanh²β`. Moreover:
- Offset/odd cube: `R≤ y^n S_{n+1}(y)/S_{2n+1}(y)`. For `n=1` this is `star(y):=y(1+y)/(1+y+y²)`. For `n≥2`, `star−y^nS_{n+1}/S_{2n+1}≥0` is equivalent (after multiplying by positive factors) to
  `(1−y²)(1−y^{2n+1})−y^{n-1}(1−y^{n+1})(1−y³) = (1−y)² S_{n-1}(y)(1+y−y^{n+1}) ≥ 0`.
- Aligned/even cube: `R≤y^{n+1}S_n/S_{2n+1}≤ y^n S_{n+1}/S_{2n+1}` since `yS_n≤S_{n+1}`.
- Finally `2/3−star(y)=(1−y)(2+y)/(3(1+y+y²))≥0`, so `star(y)≤2/3` and `R≤2/3`.

**Sharpness.** For odd cubes `n=1`, `(m,p,q)=(2,1,L-1)`; letting `L→∞` at fixed `y` gives `R→star(y)`, and letting `y→1` gives `star(y)→2/3`. Numerically exact Fraction values at `y=99/100`: `L=4,8,16,32,64` give `0.499975, 0.583284, 0.624905, 0.645649, 0.655888` (`→star(0.99)=0.663311`).

**Theorem 1.3 (uniform normalized `X_avg`; `PROVED`).** *For the 1D Ising product-block model at every `β>0`, every `L`, every `n≥1`, and every cube `x`, `D_x≤R_x(I-P_T)≤min(tanh²β,2/3)(I-P_T)`. Summing over all `2L` cube translates gives*
\[
S=\sum_xD_x\preceq \varepsilon_X A,\qquad \varepsilon_X\le \min\{\tanh^2\beta,\;2/3\}<1,
\]
*uniformly in `L,n`; i.e. the averaged exterior-information bound `(X_avg)` holds with an explicit `L,n`-uniform `p=0`-strength constant `≤2/3` (not decaying as `1/n'`, so this alone does not prove summability of `C_B`).*

---

## 2. Consequences and exact checks

### 2.1 1D Ising BL divergence / separation (consolidation)

- **All-`L` BL failure:** `F(c)=∏_yc_y` has `‖F‖=1`; on each fibre `F` is exactly aligned with the rank-one `C_T` direction, so `⟨F,D_xF⟩=R_x⟨F,(I-P_T)F⟩`. Hence
  \[
  \langle F,S_LF\rangle = R_{\rm even}(L,n)V_{\rm even}+R_{\rm odd}(L,n)V_{\rm odd},
  \]
  where `V_even,V_odd>0` are the fibre variances. Our exact Fraction computations for `L=4,6,8`, `n=1,2`, `x∈{1/2,1/3}` give exactly the report values (`checks.log` §C), e.g. `L=4,6,8` (`x=1/2,n=1`): `⟨F,SF⟩/L = 0.117996371853, 0.118297684179, 0.118301405123`, so `⟨F,SF⟩=0.471985,0.709786,0.946411` grows linearly. report proves the exact limit `q_n(t)=t^{2n}[(t−t^{2n+1})^2+(1−t^{2n+2})^2]/(1−t^{4n+2})>0`; report proves an explicit `Lc(β)>0` involution bound at `n=1`. Together with Theorem 1.3 this is an all-`L,n,β` rigorous separation of BL from `(X_avg)`.
- **2D Z2 tube exact rational certificates (`PROVED` finite exact; `TOY` geometry):** independent pure-stdlib exact orbit/forest code (`z2_tube_exact.py`) builds `S,A,W` on the coarse torus for `Lx=4,6`, `Ly=2`, `nf=2`, `m=1/2`. Exact LDL^T PSD certificates (`z2_tube_certify.py`, `z2_tube_L6.py`) prove:
  | `Lx` | `N` fine orbits | `Nc` coarse | `ε_X` PSD certificate | `‖S‖` PSD certificate | equality witnesses |
  |---:|---:|---:|---|---|---|
  | 4 | 512 | 8 | `(16/273)A−S⪰0`, nullity 4; all null vectors have `Av≠0` | `(128/273)diag(W)−S⪰0`, nullity 1 | rational vector `(1,1,−289/225×4,1,1)` |
  | 6 | 8192 | 16 | `(16/273)A−S⪰0`, nullity 8; all null vectors have `Av≠0` | `(192/273)diag(W)−S⪰0`, nullity 1 | rational vector logged (`z2_L6.log`) |
  Thus at both exact lengths `ε_X=16/273` (constant in `Lx`) and `‖S‖=Lx·32/273` (linear in `Lx`, `C_∂=‖S‖/n'=16Lx/273→∞`), an exact rational witness of `(BL)` failure at fixed `ε_X`. Sub-legal tube geometry (`Ly=2`, coarse `Ly_c=1`) - not a 4D Wilson result.
- **Gaussian separator:** exact exhaustive check of `S(a)≤A(a)/(2n+1)` for all binary Hermite occupation sets `n=1,2,3`, `L≤12` (12976 patterns, 0 violations), consistent with report's gap proof `ε_X=1/(n'+1)` all `L≥2n+4` and `‖S‖≥floor(L/(n+1))→∞`. Scalar block-average Gaussian, not a Haar/Wilson measure.
- **Boundary-rank counterexample:** by Lemma 1.1, `rank(D_x)=2^{L-|T(x)|}`; exact `rank_Q(D_x)=8` (even, `|T|=1`) and `4` (odd, `|T|=2`) at `L=4,n=1`, `x=1/2` (`checks.log` §D), matching report's exact computation and now proved for all `L,n`. Thus `rank(D_x)≤q²=4` is false (e.g. `L=4` already `8>4`; `L=6` would be `32>4`).

### 2.2 What is proved vs open for H2

| Item | Label | Evidence |
|---|---|---|
| Closed-form `R_x(L,n,t)` and rank-one fibre reduction | **PROVED** | §1.1; exact Fraction match to brute-force enumeration for 48 `(L,n,x,parity)` cases (`checks.log` §A) |
| `R_x` independent of exterior `c_{T^c}`; exact rank `2^{L-|T|}` | **PROVED** (gauge lemma + exhaustive fiber check at `L=4`) | §1.1-1.2; `checks.log` §A/§D |
| `D_x≤R_x(I−P_T)`, `R_x≤min(tanh²β,2/3)`, uniform `(X_avg)` all `L,n,β` | **PROVED** | §1.2-1.3; exact grid 3944 points, sharpness (`checks.log` §B) |
| `R≤2/3` sharp supremum (not attained) | **PROVED** | `L→∞` then `y→1` gives `star(y)→2/3` |
| 1D Ising all-`L` BL divergence `||S||→∞` | **PROVED** (report/169; independently rechecked exact values) | §2.1; `checks.log` §C |
| Uniform `(BL)` failure with uniform `(X_avg)` (`ε_X≤2/3`) in 1D Ising | **PROVED** | Theorem 1.3 + §2.1 |
| Full uniform-in-`L` H2 constants `C_A,C_B` bounded for 1D Ising | **OPEN** (finite `M=8` exact values and magnetization lower bounds are `NUMERICAL`/quoted report/172; `HT*` conditional) | not proved here; honest border of the separation |
| 2D Z2 tube exact `ε_X=16/273`, `||S||=Lx·32/273` at `Lx=4,6`, `m=1/2` | **PROVED** (exact finite rational certificates; `TOY` geometry) | `z2_cert.log`, `z2_L6.log` |
| 2D Z2 tube all-`Lx` analytic independence/linearity | **OPEN** (exact at two lengths; float data earlier working reports up to `Lx=10`) | not claimed |
| Actual 4D SU(2) Wilson `(BL)`, `p=1 (X_avg)`, `(F),(BP_f),(D)`, `(H2)_diag` | **OPEN** | unchanged; no top-tier/a candidate result actual-Wilson theorem |

---

## 3. External adaptation / credit (cite-only; arithmetic independently verified here)

- **Yi Yu, Zenodo 25530047** (created 2026-12-22; *Certified bounds on the plaquette of 4D SU(3) lattice YM at β=6*; no licence listed → cite only, no files copied; AI-assisted, no peer review/Lean): used only as a **format model** for exact rational certificate + independent checker packaging. We verified all our arithmetic independently with pure-stdlib `Fraction`; we did not use Yi Yu's bounds as a 4D Wilson input.
- **rStation** papers (<https://rstation.ai/problems/yang_mills/papers>; AI-generated, no explicit licence; cite URLs only): cited as a comparator for exact rational certificate style (e.g. their `verify.py`/rational certificate claims); not used for any estimate here.
- Internal credits: report (exact no-bypass, 1D Ising all-`L` formula, boundary rank), report (all-`L` involution BL bound, exact Gaussian separator, Z2 tube extension), report (2D Z2 tube orbit/forest setup), report/H2_ISING_THEOREM (exact `H2` operator/Schur criterion), report (synthesis and OPEN status of uniform H2). Credit an external public claim Oct package, Alpöge-Sussman, Shoal issues #8/#11, KITP, Clay only as background statement-fidelity sources per report README; no unlicensed material copied.

---

## 4. Files and reproducibility (run from `the working archive`)

```sh
python3 run_checks.py > checks.log 2>&1       # 69 PASS / 0 FAIL (exact Fraction checks A-E)
python3 z2_tube_certify.py > z2_cert.log 2>&1 # Lx=4 exact tube certificate
python3 z2_tube_L6.py > z2_L6.log 2>&1        # Lx=6 exact tube certificate (~10 s)
python3 closed_form_R.py                      # closed-form R vs float enumeration (sanity)
python3 bound_R_check.py                      # monotonicity/sup 2/3 scan
```

- `REPORT.md` - this report.
- `run_checks.py`, `checks.log` - 69 PASS / 0 FAIL pure-stdlib exact checks (closed-form vs brute force, fiber independence, bound/sharpness, exact `<F,SF>/L`, exact rank, Gaussian gap inequality).
- `z2_tube_exact.py`, `z2_tube_certify.py`, `z2_cert.log` - exact rational 2D Z2 tube (`Lx=4`) construction and PSD/nullspace certificate.
- `z2_tube_L6.py`, `z2_L6.log` - exact rational tube certificate at `Lx=6`.
- Exploratory/verification helpers: `explore_exact.py`, `single_cube_ratio.py`, `odd_cube_ratio.py`, `general_cube_ratio.py`, `closed_form_R.py`, `check_R_formula.py`, `bound_R_check.py`, `check_star_bound.py`, `debug_z2.py`, `debug.log`.

**Blockers / OPEN:** full uniform-in-`L` H2 constants for 1D Ising; all-`Lx` analytic proof for the 2D Z2 tube; actual 4D SU(2) Wilson `(BL)`/`p=1 (X_avg)`/`(H2)_diag` at any `β_W>0`; weak-coupling/tuning uniformity. No actual-Wilson theorem or counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
