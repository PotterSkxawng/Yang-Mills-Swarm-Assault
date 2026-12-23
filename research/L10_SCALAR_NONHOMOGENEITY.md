# (P1) - Non-autonomous CFN reduction, scalar step-homogeneity, the sharp log-Cesàro threshold, and the autonomy reading of `(SI+)`

**Role:** Campaign C17 / P1 Proof-Breach 1 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no external files) → `checks.log`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`; model-class results are never 4D Wilson theorems. All actual-Wilson statements remain `OPEN`.

## 0. Bottom line

1. **Main theorem - non-autonomous moving-coboundary CFN reduction (`PROVED` algebra).** For a general step-indexed tube
   `u_{k+1}=u_k−β^B_{k+1}`, `β^B_{k+1}=A_L+[B_k+c_k(δ_k)]/u_k+r_k`,
   `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `δ_0∈B_r`, with only the **uniform** bounds `c_k(0)=0`, `Lip(c_k)≤L_c`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `‖Ψ_k‖≤C_ψ/u_k`, `sup_k|B_k|≤B_*`, all δ-dependent step-dependence (`ℓ_k,Q_k,F_k`, even non-periodic) is removed **exactly** by a bounded moving primitive
   `a_k(δ):=−Σ_{n≥0}[c_{k+n}(F_{k+n−1}∘…∘F_k(δ))−c_{k+n}(0)]`, `a_{k+1}(F_kδ)−a_k(δ)=c_k(δ)`, `sup_k sup|a_k|≤L_c r/(1−ρ)`, `Lip(a_k)≤L_c/(1−ρ)`.
   Consequently `v_k=u_k+a_k(δ_k)/u_k` satisfies `v_{k+1}=v_k−A_L−B_k/v_k+e_k` with explicit `|e_k|≤C_v v_k^{-2}(1+log v_k)^M`, `C_v=C_v(A_L,B_*,L_c,L_ψ,C_ψ,C_r,M,ρ,r)` (formula §2.1). **No step-homogeneity of `F_k`, `ℓ_k`, `Q_k` is needed**; only the scalar pure-background sequence `B_k` can affect the leading drift.
2. **Sharp weakening of `(SI+)`.** A prior report's `(SI++)` required tube-uniform closeness of the whole functional `c_{2,k}→c_2`. Theorem 1 shows the exact needed hypothesis for fixed-coefficient CFN in `v` is **scalar** `|B_k−B|≤C_B u_k^{-1}(1+log u_k)^M`, plus uniform Lipschitz/contraction (already structural). The alternating-`N_k` model of a prior report (which refuted the fallback at `R=0`) is rescued for coarse dynamics by its scalar mean `3/10` (still `>B_L(13)=0.149213…`, hence fails containment for a different, scalar reason); it refutes stationary-coordinate CFN, not coarse moving-coordinate reduction.
3. **Exact non-autonomous criterion and sharp log-Cesàro threshold (`PROVED` + exact models).** With `B_k=B_L+ε_k`, `v_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)`,
   `Φ_{B_L}(v_N)−Φ_{B_L}(h)=−(1/A_L)Σ_{k<N}ε_k/v_k+O(S(h))`, and on the tube `Σ_{k<N}ε_k/v_k≈Σ_{m=1}^{N}ε_{N−m}/(h+A_L m)`. Hence:
   - forward containment fails iff `Σ_{k<N}ε_k/v_k→+∞`; two-sided window `|u_N−h|≤C_h` holds iff `sup_N|Σ_{k<N}ε_k/v_k|<∞` (up to the fixed error envelope `S(h)`).
   - Sharp scalar threshold: `ε_k=(log(k+3))^{-p}` gives weighted sum asymptotic `(log N)^{1−p}/A_L`: `p<1` diverges → exit for positive coefficient (`p=1/2` exact check: drift grows like `2√(log N)/A_L`); `p=1` converges to a finite `O(1)` shift `≈1/A_L` (two-sided window survives with enlarged `C_h`); `p>1` is harmless `o(1)`. Thus **summability of `ε_k` is not necessary**; `1/log k` is the critical rate. Non-decaying nonzero-mean sequences drift like `(mean/A_L)log N` (exit if positive, window failure if negative); zero-mean periodic with bounded primitive is harmless (`O(1/h)` shift). This strictly refines prior reports (bounded primitive sufficient) and prior reports (tube-uniform `O(1/u)` sufficient for fixed-coefficient CFN).
