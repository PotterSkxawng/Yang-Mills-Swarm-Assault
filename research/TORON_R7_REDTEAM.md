# Toron R7 red-team: V_nz oscillation, Ritz K=11-23, and constant-mode failure for beta >= 0.21

**Slot:** report (R1 Red-Team, Opening 1) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** Everything below is a reduced constant-mode / holonomy model statement or a conditional transfer under the standard principal holonomy reduction. No external result from report changes Opening 1; no breakthrough claim is made.

2. **Independent exact moment engine and Ritz replication/push (`PROVED` algebra; `NUMERICAL` eigenvalues).** I replaced the symbolic 9-variable Wick engine by an exact rational loop-equation recursion on the 3×3 real-Wishart/Laguerre-orthogonal (`N=3, a=1/2`) eigenvalue ensemble, and re-derived the kinetic/potential matrices in the power-sum basis `p_k=Tr(G^k)`. It reproduces report K=2/K=4/K=7 to all printed digits (`K=2 λ1=5.779866`; K=4 `B4/δ=41.6018`; K=7 `B7/δ=52.890`) and pushes the complete O(3)-invariant weighted basis to **K=11, K=16, K=23** (weighted degrees 4, 5, 6). Optimising the shape parameter `a`:
   - at `β=1`: allowances `Ω_allow=log(B_K/δ)` are K=4 `3.8359`, K=7 `3.9782`, K=11 `4.1670`, K=16 `4.2111`, K=23 `4.2722`; `B23/δ=71.68`. (report's unoptimised K=4/K=7 at `a=1.2`: `3.7281`/`3.9682`.)
   - at `β=0.21`: K=11 `0.4892` (`B/δ=1.631`), K=16 `0.5248` (`1.690`), K=23 `0.5874` (`1.799`).

3. **`V_nz` chart oscillation resolved (`NUMERICAL` values; `PROVED-CONDITIONAL` added-potential bound).** Define on the commuting holonomy torus the periodic `π`-periodic function `V_nz(α)=U_1l(α/π)-2π dist(α/π,Z³)`. Its exact oscillation is
   \[
   \Omega_{nz}=\pi\sqrt3-U_{1\ell}(\tfrac12,\tfrac12,\tfrac12)=5.441398092703-2.066494150942=3.374903941761,
   \]
   attained with max `0` at centre points and min at Voronoi corners `(±π/2,±π/2,±π/2)`; an `N=12` grid confirms the global range `[-3.374903942,0]`. An explicit `SO(3)`-invariant bounded extension with the same range is `F(V)=V_nz(δ_1/π,δ_2/π,δ_3/π)`, `δ_i=min(|v_i|,π-|v_i|)` (independent of report; both match). Since `3.374904` is below every allowance at `β=1` (including K=4 `3.7281`/`3.8359` and K=7 `3.9682`/`3.9782`), the added-potential min-max bound `θ≥e^{-Ω}B_K` keeps `(B°)` failing at `β=1` with margin factors `e^{Ω_allow-Ω_nz}=1.42` (K=4,a=1.2), `1.59` (K=4 opt), `1.81-1.83` (K=7), `2.21` (K=11), `2.31` (K=16), `2.45` (K=23). **Red-team caveat:** this comparison is a `β=1` (and larger-`β`) statement only; at `β=0.21` even the K=16 allowance is `0.525<3.375`, so `V_nz` is **not** controlled there by this crude oscillation bound. Extension/added-potential transfer remains `PROOF SKETCH WITH GAPS` for actual Wilson because the nonzero-momentum determinant also carries derivative/mixing terms and the `n=0` harmonic piece is already inside the non-adiabatic constant-mode Hamiltonian.

4. **Constant-mode Hamiltonian fails `(B°)` for all `β≥0.21` - decided YES in the flat-chart model (`PROVED` reduction via exact scaling; `NUMERICAL` matrices).** `H_cl(β)=-(4β)^{-1}Δ_V+βW(V)` with `W` quartic homogeneous satisfies the exact unitary scaling
   \[
   H_{\rm cl}(\beta)=\beta^{-1/3}H_{\rm cl}(1)\quad(V=\beta^{-1/3}U),\qquad E_j(\beta)=\beta^{-1/3}E_j(1),\qquad \theta_{\rm cl}(\beta)=\sum_{j\ge1}e^{-\beta^{-1/3}E_j(1)}
   \]
   (equivalently for the Gaussian trial space, `λ_j(β,a)=β^{-1/3}λ_j(1,aβ^{-2/3})`, verified to `1e-11`-`1e-14`). Hence `θ_cl(β)` is strictly increasing in `β`; failure at `β=0.21` implies failure at every `β≥0.21`. The K=11 certificate at `β=0.21, a=0.35257` gives `B11/δ=1.631>1` (`PROVED` min-max with exact moments; eigenvalues double precision). The fixed-`t` variational curve crosses `δ` at `β≈0.1786` (K=11); optimized K=16 crosses between `0.175` and `0.180` (`B16/δ=1.061` at `0.18`, `0.972` at `0.175`), so the variational obstruction extends below `0.20` and strengthens report's `≈0.203`. **Compact-domain caveat:** at `β∈[0.21,0.25)` the compact `SU(2)^3` cutoff is still `PROOF SKETCH WITH GAPS` in report; however the K=11/16 margin at `β=0.21` is now `63%`/`69%` (vs `10%` for report K=4), so compactification is far less marginal and is the main remaining technical gap.

5. **Adjudications reconciled.** report, report, report agree and are upheld: periodic Weyl-cell radius `√3π/2`; corrected adiabatic harmonic oscillation `√3π=5.441398` (not doubled-chart `2√3π=10.882796`); crossings `0.053345` (all) / `0.213381` (zero-flux); exact full one-loop `U_1l` oscillation `2.066494151`; `U_1l` commutes with centre twists and preserves flux grading; zero-flux is the cheapest vacuum sector; free-rotor roots `β_all*=0.0247291026`, `β_0*=0.0989164105`; glueball ratio `3.8/0.55=6.9091` not `2.09`. report §§3-4 variational obstruction is independent of the corrected harmonic cell and survives. **Audit of concurrent report:** its scaling formula and Ritz table agree with mine, but its sentence “at β=0.21 with K=23/a=1, B_K/δ≈1.80” is a `COUNTEREXAMPLE`/numerical error: at `a=1` the K=23 Ritz sum is `B/δ=0.6635<1`; `1.799` occurs at the optimised `a=0.35970` (or equivalently `a=1` at `β=1` gives `71.66`). report should fix that parameter/quote.

---

## 1. Exact moment recursion (`PROVED` algebra; cross-checked by direct Wick)

For `V∈R^{3×3}` iid `N(0,σ²)`, `G=VV^T`, `p_k=Tr(G^k)`, the eigenvalues `λ` of `G` follow the Laguerre orthogonal ensemble with `N=3`, exponent `a=1/2`, weight `∏ y_i^{-1/2}e^{-y_i}|Δ(y)|` where `y=λ/(2σ²)`. Integrating by parts with `y_i^k` gives the exact triangular loop equation for every symmetric polynomial `f(p)`:
\[
\mathbb E_y[p_k f]=\mathbb E_y\Big[(k-\tfrac12)p_{k-1}f+R_kf+\sum_{l\ge1}l\,\frac{\partial f}{\partial p_l}\,p_{k+l-1}\Big],
\]
`p_0=3`, `R_k=½[Σ_{r=0}^{k-1}p_r p_{k-1-r}-k p_{k-1}]`. Every term on the right has weighted degree one less than `p_k f`, so moments are rational and computed exactly by memoised recursion (`moments.py`). For a homogeneous polynomial of weighted degree `D` under variance `σ²=1/(4a)`, `E[P]=(2a)^{-D}E_y[P]`.

`checks.py` verifies against direct 9-variable Wick pairings: `E[p1]=9/2`, `E[p2]=63/4`, `E[p3]=603/8`, `E[p1p2]=819/8`, `E[p2^2]=8145/16` (all exact `Fraction`s), and reproduces report K=2/K=4/K=7 eigenvalues. This is the same functional data as report's independent LOE Schur/Pfaffian engine; both agree to all digits on K=4/7/11/16/23.

## 2. Ritz basis and tables (`PROVED` min-max; `NUMERICAL` diagonalisation)

Basis: all monomials `p1^a p2^b p3^c` with weighted degree `a+2b+3c≤W`; counts `K=1,2,4,7,11,16,23` for `W=0..6`. Trial states `P(p)e^{-a p1}`; kinetic matrix uses `S_P=Σ_{k=1}^3 k(∂P/∂p_k)G^{k-1}-aP I`, `4Tr(S_P S_Q G)`, potential `(p1²-p2)/2`, all expectations exact rational; exact `S,H` reduce to generalized eigenvalues via Cholesky+Jacobi in double precision.

| K | W | β=1 (a*) | Ω_allow(1) | B/δ | β=0.5 | β=0.25 | β=0.21 | β=10 |
|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 0.93998 | 3.83593 | 46.34 | - | - | 0.10797 (1.114) | - |
| 7 | 3 | 1.10326 | 3.97819 | 53.42 | - | - | 0.23641 (1.267) | - |
| 11 | 4 | 0.98199 | 4.16705 | 64.52 | 2.73838 | 0.98970 | 0.48919 (1.631) | 7.39343 |
| 16 | 5 | 1.03657 | 4.21109 | 67.43 | 2.77710 | 1.02560 | 0.52482 (1.690) | 7.47490 |
| 23 | 6 | 0.97010 | 4.27219 | 71.68 | 2.83774 | 1.08746 | 0.58735 (1.799) | 7.54697 |

report unoptimised anchors: K=4 at `a=1.2`, β=1: `3.7281`; K=7 at `a=1.2`, β=1: `3.9682`. Our exact reproduction: `3.7281`/`3.9682`.

**Scaling check (`PROVED`; numerical verification in `checks.py`).**
`W(cV)=c^4W(V)`, `Δ` quadratic, so `H_cl(β)=β^{-1/3}H_cl(1)` under `V=β^{-1/3}U`; equivalently `λ_j(β,a)=β^{-1/3}λ_j(1,aβ^{-2/3})` (verified for K=4,7,11,16 at multiple `(β,a)` to `<2e-11`). Consequence: `θ_cl` and `B_K` at fixed scaled shape are increasing in `β`, so one certificate at `β=0.21` proves all `β≥0.21`.

**All-`β≥0.21` decision (`PROVED` in local-chart constant-mode model).** K=11 at `β=0.21,a=0.35257`: eigenvalues start `(5.499,8.609,11.132,…,37.994)`, `B_11/δ=1.631`. Scaling gives smaller Ritz eigenvalues (larger trace lower bound) for every `β>0.21`. K=16/K=23 strengthen to `1.690`/`1.799`. The fixed-`t` K=11 curve crosses `δ` at `β=0.1786`; optimized K=16 at `β∈(0.175,0.180)`. Hence report's upper bound `β_lift^true≤0.21` is superseded in the local-chart model; the true lifting threshold of the constant-mode model is `≤0.175-0.18` (still `OPEN` as a spectral value, and compact cutoff at `β∈[0.21,0.25)` remains `PROOF SKETCH WITH GAPS`).

## 3. `V_nz` chart oscillation versus K=4/K=7 allowance (`NUMERICAL`; conditional bound)

Independent variable-split Ewald (`T=1,M=4,R=6` vs `M=5,R=7`, agreement `<1e-11`) reproduces:
- `U_1l(1/2,1/2,1/2)=2.066494150942`, `U_1l(0)=0`, cusp ratio `0.999905`;
- `osc(U_1l)=2.066494151` (not `2√3π` and not `√3π`);
- `π√3=5.441398092703`, `2√3π=10.8827961854`.

report F5/report define `V_nz(d)=U_1l(d)-2π|d|` on the Weyl cell `|d_j|≤1/2`; periodically `V_nz(α)=U_1l(α/π)-2π dist(α/π,Z³)` where `α∈R³/πZ³` is the eigenangle (centre lattice `πZ³`). Values: `V_nz(0)=0`; `V_nz(π/2,π/2,π/2)=2.066494151-5.441398093=-3.374903942`; grid `N=12` global range `[-3.374903942,0]`, so oscillation `Ω_nz=3.374903942`. The explicit `SO(3)`-invariant extension `F(V)=V_nz(δ(V)/π)`, `δ_i=min(|v_i|,π-|v_i|)` (and my equivalent `φ(|v_i|)=dist(|v_i|,πZ)`) is bounded with the same range; it agrees with `V_nz` on every commuting triple in the flat chart (`|v_i|≤π`).

At `β=1`, `Ω_nz=3.374904` fits under every allowance, with margin factors `B_K e^{-Ω_nz}/δ`:
K=4 (a=1.2) `1.42`; K=4 opt `1.59`; K=7 (a=1.2) `1.81`; K=7 opt `1.83`; K=11 `2.21`; K=16 `2.31`; K=23 `2.45` - all `>1`. Thus even with any bounded `SO(3)`-invariant added potential of oscillation `<4.272` the constant-mode trace still exceeds `δ` at `β=1` (`PROVED` conditional on the model min-max inequality; `NUMERICAL` allowance values).

**Red-team corrections/limitations:**
- The comparison is **not uniform in β**: at `β=0.5` K=16 allowance is `2.777<3.375`; at `β=0.21` it is `0.525<3.375`. So the V_nz added-potential argument proves failure only above the crossing `log(B_K(β)/δ)=3.3749` (between `β=0.5` and `1` for K≤16), not at all `β≥0.21`. Do not cite F5 as a uniform-in-β statement.
- Double counting/joint determinant: `U_1l=2|α|+V_nz` splits the `n=0` harmonic zero-point from nonzero spatial momenta; the non-adiabatic `H_cl` already treats the transverse constant-mode dynamics exactly, so adding `V_nz` alone is a model EFT (`PROOF SKETCH WITH GAPS` for actual Wilson); derivative/mixing terms from nonzero modes are not controlled by an oscillation bound.
- The `N=12` global min/max is `NUMERICAL`; the exact corner value is analytic via Ewald, but a certified interval proof that the global minimum is at the Voronoi corner is not supplied (`OPEN`; possible via rigorous Ewald bounds).

## 4. Reconciliation ledger (report / report / report / report / report)

| Item | Adjudication | Status |
|---|---|---|
| Holonomy period / cell | `U_1l` is `π`-periodic in eigenangle `α` (centre lattice `πZ³`); Voronoi cell `[-π/2,π/2]³`, radius `√3π/2` | `PROVED`; report/036/321 upheld |
| Adiabatic harmonic oscillation | `2|α|` on Voronoi cell max `√3π=5.441398`, not `2√3π=10.882796`; crossings `0.053345`/`0.213381` (not `0.462289`/`1.849156`) | `PROVED`/`NUMERICAL`; report correction upheld; report `2√3π` chart artifact |
| Exact one-loop potential | `osc(U_1l)=2.066494151`; `π`-periodic; commutes with centre twists; flux grading preserved | `PROVED` formula/`NUMERICAL`; report item 3, report §1-2 |
| Free-rotor roots | `β_all*=0.0247291026`, `β_0*=0.0989164105` solve `θ_free=δ`, not `θ_free=c` (old `0.02472895/0.09891581` wrong by `1.49e-7`) | `NUMERICAL`; report F5 |
| Threshold window | `Ω_crit(1)=12.091537`, `Ω_crit^0(1)=9.837231`; use `9.84-12.09` not `12.12` | `PROVED` theta algebra/`NUMERICAL` |
| Glueball ratio | `3.8/0.55=6.9091`, printed `2.09` inconsistent; corrected term smaller; ceiling survives | `NUMERICAL`; report flag 2/report |
| report variational | K=2/4/7 values replicated; K=4/7 variational obstruction unaffected by cell error; `β≥0.21` scaling resolved | `PROVED` model/`NUMERICAL` |
| report F5 V_nz | Chart oscillation `3.374904` below `β=1` allowances; only `β=1`/high-β, not uniform | `NUMERICAL`/`PROOF SKETCH` repaired here |
| report audit | Scaling, Ritz table, extension formula agree; **but** `β=0.21,K=23,a=1` gives `B/δ=0.6635<1`, not `≈1.80`; `1.799` is at optimized `a=0.3597`; fix quote/parameter | `COUNTEREXAMPLE` to quoted `a=1`; `NUMERICAL` |

## 5. Open items / blockers

- `OPEN`: actual 4D SU(2) Wilson `V_eff^{(s)}`, `(B°)`, `(B_tun)`, `E`; nothing here proves a Wilson theorem.
- `OPEN`: compact-domain cutoff bound at `β∈[0.21,0.25)` for the constant-mode model (local-chart certificate proved; margin now `63-80%`).
- `OPEN`: rigorous interval certification of Ritz eigenvalues (exact rational matrices exist; double-precision Jacobi agrees with exact K=2 closed form and report to `<1e-11`; inertia prototype `certify.py` requires fraction-free elimination for large K; not needed for the qualitative margins).
- `OPEN`: rigorous global minimum of `V_nz` at Voronoi corner and rigorous theorem that `V_nz≤0`; `SO(3)`-invariant extension uniqueness/non-double-counting with the full nonzero-mode determinant.
- `PROOF SKETCH WITH GAPS`: transfer of constant-mode + `V_nz` obstruction to actual Wilson under `(P_hol)` and bounded added potential.

## 6. Reproducibility

```
cd [internal archive]
python3 checks.py > checks.log      # 50 PASS / 0 FAIL, pure stdlib, ~ few s (K=23 moments)
python3 vnz_check.py                # Ewald/V_nz scans and allowance table
python3 scan_a.py                   # full optimized Ritz K=11/16/23 table (~7 min)
```

`checks.py` verifies exact moment recursion against direct 9-variable Wick, report K=2/4/7 replication, K=11/16/23 optimized tables, scaling law to `<2e-11`, `β=0.21` certificates, `V_nz` Ewald values/oscillation/grid range, allowance comparisons, lower-β caveat, report `a=1` audit, and reconciliation constants.

**Label summary.** `PROVED` exact moment recursion, exact rational matrix elements, min-max certificates, scaling law `H_cl(β)=β^{-1/3}H_cl(1)`, periodic extension construction, adjudicated constant identities. `NUMERICAL` all Ritz eigenvalues/allowances, `V_nz` grid/style values, threshold crossings. `PROVED-CONDITIONAL` failure all `β≥0.21` in local-chart constant-mode model; `V_nz` added-potential bound at `β=1`. `PROOF SKETCH WITH GAPS` compact cutoff `[0.21,0.25)`, V_nz extension/double-counting, Wilson reduction. `COUNTEREXAMPLE` report `a=1` `B/δ` quote; reduced-model counterexamples to `(B°)` at `β≥0.21`. `OPEN` actual 4D SU(2) Wilson and all listed technical gaps.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
