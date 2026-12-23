# Certified period-orbit coboundary theorem, non-centered periodic counterexamples, and local SU(2) plaquette cascade audits

**Role:** Campaign C16, Computation/Certification 3 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`; `w38_263_checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic + rational interval arithmetic + float finite-N tableau); `checks.log` (**SUMMARY PASS=46 FAIL=0**); `table_local_periodic.csv`.
**Labels (strict):** `PROVED` = exact algebra/analysis in the explicitly stated model class; `PROVED-CONDITIONAL` = conditional on named hypotheses; `NUMERICAL` = finite float certificate only; `COUNTEREXAMPLE` = explicit model-class construction, never actual 4D Wilson; `ERRATUM` = scope/bookkeeping correction to inherited text; `OPEN` = actual 4D SU(2) Wilson targets.

---

## 0. Bottom line

1. **New theorem (`PROVED`, finite-dimensional/affine model class): the invariant coefficient for a non-centered periodic tail is the period-orbit average, not the centered period mean.** Let `δ_{k+1}=F_k(δ_k)+G_k` be a `p`-periodic affine contraction system (not necessarily `G_k=0`), with unique periodic orbit `δ_k^*`, and let `c_k(δ)` be periodic Lipschitz functionals with `c_k(0)` the “centered” step values. The exact bounded moving-coboundary coefficient is
   \[
   B_{\rm orb}:=\frac1p\sum_{k=0}^{p-1}c_k(\delta_k^*).
   \tag{0.1}
   \]
   I construct an explicit bounded `p`-periodic quadratic coboundary `a_k` solving `a_{k+1}(F_k(δ)+G_k)-a_k(δ)=c_k(δ)-B_orb`, prove uniqueness of `B` among bounded moving coboundaries, and derive the CFN reduction `v_k=u_k+a_k(δ_k)/u_k`, `v_{k+1}=v_k-A_L-B_orb/v_k+O(v^{-2}\log^M v)`. Thus containment/pinning for periodic non-centered tails is classified by `B_orb` versus `B_L`, not by `c_k(0)` or by the mean of single-step `B_eff(k)`. `PROVED` (for exact periodic affine tail) / `PROVED-CONDITIONAL` (with `O(1/u)` generation `Ψ_k`, same remainder hypotheses as a prior report).

2. **Scope erratum to a prior report’s “period mean” sentence (`ERRATUM`).** A prior report line 19 says “for periodic `c_k` it equals the period mean”. Its hypothesis `(M2)` imposes `F_k(0)=0`, so the period orbit is `0` and the period mean of `c_k(0)` is then correct. Without `F_k(0)=0` (equivalently nonzero periodic source `G_k` or step-dependent `L_k,G_k`), the correct invariant is `B_orb` of (0.1). The old statement must be read with that hypothesis or corrected to `B_orb`.

3. **Exact counterexamples (`COUNTEREXAMPLE`, abstract class): identical centered data, opposite tuning directions.** Take `p=2`, `F_0=F_1=1/2`, `G_0=1/2,G_1=0`, so `δ^*=(1/3,2/3)`, and `c_k(δ)=b±δ` for both parities. Both systems have identical `c_k(0)=b` at every step (hence identical centered `B_eff(k)=b` and identical `F_k,G_k`), but true coefficients are `B_orb=b±1/2`. Setting `b=B_L` gives `B_orb=B_L+1/2` (`M+`, supercritical log excess/exit) versus `B_orb=B_L-1/2` (`M-`, harmless). Exact quadratic coboundaries `a_k(δ)=A_k∓2δ` verified identically; finite-`N` exact-shooting confirms the `B_orb` subtraction is bounded while the centered-`B_L` subtraction drifts by `±(1/2A_L)\log4`. A second exact model has centered mean `3/20`, single-step `B_eff` mean `23/20`, and orbit mean `29/60` - all three distinct.

