# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite-torus/operator algebra + finite-volume small-coupling actual Wilson): corrected four-block full-space H2 criterion `L^2 = U A'^c ⊕ H_perp ⊕ W ⊕ K_g`, `A'^perp = W ⊕ K_g`, with `W`-Schur condition `C_B^{-1} T_c|_W ≼ L_WW - L_WK (L_KK - C_A^{-1} I)^{-1} L_KW`; the inherited two-block formula `S_full ⇔ S_gi ∧ C_A ≥ 1/λ_min^⊥` with `C_B` unchanged is **refuted**. Small-coupling actual-Wilson H2 on each fixed legal torus is `PROVED` with `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`, corrected single-link coefficient `3/(16n')` (not `3/(4n'^4)`), optimized coefficient `3/(8n')`, and `C_A^{min,gi}<1<1/λ_min^⊥≤C_A^{min,full}`.
  2. `PROVED` (actual 4D SU(2) Wilson, `beta_W=0`): sharp `BP(n,varpi)` and `BP_loc(n,varpi)` constant is `1+2/n = n^3(n+2)/n^4` for every finite even `L≥2n+4`, attained by `f_p=Re Tr U_p`; all-tori `(H1)` at `beta_W=0` is sharp at `1+2/n_0` coarse and `1+2/n'` fine. The four-corner claim `(1+1/n)^2` and count `(n+1)^2 n^2` are **errata** (overcount `n^2`). At every `beta_W>0`, `E_n^β(f_p)/Var_β(f_p)=1+2/n - [Σ_x Var_β(P_x^β f_p)]/(n^4 Var_β(f_p)) < 1+2/n`; hence `BP_loc(n,1+2/n)`, `BP(n,1+2/n)` and `(1+1/n)^2` fail on every finite legal torus. The `beta_W=0` value is a strict supremum.
  3. `PROVED` (constrained pure-link layered class only): corrected real-class `BP_loc` rate is `varpi_K = 1 - m^2 Λ(g)^2 ρ_K(g,m) ≥ 1 - m^2 Λ(g)^2`, `Λ(g)=max_ρ |c_ρ|/d_ρ` independent of `n'`, with `0<m Gmax<1`. For SU(2) classes `Λ^2≤v/4`; legal `m=1/4` for `Tr_fund` gives `63/64`, boundary limit `m→1/2` gives `15/16`, and spin-`j` rows `d=2..6` give `63/64, 323/324, 1023/1024, 2499/2500, 5183/5184`. The chain-mode norm `beta_{n'}(g)=max|c_ρ|/d_ρ^{(n'+1)/2}`, the `m^2 beta_{n'}^2` cube bound, and the rates `127/128, 511/512` are **withdrawn**.
  4. `PROVED` / `COUNTEREXAMPLE` (constrained layered class): sharp capacity ceiling `(1-b^{-2})^2` (`9/16` at `b=2`) and `C_A ≥ [(b^2-1)^2/b^4] m^2 v L_0/n_0`; full-support skeleton temporal coupling and weak isotropic six-plane coupling (`ε~L_0^{-4}`) both still give `C_A→∞`, so qualitative full support/temporal/isotropic coupling does not avoid separators. The actual-Wilson avoiding property is quantitative volume-uniform plane-`(1,4)` curvature coupling on non-path columns; this is not an actual-Wilson proof.
  5. `PROVED` (abstract non-Gaussian model class): `E_n^ν(f)≥Var_ν(f)` for every product law (sharp `1`); bounded-density comparison `λ_n(μ)≥(c/C)λ_n(ν)`, `Var_μ(f)≤C Var_ν(f)` for `0<c≤ρ≤C<∞`; full-support parity mixture has covariance `I_N` yet `E_1(x_1)/Var(x_1)=1-ε^2→0`. Actual-Wilson UV-wing `(GC*)/(CD-poly-W)/(SVG-W)` remains `OPEN`.
  6. `PROVED` (actual Wilson, fixed finite torus, every finite `beta_W≥0`): `P=6L^4` gives `osc(log ρ_β)≤12 beta_W L^4`; for all real `f`, `E_n^{μ_β}(f) ≥ exp(-12 beta_W L^4) Var_{μ_β}(f)`. For gauge-invariant `f`, using the corrected sharp endpoint `1+2/n`, `E_n^{μ_β}(f) ≥ exp(-12 beta_W L^4)(1+2/n) Var_{μ_β}(f)`, so `BP(n,varpi_β)` and `BP_loc(n,varpi_β)` hold with strictly positive `varpi_β=exp(-12 beta_W L^4)(1+2/n)`. This corrects the stale `(1+1/n)^2` factor in the finite-volume density-comparison corollary and in the parallel bridge snapshot. The margin vanishes super-exponentially in `L, beta_W`; no uniform/tuning or UV-wing conclusion follows.
  7. `PROVED-CONDITIONAL` consumer statements C2-C4 for E / mass gap / H2: exact block-bootstrap and Smith chains with constants `varpi=min(1/2,1/C_A)/Γ` (requires `varpi_0≥1/2`), `m_*=16 varpi/(625 e^2 ell)`, improved `varpi/(16 e^2 ell)=(625/256)m_*`, and Smith gap `≥ell_0^{-1} log(3425/3416)=0.0026311958.../ell_0`. Every actual-Wilson hypothesis is named and `OPEN`.
  8. `OPEN` (actual 4D SU(2) Wilson/continuum/Clay): `E`, `FVC`, all-tori `beta_W>0` `(H1)`, `BP`, uniform `BP_loc`, `(H2)` on `A'`, full-space `(H2)`, `(H2)_diag` including intermediate non-Wilson laws, uniform `λ_min^⊥`, uniform `W`-Schur/`K_g` constants, `(X_avg)`, `(BL)`, `(LD)`, `(SC)`, UV-wing witnesses, continuum existence/nontriviality/OS, mass gap, Clay.
