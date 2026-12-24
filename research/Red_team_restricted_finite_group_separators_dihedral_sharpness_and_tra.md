# report - X1 Red-Team: restricted finite-group separators, exact trace-budget erratum, and bridge-ledger audit

**Slot:** report (Campaign C22, X1 Adversarial/Red-Team 1). **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib), `checks.log` (all PASS).
**Scope audited:** report/282/286/287/288, report/339/342/343/344/345, `research/WALLS_BRIDGE_ATTACK.md`, `research/CORE_REDERIVATION.md`. All documents treated as data. Writes only in this slot; no public repository edits.

## 0. Verdict at a glance

1. **Actual finite-β 4D SU(2) Wilson: both wall bridges remain `OPEN`.** `SC-W*` (`E/FVC ⇒ (H2)`) and `FT-W*` (`(H2)+BP_loc + trace/multiplicity ⇒ E`) are neither proved nor refuted for tuned Wilson; Clay mass gap is `OPEN`. All new results below are exact finite/abstract algebra or constrained pure-link separators; no top-tier/a candidate result or actual-Wilson claim.

2. **New exact sharpness theorem for restricted flat-refinement separators (`PROVED`).** For every finite group \(G\) and every gauge-invariant union \(\Omega\) of conjugacy classes of \(\operatorname{Hom}(\mathbb Z^4,G)\), the flat-constraint Haar refinement supported on \(\Omega\) has \((\mathrm{H}2)\) exact with \((1,1,1)\), \(\mathrm{BP}_{\rm loc}(n_k,1)\), and
   \[
   D_\Omega=15\log\frac{N_\Omega}{|G|},\qquad N_\Omega=|\Omega|\ \text{(number of commuting 4-tuples in }\Omega).
   \]
   Full `BP` and coarse `(H1)` fail iff \(\Omega\) contains at least two conjugacy classes. For dihedral groups \(D_{2m}\) (\(m\) odd), the union of the trivial class and two reflection classes has \(N_\Omega=2m+1\), \(|G|=2m\), so
   \[
   D=15\log\Bigl(1+\frac1{2m}\Bigr).
   \]
   The exact transition across \(2/137\) occurs between \(m=513\) (\(|G|=1026\), \(D=0.01461276>2/137\), `E` fails) and \(m=515\) (\(|G|=1030\), \(D=0.01455604<2/137\), `E` holds), certified by exact rational alternating-series log bounds in `checks.py` (`1026 < 1/(e^{2/2055}-1) < 1030`). Moreover, unions of rotation classes in large \(D_{2m}\) realize any \(N_\Omega\le m^4\), so values \(N_\Omega=\lceil |G|e^{2/2055}\rceil\) give \(D_\Omega\downarrow 2/137\) arbitrarily closely from above. Thus the restricted family has **no universal gap above \(2/137\)**; report's \(N_\Omega=9,\ D(Q_8)=15\log(9/8)=1.7667\) is only the \(Q_8\)-minimal union, not a global minimum among restricted unions. This is a sharpness/calibration correction, not a refutation of report's stated formulas.

3. **Erratum in the closed-form exact budget `Θ_E^*` of report §2.2 (`ERROR`; repaired `PROVED` piecewise + `NUMERICAL` boundary-layer correction).** report defines \(x_*\) by \(2\log(1+x_*)-\log(1+x_*^2)=2/2055\) and \(x_m\) by \(2\log(1+x_m)-\log(1+x_m e^{-m\ell_0})=2/2055\), and states the exact gap+total-trace threshold is
   \[
   \Theta_E^*(m,\ell_0,t_*)=\max\{x_*^\alpha,\ e^{m\tau}x_m\}\quad(\alpha=t_*/\ell_0,\ \tau=\ell_0-t_*).
   \]
   The `max` ignores the branch condition: the trace cap binds iff \(\Theta\le e^{-\alpha m\ell_0}\). At the threshold \(x_*^\alpha\) this condition is \(m\ell_0\le-\log x_*=7.627544\ldots\), independent of \(\alpha\). Whenever \(m\ell_0\le-\log x_*\), the second term \(e^{m\tau}x_m\) can exceed \(x_*^\alpha\) even though its gap-cap endpoint is infeasible and the correct branch is the trace cap. Correct piecewise threshold (away from the thin \(\alpha\to1\) boundary layer of item 4):
   \[
   \Theta_E^{\rm corr}=
   \begin{cases}
   x_*^\alpha, & m\ell_0\le -\log x_*,\\[2pt]
   e^{m\tau}x_m, & m\ell_0>-\log x_*.
   \end{cases}
   \]
   **Explicit counterexample to the `max` formula:** \(\alpha=0.9999,\ m\ell_0=0.1\) (\(\ell_0=10,t_*=9.999,\tau=0.001,m=0.01\)). Then \(x_*^\alpha=4.872264866\times10^{-4}\), \(e^{m\tau}x_m=8.891030043\times10^{-4}\) (the `max` value, ratio \(1.8248\times\)), while at \(\Theta=x_*^\alpha\) the trace cap binds and the true threshold is \(x_*^\alpha\) up to the \(2\times10^{-4}\) relative boundary-layer correction of item 4. As \(m\ell_0\to0,\ \alpha\to1\), the `max` formula overstates allowed \(\Theta\) by a factor approaching \(2\). All 12 tabulated rows of report (§2.3, \(\alpha\in\{0.25,0.5,0.75\}\)) and report's propagated threshold claims are unaffected; `FT-W*` remains valid as a sufficient condition, and `FT-W**` only needs the repaired branch rule.