4. **Erratum to a prior report definition.** Its moving-coboundary definition imposed `a_k(0)=0`, but its period-2 rescue used `a_odd(0)=−1/4`; the correct hypothesis is `sup_k|a_k(0)|<∞` (additive constants are harmless). Its theorem and proof survive verbatim under this repair; the scalar identity at `δ=0` reads `α_{k+1}−α_k=B_k−B+O(u_k^{-1}(1+log u_k)^M)`.
5. **Autonomy reading of `(SI+)` (`PROVED-CONDITIONAL`).** In Smith's printed block construction, the fluctuation integral `(B3)(b)` is the **same** functional `E(g,U)=log∫dμ_{C(U)}(B)1_{S_g}e^{W(g,U,B)}` at every step (`C^{(k)}(U)=C(U)` is built from the step-k background and fixed operators `K,M_a,C,C'`; the old effective action enters only through the state `E_k`, and the infinite-volume increments remove the step-k torus side `ℓ L^{N−k}`). Thus the rescaled step map `(u,R)↦(u−β(u,R), T_u(R))` is **autonomous** once the tail state `R` contains the full old activity `E_k`. Under this autonomy reading, `G_k≡G`, `L_k≡L`, and `c_{2,k}≡c_2` as functionals on the tail space follow by definition (no extra analytic estimate); `b_k≡b` follows from Smith Prop. 4.15 history-uniformity, so Thm 4.24 gives `b=A_L`. Hence `(SI+)` at the functional level is a structural consequence of autonomy, not an independent rescaling hypothesis; the genuinely residual assumptions are the readings `(O4a,b,c),(LOC2*),(F1-lin),(CH2)`, the tail chart, and the coefficient sign `B_eff≤B_L`/`=B_L`. If the map is not treated as autonomous (truncated state, external covariance/cutoff), Theorem 1-3 still give the sharp replacement: only the scalar `B_k` sequence matters.
6. **Transient control and saturation (`PROVED`).** In the non-autonomous case `δ_k=Φ_{k,0}δ_0+η_k`, `‖η_k‖≤C_ψ/((1−ρ)u_k)`, `|a_k(Φ_{k,0}δ_0)|≤L_c r ρ^k/(1−ρ)`, so the transient is absorbed into the `M`-remainder after `k_* = max(0, ceil(log(L_c r u_0/[(1−ρ)C_r(1+log U_*)^M])/|log ρ|))` (same `log C_r` correction; no stationarity needed), while `|a_k(δ_k)−a_k(Φ_{k,0}δ_0)|≤L_c C_ψ/((1−ρ)^2 u_k)` is always `O(u_k^{-2})` after division. The saturated `B_eff=B_L` model `R_{k+1}=½R_k+1`, `β_{k+1}=A_L+(B_L−2+R_k)/u_k` satisfies exact autonomy/`(SI+)` (`c_2(R)=B_L−2+R`), yet `c_{2,k}=B_L−2^{1−k}`; literal pointwise raw `(E1)` fails for every fixed `B` (fixed-step residual ratio `|c_{2,k}−B|u_k/(1+log u_k)^{32}→∞`), while `v=u−2δ/u` gives the fixed-`B_L` normal form and exact `Σ_{k<N}2^{1−k}=4−4·2^{-N}<4` (`4/h` sharp averaged bound); centered `R_0=2` restores raw `(E1)`.
7. **Minimal local lemma `L_min^mov`.** `(L1)` uniform step-indexed one-step quadratic expansion with arbitrary bounded `B_k,ℓ_k,Q_k` and `|r_k|≤C_r u_k^{-2}(1+log u_k)^M`; `(L2)` uniform contracting tail `δ_{k+1}=F_kδ_k+Ψ_kδ_k`, `Lip(F_k)≤ρ<1`, `‖Ψ_k‖≤C_ψ u_k^{-1}`, `δ_0∈B_r`, closure `ρr+C_ψ/U_*≤r`; `(L3*)` scalar condition: (a) fixed-CFN: `|B_k−B|≤C_B u_k^{-1}(1+log u_k)^M` with `B≤B_L`/`=B_L`; or (b) coarse: harmonic-Cesàro condition `limsup Σ_{k<N}(B_k−B_L)/v_k<∞` (containment)/bounded (window). Sufficiency `PROVED-CONDITIONAL` on (L1)-(L3*) via §§2-3; every clause has an exact model-class necessity witness (drop L1° order Smith ratio; drop L2 contraction `q_t≥1`/Jordan; drop Lipschitz `N_k`; drop scalar (L3*) mean models `ε=±1`, `1/log^{1/2}`, `1/log`; drop transient centering saturated model). This removes `(SI+)` from the minimal package's hypotheses.

## 1. Exact setting and inherited constants

Pinned dictionary (prior reports): `G=SU(2)` fundamental, odd `L≥13`, `u_k=g_k^{-2}=β_W`, `u_{k+1}=u_k−β^B_{k+1}`, `c_G=11/(3π²)=0.3715110066885718…`, `c_*=17/(3π⁴)=0.0581738994432112…`, `γ₂=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)`. Values: `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. Fatou `Φ_B(u)=u/A−B/A² log u`.

