# Tuned-box multiplicity gap: exact entropy identity, gauge-invariant volume counterexample, and escaping-tail obstruction

**Scope.** Model-class / finite-dimensional / solvable gauge-toy theorems about the transfer-matrix criterion `B°` (`X_T≤1/8192`) along a tuned box. **No actual 4D SU(2) Wilson theorem, mass-gap proof, or Clay claim is made; those remain `OPEN`.** All counterexamples below are explicit abstract or lower-dimensional gauge models, never actual 4D SU(2) Wilson.

## 0. Result summary

Let `R` be a positive self-adjoint trace-class transfer operator normalized so that its top eigenvalue is `1=r_0>r_1≥r_2≥…≥0`. At integer transfer power `T` put
`S_T:=Σ_{j≥1}r_j^T`, `X_T:=log(1+S_T)`, `E_j:=−T^{-1}log r_j`, `q_T:=T E_1=−T log r_1`, `M_eff:=Σ_{j≥1}e^{-T(E_j−E_1)}∈[1,∞]`, and `c:=1/8192`, `δ:=e^c−1`, `a_*:=log(1/δ)=9.010852311502157306…`. Then
\[
B^\circ(T)\iff X_T\le c\iff S_T\le\delta\iff q_T-\log M_{\rm eff}\ge a_*.\tag{1}
\]
The **multiplicity gap** `log M_eff` is the exact shortfall of the bare edge criterion `q_T≥a_*`. For every `ε>0` and `d>1+e^ε`, the symmetric strictly positive stochastic matrix `M_d(r)=rI_d+(1−r)J_d/d` with `r^T=e^{-(a_*+\varepsilon)}` has `q_T=a_*+\varepsilon` yet `X_T=\log(1+(d-1)\delta e^{-\varepsilon})>c`; `ε=log2,d=3` gives equality. Thus no fixed finite-state/edge margin suffices.

**Sharp shorter-time certificate (`PROVED`).** For `α∈(0,1)`, set `A_α:=Σ_{j≥1}e^{-αT(E_j−E_1)}≥1`. Then
\[
M_{\rm eff}\le\Psi_{1/\alpha}(A_\alpha):=\lfloor A_\alpha\rfloor+(A_\alpha-\lfloor A_\alpha\rfloor)^{1/\alpha},\tag{2}
\]
sharp over all positive spectra with prescribed `(q_T,A_α)` (attained by `⌊A_α⌋` states at `E_1` and one at energy `E_1−(αT)^{-1}\log(A_\alpha-\lfloor A_\alpha\rfloor)`). Hence `B°` holds whenever `e^{-q_T}\Psi_{1/\alpha}(A_\alpha)≤δ`. Also, if `ν(E_1+u):=#{j:E_j≤E_1+u}≤Ae^{\gamma u}` with `0≤γ<T`, then `M_eff≤AT/(T−γ)`, so `q_T≥a_*+\log(AT/(T−γ))` suffices. Both are exact multiplicity-gap controls; neither is proved for actual 4D SU(2) Wilson.

**Gauge-invariant volume counterexample (`PROVED`/`COUNTEREXAMPLE`, model-class).** On the 3-torus `L^3` (`L=2T≥4`) with gauge group `Z_2`, let `H_L=\alpha_TΣ_{e}n_e` on the gauge-invariant even-subgraph (cycle) space and `R_L=e^{-H_L}`. This transfer operator is local, gauge-invariant, positive self-adjoint, reflection-positive, and entire zero-free; every nonempty even subgraph has `≥4` links and the `3L^3` plaquette boundaries give `E_1=4\alpha_T` with multiplicity `≥3L^3`. Taking `\alpha_T=(a_*+\varepsilon)/(4T)` gives `q_T=a_*+\varepsilon` exactly, yet
\[
M_{\rm eff}\ge 3L^3=24T^3,\qquad S_T\ge 24T^3e^{-\varepsilon}\delta,\qquad
X_T\ge\log(1+24T^3e^{-\varepsilon}\delta)>c
\quad\text{whenever }24T^3e^{-\varepsilon}>1.\tag{3}
\]
Explicit witness: `ε=1,T=4,L=8` gives `q_T=a_*+1=10.0108523115…`, `M_eff≥1536`, `S_T≥565.0628216…δ`, `X_T≥0.0667064246…=546.46c≫c`. With lattice spacing `1/T` the physical gap `4α_TT=a_*+1` is fixed; hence a uniform physical gap with fixed dimensionless product `a_*+ε`, together with locality, reflection positivity, gauge invariance, positivity and a zero-free entire transfer family, cannot imply `B°`. A volume-uniform multiplicity/thermal-tail bound is indispensable. (This is a `Z_2` pure-electric model, not 4D SU(2) Wilson.)