- **Scope:** exact finite-dimensional/operator algebra; finite-torus actual-Wilson statements at `beta_W=0`, fixed-torus small coupling, fixed-torus `beta_W→∞` gauge-variant floor, and fixed-finite-volume all-coupling density-comparison margin; constrained pure-link layered/finite-group model results; abstract non-Gaussian probability. No uniform-in-torus, weak-coupling continuum, or Clay claim.
- **Constants:** `1+2/n` values `2,5/3,3/2,5/4,9/8` (`n=2,3,4,8,16`); anchor count `n^3(n+2)`; overcount `n^2`; `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`; `3/(16n')`, `3/(8n')`; `((n'-1)/n')^3 = 1/8,8/27,27/64`, floor `8,27/8,64/27`; `Λ(g)=max|c_ρ|/d_ρ`, SU(2) `Λ^2≤v/4`, `63/64`, `15/16`, `323/324`, `1023/1024`, `2499/2500`, `5183/5184`; `(1-b^{-2})^2 = 9/16,225/256,3969/4096`; weak-isotropic coefficients `45/512`, `45/8192`; parity `1-ε^2`; `P=6L^4`, `osc≤12 beta_W L^4`, `varpi_β=exp(-12 beta_W L^4)(1+2/n)`; `16<q_n≤625/16`, `q_2=625/16`; `625/256`; `C_*=1708/25`, `3416/3425`, `log(3425/3416)=0.0026311958...`; S1 samples `0.010537,0.008463,0.010572`; C01 `c=1/8192`, `δ=1.2207776338377108e-4`, `a_*=9.010852311502157`; flat defect `2/137`, `η_*=4.867364226148e-4`.
- **Artifacts:** this report; companion exact-check script `checks.py` and `checks.log` (**300 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` + high-precision `Decimal`); machine-readable `consumer_contract.json` (14 claims, 5 stale-claim entries, 26 open leaves, 7 minimal gap bundles).
- **One-line public summary:** Consumer-ready C08 theorem sheet v2 enforces a strict actual-Wilson scope firewall, propagates the current-wave corrections (`1+2/n`, four-block H2, `3/(16n')`, `Λ(g)`/`63/64`, corrected finite-volume margin), flags all stale overclaims, and keeps every global E/mass-gap/H2 leaf explicitly `OPEN` with seven minimal missing-input bundles.
- **Opening exploited / ledger change:** the prior consumer theorem sheet's stale `beta_{n'}`, two-block, `(1+1/n)^2`, and `3/(4n'^4)` lines plus the current-wave operator-norm, four-block, zero-coupling, small-coupling, class-capacity, and non-Gaussian rival results -> corrected contract and 300-pass exact audit -> moves C08-L8 (bridge theorem statements/constants/scope) and propagates errata to C08-L1, C08-L2, C08-L3, C08-L4, C08-L6, C08-L7; no actual-Wilson ledger item is promoted.

---

## 1. What changed relative to the prior consumer theorem sheet

The prior consumer sheet correctly stated the conditional block-bootstrap and Smith chains, but four of its inherited lines are superseded by exact current-wave results, and one finite-volume corollary still carries a stale constant:

| # | Prior / inherited line | Verdict | Corrected consumer statement |
|---:|---|---|---|
| 1 | `β_{n'}(g)=max_ρ |c_ρ|/d_ρ^{(n'+1)/2}` is the `n'`-link response norm; `BP_loc(n',1-m^2 β_{n'}^2)`; SU(2) `β_{n'}^2≤v/2^{n'+1}`; rates `127/128, 511/512` | **REFUTED / corrected** | `||R_g||=Λ(g)=max_ρ|c_ρ|/d_ρ` independent of `n'`; rate `1-m^2 Λ^2 ρ_K ≥ 1-m^2 Λ^2`; SU(2) `Λ^2≤v/4`; legal `m=1/4` `Tr_fund` gives `63/64`; boundary supremum `15/16`; `127/128, 511/512` withdrawn (`m=1/2` with `Gmax=2` also violates `m Gmax<1`). |
| 2 | Two-block full-space H2: `S_full ⇔ S_gi ∧ C_A≥1/λ_min^⊥`, `C_A^{min,full}=max(C_A^{min,gi},1/λ_min^⊥)`, `C_B` unchanged | **REFUTED** | `A'^perp=W⊕K_g`, `Q=I,P=0,T_c≠0` on `W`; full-space H2 is four-block with coupled `W`-Schur condition; `W`-floors `2/3` (Haar 1D Z2) and `6/7` (weights `(3,1)`). |
| 3 | Single-link small-`β` coefficient `3/(4n'^4)` called sharp; floor `1+3β^2/(4n'^4)` | **ERRATUM** | Correct single-link quotient `1-3β^2/(16n')+O(β^3)` (ratio `n'^3/4`), floor `C_A^{min,full}≥1+3β^2/(16n')+O(β^3)`; optimized eigenvalue coefficient `3/(8n')`: `λ_min^⊥=1-3β^2/(8n')+O(β^4)`. |
| 4 | Zero-coupling sharp margin `(1+1/n)^2`, anchor count `(n+1)^2n^2`, finite-volume gauge-invariant margin `e^{-12β L^4}(1+1/n)^2` | **ERRATUM** | Sharp margin `1+2/n=n^3(n+2)/n^4`, anchor count `n^3(n+2)`, overcount `n^2`; at `β>0`, `λ_*(n;β)<1+2/n` (strict supremum). The unrestricted-real-`f` bound `E_n≥e^{-12β L^4}Var` survives; the gauge-invariant finite-volume margin is `e^{-12β L^4}(1+2/n)`. |
| 5 | Layered `m^4` phase bound, `BP_loc(n',1-m^4)`/`15/16` separator citation | **REFUTED** | Exact witness `E[(P_x φ)^2]=1/10>1/16=m^4` at `M=4,n=2,m=1/2`; corrected per-cube ceiling `m^2 Λ^2 ρ_K`; legal `K≥240` all-lines, `≥176` non-path. `15/16` survives only as the legitimate SU(2) `Tr_fund` boundary limit from `1-m^2Λ^2ρ_K`, not from the `m^4` proof. |

The parallel bridge snapshot still prints `(1+1/n)^2` in its accepted `beta_W=0` endpoint node and its erratum entry 7; that node must be read as `1+2/n`. The snapshot's DAG structure, seven minimal missing-input bundles, and all `OPEN` leaves are unaffected because the `beta_W=0` endpoint never discharged an open leaf.

---

## 2. Scope firewall

Every statement in the consumer contract carries one scope class; consumers must quote the class with the theorem.

| Scope class | Permitted content | Forbidden reading |
|---|---|---|
| `finite_operator_algebra` | four-block decomposition, Schur criterion, exact finite matrices | not an actual-Wilson estimate |
| `actual_wilson_beta0_finite_torus` | sharp product-Haar endpoint `1+2/n` on finite even tori | not `β>0`, not continuum |
| `actual_wilson_small_beta_finite_torus` | fixed legal torus, `0<β_W<β_1` H2 and separation | `β_1` depends on torus; no all-β/all-tori H2 |
| `actual_wilson_positive_beta_finite_torus` | strict upper margin; fixed-volume all-coupling margin | margin vanishes as `L,β→∞`; not uniform/tuning |
| `actual_wilson_asymptotic_fixed_torus` | fixed-torus `β_W→∞` gauge-variant `λ_min^⊥` floor | not gauge-invariant H2, not uniform |
| `constrained_pure_link_layered` | corrected `Λ(g)` `BP_loc` rate, capacity ceiling, separator counterexamples | not actual 4D SU(2) Wilson |
| `abstract_non_gaussian_model` | product/density-bounded barrier, parity counterexample family | parity family is not a Wilson law |
| `finite_group_testbed` | exact finite-group `ρ_K`, `2O/2I/A5`, finite-box toys | not 4D Wilson |
| `conditional_consumer` | C2-C4 logic and constants with named hypotheses | conditional on `OPEN` leaves |
| `actual_wilson_global` | only the explicit `OPEN` target statement | never a `PROVED` claim |

**Rule.** Any statement whose proof uses a constrained pure-link layered law, finite-group testbed, two-block identity, `beta_{n'}` norm, `(1+1/n)^2` margin, `3/(4n'^4)` coefficient, or `m^4` phase bound must be rejected or re-quoted from the replacement claim in `consumer_contract.json`.

---

## 3. Consumer-ready theorem sheet v2

### 3.1 Proof-of-scope lemmas (exact, actual Wilson unless marked)

**Lemma A (zero-coupling sharp cube-resampling endpoint; `PROVED`, `beta_W=0` actual Wilson).** For every `n≥2` and even `L≥2n+4`,
\[
\lambda_*(n;0):=\inf_{0\ne f\ \mathrm{gauge\ inv.}}\frac{E_n^0(f)}{\operatorname{Var}_0(f)}
=\frac{n^3(n+2)}{n^4}=1+\frac2n,
\]
with equality for `f_p=Re Tr U_p` on a unit plaquette. The four links of a unit plaquette have three base points `{0,e_1,e_2}`, not four geometric corners; hence the anchor count is `n^3(n+2)`, not `(n+1)^2 n^2` (difference `n^2`). All-tori `(H1)` at `β_W=0` is sharp at `1+2/n_0` coarse and `1+2/n'` fine `BP_loc`.

**Lemma B (strict positive-coupling upper margin; `PROVED`, actual Wilson).** For every `β_W>0`, even `L≥2n+4`, unit plaquette `p`, and `f_p=Re Tr U_p`,
\[
\frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)}
=1+\frac2n-\frac{1}{n^4\operatorname{Var}_{\beta_W}(f_p)}
\sum_{x:V_x\cap p\ne\emptyset}\operatorname{Var}_{\beta_W}(P_x^{\beta_W}f_p)<1+\frac2n,
\]
because every meeting cube has `Var_β(P_x^β f_p)>0` (two deterministic exterior configurations give opposite-sign conditional means for every `β>0`). Hence `BP_loc(n,1+2/n)`, `BP(n,1+2/n)`, and `(1+1/n)^2` are false at every positive coupling. The `β_W=0` constant is a strict supremum approached from below as `β_W→0+` on each fixed torus.