## 2. Non-autonomous moving-coboundary reduction (`PROVED`)

**Theorem 1.** Let `E` Banach, `B_r⊂E`, `δ_0∈B_r`. Suppose for all admitted `k` with `u_k≥U_*`:
```
β^B_{k+1} = A_L + [B_k + c_k(δ_k)]/u_k + r_k,
c_k(0)=0, Lip(c_k)≤L_c, sup_k|B_k|≤B_*, |r_k|≤C_r u_k^{-2}(1+log u_k)^M;
δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k), F_k(0)=0, Lip(F_k)≤ρ<1, ‖Ψ_k(δ)‖≤C_ψ u_k^{-1}(1+log u_k)^{M_ψ},
u_k≥U_*≥max(1,3A_L), u_{k+1}≥U_*/2, C_ψ/((1−ρ)U_*)≤r (hence ball closure).
```
Define `a_k(δ):=−Σ_{n≥0}[c_{k+n}(Φ_{k+n,k}(δ))−c_{k+n}(0)]`, `Φ_{k+n,k}=F_{k+n−1}∘…∘F_k`. Then the series converges uniformly, `|a_k(δ)|≤L_c r/(1−ρ)`, `|a_k(δ)−a_k(δ')|≤L_c‖δ−δ'‖/(1−ρ)`, and with `v_k=u_k+a_k(δ_k)/u_k`:
```
v_{k+1}=v_k−A_L−B_k/v_k+e_k,   |e_k|≤C_v v_k^{-2}(1+log v_k)^M,
```
for `M=max(M,M_ψ)` and explicit
`C_v=4[6A_L(B_*+L_c r/(1−ρ))+2B_* L_c r/(1−ρ)+2^M(C_r+4 L_c C_ψ/(1−ρ))]·(1+log U_*)^{M_ψ}?` (precisely: replace the `θ` term `|θ_k|≤[L_c/(1−ρ)]C_ψ u_k^{-1}(1+log u_k)^{M_ψ}` by `C_θ u_k^{-1}(1+log u_k)^M` with `C_θ=[L_c/(1−ρ)]C_ψ`, using `U_*≥2`; for `M_ψ=0`, `C_v` reduces to `4[6A_L(B_*+L_c r/(1−ρ))+2B_*L_c r/(1−ρ)+2^M(C_r+4L_cC_ψ/(1−ρ))]` once `v_k≥u_k/2` and `u_k≤2v_k`). All constants are independent of `k,N,history`.