4. **Exact local SU(2) Wilson plaquette instantiation (`PROVED` finite local model / `COUNTEREXAMPLE` to centered inference).** In the coherent multiplicative single-plaquette model (reproduced from a prior report: `c(τ)=6725/18432-(205/384)τ+(1/8)τ^2`), periodic 2-step contractions `τ_{k+1}=λ_kτ_k+g_k` give exact rational orbit averages `95/6144 < B_L(3)`, `1493/18432` between `B_L(3)` and `B_L(13)`, and `35621/18432 > B_L(13)`, even though the centered pure value `c(0)=6725/18432≈0.36485>B_L(13)` at every step. For `g=(-1,2)`, the single-step `B_eff(k)` mean is `1.081…>B_L(13)` while the true orbit mean `1493/18432≈0.0810<B_L(13)` - an opposite-side straddle. Exact quadratic coboundaries verified for all `τ`. This is a four-link gauge-fixed one-plaquette model, not 4D Balaban covariance.

5. **Certified arithmetic audit (`PROVED`/`NUMERICAL`).** `w38_263_checks.py`: **46 PASS / 0 FAIL**. Independent exact rational enclosures: `B_L(3)∈[0.06391056080805477, 0.06391056080805477]` (width `5.38×10^{-37}`), `B_L(13)∈[0.14921310599789669, 0.14921310599789669]` (width `1.65×10^{-46}`), matching a prior report brackets. Re-executed a prior report `local_cascade_testbed.py`: **10 PASS / 0 FAIL** (22.1 s); all quoted rational local coefficients, rank-one `Q` block, a prior report cascade values `121/2048`, `14027/153600`, and a prior report cascade values `4075/451584`, `16537/36864`, `4465/2304` reconcile exactly. The `O4c` combinatorics `23` pairings / `463=4+27+9+48+375` monomials / `K_exp≤(31/2)A_0^3Γ_0^2` are independently verified.

6. **New bookkeeping erratum in the `(O4c)` torus split (`ERRATUM`, no status change).** prior reports bound the good-ball torus contribution by `ℓ^{24}e^{-κ_0ℓ}` counting only six fluctuation legs. But `c_2^{(N)}=Σ_{x∈T} x_μx_ν∂_0∂_x…` also sums over the background displacement `x` inside the `ℓ/4` ball: `O(ℓ^4)` positions weighted by `|x|^2=O(ℓ^2)`, giving polynomial factor `ℓ^{30}=ℓ^{24+4+2}`, not `ℓ^{24}`. The exponential remainder and `κ_V>0` conclusion are unchanged (polynomial absorbed into the prefactor), but explicit “`ℓ^{24}`” constants must be corrected.

7. **Actual 4D SU(2) Wilson status: `OPEN`; no breakthrough/Clay claim.** `(O4c)/(LOC2*)`, complex-`B` holomorphy from literal print, `(SI+)`, actual tail contraction, `c_2^∞=B_L`, `B_eff≤B_L`, history independence, Smith `E`, `(I1)/(I2)`, and mass gap remain `OPEN` for the actual Balaban/Smith block map. The theorem and computations here are finite-dimensional/model-class exact results and local gauge-fixed testbeds only.

---

## 1. Why the the prior campaign periodic-mean rule is incomplete