**Lemma C (four-block H2 criterion; `PROVED`, finite operator algebra).** With `U`, `Q=UU*`, `P=I-Q`, `T_c=U L_c U*`, `A'=L^2(μ')^G`, and `c` equivariant surjective block map,
\[
L^2(\mu')=U A'^c\oplus H_\perp\oplus W\oplus K_g,\quad
A'=U A'^c\oplus H_\perp,\quad A'^\perp=W\oplus K_g,
\]
`W=U((A'^c)^\perp)`, `K_g=A'^\perp∩\ker U*`; on `W`, `Q=I,P=0,T_c≠0`; on `K_g`, `Q=0,P=I,T_c=0`. Writing `L'|_{W\oplus K_g}=[[L_WW,L_WK],[L_KW,L_KK]]`, full-space H2 is equivalent to gauge-invariant H2 on `A'` plus
\[
L_{KK}-C_A^{-1}I\succeq0,\qquad
C_B^{-1}T_c|_W\preceq L_{WW}-L_{WK}(L_{KK}-C_A^{-1}I)^{-1}L_{KW}.
\]
The universal bound `λ_min^⊥≤1` survives; the two-block equality and `C_B`-invariance clause do not.

**Lemma D (small-coupling actual-Wilson H2 on a fixed torus; `PROVED`, finite volume).** Fix a legal torus (`b=2`, `n'=2n`, `L≥2n+4`). At `β_W=0` the product-Haar full-space form has gap
`ε_{C_A,C_B}=min(1+2/n'-1/C_A, (1-1/C_B)(1+2/n), 1-1/C_A, 1-1/C_B)>0`
for any `C_A>1,C_B>1`, and the gauge-invariant form has gap
`ε'=min(1+2/n'-1/C_A', (1/3)(1+2/n))>0`
at `C_A'=(n'+1)/(n'+2)<1, C_B'=3/2`.
By bounded-density operator-norm continuity of the conditional expectations, for each fixed legal torus there is `β_1>0` such that for `0<β_W<β_1` both forms hold with these constants. The single-link vector `k_e=tr U_e-μ_β(tr U_e)` lies in `K_g` and has
\[
\frac{\langle k_e,L'k_e\rangle}{\|k_e\|^2}=1-\frac{3}{16n'}\beta_W^2+O(\beta_W^3)<1,
\]
so `C_A^{min,gi}(β_W)<1<1/λ_min^⊥≤C_A^{min,full}(β_W)`; the optimized eigenvalue obeys `λ_min^⊥=1-3β_W^2/(8n')+O(β_W^4)`. Scope: fixed torus only; `β_1,C_A,C_B` are not uniform in torus or cube size; all-`β`/all-tori `(H2)` and `(H2)_diag` remain `OPEN`.

**Lemma E (weak-coupling fixed-torus full-space floor; `PROVED`, asymptotic actual Wilson).** On a fixed legal torus,
\[
\limsup_{\beta_W\to\infty}\lambda_{\min}^{\perp}(n',\beta_W)\le \Bigl(\frac{n'-1}{n'}\Big)^3
\quad(1/8,\ 8/27,\ 27/64\ \text{at }n'=2,3,4;\ 0\text{ at }n'=1),
\]
so the gauge-variant full-space single-link floor obeys `C_A^{min,full}≥(n'/(n'-1))^3` (`8` at `n'=2` versus `1` at `β_W=0`). This is not gauge-invariant H2 and not torus-uniform.

**Lemma F (finite-volume all-coupling BP/BP_loc margin; `PROVED`, corrected).** On a fixed even torus `Λ_L^4`, `P=6L^4` plaquettes, `S=Σ_p cos θ_p∈[-P,P]`, so `osc(log ρ_β)≤2β_W P=12β_W L^4`. The product-measure/density-bounded comparison (Lemma H below) gives, for every real `f`,
\[
E_n^{\mu_\beta}(f)\ge e^{-12\beta_W L^4}\operatorname{Var}_{\mu_\beta}(f).
\]
For gauge-invariant `f`, applying Lemma A at `β=0` (not the refuted `(1+1/n)^2`) gives
\[
E_n^{\mu_\beta}(f)\ge e^{-12\beta_W L^4}\Bigl(1+\frac2n\Bigr)\operatorname{Var}_{\mu_\beta}(f),
\]
hence `BP(n,varpi_β)` and `BP_loc(n,varpi_β)` hold with `varpi_β=e^{-12β_W L^4}(1+2/n)>0` for every finite `β_W≥0`. The margin tends to `0` super-exponentially as `L→∞` or `β_W→∞`; it does not provide a uniform/tuning hypothesis and does not prove or refute UV-wing `(GC*)/(CD-poly-W)/(SVG-W)`.

### 3.2 Conditional consumer theorems for E / mass gap / H2

**Theorem C2' (block-bootstrap spectral consequence; `PROVED-CONDITIONAL`).** Fix SU(2) fundamental, `n_0≥2`, `ell=n_0 a_0`. Let `k≥12`, `0≤β_k≤k+2`, and `L_{0,k}` even with
`2n_0+4≤L_{0,k}≤exp(2^k/(17k))`, `L_{0,k}→∞`, `L_k=2^kL_{0,k}`.
The straight-path coarse law at `β_k` satisfies `BP(n_0,1/2)` (restricted Cor.166 range). Assume the dyadic tower `(μ^{(j)}_{k,L_k},c_j)_{j=0}^k` satisfies `(H2)` with constants `C_A<∞`, `Γ≥1` uniform in `k,j,L_0` at every intermediate law, including non-Wilson laws. Then Cor.102 gives
\[
BP(n_k,\varpi),\qquad \varpi=\frac{\min(1/2,1/C_A)}{\Gamma}
\quad(\text{requires }\varpi_0\ge1/2),
\]
and, if a Def.-44 diagonal limit exists with bounded renormalization `Z_k` (or AC-regular observables) and is nontrivial (`H≠ℂΩ`), repaired Theorem A'/B2 gives
\[
\sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad
m_*=\frac{16\min(1/2,1/C_A)}{625e^2\Gamma\ell},\qquad
m_*^{\mathrm{imp}}=\frac{\min(1/2,1/C_A)}{16e^2\Gamma\ell}=\frac{625}{256}m_*.
\]
`0` is simple. The diagonal version needs one torus per `k`, not all-tori `(H1)`; the Def.-44 limit is a weak two-point/vacuum spectral object, not an OS/Wightman construction.

**Theorem C3' (`BP_loc` to gap; `PROVED-CONDITIONAL`).** If along the tuning (all `L` in an infinite set of even `L≥2n_k+4`, or the diagonal family) `BP_loc(n_k,varpi)` holds with `varpi,ell` independent of `k,L`, and if a Def.-44 diagonal limit exists and is nontrivial with the stated observable regularity, then every such limit has `σ(H)⊂{0}∪[16varpi/(625e^2ell),∞)` (improved `[varpi/(16e^2ell),∞)` if `n_k→∞`), with `0` simple. `BP_loc` is the primary sufficient hypothesis; `BP` must not be substituted. The finite-volume margin `e^{-12β_W L^4}(1+2/n)` of Lemma F is not uniform in `L` and does not satisfy this hypothesis.

**Theorem C4' (Smith direct `E` consequence; `PROVED-CONDITIONAL`).** Under `E_Smith` (there exist admissible `ell_0∈2M_B N` and `K` with `D_N(h;ell_0)≤2/137` for all `N≥K`, and dyadic sides `ell_N=2^{j_N}ell_0` with `N2^{-j_N}→0`, e.g. `j_N=N^2`), Smith's deterministic chain yields `ker H=ℂΩ` and `spec H⊂{0}∪[m_{ell_0},∞)` with
\[
m_{ell_0}\ge \ell_0^{-1}\log(3425/3416)=0.0026311958.../\ell_0.
\]
The weakest recorded explicit sufficient target is `S1`: some `(m,s)∈{(3,0.37),(4,0.60),(5,0.78)}` with `ϑ_N^{(i)}(n_0)≤s` for all four transverse tori, `N≥K`; then `D_N≤30s^{2^m}<3/274<2/137` (samples `0.010537, 0.008463, 0.010572`). Smith's route does not use `BP`, `(H2)`, or Theorem A/B2; `E_Smith` and `(H2)_diag` are distinct and neither is known to imply the other.

Exact consumer constants: `q_n=(2+1/n)^4`, `16<q_n≤625/16`, `q_2=625/16`; `C_*=1708/25`, `q=3416/3425`, `q<1`; C01 dictionary `c=1/8192`, `δ=e^c-1=1.2207776338377108e-4`, `a_*=log(1/δ)=9.010852311502157...`, `X_T≤c ⇔ S≤δ ⇔ d_B≥a_*`; flat defect `D_Ω=15log(N_Ω/|G|)`, `D_Ω≤2/137 ⇔ N_Ω/|G|≤e^{2/2055}=1.0009737098...`, `η_*=e^{1/2055}-1=4.867364226148e-4`.

### 3.3 Constrained class and model-class inputs (usable only with the class label)

**Layered `BP_loc` rate.** For a compact group `G`, real central mean-zero class function `g` with `Gmax=||g||_∞`, `v=E g^2`, `0<mGmax<1`, the constrained latent-τ layered model satisfies
\[
BP_{\mathrm{loc}}(n',\varpi_K),\qquad
\varpi_K=1-m^2\Lambda(g)^2\rho_K(g,m)\ge1-m^2\Lambda(g)^2,\qquad
\Lambda(g)=\max_\rho\frac{|c_\rho|}{d_\rho},
\]
independent of `n'`; `ρ_K=E[δ_t^2]∈[0,1]`. For SU(2) classes `Λ^2≤v/4` and `BP_loc(n',1-m^2v/4)` holds uniformly; `Tr_fund` (`v=1, Λ=1/2`) has legal `m=1/4` rate `63/64`, boundary supremum `15/16`, and spin-`j` rows `63/64, 323/324, 1023/1024, 2499/2500, 5183/5184` at `m=1/(2d)`. Sign characters: `1-m^2ρ_K`, uniform `3/4` at `m=1/2`, `K=2` rate `9/10`. Fixed `D8` `m=1/4` has `ρ_8=79429921779019309/214738561342504960>1/8`; hence `m^2Λ^2ρ_8 > m^2β_4^2=1/512`, certifying the `β_{n'}` cube-bound refutation. This is not actual Wilson.

**Separator capacity and qualitative counterexamples.** In the constrained non-path layered class, every real class function forces
\[
C_A\ge \frac{m^2v(b^2-1)^2}{b^4}\frac{L_0}{n_0},
\]
with sharp ceiling `(1-b^{-2})^2` (`9/16,225/256,3969/4096` at `b=2,4,8`), fixed `m=1/2,Gmax=1,b=2` value `9/64`, SU(2) `Tr_fund` `m=1/4,b=2` value `9/256`. Arbitrary positive bounded skeleton weights (including temporal plaquettes in all three temporal-spatial planes) and weak isotropic weights `ε=η/(6M^4Gmax)` on all six plaquette planes still give `C_A→∞`; coefficients `45/512` (Z2 sign `m=1/2,b=2`) and `45/8192` (SU(2) `Tr_fund` `m=1/4,b=2`). Thus full support, temporal coupling, and qualitative isotropic positivity are insufficient; the actual-Wilson avoiding property is quantitative volume-uniform plane-`(1,4)` curvature coupling on non-path columns, not a proof.

**Non-Gaussian barrier and parity counterexample.** For every product law `ν`, `E_n^ν(f)≥Var_ν(f)` with sharp constant `1`. For `0<c≤ρ≤C<∞`, `E_n^μ(f)≥cE_n^ν(f)`, `Var_μ(f)≤C Var_ν(f)`, and `λ_n(μ)≥(c/C)λ_n(ν)`; for Gaussian `ν` with `mI≤Cov≤MI` this gives `λ_n(μ)≥(c/C)(m/M)`. The full-support parity mixture `μ_ε(x)=2^{-N}(1+ε∏_i x_i)` (`N≥4`) has covariance `I_N` and `E_1(x_1)/Var(x_1)=1-ε^2→0`, while `c/C=(1-ε)/(1+ε)` and ratio/bound `(1+ε)^2`. This is abstract model-class; no actual-Wilson UV-wing consequence.

### 3.4 Global actual-Wilson frontier and exact missing-input bundles for E / mass gap / H2

Every terminal path to the mass gap and Clay targets still passes through at least one `OPEN` actual-Wilson leaf. The seven minimal missing-input bundles for `GAP_TARGET` are unchanged by all current-wave corrections:

| # | Minimal bundle | Missing input / route |
|---:|---|---|
| G1 | `{E_WILSON}` | Smith `D_N(h;ell_0)≤2/137` all `N≥K`; gap `log(3425/3416)/ell_0` |
| G2 | `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}` | uniform `C_A<∞,Γ≥1`, scale-uniform one-step split with summable `C_B`-excess at every intermediate non-Wilson law, Def.-44 limit/nontriviality, AC regularity |
| G3 | `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}` | uniform `β_W>0` all-tori `BP_loc(n_k,varpi)` with `varpi,ell` independent of `k,L`, `GS2-W`, Def.-44/REG |
| G4 | `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}` | one-cube `D(n,α)` and nontriviality `(N_u)/(T1)-(T3)` plus Def.-44/REG |
| G5 | `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}` | all-tori `(H1)+(H2-W)` variant: posterior score-covariance column-sum, summable `C_B,j`, Def.-44/REG |
| G6 | `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}` | direct `(X_avg)/(BL)` route: actual `(LD)`, non-product Gibbs `(SC)`, uniform `BP_f`, Def.-44/REG |
| G7 | `{H2_DIAG_IR, FT_W}` | cross-wall `H2→E→Smith`; finite-box thermal/multiplicity/unique-vacuum `FT_W` |

Open leaves (26): `E_WILSON, H2_DIAG_IR, BP_LOC_WILSON_TUNING, CUBE_D_ALPHA, N_U_RATIO_LOWER, GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC, SC_W, FT_W, LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, GC_STAR, CD_POLY_W, SVG_W, BALABAN_B1_B3, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR, ALL_G_LIFT`.

---

## 4. Overclaim and correction register (consumer version)

| # | Stale / overclaim wording | Verdict | Corrected statement |
|---:|---|---|---|
| R1 | `β_{n'}(g)` is the response norm; `1-m^2β_{n'}^2` rate; `127/128,511/512`; `β_{n'}^2≤v/2^{n'+1}` | **REFUTED / corrected** | `||R_g||=Λ(g)`; `1-m^2Λ^2ρ_K≥1-m^2Λ^2`; SU(2) `Λ^2≤v/4`; legal `63/64`, boundary `15/16`; illegal `mGmax=1` rows excluded. |
| R2 | Two-block full-space H2 identity and unchanged `C_B` | **REFUTED** | Four-block criterion with `W`-Schur; `W` floors `2/3,6/7,5963867/5900463,273/269`; `C_B^{min,full}(2)=+∞` in the 2D toy erratum. |
| R3 | `3/(4n'^4)` single-link coefficient called sharp | **ERRATUM** | `3/(16n')`; optimized `3/(8n')`; ratio `n'^3/4` (`2,27/4,16` at `n'=2,3,4`). |
| R4 | `(1+1/n)^2` sharp zero-coupling margin; `(n+1)^2n^2` anchor count; finite-volume gauge-invariant margin `e^{-12βL^4}(1+1/n)^2` | **ERRATUM** | `1+2/n`, `n^3(n+2)`, overcount `n^2`; at `β>0` strict upper `λ_*(n;β)<1+2/n`; corrected margin `e^{-12βL^4}(1+2/n)`; unrestricted-real-`f` bound `e^{-12βL^4}` survives. |
| R5 | `m^4` phase bound and `BP_loc(n',1-m^4)`/`15/16` citation | **REFUTED** | Witness `1/10>1/16`; per-cube ceiling `m^2Λ^2ρ_K`; legal `K≥240/176`; `15/16` only as `Tr_fund` boundary rate. |
| R6 | "Finite-volume positive all-coupling margin closes `BP_loc`" | **scope correction** | Only fixed finite volume; margin vanishes super-exponentially in `L,β`; tuning/uniform `BP_loc` remains `OPEN`. |
| R7 | "Qualitative temporal/isotropic coupling avoids separators" or "separators refute actual Wilson" | **COUNTEREXAMPLE / scope correction** | Skeleton and weak isotropic all-six-plane coupling still give `C_A→∞`; actual Wilson lies outside those families, but avoiding property is quantitative volume-uniform plane-`(1,4)` curvature on non-path columns, not an actual-Wilson theorem. |
| R8 | "Gaussian all-chaos barrier fails / extends by covariance" or "parity law is Wilson" | **scope correction** | Product non-Gaussian barrier `E_n≥Var` is `PROVED`; density-bounded comparison `λ_n(μ)≥(c/C)λ_n(ν)`; covariance alone insufficient (parity `1-ε^2`); parity is abstract, actual-Wilson UV-wing `OPEN`. |
| R9 | "`(H1)+(H2)_diag+BP_loc⇒E`" or "`H2` and `E` are equivalent" | **OPEN** | Forward implication `OPEN` even in pure-link class; `E_Smith` and `(H2)_diag` distinct, neither known to imply the other. |

---

## 5. Reproducible checks (300 PASS / 0 FAIL)

`checks.py` is pure Python 3 standard library, deterministic, exact `Fraction`/integer with high-precision `Decimal` only for transcendental consumer constants. Sections:

- **A (actual-Wilson endpoint):** `n^3(n+2)` counts and `1+2/n` values for `n=2,3,4,8,16`; overcount `n^2`; exhaustive 4D torus anchor union for all six orientations at `n=2,3` (three-corner vs four-corner); positive-beta deficit identity on a rational sample.
- **B (response norm):** SU(2) `d=2..6` legal table; withdrawn `127/128,511/512`; D8 coherent quotient `1/4` vs `1/8`; `ρ_8>1/8`; `m^2Λ^2ρ_8>1/512`; sign `K=2` rate `9/10` and witness `1/10>1/16`.
- **C (four-block/small coupling):** exact two-block counterexample (`W` fails at `C_B=1`, holds at `C_B=3`, exact `W`-floor `2`); coupled Schur equivalence; `C_A'` and `ε',ε` positivity; corrected `3/(16n')` vs `3/(4n'^4)` ratios; optimized `3/(8n')`; weak-coupling `limsup` and floor tables.
- **D (consumer constants):** `q_n` bounds; `625/256`; `C_*,q`; 70-digit `log(3425/3416)`; C01 `δ,a_*`; flat defect `2/137`, `η_*`; S1 samples vs `3/274<2/137`.
- **E (class/separator/finite volume):** capacity ceiling and coefficients; weak-isotropic `45/512,45/8192`; exact parity-mixture enumeration `N=4`; corrected finite-volume margin positivity over sample `L∈{4,8,16}`, legal `n`, `β∈{1/2,1,2}`; stale-vs-corrected factor `1/n^2`.
- **F (contract firewall):** schema, unique ids, allowed labels/scopes, all 26 open leaves, seven minimal bundles exactly matching the bridge map, five stale-claim entries with existing replacement ids, only global actual-Wilson claim is `OPEN`.

---

## 6. Status scorecard

| Claim | Label | Scope | Evidence |
|---|---|---|---|
| Four-block full-space H2 criterion | `PROVED` | finite operator algebra | Lemma C; checks C1-C7 |
| Small-coupling actual-Wilson H2 on fixed torus (`C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`, `3/(16n')`, `3/(8n')`) | `PROVED` | actual Wilson, fixed torus `0<β_W<β_1` | Lemma D; checks C8-C16 |
| Weak-coupling fixed-torus `λ_min^⊥` floor (`limsup≤((n'-1)/n')^3`) | `PROVED` | actual Wilson, gauge-variant asymptotic | Lemma E; checks C14-C17 |
| Zero-coupling sharp `BP/BP_loc/H1` endpoint `1+2/n` | `PROVED` | actual Wilson `β_W=0` | Lemma A; checks A1-A8 |
| Positive-coupling strict upper `λ_*(n;β)<1+2/n` | `PROVED` | actual Wilson `β_W>0` finite torus | Lemma B; checks A9-A10 |
| Corrected layered `Λ(g)` `BP_loc` rate and SU(2) table | `PROVED` | constrained pure-link layered | Section 3.3; checks B1-B17 |
| Real-class capacity ceiling and qualitative separator counterexamples | `PROVED`/`COUNTEREXAMPLE` | constrained pure-link layered | Section 3.3; checks E1-E7 |
| Non-Gaussian product/density-bounded barrier and parity counterexample family | `PROVED`/`COUNTEREXAMPLE` | abstract model class | Section 3.3; checks E8-E11 |
| Corrected finite-volume all-coupling Wilson margin `e^{-12βL^4}(1+2/n)` | `PROVED` | actual Wilson fixed finite torus | Lemma F; checks E12-E16 |
| Conditional block-bootstrap / `BP_loc` / Smith gap theorems C2'-C4' | `PROVED-CONDITIONAL` | spectral consumer theorems | Section 3.2; checks D1-D14 |
| Global actual-Wilson `E,FVC,H1,H2,H2_diag,BP_loc,X_avg,BL,UV-wing`, continuum, mass gap, Clay | `OPEN` | actual Wilson/Clay | Section 3.4; checks F7-F16 |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