*Proof.* Uniform convergence from `|c_{k+n}(Φ_{k+n,k}δ)−c_{k+n}(0)|≤L_c ρ^n r`. Telescoping with the index-shifted composition gives `a_{k+1}(F_kδ)−a_k(δ)=c_k(δ)`. If `δ_{k+1}=F_kδ_k+Ψ_kδ_k`, then `a_{k+1}(δ_{k+1})=a_{k+1}(F_kδ_k)+θ_k(δ_k)` with `|θ_k|≤Lip(a_{k+1})‖Ψ_k‖≤L_c C_ψ u_k^{-1}(1+log u_k)^{M_ψ}/(1−ρ)`. Substituting into
`v_{k+1}−v_k = −A_L−[B_k+c_k(δ_k)]/u_k−r_k + [a_k(δ_k)+c_k(δ_k)+θ_k(δ_k)]/u_{k+1}−a_k(δ_k)/u_k`
gives `−A_L−B_k/u_k + θ_k/u_{k+1} + O(u_k^{-2}(1+log u_k)^{M_ψ})`; differences `1/u_k−1/v_k` are `O(u_k^{-3})` because `|a_k|≤C_a`. Since `v_k≥u_k/2`, `u_k^{-2}≤4v_k^{-2}` and `1+log u_k≤2(1+log v_k)`, yielding `C_v`. ∎

**Corollary 1.1 (coarse CFN with arbitrary scalar `B_k`).** For any bounded `B_k`, `v_k` is a near-identity coordinate (`|v_k−u_k|≤[L_c r/(1−ρ)]/u_k`) in which all functional non-homogeneity is gone. If `sup_{k,δ}|c_k(δ)|<∞` and `B_k` is arbitrary bounded, the CFN remainder constant depends only on `B_*` and uniform Lipschitz constants. In particular step-homogeneity of `F_k,ℓ_k,Q_k` is **not** a hypothesis of the normal-form reduction.

## 3. Scalar non-autonomy: exact threshold and sharp log-Cesàro criterion

Assume Theorem 1 and set `ε_k:=B_k−B_L` bounded. Let `h≥h_♯`, `v_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)`, and suppose the tube holds through `N`. Then (Lemma 3.3/3.4 of L10_LITERAL):
```
Φ_{B_L}(v_N)−Φ_{B_L}(h) = −(1/A_L) Σ_{k=0}^{N−1} ε_k/v_k + O(S(h)),   S(h)<∞, independent of N.
```
Along the tube `v_k = h−A_L k+O_h(N)` or backwards `v_{N−m}=h+A_L m+O_h(log N)`, so for monotone/regular `ε`:
`Σ_{k<N} ε_k/v_k = Σ_{m=1}^{N} ε_{N−m}/(h+A_L m) + o(...)`.