A prior report’s moving-coboundary theorem assumes `(M2)`: `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, and `Ψ_k=O(1/u_k)`. Under `F_k(0)=0`, a periodic coefficient family `c_k` has zero periodic orbit, so evaluating `a_{k+1}(F_kδ)-a_k(δ)=c_k(δ)-B` at `δ=0` and summing over a period gives `B=(1/p)Σ c_k(0)`: the period mean. That statement is correct under `F_k(0)=0`.

However, prior reports and the exact RG tail maps allow step-dependent generation `G_k` and step-dependent linear maps `L_k`:
\[
R_{k+1}=F_k(R_k)+G_k+\Psi_k(R_k),\qquad F_k(x)=M_kx+g_k,\quad
\tilde F_k(0)=g_k\ne0,\quad \tilde F_{k+p}=\tilde F_k.
\]
Then the attracting set is a genuine `p`-periodic orbit `R_k^*`, not a common fixed point, and centering `δ=R-R_*` at one reference gives `δ_{k+1}=\tilde F_k(δ_k)+(\tilde F_k(R_*)-R_*)`, where the forcing is `O(1)`, not `Ψ_k=O(1/u)`. A prior report’s theorem does not apply after a naive time-independent shift. The correct extension is the period-orbit formula below.

---

## 2. Theorem 1 (`PROVED`): periodic non-centered moving-CFN

**Setting.** Let `E` be finite-dimensional real/complex with norm `|\cdot|` (or a Banach space), `p≥1`. For `k∈Z/pZ`, let
\[
F_k(x)=M_kx+g_k,\qquad \|M_k\|\le\rho<1,
\]
and let `B_r={|x|≤r}` be forward invariant: `|M_kx+g_k|≤r` for `x∈B_r` (e.g. `r≥sup_k|g_k|/(1-\rho)`). Let `c_k:B_r→R` be Lipschitz with constant `L_c` (in particular any quadratic). Write `Φ_{k,n}` for the `n`-step forward map from step `k`.

**Lemma 2.1 (periodic orbit).** The affine composition `Φ_{k,p}(x)=P_kx+h_k` has `\|P_k\|≤ρ^p<1`, hence a unique fixed point `δ_k^*∈B_r`; the points `δ_k^*` satisfy `δ_{k+1}^*=F_k(δ_k^*)` and form the unique `p`-periodic orbit. For every `x∈B_r`, `|Φ_{k,n}(x)-δ_{k+n}^*|≤ρ^n r`.

**Theorem 1.** Define
\[
B_{\rm orb}:=\frac1p\sum_{k=0}^{p-1} c_k(\delta_k^*).
\tag{2.1}
\]
Then there is a bounded `p`-periodic quadratic/coboundary function `a_k:B_r→R` such that for all `x∈B_r` and all `k`,
\[
a_{k+1}\big(F_k(x)\big)-a_k(x)=c_k(x)-B_{\rm orb}.
\tag{2.2}
\]
Moreover:
- **(Boundedness and Lipschitz.)** `max_k|a_k(x)|≤C_a`, `Lip(a_k)≤L_c/(1-\rho)`, with explicit `C_a=||q||_\infty+L_c r/(1-\rho)`, where `q_k` is the periodic solution of `q_{k+1}-q_k=c_k(\delta_k^*)-B_orb` (exists because the sum over a period vanishes).
- **(Uniqueness.)** If bounded `a_k` and `B'` satisfy `a_{k+1}(F_k(x))-a_k(x)=c_k(x)-B'` for all `x∈B_r`, evaluate at `x=δ_k^*`, sum over `k=0,…,p-1`: the left side telescopes to `0`, so `B'=B_orb`.
- **(Shooting reduction.)** If `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)` with `sup_{B_r}|Ψ_k|≤C_ψ/u_k` and `u_{k+1}=u_k-A_L-c_k(δ_k)/u_k+r_k^{(N)}`, then `v_k:=u_k+a_k(δ_k)/u_k` satisfies
  \[
  v_{k+1}=v_k-A_L-\frac{B_{\rm orb}}{v_k}+e_k,\qquad
  |e_k|\le C_e v_k^{-2}(1+\log v_k)^{M},
  \tag{2.3}
  \]
  for a constant from the same algebra as a prior report Theorem 1 (only boundedness/Lipschitz of `a_k` and the `O(1/u)` generation are used). Consequently the CFN containment/pinning frontier is governed by `B_orb≤B_L` (upper), `B_orb=B_L` (two-sided), `B_orb>B_L` (exit): `(SI)`-style centered values do not enter once the non-centered periodic orbit is present.

