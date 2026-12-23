# Campaign C16 Bridge/Consumer 1 (B1): `O4c/LOC2 → M=20 → B_eff residual → mass-gap route`

**Role:** Campaign C16, Bridge/Consumer 1. **Date:** 2026-12-23.
**Scope:** All actual 4D SU(2) Wilson nodes remain conditional on the named Smith/Balaban readings; no breakthrough or mass-gap claim. Labels are given once at the end.
**Deliverables:** this report; `bridge_checks.py` (pure Python 3 stdlib, exact `Fraction` algebra + outward-rounded rational intervals); `checks_output.txt` (**44 PASS, 0 FAIL**). Public submission via `the submission tool --wave the current campaign --slot this report` only; no `the public repository` edit.

---

## 0. Bottom line

1. **Exponent-transfer theorem (`PROVED-CONDITIONAL`).** The row-sum `N_b` bounds of Opening 28 (`N_b³g⁴` for the O4b+ remainder) give `M=4a+8=20` instead of `a=6, M=32`. Consequently the consumer Theorem T and its CFN remainder hold with `|r_k|≤C_r u_k^{-2}(1+\log u_k)^{20}` under the same named readings plus row-sum `(LOC2*)` and `(SI+)`/`(SI+_as)`, with `B_eff=c_2(R_*^G)`. This is an exact transfer of C16's O4c/N_b computation into the L10/mass-gap route consumer, not a new estimate for actual Wilson.
2. **Five-way coefficient equivalence and exact residual (`PROVED-CONDITIONAL` on Theorem T+CFN).** The CFN coefficient, the attractor value `c_2(R_*^G)`, the exact-shooting logarithmic slope, the finite-depth weighted-average estimator, and the normalized two-loop mismatch `B_eff−B_L` determine one another:
   `e_N:=u_0-h-A_LN=(B_eff/A_L)\log N+O_h(1)` and
   `e_N-c_Gγ_2\log N=((B_eff-B_L)/A_L)\log N+O_h(1)`, with `c_Gγ_2=B_L/A_L=17/(11π²)`.
   Thus `B_eff=B_L` ⇔ the shooting-error slope equals the continuum two-loop slope, and `B_eff≤B_L` ⇔ forward containment (Theorem T). The finite-depth estimator `\hat B_N=A_L(Σ_{j<N}c(δ_j)/u_j)/(Σ_{j<N}1/u_j)` obeys `\hat B_N-B_eff=O(1/(U_*\log N))`.
3. **Certified threshold shift (`NUMERICAL`, exact rational-interval brackets).** Replacing `M=32` by `M=20` strictly lowers every threshold: e.g. `T1(13)` falls from `log10 u*=29.7934` to `16.1237`; `T5` from `70.8955` to `39.2073`; corrected barrier `T2(13)` from `log10 h=72.5252` to `40.8951`. Corrected a prior report barrier erratum is reproduced (`M=2,L=13`: least integer `h_min=1467`, not `417`).
4. **Sharp obstructions for the consumer (`COUNTEREXAMPLE` in explicit model classes).** Pointwise `c_2(j)→B` is insufficient if the defect is not summable/CFN-controlled (slow `1/(\log j)^q` tail diverges); `c_2(j)` need not converge pointwise when the log-slope coefficient exists (period-2 neutral cycle); `B_eff=B_L` does not imply literal raw-coordinate pointwise `(E1)` (saturated transient `c_{2,k}=B_L−2^{1-k}`); `(SI+)` is necessary for a single `B_eff` (parity model `3/10` vs `4/5`, average `11/20>B_L(13)`).
5. **Consumer map and no-edge audit.** C16 feeds mass-gap route only through Theorem T/L10 forward containment and normal-form window. No edge exists from C16 (or L10/CFN) to Smith `E`, dilation-defect seed, `(I1)/(I2)`, OPE, Ward, OS, or mass gap; no direct edge to block-averaging route nodes `(H2)_diag, BP_loc, M2, (W), (BL), (X_avg)`, SDPI. Connections to C17/C18/C19/C20/C08/C09/C22 are listed in §5.

---

## 1. The `M=20` transfer theorem

### 1.1 Exact exponent arithmetic (`PROVED`)

Let `a` be the `O4b+` exponent in the sense of `O4AB_PROOF.md` (`a=6` originally from `N_b⁶g⁴`; `a=3` from the row-sum `N_b³g⁴` bound). Smith's summation uses:

- `N_b ≤ 4 L⁸ c_ℓ⁴ log⁴(1/g)` (`log`-power `4a` from `N_b^a`);
- finite-torus comparison adds `log²(1/g)`;
- the second-moment sum `Σ_{|x|≤R}|x|²=O(R⁶)` with `R=O(log(1/g))` adds `log⁶(1/g)`.

Therefore the infinite-volume log exponent is exactly
`M(a)=4a+2+6=4a+8`, so `a=6→M=32`, `a=3→M=20`.

The `j≥6` exponent check for the row-sum bound is exact: with `e_1=1/2, e_2=1, e_3=5/2, e_4=3` and `E=Σe_{n_i}`, every composition of `j≥6` into `k≤6` parts satisfies `E≤j` (all 5430 compositions checked in `bridge_checks.py`; `max(E−j)=1`). Since `N_b≤g^{-1/8}` and `N_b≥1`,
`g^j N_b^E ≤ g^{j-E/8} ≤ N_b³ g^{(7j-3)/8} = N_b³ g⁴ g^{(7j-35)/8}` for `j≥6`, because `E≤j⟹E≤j+3`. This is exact algebra; the analytic inputs are a prior report Prop. 5.1 (row-sum `(L1*)` + printed `B3(b)` + `(A1-C)`) and the named `(LOC2*)` readings.

### 1.2 Theorem 1 (consumer transfer; `PROVED-CONDITIONAL`)

Fix odd `L≥13`, `G=SU(2)`, and assume:

- `(B1)-(B3)(d)`, `(B5′)`/Lemma 5.19, `(F1-lin)`, `(CH2)`;
- `(LOC2*)` on readings `(W),(H),(A),(TL)` with row-sum `(L1*)`, including its uniform-in-`R` ball version and norm embedding;
- the row-sum sharpened O4 chain of a prior report Prop. 5.1 (`|z₂|≤B_exp=O(N_b)`, `O4b+` remainder `K_4 N_b³g⁴`, finite-torus exponent `20`), yielding `(O4a),(O4b+)` with `a=3` and `(O4c)`;
- `(SI+)` (`c_{2,k}≡c_2`, `G_k≡G`, `b_k≡b`, `L_k≡L`) or `(SI+_as)` (`sup_{B_r}|c_{2,k}−c_2|≤C/u_k`).

Then there exist `r,U_*,ρ,C_r,C_ψ,C_ℓ,C_Q,C_a` and a single `B_eff=c_2(R_*^G)`, independent of step/depth/history/torus, such that for every admitted history with `u_k≥U_*`, `δ_k=R_k−R_*^G∈B_r`:

```
(NF1′-20) β^B_{k+1}=A_L+[B_eff+ℓ(δ_k)+Q(δ_k,δ_k)]/u_k+r_k,
          |r_k|≤C_r u_k^{-2}(1+log u_k)^{20};
(NF2)     δ_{k+1}=Lδ_k+Ψ_k(δ_k), Lip(L)≤ρ<1, ||Ψ_k||_*≤C_ψ/u_k;
(NF3)     ρr+C_ψ/U_*≤r;
(NF4-20)  (|B_eff|+||ℓ||r+||Q||r²)/U_*+C_r U_*^{-2}(1+log U_*)^{20}≤A_L/2.
```

*Proof.* Combine a prior report Prop. 5.1(7) (`M=20`) with the proof of prior reports Theorem T: the only places where `M` enters are `(NF1′)`'s remainder, the cohomology estimate for `a(δ)` (which depends on `ℓ,Q,ρ,r`, not `M`), and the CFN remainder estimates, where `(1+log u_k)^M≤(1+log u_k)^{20}` and `2^M≤2^{20}` replace the `M=32` factors. `(NF4-20)` is `(NF4)` with the smaller exponent; `(NF3),(NF2)` are unchanged. Under `(SI+_as)` absorb `e_k(R_k)/u_k=O(u_k^{-2})` into `r_k`. ∎

Consequences (same proof as Theorem T): CFN in `v_k=u_k+a(δ_k)/u_k` with remainder `O(v_k^{-2}(1+\log v_k)^{20})`; if `B_eff≤B_L`, forward containment; if `B_eff=B_L`, two-sided normal-form window; if `B_eff>B_L`, tube exit; averaged coboundary bound `|Σ_{j<N}(c(δ_j)−B_eff)/u_j|≤C_avg/U_*` with `C_avg=3C_a+(2/A_L)Lip(a)C_ψ`. Literal raw-coordinate pointwise `(E1)` still needs the independent transient clause `c_2(R_*^G−L^kR_*^G)≡B` for all `k`.