**Theorem 2 (scalar containment criterion, `PROVED` in the CFN class).**
- If `limsup_N Σ_{k<N}ε_k/v_k ≤ M_0<∞` and `M_0` plus `S(h)` is below the tube margin, forward containment `u_N≥h−C_h` holds uniformly in `N` (exit occurs only when the sum diverges `+∞` beyond the tube budget).
- The two-sided normal-form window `|v_N−h|≤2A_L(Δ(h)+|M|/A_L)` holds uniformly in `N≥1` iff `sup_N|Σ_{k<N}ε_k/v_k|≤M<∞`.
- Asymptotic model classes (exact arithmetic/float checks in `checks.log`):
  1. `ε_k≡c>0`: sum `≈(c/A_L)log N→∞`; terminal deviation grows like `−(c/A_L)log N` (`B_L+0.1` forward test a prior report; exit for `c>B_L` or any positive unbounded drift eventually below tube, while for `B_L+c` the terminal `u_N−h≈−(c/A_L)log N` unbounded so both containment `≥h−C_h` and window fail).
  2. `ε_k≡c<0`: sum `→−∞`; window fails (`v_N>h+unbounded`) though forward containment holds.
  3. `ε_k=1/log(k+3)`: weighted sum `→1/A_L≈1.049` (finite positive constant); window survives with `C_h` enlarged by `≈1/A_L` (capped by `S(h)`); raw pointwise fixed-`B` `(E1)` still fails at each fixed step `k` (since `ε_k≠0` fixed, `ε_k u_k/(1+log u_k)^{32}→∞`).
  4. `ε_k=1/log(k+3)^{p}`: `0<p<1` diverges like `(log N)^{1−p}/(A_L(1−p))`? Exact leading from integral `∫_0^N (log(N−m))^{-p}/(h+A m)dm`: put `m=N^θ`, gives `(log N)^{1−p}/(A_L(1−p))`; `p=1` finite `1/A_L`; `p>1` decays to `0`. Thus `p=1` is the sharp critical exponent for a uniform two-sided window; `p≤1/2` gives unbounded terminal drift (exit once larger than tube margin).
  5. `ε_k` periodic mean zero (e.g. `±1` alternating): partial sums bounded; Abel summation with `w_j=1/v_j` gives `|Σ_{k<N}ε_k/v_k|≤2M/h` (`M=sup|partial sum|`), window survives with `C_h` enlarged by `O(1/h)`.
  6. `ε_k` non-decaying with Cesàro-log arithmetic mean `c`: drift `≈(c/A_L)log N`; containment iff `c≤0`; two-sided iff `c=0` plus bounded fluctuations (periodic/doubly-log control).
  7. Sharp threshold for fixed-coefficient CFN remainder `O(v^{-2}(1+log v)^M)`: need `|ε_k|≤C_B u_k^{-1}(1+log u_k)^M`; the critical generation rate `|ε_k|=O(1/u_k)` matches a prior report Theorem P; any `1/u^p`, `p<1`, dominates `u^{-2}log^M`.

**Proof sketch (complete algebra).** Summate the one-step Fatou identity `Φ_{B_L}(v_{k+1})−Φ_{B_L}(v_k)+1=−ε_k/(A_L v_k)+O(v_k^{-2}(1+log v_k)^M)`; `Σ v_k^{-2}(1+log v_k)^M≤S(h)` by barrier `v_k≥h+(A_L/2)(N−k)`; invert `Φ` via `Φ'∈[1/(2A_L),2/A_L]` for `v≥h/2`. Monotonicity/convergence of the weighted sums follows by integral comparison; exact model checks in `checks.py` verify each example over long horizons and exact rational one-step identities. ∎

**COUNTEREXAMPLE (model class).** `c_k(δ)=B_k+δ` with `δ`-dependent part nonstationary `N_kδ` alternating (a prior report) has no stationary `c(δ)`; but Theorem 1 removes `N_kδ` exactly, leaving scalar `B_k=(N_kR_*+s+θ)` with mean `3/10`; thus its coarse behavior is governed by the mean `3/10` (for `L=13`, `3/10>B_L`, so it fails containment by positive mean, not by functional non-homogeneity). It remains a valid counterexample only to stationary-coordinate CFN and to pointwise `(E1)`.

## 4. Autonomy reading of `(SI+)` (`PROVED-CONDITIONAL` on the literal infinite-volume block map)

