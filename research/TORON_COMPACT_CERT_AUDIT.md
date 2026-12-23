# report - C01 X2 Red-Team: Compact-Quotient Cutoff Certificate for the Constant-Mode Toron Model, Plus Independent K=7/K=84 Audit

**Slot:** report (Campaign C01, Adversarial/Red-Team 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. **Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, and the Clay mass gap remain `OPEN`; no breakthrough claim is made.**

---

## 0. Verdict card

1. **`PROVED` (certified computation, reduced constant-mode model) - compact-chart cutoff Ritz theorem at β=21/100.** On the compact constant-mode chart `|v_r|<π` (`r=1,2,3`, boundary spheres collapsed to `-I`) take the SO(3)-invariant `H^1_0` trial space
   \[
   f_i(V)=\chi(V)P_i(G)e^{-a\operatorname{Tr}G},\qquad
   \chi(V)=\prod_{r=1}^3\Bigl(1-\frac{|v_r|^2}{c}\Bigr)_+,\quad c=9<R^2=\pi^2,
   \]
   with `P_i∈{1,G_00,G_11,G_22,G_01,G_02,G_12}`, `G=VV^T`, `a=9/25`, `β=21/100`. Every `f_i` is supported in `|v_r|≤3<π` and is therefore admissible on the compact quotient. Rigorous rational enclosures for all 9D integrals (Machin π, alternating-series `erf`/`exp`, half-integer incomplete gamma), exact Loewner bounds `S≥S_min`, `H≤H_max`, and exact integer-Bareiss inertia of `H_max-t S_min` certify ordered Ritz upper bounds
   \[
   (t_0,\ldots,t_6)=(6.011262417,\;9.869426635^{\times3},\;10.349335795^{\times2},\;11.365771970)
   \]
   with bracket radii `r_S=1.25e-10`, `r_H=2.02e-9`. Hence
   \[
   \theta_{\rm cl}(21/100)\ge B_7=\sum_{j=1}^6e^{-\lambda_j}
   \ge 2.308105559\times10^{-4}=1.89057\,\delta_{\rm hi}>\delta,\qquad \delta_{\rm hi}=1/8191>\delta.
   \]
   Thus the constant-mode Hamiltonian `H_cl=-(4β)^{-1}Δ_V+β e_2(G)` fails `(B°)` at `β=0.21` **on the compact chart with zero-extension/cutoff domain**, not only on the flat chart.
2. **`PROVED` (dilation scaling) - all `β≥21/100` on the same compact domain.** For `β_2>β_1=21/100` set `c=(β_2/β_1)^{1/4}>1` and map `f↦g(V)=f(cV)`. Then `g` is again supported in `|v_r|<3/c<π`, has the same polynomial degree in `G` (with `a→a c^2`), and its quadratic form under `H_cl(β_2)` is termwise `≤` that under `H_cl(β_1)` because `c^2/β_2≤1/β_1` and `β_2c^{-4}=β_1`. Hence the scaled trial subspace attains `B_7(β_2)≥B_7(21/100)>δ`. This closes the earlier working reports/report compact-cutoff interval `[0.21,0.25)` for the flat-chart compact constant-mode model, and upgrades the compact-domain statement to **all `β≥0.21`**.
3. **Scope of item 1-2 (strict).** This certifies the compact constant-mode model with the *flat* constant-mode operator `H_cl` and zero-extension `H^1_0` form domain on `|v_r|<π`. It does not identify a curved Haar-metric compact quotient operator with `H_cl`, and does not add `V_nz`; those remain separately labelled below (cf. report item 5, report D, report item 4).
4. **Independent replication of the campaign Ritz core (`PROVED`/`NUMERICAL`).** A fresh 9-variable polynomial engine with exact angular averages and radial moments reproduces the full-`G` `K=7`, `a=1`, `β=1` spectrum exactly: `(27/8; (41/8)×5; 47/8)`, `B_7/δ=266.550435`, allowance `5.585563`. This independently confirms earlier working reports and the report/009/012/016 K=84 chain direction (certified `K=84` allowance `>6.354`); our engine agrees with report's exact `K=84` values `B_84/δ≈574.883`, `Ω_allow≈6.35417`.
5. **Red-team findings / errata (C01 state).**
   - **Compact cutoff (supersedes report D / report item 4 wording):** the flat compact-chart gap at `β∈[0.21,0.25)` is now **closed** by items 1-2; below `β=0.21` and any curved-metric quotient variant remain `OPEN`.
   - **Extension regularity (correction to report item 1):** the plateau extension `V_nz(clip(|v_i|,0,π/2)/π)` is discontinuous at the collapsed boundary `|v_i|=π` (it gives `−Ω_nz` there), and for commuting holonomies with `|v_i|∈(π/2,π)` it disagrees with the periodic/folded `V_nz`. The continuous compact-quotient extension is earlier working reports's folded one `δ_i=min(|v_i|,π−|v_i|)`, `\widetilde V_*=V_nz(δ/π)` (gives `0` at `|v_i|=π`, equals `V_nz` on the whole commuting chart). Both have oscillation `Ω_nz=3.374903942` **provided** the numerical range `V_nz∈[-Ω_nz,0]` holds.
   - **`V_nz` range is not proved:** exact endpoint values `V_nz(0)=0`, `V_nz(1/2,1/2,1/2)=2.066494151−√3π=−3.374903942` (`PROVED`), but `V_nz≤0` and corner minimality on `[0,1/2]^3` remain `NUMERICAL`; the rigorous crude bound is `osc V_nz≤Ω_1l+√3π=7.507892`. Thus amended-potential statements using `Ω_nz=3.374904` are `PROVED-CONDITIONAL` on the range; the certified K=84 allowance `6.354` is unconditional for any bounded extension with oscillation `<6.354`.
   - **Low-β `V_nz` gap stands:** at `β=0.21` the K=84 allowance is `≈2.705<Ω_nz=3.3749` (and our compact K=7 certificate only excludes added oscillation `<log 1.8906=0.637`); so the interval `[0.21,≈0.614)` with canonical `V_nz` added remains `OPEN`. Our compact theorem does not absorb `V_nz`.
   - **Parity completeness:** full physical SO(3) invariants include the pseudoscalar block `det(V)P(G)` (`detV` invariant under `V→V O^T`, `O∈SO(3)`); even-only `K=84` is a valid lower-bound subspace, not the full degree-≤3 invariant ring (report; report K=112). Our compact `K=7` basis is likewise parity-even and valid as a lower bound.
   - **Adjudications confirmed:** report item 9 is a false erratum (thin-torus constant `C=Z_2(3/2)/(2π)=1.437745544888` is correct, report item 7); report's printed extension factor-2 slip does not change any Ritz bound; `Ω_crit(0.21)=9.509613594` from report is consistent with fixed-`β` thresholds; all numbers here are reduced-model only.
6. **Actual-Wilson / external inputs.** No external result is used; Clay remains unsolved, and the an external public claim/Alpöge-Sussman/adjacent-dimension items surveyed in report do not supply 4D Wilson `V_eff` or a principal-box theorem. No actual-Wilson `(B°)`/`(B_tun)`/`E` input is claimed or established.

---

## 1. Compact-cutoff certificate: proof chain and exact constants

**Trial functions and admissibility.** `G=VV^T` with `V=(v_1,v_2,v_3)∈(\mathbb R^3)^3`; gauge `SO(3)` acts by `V↦V O^T` (`O∈SO(3)`), leaving `G_ij=v_i·v_j` and row norms `|v_r|²=G_rr` invariant. Hence `χ` and every `P_i(G)` are gauge invariant. Since `χ=0` whenever any `|v_r|≥3` and `3<π`, each `f_i` vanishes in a neighborhood of the collapsed boundary `|v_r|=π`, extends by zero to a continuous `H^1_0` function on the compact constant-mode chart, and is an admissible form-domain trial function for the flat operator `H_cl`. All factors depend only on `G`, so no odd pseudoscalar sector is needed for the lower bound.

**Rigorous integration.** Write `s=Tr G=Σ_r|v_r|²`, `x_r=|v_r|²`; the amplitude weight is `e^{-2as}χ²`, with `χ_r=(1-x_r/c)_+`, `χ'_r=-1/c` on `x_r<c`. The kinetic integrand
\[
\nabla(\chi P_i e^{-as})\!\cdot\!\nabla(\chi P_j e^{-as})
\]
is expanded into terms `poly(V)∏_r w_r(x_r)` with `w_r(x_r)=(1-x_r/c)^{p_r}` (`p_r∈{0,1,2}`) and polynomials of degree `≤4` after using `|∇s|²=4s`. Every 3D row integral factorizes by `SO(3)` symmetry:
\[
\int_{\mathbb R^3}v_x^{e_0}v_y^{e_1}v_z^{e_2}w_r(|v|^2)e^{-2a|v|^2}d^3v
=A(e_0,e_1,e_2)\,4\pi\!\int_0^{\sqrt c}r^{2m+2}\Bigl(1-\frac{r^2}{c}\Bigr)^p e^{-2ar^2}dr,
\]
with `m=(e_0+e_1+e_2)/2` and exact spherical average `A=(2a_0-1)!!(2a_1-1)!!(2a_2-1)!!/(2m+1)!!` when all `e_j` are even (else `0`). The radial factor is
\[
B[m,p]=2\pi\sum_{j=0}^p(-1)^j\binom pj c^{-j}J_{m+j},\qquad
J_n=\int_0^c x^{n+1/2}e^{-2ax}dx,
\]
with exact recurrence `J_0=-R e^{-2ac}/(2a)+(\sqrt\pi/(4(2a)^{3/2}))\operatorname{erf}(\sqrt{2ac})`, `J_n=-c^nR e^{-2ac}/(2a)+(n+1/2)J_{n-1}/(2a)` (`R=√c`). `compact_cert.py` encloses `π` by Machin's alternating series, `√` by integer `isqrt` scaling, `e^{-X}` and `erf(√X)` by alternating Taylor series with first-omitted-term bounds, then rounds each `B[m,p]` to a rational interval of width `<1e-12`. Summing monomial intervals gives rational entry intervals for `S_ij=∫f_if_j` and `H_ij=(4β)^{-1}∫∇f_i·∇f_j+β∫W f_if_j`, `W=e_2(G)`.

**Certified pencil and inertia.** With midpoints `S_0,H_0` and maximum entry radii `r_S=1.2477e-10`, `r_H=2.0150e-9` from `cert_b021.log`, define `S_min=S_0-r_S\mathbf{1}\mathbf{1}^T`, `H_max=H_0+r_H\mathbf{1}\mathbf{1}^T`. Entrywise interval bounds imply Loewner inequalities `S_min≼S≼S_max`, `H≼H_max`; `is_pd(S_min)` holds by exact integer Bareiss leading-minor signs. For rational `t_j` listed in §0.1, exact Bareiss inertia of `H_max-t_jS_min` gives `#{λ<t_j}≥j+1`, hence `λ_j≤t_j`. Lower-bounding each `e^{-t_j}` by a rational alternating bracket yields
\[
B_7\ge 2.3081055591711437\times10^{-4},\qquad
B_7/\delta_{\rm hi}\ge 1.8905693>1,\qquad \delta_{\rm hi}=1/8191>\delta.
\]
The script takes 30 s and is fully pure-stdlib.

**All-β transfer.** For `β_2>β_1=21/100`, set `r=β_2/β_1`, `c_0=r^{1/4}>1`, `g(V)=f(c_0V)`. Then `\operatorname{supp}g⊂\{|v_r|<3/c_0\}\subset\{|v_r|<π\}` and `g` stays in the degree-≤1-`G` Gaussian-polynomial class (`a→a c_0²`, cutoff parameter `c→c/c_0²`, still compactly supported). On the fixed `f`,
\[
\frac{\langle g,H_{\rm cl}(\beta_2)g\rangle}{\langle g,g\rangle}
=\frac{\frac{c_0^2}{4\beta_2}K_f+\beta_2c_0^{-4}P_f}{N_f}
\le\frac{\frac{1}{4\beta_1}K_f+\beta_1P_f}{N_f}
=\frac{\langle f,H_{\rm cl}(\beta_1)f\rangle}{\langle f,f\rangle},
\]
because `c_0²/β_2=1/(β_1\sqrt r)≤1/β_1` and `β_2c_0^{-4}=β_1`. Minimax then gives `B_7(\beta_2;g\text{-subspace})≥B_7(21/100)>δ`; hence `\theta_{\rm cl}(\beta)≥B_7>δ` for every `β≥21/100`. This is a rigorous compact-chart, zero-extension statement in the flat constant-mode model.

---

## 2. Independent audit details and checks (`audit_checks.log`: 19 PASS / 0 FAIL)

- **K=7 full-`G` replication:** our 9-variable polynomial engine (`explore_compact.py`, exact `G` monomials, Gaussian radial moments) gives at `a=1,β=1` the seven generalized eigenvalues `3.375000000, 5.125000000×5, 5.875000000`, i.e. `27/8, (41/8)×5, 47/8` exactly as report; `B_7/δ=266.550435`, allowance `5.585563477`, matching earlier working reports. The K=84 certified peers (report/009/016) reproduce the same `B_84/δ≈574.883`, allowance `>6.354`; report's odd `detV·G_{≤2}` block raising `K=112` to `587.0δ` is consistent with the parity decomposition.
- **Constants:** `δ=e^{1/8192}-1=1.220777633837710765×10^{-4}`, `L=9.010852311502157306`; checked `δ<1/8191`; `Ω_1l=2.066494150942`, `√3π=5.441398093`; `Ω_nz=3.374903942`. report's `Ω_crit(0.21)=9.509613594` and monotonicity are accepted as certified there; they are not used in our min-max bound.
- **Extension errata (new/audited):** report's `clip(|v|)/(2π)` gives at the physical corner `d=1/4`, `V_nz=-1.021161454`, not `-3.374903942`; report's corrected plateau `clip(|v|,0,π/2)/π` reaches `-Ω_nz` at `|v|=π/2` and stays there through `|v|=π`, so it is discontinuous at the collapsed `-I` boundary and does not equal the periodic folded potential at e.g. `|v|=3π/4` (`fold d=1/4` vs `plateau d=1/2`). earlier working reports/408/report's folded formula `δ_i=min(|v_i|,π−|v_i|)`, `\widetilde V_*=V_nz(δ/π)` is the continuous compact extension; its oscillation is `Ω_nz` only under the still-`NUMERICAL` range statement `V_nz∈[-Ω_nz,0]` on `[0,1/2]^3`, whereas the crude proved bound is `Ω_1l+√3π=7.507892`.
- **Low-β and compact state:** report's warning stands: at `β=0.21`, `Ω_allow(K=84)≈2.705<Ω_nz=3.374904`, so neither the local nor our compact `H_cl` bound (added oscillation `<0.637`) absorbs canonical `V_nz`; the `V_nz`-added compact failure interval begins higher (`≈0.3-0.614` numerically, not certified here). Our compact theorem concerns `H_cl` (flat chart, cutoff form domain) and closes only the flat `H_cl` gap `[0.21,0.25)`; the curved/Haar-metric compact quotient and `V_nz`-added range remain `OPEN`/`PROOF SKETCH WITH GAPS`.
- **Parity / labels:** all Ritz bounds are parity-even subspaces; odd pseudoscalar sector only increases `B`; all statements are reduced constant-mode model. No external claim used; credits inherited from earlier working reports route map.

---

## 3. Reproduction

```sh
cd [redacted]/yang-mills/the working archive
python3 compact_cert.py 9/25 9 21/100 > cert_b021.log   # 30 s, exact intervals + Bareiss
python3 audit_checks.py > audit_checks.log              # 19 PASS / 0 FAIL, ~14 s
python3 explore_compact.py                              # K7 full-G replication (scan optional)
```

**Label summary.** `PROVED` (reduced constant-mode model): compact-chart cutoff Ritz bound `B_7(0.21)/δ≥1.89057`, exact-bracket/inertia certificate, all-`β≥0.21` dilation transfer on compact flat-`H_cl` zero-extension domain; compact cutoff interval `[0.21,0.25)` closed for that model. `PROVED`/`NUMERICAL` audit: independent exact K7 spectrum and constants. `PROVED-CONDITIONAL`: added-potential statements using `Ω_nz=3.374904` (conditional on the numerical `V_nz` range). `NUMERICAL`/`OPEN`: global `V_nz` range, canonical `V_nz`-added compact failure over `[0.21,β_v)`, curved-metric compact quotient, noncommuting one-loop determinant. `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, mass gap; Clay remains unsolved. No top-tier/a candidate result actual-Wilson claim.

---
*Public submission prepared via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/report.md`; `the public repository` untouched.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