*Status.* `PROVED-CONDITIONAL` on the displayed named readings and `(LOC2*)`; the exponent arithmetic, cohomology estimates and CFN algebra are `PROVED` exact. Actual Wilson `(SI+)`, `(LOC2*)` print-only readings, and `B_eff≤B_L`/`=B_L` remain `OPEN`.

---

## 2. Five-way coefficient equivalence and exact residual

Assume `(NF1′-20)-(NF4-20)` and CFN with fixed `B_eff`. Let `a(δ)=−Σ_{n≥0}[c(F^nδ)−B_eff]`, `v_k=u_k+a(δ_k)/u_k`.

### Theorem 2 (`PROVED-CONDITIONAL` on Theorem 1; algebra `PROVED`)

For every admitted history in the tube with exact shooting terminal `u_N=h` and `e_N:=u_0-h-A_LN`:

1. **Exact shooting identity.**
   `e_N = Σ_{j<N} c(δ_j)/u_j + Σ_{j<N} r_j`.
2. **Averaged residual.** With `C_avg` as above and `R_N:=Σ_{j<N}r_j`,
   `Σ_{j<N}(c(δ_j)−B_eff)/u_j = a(δ_0)/u_0−a(δ_N)/u_{N-1} + O(C_avg/U_*)`; in particular its absolute value is `≤C_avg/U_*`, and `|R_N|≤C_r C_h^{(20)}` where `C_h^{(20)}:=K(h)+(2/A_L)I(h)`, `K(v)=v^{-2}(1+\log v)^{20}`, `I(h)=h^{-1}20!Σ_{k=0}^{20}y^k/k!`, `y=1+\log h` (monotone integral comparison).
3. **Logarithmic slope.**
   `e_N = (B_eff/A_L)\log N + O_h(1)`,
   `e_N − c_Gγ_2\log N = ((B_eff−B_L)/A_L)\log N + O_h(1)`,
   with `c_Gγ_2=B_L/A_L=17/(11π²)`. Hence the slope exists, is independent of history/depth/torus, and equals `B_L/A_L` iff `B_eff=B_L`.
4. **Uniform `v`-estimate.** A fixed `B` satisfies `v_{k+1}=v_k−A_L−B/v_k+O(v_k^{-2}(1+\log v_k)^M)` uniformly iff `B=B_eff`; with `B=B_L` this holds iff `B_eff=B_L`.
5. **Finite-depth estimator.** Define `\hat B_N:=A_L(Σ_{j<N}c(δ_j)/u_j)/(Σ_{j<N}1/u_j)`. Then
   `\hat B_N = B_eff + O(1/(U_*\log N))`, explicitly
   `|\hat B_N−B_eff| ≤ (A_L C_avg/U_*) / |A_L Σ_{j<N}1/u_j|`; since `Σ_{j<N}1/u_j=(1/A_L)\log N+O_h(1)`, the rate is `O(1/\log N)`. This is the exact finite-depth bridge to the tuning-detection budget (a residual `Δ=B_eff−B_L` requires `\log N≳A_L C/Δ` to be visible).

*Proof.* (1) telescopes `u_{j+1}=u_j−A_L−c(δ_j)/u_j−r_j`. (2) is the exact telescoping identity (`v`-CFN versus `u`-recursion) plus the averaged coboundary bound a prior report §5; the `R_N` bound uses `u_j≥h+(N−j)A_L/2` for `β≥A_L/2`. (3) follows by splitting `Σ_{j<N}c/u_j=B_effΣ_{j<N}1/u_j+Σ(c−B_eff)/u_j`; `Σ1/u_j=(1/A_L)\log N+O_h(1)` and `B_L/A_L=c_Gγ_2`. (4) subtract the `v`-recursions for `B` and `B_eff`; the difference `(B_eff−B)/v_k=O(v_k^{-2}(1+\log v_k)^M)` forces `B=B_eff` as `v_k→∞`, and conversely. (5) divide the averaged bound by `Σ1/u_j`. ∎

*Consequence for scheme covariance.* `B_eff−B_L` is invariant under tangent-to-identity Laurent changes `u↦u+c_0+c_1/u+…` and under log shifts `u↦u+s\log u` (both `B_eff` and `B_L` shift by `sA_L`). Thus the residual is a genuine physical/universal mismatch, not a chart artifact; its value for actual Wilson remains `OPEN`.