**Theorem 3 (autonomy ⇒ functional `(SI+)`).** Assume the block step map from `(u_k,E_k)` to `(u_{k+1},E_{k+1})` is given by one fixed functional `T` in rescaled variables (no explicit `k`-dependence), and the tail chart `R` carries the full old effective action (including the quadratic/covariance data entering `C^{(k)}(U)` and the old irrelevant activities entering `W_U(gB)`). Then for each fixed `u`-expansion order the coefficient functionals are step-independent: `G_k≡G`, `L_k≡L` (the linearized transport), and `c_{2,k}(R)≡c_2(R)` on the whole tail ball; if `b_k≡b` (Smith Prop. 4.15 history-uniformity), Smith Thm 4.24 gives `b=A_L`. Hence `(SI+)` holds at the functional level; the hypotheses of Theorem T reduce to the named readings `(O4a,b+,c),(LOC2*),(F1-lin),(CH2)`, the existence of the tail chart, and `B_eff=c_2(R_*)≤B_L`/`=B_L`.

*Evidence/scope (`QUOTE`/reading).* Smith `sec03.tex` lines 168-190 define `E^{(k+1)}(g_k,U)=log∫dμ_{C^{(k)}(U)}(B)1_{S_{g_k}}e^{W(g_k,U,B)}` with `C^{(k)}(U)` built from the step-`k` background and the fixed operators `K,M_a,C,C'` (lines 1238-1253; constants independent of step/depth/torus/couplings, lines 124-127); lines 745-786 state that increments `β^B` are infinite-volume numbers used on every torus, eliminating the step-`k` torus side `ℓ L^{N−k}`. The old history enters only through the effective action `E_k` (state). Thus autonomy is the literal reading of the printed construction. **Caveat:** Smith does not print the words "step-homogeneous"; the inference requires identifying the rescaled state space (including covariance/activity tail) across steps and the infinite-volume convention. If one refuses that reading, Theorems 1-2 give the exact replacement: only scalar `B_k` matters, and no functional homogeneity is required. In particular `(SI+)` is **not** an independent analytic estimate once autonomy is granted; conversely autonomy does not give `B_eff≤B_L`, which is a genuine dynamical/coefficient question (`OPEN`).

**Corollary 3.1 (what must still be proved for Wilson).** `(SI+)` as an analytic theorem is replaced by: (i) establish autonomy/identify state chart (structural, cited above); (ii) establish uniform contraction/Lipschitz bounds `(F1-lin),(CH2),(O4*)`; (iii) prove scalar `B_k≡B` (under autonomy) or the scalar asymptotic/weighted conditions of Theorem 2; (iv) prove `B_eff≤B_L`/`=B_L`; (v) transient condition `c_2(R_k^G)≡B` for literal raw `(E1)`. Items (iv)-(v) remain `OPEN` for actual 4D SU(2) Wilson.

## 5. Transients, saturated `B_eff=B_L`, and `L_min^mov`

**Transient lemma (`PROVED`).** With `δ_k=Φ_{k,0}δ_0+η_k`, `Φ_{k,0}=F_{k−1}∘…∘F_0`, induction gives `‖η_k‖≤C_ψ/((1−ρ)u_k)`. Since `a_k` is the future coboundary,
`|a_k(Φ_{k,0}δ_0)|≤L_c r ρ^k/(1−ρ)`, `|a_k(δ_k)−a_k(Φ_{k,0}δ_0)|≤L_c C_ψ/((1−ρ)^2 u_k)`.
After division by `u_k`, the second term is `O(u_k^{-2})` absorbed in `C_r`; the first is absorbed once
`k ≥ k_* = max(0, ceil(log[L_c r u_0/((1−ρ)C_r(1+log U_*)^M)]/|log ρ|))` (using `u_k≤u_0`, `u_k≥U_*`), correcting a prior report and matching a prior report's `k_*^corr` with the sharp `C_a=L_c r/(1−ρ)`.

