# earlier report - Exact finite testbeds for C16-L3: bounded-density barrier, exact 2-bit constant, finite-group gauge check, and smoothed parity counterexample

**Slot:** earlier report (Computation/Certification 3, E3) · **Campaign:** C16 UV-wing `(GC*)/(CD-poly-W)` · **Date:** 2026-12-24
**Reproducibility:** `checks.py` → `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic; **68 PASS / 0 FAIL**, exit 0).
**Labels:** `PROVED` (exact finite-family theorem/proof and exact rational PSD certificates), `COUNTEREXAMPLE` (abstract boundary/smooth families, not Wilson), `OPEN` (actual 4D SU(2) Wilson).

## Integrator card

- **Exact claims/labels.**
  1. `PROVED` (finite 2-bit family, complete proof §1 + exact PSD certificates): for the parity-tilted product measure `μ_ε` on `{±1}²` with `dμ_ε/dν = 1+εx₁x₂` (`ν` uniform, `0<ε<1`), singleton blocks, the exact resampling-Poincaré constant is `λ₁(μ_ε)=1−ε`. The bounded-density theorem of earlier report gives `a/b=(1−ε)/(1+ε)`, hence `λ₁/(a/b)=1+ε>1`: the bound `a/b` is valid but **not sharp** on this extremal parity family.
  2. `PROVED` (exact finite certificates §2): bounded-density barrier `Q_n − (a/b)C ⪰ 0` verified with exact rational PSD certificates on: 4-bit parity tilt with singleton blocks and with 4-cycle pair blocks (`m=2`), 3-bit general non-symmetric tilt for `ε=±1/2` (`a/b=1/23`), and product reference.
  3. `PROVED` (exact finite-group testbed §3): finite-group `Z₂` gauge model on a `2×2` periodic lattice with plaquette weight `∏_p(1+t s_p)`, `t=1/2`: exact `a/b=1/81` (enumerated), and the 7-dimensional gauge-invariant sector satisfies the exact PSD bound at `λ=1/81`.
  4. `PROVED` algebra + numerical table (§3.3): finite-volume/UV bounded-density constant `a/b=((1−t)/(1+t))^{L²}` decays exponentially in torus area `L²`; it is not uniform on any UV/continuum limit.
  5. `COUNTEREXAMPLE` (abstract smooth family, exact moments §4): for `X=Y+Z`, `Y` uniform on even-parity `{±1}³`, `Z~N(0,ε²I₃)`, exact `Cov(X)=(1+ε²)I₃` (condition number 1), `E[(X₁−X₂X₃)²]=3ε²+ε⁴`, so `λ₁≤(3ε²+ε⁴)/(1+ε²)→0`; exact values `13/20, 301/10100, 30001/100010000` at `ε=1/2,1/10,1/100`.
  6. `OPEN`: actual 4D SU(2) Wilson `(GC*₁)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`. No theorem here is a Wilson theorem/counterexample.
- **Scope:** finite product probability spaces of `2-4` bits plus `2×2` finite-group `Z₂` edge-spin testbed and abstract `R³` smooth family. No claim about 4D SU(2) lattice gauge measure, reflection positivity, or Clay problem.
- **Constants:** `λ₁=1−ε` (2-bit parity family); `a/b=(1−ε)/(1+ε)`; `1/81` (`Z₂ 2×2, t=1/2`); `1/23` (3-bit mixed tilt); `((1−t)/(1+t))^{L²}` decay; smooth ratios `13/20`, `301/10100`, `30001/100010000`.
- **Files:** `the working archive report/CLAIM.md`, `checks.py`, `checks.log`, `REPORT.md`.
- **One-line public summary:** Exact finite testbeds verify the bounded-density all-chaos resampling-Poincaré barrier, sharpen its non-sharpness on a 2-bit parity tilt (`λ₁=1−ε` vs `a/b`), test a finite-group `Z₂` gauge sector, and certify the smooth non-Gaussian covariance counterexample - all model-scale, actual Wilson still open.
- **Opening exploited:** earlier report Gaussian all-chaos barrier; earlier report bounded-density barrier `λ_n≥a/b` + parity boundary; earlier report smooth parity+Gaussian counterexample.
- **Ledger item moved:** **C16-L3** - bounded-density/resampling Poincaré barriers and smooth non-Gaussian/covariance counterexamples: finite-testbed core certified (exact `λ` and sharp-constant status); actual-Wilson component remains `OPEN`.

## 1. Exact 2-bit parity-tilt theorem (`PROVED`)

Let `Ω={±1}²`, `ν` uniform, `μ_ε(x)=ν(x)(1+εx₁x₂)` for `0<ε<1` (mean of `x₁x₂` under `ν` is 0, so `μ_ε` is normalized). Raw density `ρ=1+εx₁x₂` satisfies `a=1−ε`, `b=1+ε`. For singleton blocks `V₁={1}, V₂={2}`, `E₁(f)=Σ_{i=1,2} E_μ Var_μ(f|x_{-i})`.

Take the mean-`ν`-zero basis `(x₁,x₂,p)` with `p=x₁x₂`. Under `μ_ε`, given `x₂`, `E_μ[x₁|x₂]=εx₂` and `Var_μ(x₁|x₂)=1−ε²`; likewise `Var_μ(p|x₂)=1−ε²`. Expanding `f=a x₁+b x₂+c p` gives
`E_μ Var_μ(f|x₂)=(a²+c²)(1−ε²)`, `E_μ Var_μ(f|x₁)=(b²+c²)(1−ε²)`, hence in basis `(x₁,x₂,p)`
```
Q = (1−ε²)·diag(1, 1, 2),
C = [[1, ε, 0], [ε, 1, 0], [0, 0, 1−ε²]].
```
In coordinates `u=(a+b)/√2`, `v=(a−b)/√2`, `c`, the generalized Rayleigh quotient is `(1−ε²)(u²+v²+2c²) / ((1+ε)u²+(1−ε)v²+(1−ε²)c²)`, whose exact infimum is `1−ε` (attained at `u≠0,v=c=0`, i.e. `f=x₁+x₂`). Thus `λ₁(μ_ε)=1−ε`; the witness `f=x₁+x₂` has `Var_μ(f)=2+2ε`, `E₁(f)=2(1−ε²)`, ratio `1−ε`. Since `a/b=(1−ε)/(1+ε)`, `λ₁/(a/b)=1+ε>1` for every `ε∈(0,1)`: the earlier report constant is valid but not sharp on this family (it is approached only as `ε→0`).

`checks.py` §S1 certifies the matrices `Q`, `C`, the PSD inequality `Q−(1−ε)C⪰0`, and the exact witness for `ε=1/10,1/2,3/4,9/10`.

## 2. Exact finite-box all-chaos certificates (`PROVED`, exact arithmetic)

On `{±1}^N` with positive rational density `ρ`, for blocks `{V_x}` with each site in `m` blocks, `E_n^μ(f)=m^{-1}Σ_x E_μ Var_μ(f|F_{V_x^c})`. In the character basis `{χ_A:∅≠A⊆[N]}`, `C` is the `μ`-covariance and `Q` the quadratic form of `E_n^μ`; `Q−cC⪰0` iff `λ_n(μ)≥c` (constants drop out of both forms and every nonconstant `f` is nonconstant modulo constants in this basis). `checks.py` §S2 verifies by exact congruent elimination:
- `N=4`, parity tilt `ρ=1+½x₁x₂x₃x₄` (`a/b=1/3`): `Q−⅓C⪰0` for singleton blocks (`m=1`, dim 15) and for the four 2-site cycle blocks `{01,12,23,30}` (`m=2`, dim 15).
- `N=3`, general non-symmetric tilt `ρ=1+εx₁+(ε/3)x₁x₂+(ε/2)x₂x₃` for `ε=±1/2`: exact `a=1/12,b=23/12,a/b=1/23`, `Q−(1/23)C⪰0` (dim 7) for both signs.
- `N=3` product reference: `Q−C⪰0` with singleton witness `x₁` ratio exactly `1`.

These are independent exact checks of the earlier report theorem on finite boxes, including multi-site blocks; none is a Wilson computation.

## 3. Finite-group `Z₂` gauge testbed and UV decay (`PROVED` finite; toy-to-Wilson flag)

### 3.1 `2×2` periodic `Z₂` gauge model
Eight edge spins `x_e∈{±1}` on the `2×2` torus; four plaquettes `s_p=∏_{e∈∂p}x_e`. Give `μ` unnormalized weight `r(x)=∏_p(1+t s_p)` with `t=1/2` (positive rational, bounded-density tilt of the uniform edge product). Exhaustive enumeration of all `2⁸=256` edge configurations in `checks.py` §S3 gives `min r=1/16`, `max r=81/16`, so exact density ratio `a/b=1/81`; all 256 states satisfy `∏_p s_p=1`, with 8 admissible plaquette configurations observed.

The gauge-invariant functions are spanned by characters of the three independent plaquette spins `s₀,s₁,s₂` (`s₃=s₀s₁s₂`): seven nonconstant basis functions. On this 7-dimensional sector, exact enumeration of singleton edge blocks gives `Q_g−(1/81)C_g⪰0` (`C_g` positive definite), with exact diagonal character ratios `68/21` (four characters), `68/25` (two), and `136/25` (one), all `≫1/81`; this certifies the bounded-density bound inside a finite-group gauge-invariant sector, not merely on arbitrary functions.

### 3.2 No sharpness claim
The exact `1/81` lower bound is a theorem-level finite-model bound only; §1 already shows `a/b` is not sharp on the parity family. No assertion that `a/b` is the optimal bounded-density constant is made.

### 3.3 Finite-volume/UV decay and toy-to-Wilson overclaim flag
For the same `Z₂` torus of side `L` (`P=L²` plaquettes) the density-ratio constant is exactly `a/b=((1−t)/(1+t))^{L²}` (for `L=2,t=1/2` this is `(1/3)^4=1/81`, matching enumeration). It decays exponentially in `L²`; e.g. at `t=1/2`: `L=2:1.235e−2`, `L=4:2.323e−8`, `L=6:6.662e−18`, `L=8:2.912e−31`; at `t=3/4`: `L=2:4.165e−4`, `L=4:3.009e−14`, `L=6:3.771e−31`, `L=8:8.198e−55`. Along the UV wing (`β_k=k+2≥14`, `t=tanh β_k>1−10⁻¹⁶`) and growing `L_k`, `a/b` is fantastically small (already `<10⁻¹⁴` at `L=2`). **Overclaim flag:** the bounded-density barrier does not yield any uniform actual-Wilson `(CD-poly-W)`/`(SVG-W)` lower bound; any claim treating `a/b` as volume-uniform is false. Likewise the `Z₂` gauge testbed is a toy model, not 4D SU(2) Wilson.

## 4. Smoothed parity counterexample exact certification (`COUNTEREXAMPLE`, abstract)

Let `Y` be uniform on the four even-parity sign vectors `E={(1,1,1),(1,−1,−1),(−1,1,−1),(−1,−1,1)}`, and `Z~N(0,ε²I₃)` independent, `X=Y+Z`. Exact enumeration/expansion in `checks.py` §S5 verifies:
- `E Y_i=0`, `E Y_i²=1`, `E Y_iY_j=0` (`i≠j`), and `Y₁=Y₂Y₃` on all four states;
- `E X=0`, `Cov(X)=E XX^T=(1+ε²)I₃` (condition number 1);
- with `X₁−X₂X₃=Z₁−Y₂Z₃−Y₃Z₂−Z₂Z₃`, all cross moments vanish and `E[(X₁−X₂X₃)²]=ε²+ε²+ε²+ε⁴=3ε²+ε⁴`;
- by the conditional-variance identity `λ₁≤(3ε²+ε⁴)/(1+ε²)`, exact values `13/20` (`ε=1/2`), `301/10100` (`ε=1/10`), `30001/100010000` (`ε=1/100`), all `<1` and tending to `0`.

This is a full-support smooth non-Gaussian family with isotropic covariance and condition number 1, but it is **not** a gauge theory and its density relative to any fixed product/Gaussian reference has `a=0` (Gaussian tails decay faster than the reference), so it does not contradict earlier report. **Overclaim flag:** do not present this as a 4D SU(2) Wilson counterexample or as violating the bounded-density barrier; it only shows covariance/smoothness alone cannot imply a resampling-Poincaré barrier.

## 5. Ledger status change and remaining `OPEN` items

- **C16-L3:** finite-testbed core `PROVED`/certified: exact 2-bit `λ₁=1−ε` (and `a/b` non-sharpness), exact finite-box PSD checks for bounded-density all-chaos barrier, finite-group `Z₂` gauge-invariant check, exact smooth counterexample moments and exact finite-volume decay formula. Proposed ledger status: finite-model part **CERTIFIED** (`PROVED` finite + `COUNTEREXAMPLE` abstract); actual-Wilson part `OPEN`.
- **Remaining OPEN:** (i) actual 4D SU(2) Wilson `(GC*₁)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`; (ii) optimal dimension-uniform bounded-density constant (our `N=2` result rules out `a/b` sharpness but does not give the optimal general constant); (iii) gauge-invariant bounded-density testbeds beyond `2×2 Z₂` and any connection to actual Wilson UV-wing density ratios; (iv) non-Gaussian barriers beyond bounded density relative to product/bounded-spectrum Gaussian references.

## 6. Files and reproducibility

- `the working archive report/CLAIM.md` - claimed lane, method, close criterion.
- `the working archive report/checks.py` - pure stdlib exact checks (`68 PASS / 0 FAIL`), sections S0-S5.
- `the working archive report/checks.log` - captured output.
- `the working archive report/REPORT.md` - this report.
Run: `cd the working archive report && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`).
Public submission via `the release process/submit_public.py --wave report --slot earlier report --title ... --summary ... --theme principal --src the working archive report/REPORT.md --dest research/...`; integrator owns review/commit/push.

**Exact labels.** 2-bit `λ₁=1−ε` theorem/proof and exact PSD/witness certificates: `PROVED`. Finite-box and finite-group PSD certificates and decay formula: `PROVED` (exact finite computation). Smooth parity+Gaussian family and boundary counterexamples: `COUNTEREXAMPLE` (abstract models only). Actual 4D SU(2) Wilson `(GC*₁)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`, mass gap, existence, Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