**Escaping-tail counterexample (`PROVED`/`COUNTEREXAMPLE`).** Fix `ε>0`, `m=a_*+ε`, `z_0=Σ_{j≥1}e^{-jm}=e^{-m}/(1-e^{-m})<δ`, choose `\rho` with `\delta-z_0<\rho` (e.g. `\rho=(\delta−z_0)+0.01\delta`). For each `N`, take the spectrum `{jm:j≥1}` plus `N` copies of `E_cl(N)=\log(N/\rho)`. Then `E_j^{(N)}\to jm` for every fixed `j` (pointwise spectral convergence), the edge exponent is identically `m=a_*+ε`, and the limiting spectrum satisfies `B°`; yet for every `N`,
`S_N=z_0+\rho>\delta`, so `X_N>c`. Example `ε=0.05`: `S_N=\delta+\delta/100`, `X_N−c≈1.2206×10^{-6}>0`. This shows pointwise spectral convergence (even with fixed edge margin) does not imply trace convergence; one needs the no-escape/tail condition `lim_{K→∞}limsup_NΣ_{j>K}e^{-E_j^{(N)}}=0` (or a uniform shorter-time trace `A_α≤Θ` via (2)).

## 1. Certified checks and audit

Companion pure-stdlib script `report.py` (deterministic, no file reads; **78 PASS / 0 FAIL**) verifies: `c=1/8192`, `\delta=1.220777633837710765035…e-4`, `a_*=9.01085231150215730609…`; exact identity (1) on five positive spectra; sharpness of `Ψ` (`Ψ_2(2.3)=2.09>2.0003` for a 300-state spread); the fixed-`d`/fixed-`ε` counterexamples; exact face enumeration `3L^3=192,648` at `L=4,6` and the `ε=1,T=4` witness values; the escaping-tail construction; and the exact 2D SU(2) heat-kernel tuned tower `Z(x)=Σ_{m≥0}e^{-x m(m+2)/3}` with `x_B=9.01085261192110745152…`, `x_B−a_*=3.0041895014543255×10^{-7}=\log M_eff(x_B)`, `X(a_*)−c=3.66700207887675×10^{-11}>0`, `x_0=0.486569500586318…` (the tower is entire, zero-free on `Re x>x_0`, yet the bare edge criterion fails at `x=a_*`). It also reproduces free massive scalar benchmark thresholds `μ_1=12.2374531`, `μ_3=13.4666961`, `μ_6=14.1997348` (`X=1/8192`), with multiplicity penalty `μ_1−a_*=3.2266`.

**C06/adaptive-truncation contract.** Additive single-plaquette truncation bounds (`|E_{q_N}[f]−E_q[f]|≤η_N‖f‖_2` for class functions) do not by themselves bound `B°`, which is a trace-norm/spectral condition on a `T`-th power. For contractions `R′,R`, `|Tr(R′)^T−Tr R^T|≤T‖R′−R‖_1`; with spatial volume `Θ(T^3)` (plus time), direct product-measure propagation requires per-plaquette tolerance `o(\delta T^{-4})`, stronger than the minimal positivity schedule `N_pos(β_N)~0.83\log N` at `\beta_N≈0.3715\log N`, whose tail is `exp(−2β_N)\log N`. A refined schedule `O(\log N/\log\log N)` is plausible asymptotically, but a 4D uniform crossover theorem is `OPEN`.

## 2. Labels and open status

`PROVED`: (1); sharp `a_*+\log(d−1)` finite-state counterexample; `Ψ` extremum (2) and gap+density bound; `3L^3` plaquette count; escaping-tail tail contract; telescoping trace bound; 2D/benchmark constant identities. `COUNTEREXAMPLE` (model-class only): `Z_2` pure-electric torus (3); escaping-tail spectrum; `M_d(r)` fixed-`d` families. `OPEN`: actual 4D SU(2) Wilson `(B°)`/`(B_tun)`, uniform `M_eff`/thermal-tail control, no-escape `(P)`, uniform gap+density profile, mass gap; no actual Wilson or Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