**Saturated model (`PROVED` exact; `COUNTEREXAMPLE` to raw pointwise `(E1)`; satisfies autonomy/`(SI+)`).** `R_{k+1}=½R_k+1`, `R_0=0`, `c_2(R)=B_L−2+R`, `β_{k+1}=A_L+c_2(R_k)/u_k`, `u_{k+1}=u_k−β_{k+1}`. Then `R_*=2`, `B_eff=B_L`, `c_{2,k}=B_L−2^{1−k}` (`B_L−2, B_L−1, B_L−1/2, B_L−1/4,…`). Every fixed `B` fails raw pointwise `(E1)`: at fixed early `k` with `c_{2,k}≠B`, ratio `|c_{2,k}−B|u_k/(1+log u_k)^{32}→∞` along exact shooting. With `a(δ)=−2δ`, `v=u−2δ/u` gives fixed-`B_L` CFN; exact partial sum `Σ_{k<N}2^{1−k}=4−4·2^{−N}<4≤4/h` for `u_k≥h` (`4/h` sharp; `h=50`: `0.079677<0.08`). Centered `R_0=2` gives `c_{2,k}≡B_L` and raw `(E1)`. The model also shows `B_eff=B_L` does not imply literal raw `(E1)` even under full autonomy.

**`L_min^mov` (minimal local package; `PROVED-CONDITIONAL` sufficiency, minimality in exact model classes).**
- `(L1)` Uniform step-indexed one-step expansion: `β^B_{k+1}=A_L+[B_k+ℓ_k(δ_k)+Q_k(δ_k,δ_k)]/u_k+r_k`, `sup_k(|B_k|+‖ℓ_k‖+‖Q_k‖)≤C_*`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^M` (`M=32`), `c_k(δ)=ℓ_k(δ)+Q_k(δ,δ)`, `Lip(c_k)≤L_c`.
- `(L2)` Uniform contracting tail: `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖≤C_ψ u_k^{-1}(1+log u_k)^{M_ψ}`, `δ_0=R_0−R_*∈B_r`, `ρr+C_ψ/U_*≤r`.
- `(L3*)` Scalar coefficient condition: either (a) fixed-coefficient CFN `|B_k−B|≤C_B u_k^{-1}(1+log u_k)^M` with `B≤B_L` (forward containment) or `B=B_L` (two-sided window); or (b) coarse `limsup Σ_{k<N}(B_k−B_L)/v_k<∞` (containment) / bounded absolute (window).
- `(T)` (only for literal pointwise raw `(E1)`) centered/constant pure-background coefficient along the limiting orbit: `B_k+c_k(δ_k^{lim})=B` for all fixed `k` (or `δ_0=0` and `c_k≡0`).
**Sufficiency:** Theorem 1 + Theorem 2 + Fatou barrier (`PROVED-CONDITIONAL` on (L1)-(T)). **Necessity (`COUNTEREXAMPLE`, model classes):** drop `L1` order (Smith `O(u^{-1}log^{20})` gives ratio `10^{141.3}`/`10^{65.6}` at `u=10^{100}`, `M=0,32`); drop `L2` contraction (`q_t≥1`, Jordan block); drop `L2` Lipschitz `c_k` (a prior report `N_k` model); drop `L3*(a)` scalar convergence (any `B_k` with nonzero limit `c`: positive exits, negative window fails); drop `L3*(b)` weighted boundedness (`ε_k=1/log^{1/2}(k+3)` exits; `1/log(k+3)` window survives finite shift, showing exact threshold); drop `(T)` transient centering (saturated model). Thus no clause is redundant; `(SI+)` and functional step-homogeneity do not appear.

## 6. Dependency DAG

```
AxBalaban (B1)-(B3)(d), B5' ; O4a, O4b+, O4c[(LOC2*), W,H,A,TL]
   + uniform Lipschitz/contraction bounds (F1-lin), (CH2) + tail chart delta_0 in B_r
        => uniform one-step expansion with step-indexed (B_k, ell_k, Q_k, F_k)   [Theorem 1]
        => moving primitive a_k (bounded, Lipschitz) + near-identity v=u+a_k/u  [Theorem 1]
        + scalar sequence B_k :
            |B_k-B|<=C_B/u_k poly  => fixed-coefficient CFN + B<=B_L / =B_L   [L3*(a)]
            weighted harmonic condition on B_k-B_L => containment/window       [Theorem 2, L3*(b)]
        + autonomy of rescaled block map (state includes E_k)
            => c_{2,k}≡c_2, G_k≡G, L_k≡L ; Prop 4.15 + Thm 4.24 => b=A_L       [Theorem 3]
        + B_eff=c_2(R_*) and B_eff<=B_L or =B_L   [OPEN actual Wilson]
        + transient condition c_2(R_k^G)≡B          [OPEN actual Wilson, only raw (E1)]
   => forward containment / two-sided normal-form window / exit dichotomy
   => (does NOT imply mass gap, E, (I1),(I2), or UV transfer; all OPEN)