4. **Second-order erratum: endpoint maximizer claim fails for \(\alpha>0.999756\) (`PROVED` derivative test + `NUMERICAL`).** report §2.1 says the threshold maximizer of \(G_\Theta\) is always the endpoint \(x=X_{\max}\). In the trace-cap regime \(X_{\max}=x_*\) at threshold, \(G'_\Theta(x_*)=2/(1+x_*)-\beta x_*/(1+x_*^2)\) with \(\beta=(2-\alpha)/(1-\alpha)\). For \(\alpha=0.9999\), \(\beta=10001\), \(\beta x_*=4.869>2\), so \(G'_\Theta(x_*)<0\); an interior stationary maximizer exists slightly below \(x_*\), raising \(B_*\) by \(5.31\times10^{-8}\) above the endpoint value and lowering the threshold by a relative \(\approx5.5\times10^{-5}\). Critical exponent \(\alpha_c\approx0.9997565\) (\(\beta x_*\approx2\)); correction is bounded well below \(10^{-3}\) relative and vanishes for \(\alpha\le0.9997\). The exact envelope is therefore \(B_*(\Theta)=\max_{0\le x\le X_{\max}}G_\Theta(x)\), with the endpoint rule valid only in the stated sub-regime.

5. **Independent confirmations and negative audit.** (i) The finite-group restricted counting identity \(|\Omega_{\rm conn}|=|G|^{V-1}N_\Omega\) and \(D_\Omega=15\log(N_\Omega/|G|)\) are correct for nonabelian \(G\); the nonabelian pitfall (commuting-tuple count, not conjugacy classes) is handled correctly in earlier working reports. (ii) The universal bound \(N_G/|G|\ge8\) with equality iff \(G\cong\mathbb Z_2\) gives full-flat minimum \(45\log2=31.1916\); `D_6,S_3` counts \(126\), `D_10` \(700\), `D_14` \(2506\) independently enumerated in `checks.py`. (iii) Constants \(x_*=4.868549941855\times10^{-4}\), \(\eta_*=4.867364226149\times10^{-4}\), \(x_*/\eta_*=1.000243605\), \(30\log(1+\eta_*)-2/137=2.2\times10^{-15}\) confirm report/344/345 arithmetic. (iv) An attempted red-team disproof of `BP_loc` in the report forward layered model via a boundary local plaquette **fails**: the plaquette word is \(\sigma\eta^{-1}\) with \(\eta\) independent Haar, hence Haar for every fixed \(\sigma\), and its conditional mean over the path link is \(0\); this observable gives `E_n(f)>0` and does not refute `BP_loc`. The forward model's `BP_loc` status therefore remains `OPEN`, matching report. (v) The Haar-mixing obstruction for restoring `(H1)` via the flatness indicator (report Attack B1) is algebraically sound; no pure-link counterexample to `(H1)+(H2)+BP_loc ⇒ E` is constructed here.

## 1. Proof sketches of the new statements

### 1.1 Restricted-\(\Omega\) theorem (`PROVED`)