---

## 3. Certified thresholds at `M=20` and `M=32`

All roots are normalized proof-route thresholds (`C_r=C_F=1`), not Wilson dynamical lower bounds. The script uses outward-rounded `Fraction` intervals with rational `ln` (atanh series, explicit tails) and exact integral comparison bounds. `T1` is the `(NF4)` root `M\ln(1+z)−2z=\ln(A_L/4)` (`z=\ln u`); `T2` is the corrected barrier
`S(h)=K(h/2)+Σ_{m≥1}K(h+dm)`, `d=A_L/4`, with
`I(h)=∫_h^∞v^{-2}(1+\ln v)^M dv=h^{-1}M!Σ_{k=0}^M y^k/k!`, `S_hi=K(h/2)+I(h)/d_lo`, `S_lo=K(h/2)+I(h+d_hi)/d_hi`; `T5` solves `z=M\ln(1+z)` (`u=(1+\ln u)^M`).

| Quantity | `M=32` | `M=20` |
|---|---|---|
| `T1`, `L=3`, `log10 u*` | `[30.0322, 30.0323]` | `[16.3726, 16.3727]` |
| `T1`, `L=13`, `log10 u*` | `[29.7934, 29.7935]` | `[16.1237, 16.1238]` |
| `T2`, `L=3`, `log10 h` | `[72.9790, 72.9801]` | `[41.3591, 41.3602]` |
| `T2`, `L=13`, `log10 h` | `[72.5252, 72.5263]` | `[40.8951, 40.8962]` |
| `T5`, `log10 u_vis` | `[70.8955, 70.8956]` | `[39.2073, 39.2074]` |