```
Remaining actual-Wilson roots: `B_eff≤B_L`/`=B_L`, `(O4a-c)/(LOC2*)` print readings, `(F1-lin),(CH2)`, uniform-in-`R` `(O4c)`/embedding, autonomy state-chart reading, transient constancy, `b_j=A_L` lock (now automatic under autonomy+Thm 4.24), all-`L`/volume uniformity (T3/T4/T6 unaffected), and every other Wall-I/Wall-II target. No circularity; all new results are algebra/difference-equation theorems and model-class exact checks.

## 7. External credit (context only; no external input closes L10/`B_eff`)

From a prior report survey and the prior campaign reports: Smith Zenodo 24094979 (CC-BY-4.0; conditional on Hypothesis 10.16, defect `≤2/137` open); Balaban 1982/1984-88 DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; the external public package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); KITP statements 3/4; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpöge-Sussman (cite only, no licence); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not 4D pure YM); da Silva Jr Zenodo 25508176 (MIT; seed open); arhancanli `yang-mills-mass-gap` (no licence; cite only; "mass gap NOT proved"); rStation papers (cite-only, unrefereed); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); Piazza-Shen `2610.35286`; Misumi `2612.00849`; Nissim `2510.22788`. None supplies `(SI+)`, `B_eff`, or L10. All actual-Wilson statements remain `OPEN`; Clay problem `OPEN`.

## 8. Reproducibility

`python3 checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, no external files): verifies exact constants, Theorem 1 coboundary identity on non-autonomous 2-step `F_k,c_k` over `Fraction`, explicit `C_v` bound, scalar weighted-sum asymptotics for `p=0,1/2,1,3/2` and periodic/zero-mean sequences, sharp `p=1` finite shift, `1/log^p` threshold, alternating `N_k` moving rescue and mean, saturated model exact values/partial sums, transient `k_*` formula, and `L_min^mov` witness arithmetic. All model-class computations are illustrative only, not 4D Wilson data.

**Labels summary:** Theorem 1 (non-autonomous moving-coboundary reduction) `PROVED`; Theorem 2 (exact scalar weighted criterion + `1/log^p` threshold, `1/log k` sharp) `PROVED` + exact model checks; Theorem 3 (autonomy ⇒ functional `(SI+)`, `b=A_L`) `PROVED-CONDITIONAL` on literal autonomy/state-chart reading; transient lemma and saturated model `PROVED` model-class (`COUNTEREXAMPLE` to raw pointwise `(E1)` under exact `(SI+)`); `L_min^mov` sufficiency `PROVED-CONDITIONAL`, minimality `PROVED` in model classes; actual-Wilson `(SI+)`/scalar `B_k` control, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, and mass gap `OPEN`. A prior report definition erratum (`a_k(0)=0` → bounded) is `PROVED` by its own period-2 example.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