**Proof.** By Lemma 2.1 the sum defining `B_orb` exists and
\[
\sum_{k=0}^{p-1}\big(c_k(\delta_k^*)-B_{\rm orb}\big)=0.
\]
Choose `p`-periodic `q_k` with `q_{k+1}-q_k=c_k(\delta_k^*)-B_orb` (indices mod `p`; start `q_0=0`, integrate and close because of the zero sum). For `k∈{0,…,p-1}` define
\[
a_k(x):=-q_k-\sum_{n=0}^{\infty}\Big[c_{k+n}\big(\Phi_{k,n}(x)\big)-c_{k+n}(\delta_{k+n}^*)\Big].
\tag{2.4}
\]
The summand is bounded by `L_c ρ^n r`, so the series converges absolutely and defines a Lipschitz function with `Lip(a_k)≤L_c/(1-\rho)`; also `|a_k(x)|≤|q_k|+L_c r/(1-\rho)`. For `y=F_k(x)` and `δ'=F_k(δ)`,
\[
a_{k+1}(F_kx)-a_k(x)
=-(q_{k+1}-q_k)-\sum_{n=1}^{\infty}[c_{k+n}(\Phi_{k,n}x)-c_{k+n}(\delta_{k+n}^*)]
+\sum_{n=0}^{\infty}[c_{k+n}(\Phi_{k,n}x)-c_{k+n}(\delta_{k+n}^*)]
\]
because `Φ_{k+1,n-1}(F_kx)=Φ_{k,n}(x)`. The two sums differ only by the `n=0` term `c_k(x)-c_k(δ_k^*)`, giving
\[
a_{k+1}(F_kx)-a_k(x)=-(c_k(\delta_k^*)-B_{\rm orb})+c_k(x)-c_k(\delta_k^*)=c_k(x)-B_{\rm orb}.
\]
This proves (2.2); uniqueness and shooting reduction follow exactly as stated (subtract the coboundary in `v_{k+1}=u_{k+1}+a_{k+1}(δ_{k+1})/u_{k+1}` and expand `1/u_{k+1}=1/u_k+O(u_k^{-2})`, using `Lip(a)Ψ_k=O(1/u)`). ∎

For affine `F_k` and quadratic `c_k`, `a_k` is quadratic and (2.2) is a finite linear system; `w38_263_checks.py` solves it in exact `Fraction` arithmetic for `p=2,3` and verifies the polynomial identity coefficient-by-coefficient.

---

## 3. Exact counterexamples (`COUNTEREXAMPLE`)

### 3.1 Identical centered data, opposite tuning directions

Take `p=2`, `F_0=F_1:x↦x/2` (so `λ=1/2`), `G_0=1/2,G_1=0`. Then `δ_1=δ_0/2+1/2`, `δ_0=δ_1/2`, giving `δ_0^*=1/3`, `δ_1^*=2/3`. Let
\[
c_k^\pm(δ)=b\pm δ\qquad(k=0,1),
\]
with arbitrary `b` (for the tuning comparison set `b=B_L`). At centered tails `c_k^\pm(0)=b` for every `k`; hence any rule using only centered `B_eff(k)=b` predicts identical containment for both. But Theorem 1 gives
\[
B_{\rm orb}^\pm=b\pm\frac{1}{2}\left(\frac13+\frac23\right)=b\pm\frac12.
\]
The exact periodic coboundaries are
\[
a_0^+(δ)=0-2δ,\quad a_1^+(δ)=\tfrac12-2δ,
\qquad
a_0^-(δ)=0+2δ,\quad a_1^-(δ)=-\tfrac12+2δ,
\]
for which the script checks `a_{k+1}^\pm(F_kδ)-a_k^\pm(δ)=c_k^\pm(δ)-B_orb^\pm` identically in `δ` (exact `Fraction` polynomial comparison). With `b=B_L`:
- `M+`: `B_orb=B_L+1/2>B_L` → logarithmic excess `(1/(2A_L))\log N` and tube exit for all large depth.
- `M-`: `B_orb=B_L-1/2<B_L` → no log excess, harmless downward shift.

Finite-`N` backward exact shooting (`L=3`, `h=10`, `N=200,800,3200,12800`) confirms the asymptotic slope: `e_N`: central slope is removed only after subtracting `B_orb`, giving `D_N=e_N-(B_orb/A_L)\log N` with drifts `<0.02` over the last fourfold, while subtracting centered `B_L` gives drift `±1.69` matching `±(1/(2A_L))\log4≈±1.698`. `NUMERICAL` finite-`N`; the asymptotic statement is `PROVED` by (2.3).

### 3.2 Three distinct periodic notions