Additional certified checks: `T1` and `T5` roots strictly decrease from `M=32` to `M=20` (interval order); `T2(M=2,L=13)` least integer `h_min=1467` with `S(1466)>1/4>S(1467)` (a prior report corrected `h_min`, superseding a prior report's `417`); `T2(32,13)` contains the prior report bracket `[72.525290,72.526159]`; `A_L(3)=[0.408146557323,0.408146557324]`, `A_L(13)=[0.952906917895,0.952906917896]`, `B_L(13)=[0.149213105997,0.149213105998]`. Exact identities verified: `γ₂=51/121`, `(11/3)²γ₂=17/3`, `c_Gγ₂=B_L/A_L=17/(11π²)`; 23 Wick pairings and `4+27+9+48+375=463` monomials; sharpened cohomology constants `C_a=‖ℓ‖r/(1−ρ)+‖Q‖r²/(1−ρ²)`, `Lip(a)≤‖ℓ‖/(1−ρ)+2‖Q‖r/(1−ρ²)`.

---

## 4. Sharpness and counterexample gallery

| Witness (model class, exact/analytic) | Claim refuted | Exact evidence |
|---|---|---|
| Parity model `c_{2,k}=θ_k+NR+s`, `θ_k=0` even / `1/2` odd, `N=1/4,s=1/20,R_*=1` | `(SI)` alone gives unique `B_eff` | `B_eff(even)=3/10`, `B_eff(odd)=4/5`, average `11/20>B_L(13)`; verified in checks |
| Period-2 neutral cycle `c_{2,j}=1+(−1)^j` | Pointwise convergence `c_{2,j}→B` is necessary for a log-slope coefficient | Alternating weighted sum `Σ(−1)^j/(h+A(N−j))` converges (`<1/h`), so slope is `1/A_L` with no pointwise limit |
| Slow log-tail `c_{2,k}=B_L+(\log(k+e))^{-q}`, `0<q≤1` | Pointwise convergence to `B_L` suffices for containment | Weighted sum diverges like `(\log N)^{1-q}` (`q<1`) or `\log\log N` (`q=1`); float partial sum `~5.35` at `N=2·10^5` for `q=1/2`, `A=1/2,h=20` |
| Saturated transient `R_{k+1}=½R_k+1`, `R_0=0`, `c_{2,k}=B_L−2^{1−k}` | `B_eff=B_L` implies literal pointwise `(E1)` | `Σ_{k<K}2^{1−k}=4(1−2^{−K})<4`; no fixed `B` matches all early coefficients; partial sum at `K=11` is `2047/512` |
| Galerkin/off-ball and `p=0` tree-localization examples (prior reports) | `(O4c)` follows from row sums/derivatives without `p=0` tree localization or without uniform-in-`R` control | Cited; no new claim; the uniform-ball clause is part of the required missing lemma list |

These are explicit finite-dimensional/local-Gaussian/model-class counterexamples, not 4D SU(2) Wilson counterexamples.

---

## 5. Consumer-chain map and missing lemmas

| C16 output | Consumer / campaign | Exact implication or missing lemma |
|---|---|---|
| Row-sum `N_b` bounds (a prior report) + `(LOC2*)` | C18 (O4c/print locks), mass-gap route `O4b+` | `a=3, M=20` Theorem 1; needs print-level `(W),(H),(A),(TL),(B5′)` and uniform-ball `(O4c)` (a prior report `UNIFORM_BALL_O4C`) |
| Theorem T `M=20` + `B_eff≤B_L` | mass-gap route L10 forward containment (`T1`) | `u_N≥h−C_h†` in tube, CFN remainder `v^{-2}(1+\log v)^{20}`; root `T1(13)=10^{16.1237}` |
| Theorem T `M=20` + `B_eff=B_L` | mass-gap route two-sided normal-form window (`T2`) | `|v_N−h|≤C_h†`; barrier `T2(13)=10^{40.8951}`; literal `(E1)` still needs transient constancy |
| Residual theorem (Theorem 2) | C17 (`(SI+)`/transients), C20 (tuning/dilation distinction) | `B_eff−B_L` is the exact logarithmic slope mismatch; finite-depth estimator error `O(1/\log N)`; C17 must supply `(SI+)` or moving-coboundary control; C20 dilation seed has no edge from this slope |
| Scheme covariance | C09 (series/universal constants), C19 (OPE scheme) | `B_eff−B_L` invariant under Laurent/log reparametrizations; `c_2(0)` is not; constant `B_L/A_L=17/(11π²)` independent of `L` |
| Negative graph audit | block-averaging route (`(H2)_diag, BP_loc, M2, (W), (BL), (X_avg)`, SDPI) | No direct edge from C16 outputs; any bridge would need a new named lemma mapping `B_eff`/tail dynamics to `α_D` or `(H2)`; none exists in the C16-block-averaging route corpus |
| Negative graph audit | C19/C20/C08/UV-OS/existence | No edge from L10/CFN/`B_eff` to Smith `E`, `(I1)/(I2)`, OPE, Ward, OS, mass gap, `(CF)_SN`, `(CB0)`; these are independent roots (a prior report H4-H6, H20) |

**Missing lemmas for the actual-Wilson consumer:** (i) print-level `(LOC2*)` readings and the uniform-in-`R` `(O4c)`/norm embedding; (ii) `(SI+)` or `(SI+_as)`; (iii) independent scalar sign/equality `B_eff≤B_L` or `B_eff=B_L` (scheme-invariant; finite-jet obstructions show no finite Taylor jet decides it); (iv) transient-orbit constancy `c_2(R_*^G−L^kR_*^G)≡B` only if literal raw-coordinate `(E1)` is demanded; (v) the separate mass-gap route roots `E`, `(I1),(I2)`, OS/Ward and the separate block-averaging route roots.

---

## 6. Reproducibility and verdict labels

From `the working archive`: `python3 bridge_checks.py` → `checks_output.txt`, **SUMMARY PASS=44 FAIL=0** (sections: exact constants; exponent transfer; CFN algebra; counterexamples; certified T1/T5; certified barrier T2; consumer DAG). No external network or file reads; all arithmetic is exact `Fraction`/outward-rounded rational intervals except explicitly labelled float locator/display checks.

**Labels (once):**
- Theorem 1 (`M=20` transfer), Theorem 2 (five-way equivalence/residual/estimator), scheme-covariance residual: `PROVED-CONDITIONAL` on the named Smith/Balaban/`(LOC2*)` readings and `(SI+)`/`(SI+_as)`; exact algebra and exponent transfer `PROVED`; actual 4D SU(2) Wilson `OPEN`.
- Certified threshold brackets, corrected `h_min=1467`, monotonicity checks: `NUMERICAL` with exact rational-interval certification (normalized proof-route constants only).
- Parity model, period-2 neutral cycle, slow log-tail, saturated transient: `COUNTEREXAMPLE` in the stated model classes only.
- Consumer map/no-edge audit: graph audit `PROVED` within the named dependency DAG; mass-gap route existence/mass gap and block-averaging route actual-Wilson inputs `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