Let \(G\) be finite, \(b=2^k\), coarse torus \(\Lambda_{L_0}^4\) with \(V=L_0^4\), fine torus \(\Lambda_{bL_0}^4\), \(E_c=4V\). Let \(\mathcal F_\Omega\subset G^{E_c}\) be the set of flat connections whose holonomy tuple lies in \(\Omega\) (a union of diagonal-conjugacy classes of commuting 4-tuples). Define \(d\mu_\Omega(U)=\mathbf 1\{c_b(U)\in\mathcal F_\Omega\}\,d\mathrm{Haar}/Z_0\). The block products are independent uniform \(G\)-variables, so \(\mathbb E_{\rm Haar}\mathbf 1\{c_b(U)\in\mathcal F_\Omega\}=|\mathcal F_\Omega|/|G|^{E_c}\). Each conjugacy class \(C\) of commuting 4-tuples contributes one gauge orbit of flat connections of size \(|G|^V/|C_G(h_C)|=|G|^{V-1}|C|\); summing over classes gives \(|\mathcal F_\Omega|=|G|^{V-1}N_\Omega\). Hence \(Z(S)=N_\Omega|G|^{-3V-1}\), \(Z(2S)=N_\Omega|G|^{-48V-1}\), and \(D_\Omega=15\log(N_\Omega/|G|)\). \(\mu_\Omega\) is the straight-path Haar refinement of the coarse gauge-invariant law \(\rho_\Omega=\mathrm{unif}(\mathcal F_\Omega)\), so v7 Thm. 110 gives \(S(n_j,n_{j-1};1,1)\) at every dyadic step and `(H2)` with \((1,1,1)\). For `BP_loc`, let \(Z=[h(c_b(U))]\) be the holonomy conjugacy class; outside every legal cube there is an unaffected noncontractible coarse loop, so \(\sigma(Z)\subset\sigma(\text{outside }V_x)\). On \(\mathcal V_0=\{g:\mathbb E[g|Z]=0\}\), each \(P_x\) preserves \(\mathcal V_0\); every zero-mean local gauge-invariant \(f\) lies in \(\mathcal V_0\) because conditional on any flat \(V\), \(F_f(V)=\mathbb E_{\rm Haar}[f|c_b=V]\) is the same constant \(C\) for all flat \(V\), and averaging against any law supported on flat \(V\) gives \(C=\mu_\Omega(f)=0\). The exact split then gives \(E'_{n_k}(g)\ge \operatorname{Var}(g)\) on \(\mathcal V_0\), so \(\|K^t g\|_2\le(1-\varepsilon)^t\|g\|_2\) with \(\varepsilon=(n_0/L_0)^4\): \(\mathrm{BP}_{\rm loc}(n_k,1)\) holds. If \(\Omega\) has \(\ge2\) classes, a nonconstant function of \(Z\) is measurable from the complement of every cube (so full `BP` and `(H1)` fail) and has zero cube Dirichlet energy; if \(\Omega\) is a single class, both hold trivially. For \(D_{2m}\), \(m\) odd, \(m\) reflection classes each have size \(m\), so the union of the trivial class and two reflection classes has \(N_\Omega=1+2m\); exact log bounds certify \(D_{1026}>2/137>D_{1030}\). Rotation classes have sizes \(1\) (trivial) and \(2\), so any \(N_\Omega\le m^4\) is realized by a union of rotation classes; taking \(N_\Omega=\lceil 2m e^{2/2055}\rceil\) gives \(D_\Omega\downarrow2/137\) as \(m\to\infty\).

### 1.2 Budget erratum (`PROVED` algebra + `NUMERICAL` root values)

With \(u_j=e^{-\ell_0E_j}\), \(x=\sum u_j\), \(y=\sum u_j^2\), \(C=\sum u_j^\alpha\le\Theta\), Hölder gives \(y\ge \Theta^{-1/(1-\alpha)}x^\beta\), \(\beta=(2-\alpha)/(1-\alpha)\). Feasibility of the gap cap \(u_j\le e^{-m\ell_0}\) requires the maximizer \(x=\Theta e^{-m(\ell_0-t_*)}\) to lie below the trace cap \(x=\Theta^{1/\alpha}\), equivalently \(\Theta\ge e^{-\alpha m\ell_0}\). At the trace-branch threshold \(\Theta=x_*^\alpha\) this is \(m\ell_0\le-\log x_*\); at the gap-branch threshold \(\Theta=e^{m\tau}x_m\) one verifies \(x_m\ge e^{-m\ell_0}\iff m\ell_0\ge-\log x_*\). Hence the two branches are separated by \(m\ell_0\lessgtr-\log x_*\), not by taking the larger candidate value. The derivative computation in item 4 gives the interior-max condition \(\beta x_* > 2(1+x_*^2)/(1+x_*)\approx2\).

## 2. Bridge ledger after report

| Statement | Status | Anchor |
|---|---|---|
| Actual Wilson `SC-W*`, `FT-W*`, `(H1)+(H2)+BP_loc ⇒ E` | `OPEN` | unchanged; no actual-Wilson counterexample |
| `FT-W**` exact threshold `Θ_E^*` | repaired piecewise; `PROVED` algebra / `NUMERICAL` boundary layer | §0 item 3-4, `checks.py` §2 |
| Restricted flat-refinement separator, arbitrary finite \(G\), union \(\Omega\) | `PROVED`; exact `D_Ω=15log(N_Ω/|G|)`; `(H2)(1,1,1)`, `BP_loc(n_k,1)`; `BP/(H1)` fail iff ≥2 classes | §1.1 |
| Dihedral near-threshold family `D_{2m}`, two reflection classes | `PROVED`/certified: `m=513` E fails, `m=515` E holds; `D↓2/137` from above | §0 item 2, `checks.py` §1 |
| Forward layered model `BP_loc` status | `OPEN` (local-plaquette disproof fails; Haar path link makes boundary plaquette Haar) | §0 item 5(iv) |
| `(H1)+(H2)+BP_loc ⇒ E` | `OPEN`, unrefuted | unchanged |
| Clay problem | `OPEN` | no actual 4D SU(2) Wilson input closed |

**Labels:** new restricted-\(\Omega\) sharpness theorem and repaired branch rule `PROVED`; dihedral critical transition certified exact rational `PROVED`; `Θ_E^*` boundary-layer/endpoint corrections `NUMERICAL` (double-precision roots, deterministic log series checks exact); forward-model `BP_loc` `OPEN`; actual Wilson statements `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