`F=(1/2,1/2)`, `G=(1,0)` gives `δ^*=(2/3,4/3)`. Take `c_0(δ)=1/5+δ`, `c_1(δ)=1/10`. Then:
- centered mean `(c_0(0)+c_1(0))/2=3/20`;
- single-step `B_eff(k)` mean `(c_0(g_0/(1-λ_0))+c_1(g_1/(1-λ_1)))/2=23/20` (single-step fixed points are `2` and `0`);
- true orbit mean `(c_0(2/3)+c_1(4/3))/2=29/60`.

All three differ; only `29/60` satisfies the exact coboundary (verified). Similarly a period-3 quadratic example `λ=(1/2,1/3,1/2)`, `g=(1/5,-1/4,1/2)` with three different quadratic `c_k` has exact coboundary at `B_orb=5952923/30492000≈0.195229` while centered mean is `22/315≈0.069841`.

---

## 4. Local SU(2) Wilson plaquette period-2 tail cascades

The coherent multiplicative one-plaquette model of a prior report (`U_k=U_Ae^{iB}`, gauge-fixing mass `m^2=1`, exact rational jets) has
\[
c(\tau)=c_2^{\rm pure}+L\tau+Q\tau^2,\qquad
c_2^{\rm pure}=\frac{6725}{18432},\quad L=-\frac{205}{384},\quad Q=\frac18.
\]
(Reproduced by running `local_cascade_testbed.py`: 10 PASS/0 FAIL; our independent script also checks the additive convention `1507/6144,-167/384` and the difference `551/4608,-19/192`.) Let the tail obey the period-2 affine contraction `τ_{k+1}=τ_k/2+g_k`; its orbit is `τ_0^*=(2/3)g_0+(4/3)g_1`, `τ_1^*=τ_0^*/2+g_0`. Concretely:

| `(g_0,g_1)` | `(τ_0^*,τ_1^*)` | `B_orb=½(c(τ_0^*)+c(τ_1^*))` | single-step `B_eff` mean | centered `c(0)` |
|---|---|---:|---:|---:|
| `(-1,5/2)` | `(8/3,1/3)` | `95/6144=0.01546` (`<B_L(3)`) | `1.37657` | `6725/18432=0.36485` |
| `(-1,2)` | `(2,0)` | `1493/18432=0.08100` (`B_L(3)<·<B_L(13)`) | `1.08100` (`>B_L(13)`) | `6725/18432=0.36485` |
| `(-1,-1)` | `(-2,-2)` | `35621/18432=1.93256` (`>B_L(13)`) | `1.93256` | `6725/18432=0.36485` |

All listed orbit points lie in the ball and exact quadratic coboundaries were solved/verified for all three cases (`table_local_periodic.csv`). Every centered value `c(0)=0.36485` exceeds both `B_L(3)` and `B_L(13)`, yet the true periodic-tail coefficient can be below `B_L(3)`, between the thresholds, or above `B_L(13)`; and in row 2 the single-step mean and true orbit mean lie on opposite sides of `B_L(13)`. This is a finite local gauge-fixed plaquette model with artificial periodic tails, **not** Balaban’s 4D block covariance and not a 4D `B_eff` value.

---

## 5. Reproduction and audit of inherited constants

`w38_263_checks.py` is deterministic pure stdlib and reads no external files (46 PASS/0 FAIL). Exact rational enclosures were built from Machin’s alternating formula for `π` (interval width `5.32×10^{-51}`) and `log 13=2 atanh(5/21)+6 atanh(1/3)`, `log 3=2 atanh(1/2)` with positive-series tail bounds. Results:

- `B_L(3)=c_*log3` in `[0.06391056080805477,0.06391056080805477]` (width `5.38×10^{-37}`), reproducing a prior report’s 12-digit bracket; `B_L(13)` in `[0.14921310599789669,0.14921310599789669]` (width `1.65×10^{-46}`), reproducing a prior report’s 16-digit bracket; `A_L(3)=0.40814655732352528…`.
- `c_*` identity `(11/3)^2·(51/121)=17/3` verified; `c_G=11/(3π²)` bracket consistent.
- Additive vs multiplicative local plaquette: `c_2^{pure}` difference `551/4608`, `L(S_W)` difference `-19/192`; both `c(0)` exceed `B_L(13)`.
- a prior report additive cascade `c(1/2)=121/2048<B_L(3)` and `c(2/5)=14027/153600∈(B_L(3),B_L(13))` verified.
- a prior report 3-tail basis `{S_W,S_W^2,O_G}`: rank-one block `Q_{13}^2=Q_{11}Q_{33}` (`(19/128)^2=(1/8)(361/2048)`), cascade values `4075/451584`, `16537/36864`, `4465/2304` verified; direct run of a prior report `local_cascade_testbed.py` gave 10 PASS/0 FAIL and reproduced all table entries.
- `(O4c)` combinatorics: Wick pairings `1,3,1,3,15` total `23`; `vvCCC` `9` one-cross + `6` three-cross; labeled product-rule count `4+27+9+48+375=463`; `K_exp` normalized coefficient sum `1+3+1+3+15/2=31/2` and `K_exp≤(31/2)A_0^3Γ_0^2` for `A_0,Γ_0≥1`.
- **Torus-split erratum:** in a prior report `p_0=6·4=24` and a prior report item 6 `(2⌊ℓ/4⌋+1)^{24}≤ℓ^{24}` omit both the sum over the background displacement `x` in `c_2=Σ_x x_μx_ν∂_0∂_x z_2` (`O(ℓ^4)` points) and its weight `|x|^2=O(ℓ^2)`. The good-ball polynomial factor is `ℓ^{30}`, not `ℓ^{24}`. Since `ℓ^{30}e^{-κ_0ℓ}` is still `≤C e^{-κ_0'ℓ}` for any `κ_0'<κ_0`, the exponential conclusion and `κ_V>0` stand, and a prior report’s rate improvement `κ_V=½min(κ_0,δ_0/8)` remains valid after increasing the prefactor; only the displayed explicit polynomial/constant is wrong.

No numerical discrepancy was found in the inherited local rational coefficients or cascade values; the only substantive corrections are the prior report periodic-mean scope gap (repaired by Theorem 1) and the `ℓ^{24}→ℓ^{30}` torus bookkeeping.

---

## 6. Consumer bridge and exact status

- **C16/C17 (this campaign):** any use of a moving-coboundary CFN with periodic/step-dependent tails must use `B_orb=(1/p)Σc_k(δ_k^*)` when `F_k(0)≠0`. The stationary `(SI+)` case `F_k≡F,G_k≡G` centered at the fixed point `R_*^G` reduces to `p=1`, `δ^*=0`, `B_orb=c(R_*^G)=B_eff`, so Theorem 1 contains the stationary statement. A prior report’s period-mean reading is valid only under its `F_k(0)=0` centered hypothesis, now stated explicitly.
- **Local/abstract counterexample consumers:** `M±` show centered pointwise `B_eff(k)≡B_L` (or `c_k(0)≡B_L`) does not determine containment without tail-orbit information; the local plaquette table shows the same phenomenon in a genuine gauge-invariant SU(2) Wilson finite-block model with exact rational constants.
- **mass-gap route status unchanged:** `(O4c)/(LOC2*)` remains `PROVED-CONDITIONAL` on the named readings `(W),(H),(A),(TL),(B5')` (complex-`B` holomorphy from printed RG2 proof body per prior reports; literal print-only `OPEN`); `c_2^∞=B_L`, `B_orb=B_L`, history independence, `(SI+)`, Smith `E`, `(I1)/(I2)`, and mass gap for actual 4D SU(2) Wilson remain `OPEN`.

**Final labels:** `PROVED` (Theorem 1 exact periodic affine/coboundary algebra; combinatorics/arithmetic identities), `PROVED-CONDITIONAL` (shooting consequence with `O(1/u)` generation and inherited CFN remainder hypotheses), `COUNTEREXAMPLE` (abstract `M±`, three-mean model, local plaquette periodic cascades; not actual 4D Wilson), `ERRATUM` (a prior report periodic-mean scope; prior reports `ℓ^{24}→ℓ^{30}`), `NUMERICAL` (finite-`N` exact-shooting slopes; local constants reproduction), `OPEN` (actual 4D SU(2) Wilson existence/tuning/`c_2^∞=B_L`/mass gap).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
