# Toron/principal-box consumer bridge: exact transfer theorem, certified thresholds, independence countermodel, and non-circular public DAG

**Slot:** report (Campaign C01, Bridge/Consumer 2).
**Scope:** consumer-side packaging of the C01 toron / principal-box problem, an interval-certified threshold computation, a new independence countermodel, and the public dependency audit. All writes are in this slot's working directory; no `the public repository` edits.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. None of the results below is an actual 4D SU(2) Wilson theorem; actual Wilson targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **Transfer theorem with exact quantifiers (`PROVED-CONDITIONAL` on the named hypotheses (P) and (R_hol)).** On the principal box define \(x(s)=1/(4\beta_{\rm eff}(s))\), \(\theta_{\rm free}(x)=(\theta_3(x)^3-1)/2\), \(\delta=e^{1/8192}-1\), \(\Omega_{\rm crit}(\beta)=\log(\theta_{\rm free}(1/(4\beta))/\delta)\), and \(\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\). If the principal trace has the holonomy-sector lower bound (R_hol) with oscillation \(\Omega(s)\), then
   \[
   X_{\rm cont}(s)\ge \log\!\bigl(1+e^{-\Omega(s)}\theta_{\rm free}(x(s))\bigr),
   \]
   so \(\Omega(s)<\Omega_{\rm crit}(\beta_{\rm eff}(s))\) implies \(X_N(s)>1/8192\) for every sufficiently large \(N\). Quantitatively: **(i)** for every box with \(\beta_{\rm eff}(s)\ge0.21\), any \(\Omega(s)<\mathbf{9.509613594\ldots}\) forces failure; **(ii)** if this holds on \((0,s_C]\) where \(\beta_{\rm eff}(s_C)=0.21\), any \((B_{\rm tun})\) witness must satisfy \(t_0>s_C\), i.e. it must lie outside the entire reduced-model domain \(\beta_{\rm eff}\ge0.21\).

2. **Certified constants (`PROVED` certified computation, pure-stdlib outward-rounded Decimal interval arithmetic, widths \(<3.2\times10^{-69}\)).** New sharp consumer constant:
   \[
   \boxed{\ \Omega_{\rm crit}(0.21)=9.509613594\ldots,\qquad \Omega_{\rm crit}(\beta)\ \text{strictly increasing in }\beta\ }
   \]
   so \(\Omega_{\rm crit}(\beta)\ge9.509613594\ldots\) for all \(\beta\ge0.21\). Reproduced certified values include \(\Omega_{\rm crit}(0.4)=10.646884723\), \(\Omega_{\rm crit}(1)=12.091537311\), \(\Omega_{\rm crit}^0(1)=\Omega_{\rm crit}(0.25)=9.837230643\), \(\Omega_{\rm crit}(2)=13.145993904\), \(\Omega_{\rm crit}(10)=15.567409008\), \(\delta=1.22077763383771\times10^{-4}\), \(a_*=\log(1/\delta)=9.010852311502157\), \(\sqrt3\pi=5.441398092703\), \(\Phi(1/8192)=2.30149097\times10^{-4}<2/137\), and the \((B^\circ)\!\Rightarrow\!E\) box ratios \(t_1/t_0\ge14.32547591\) and \(18.61909135\).

3. **Independence countermodel (`PROVED` in the abstract positive-spectrum class; `COUNTEREXAMPLE` to any implication from C01-type reduced failure alone).** Two explicit single-excitation principal spectral families both fail the reduced-model trace bound for every \(\beta_{\rm eff}\ge0.21\) yet one satisfies \((B^\circ)\) at large \(s\), hence \((B_{\rm tun})\), and the positive-symmetric-system defect bound \(D(2T_0)\le\Phi(1/8192)<2/137\); the other fails \((B_{\rm tun})\) for every \(s>0\). Hence reduced-model / constant-mode failure on \(\beta_{\rm eff}\ge0.21\) alone implies neither failure nor success of \((B_{\rm tun})\) or Smith \(E\); an all-\(s\) input or actual Wilson dynamics is indispensable.

4. **Consumer DAG and overclaim guard (`PROVED` graph audit).** 29-node/23-edge acyclic consumer DAG; C01 reduced-model results are leaves/isolated from mass-gap routeI, UV/O4c/CFN/L10, and OPE/Ward; no positive path exists from C01 reduced failure to any actual-Wilson target or to Smith \(E\). The only positive consumer path is \((B^\circ)\Rightarrow(B_{\rm tun})\Rightarrow\) Smith-shaped defect via the `MAC_REFEREE` algebra, conditional on (P), trajectory match M2, and admissibility.

---

## 1. Principal-box interface and named hypotheses

Use the principal scaling quoted from `PRINCIPAL_BOX_ATTACK`: \(a_N=1/N\), spatial side \(2Ns\), time \(T_N=\lfloor Ns\rfloor\), \(\beta_N\to\infty\) with
\[
\ell(\beta_N)=\log N+C(h)+o(1),\qquad
\beta_{\rm eff}(s):=c_1(\ell(\beta_N)-\log(Ns))=c_1(C(h)-\log s)+o(1),\qquad c_1=\frac{11}{3\pi^2}=0.3715110067\ldots
\]
At finite \(N\), with \(R_{N,s}=T_{(2T_N)^3}(\beta_N)/\|T\|\) and \(E_j^{(N,s)}=-N\log r_j\),
\[
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\!\Bigl(1+\sum_{j\ge1}e^{-s_NE_j^{(N,s)}}\Bigr),\qquad (B^\circ)\text{ at }s_N\iff X_N(s)\le c:=\frac1{8192}.
\]
On \(M=T^3/\mathbb Z_2\), identify holonomy coordinates \(\alpha\in[0,\pi]^3\) modulo centre shifts and Weyl inversion. The Weyl-even free Laplacian has eigenfunctions \(1\) and \(\cos(m\cdot\alpha)\), one per orbit \(\{\pm m\}\subset\mathbb Z^3\setminus\{0\}\), eigenvalues \(|m|^2\), and heat trace
\[
\theta_{\rm free}(x)=\sum_{m\in\mathbb Z^3/\{\pm\}}e^{-x|m|^2}=\frac{\theta_3(x)^3-1}{2},\qquad \theta_3(x)=\sum_{n\in\mathbb Z}e^{-xn^2}.
\]
Zero-flux keeps \(m\in(2\mathbb Z)^3\), so \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\).

**Named hypotheses (not proved for actual Wilson; no circularity).**
- **(P) Principal spectral convergence** at fixed \(s>0\): \(E_j^{(N,s)}\to E_j(s)\), no weight escapes, so \(X_N(s)\to X_{\rm cont}(s)=\log(1+\sum_{j\ge1}e^{-sE_j(s)})\).
- **(R_hol) Holonomy-sector reduction** at fixed \(s>0\): there exist \(x=x(s)\in(0,\infty)\) (in the principal scheme \(x=1/(4\beta_{\rm eff}(s))\)), a bounded measurable \(U_s:M\to\mathbb R\) with oscillation \(\Omega(s):=\operatorname{osc}_M U_s\), and a lower bound on the continuum trace by the holonomy quantum mechanics
  \[
  X_{\rm cont}(s)\ \ge\ \log\!\Bigl(1+\sum_{j\ge1}e^{-(\varepsilon_j-\varepsilon_0)}\Bigr),\qquad
  H_s:=-x\Delta_M+U_s,\quad \varepsilon_0\le\varepsilon_1\le\cdots\text{ eigenvalues of }H_s .
  \]
  This packages the report principal holonomy reduction (`TORON_POTENTIAL` (1.2), `TORON_QUANTUM` \((P_{\rm hol})\)) and does **not** assume \((B^\circ)\), \((B_{\rm tun})\), a gap, or Smith \(E\). If \(U_s\) is \(\pi\)-periodic / preserves the zero-flux subspace, the zero-flux version holds with \(\theta_{\rm free}^0\) and \(\Omega_{\rm crit}^0\).

Both (P) and (R_hol) are labelled `OPEN` for actual 4D SU(2) Wilson in §5; this slot supplies theorems conditional on them and exact countermodels showing what cannot be inferred without them.

---

## 2. Consumer transfer theorem

**Theorem 1 (`PROVED` min-max lemma; `PROVED-CONDITIONAL` on (P)+(R_hol)).** Fix \(s>0\) and suppose (P) and (R_hol) with parameters \(x>0,U_s,\Omega=\operatorname{osc}_M U_s\). Put \(\theta_{\rm free}(x)=(\theta_3(x)^3-1)/2\) and \(\delta=e^{1/8192}-1\). Then
\[
\sum_{j\ge1}e^{-(\varepsilon_j-\varepsilon_0)}\ \ge\ e^{-\Omega}\,\theta_{\rm free}(x),
\qquad
X_{\rm cont}(s)\ge \log\!\bigl(1+e^{-\Omega}\theta_{\rm free}(x)\bigr).
\tag{2.1}
\]
Consequently, if
\[
\Omega\ <\ \Omega_{\rm crit}(x):=\log\frac{\theta_{\rm free}(x)}{\delta},
\tag{2.2}
\]
then \(X_{\rm cont}(s)>\log(1+\delta)=c=1/8192\), and by (P) there is \(N_0(s)\) such that \(X_N(s)>c\) for every \(N\ge N_0(s)\). With \(x=1/(4\beta_{\rm eff}(s))\), write \(\Omega_{\rm crit}(\beta_{\rm eff})=\Omega_{\rm crit}(1/(4\beta_{\rm eff}))\). If \(U_s\) preserves the zero-flux subspace, the same conclusions hold with \(\theta_{\rm free}(x)\mapsto\theta_{\rm free}(4x)\) and \(\Omega_{\rm crit}(\beta_{\rm eff})\mapsto\Omega_{\rm crit}^0(\beta_{\rm eff})=\Omega_{\rm crit}(\beta_{\rm eff}/4)\).

*Proof.* Let \(T=-x\Delta_M\) with eigenvalues \(\lambda_j\) (free, ordered, \(\lambda_0=0\)), and \(H_s=T+U_s\). Since \(U_s\le\inf U_s+\Omega\) pointwise, the min-max principle in quadratic-form order gives \(H_s\le T+(\inf U_s+\Omega)I\), while \(H_s\ge \inf U_s\, I\) gives \(\varepsilon_0\ge\inf U_s\). Ordering eigenvalues gives
\[
\varepsilon_j-\varepsilon_0\le x\lambda_j+\Omega\qquad(j\ge0).
\]
Therefore \(\sum_{j\ge1}e^{-(\varepsilon_j-\varepsilon_0)}\ge\sum_{j\ge1}e^{-x\lambda_j-\Omega}=e^{-\Omega}\theta_{\rm free}(x)\), and (2.1) follows from the (R_hol) lower bound. If (2.2) holds then \(e^{-\Omega}\theta_{\rm free}(x)>\delta\), so \(X_{\rm cont}(s)>\log(1+\delta)=c\), and convergence gives eventual strict inequality at finite \(N\). The zero-flux assertion repeats the argument on the even-momentum subspace, whose free trace is \(\theta_{\rm free}(4x)\). ∎

**Remark (minimality of hypotheses).** The proof uses only: bounded measurable \(U_s\) (for the operator inequality), the free Weyl-even heat trace, and spectral convergence \(X_N\to X_{\rm cont}\). It uses no Wilson-specific estimate, no gap, and no assumption about the sign of \(U_s\). Both `PROVED` parts (min-max and trace algebra) and the conditional transfer are exact.

### 2.1 Certified threshold function and the universal constant

`consumer_checks.py` (pure Python 3 stdlib, outward-rounded `Decimal`, precision 80) certifies the following enclosures; interval widths are \(<3.2\times10^{-69}\).

| \(\beta_{\rm eff}\) | \(x=1/(4\beta_{\rm eff})\) | \(\theta_{\rm free}(x)\) | \(\Omega_{\rm crit}(\beta_{\rm eff})\) |
|---:|---:|---:|---:|
| 0.21 | 1.1904761905 | 1.6466802358 | **9.509613594** |
| 0.25 | 1.0000000000 | 2.2850281228 | 9.837230643 |
| 0.30 | 0.8333333333 | 3.1600363998 | 10.161435858 |
| 0.40 | 0.6250000000 | 5.1347564405 | 10.646884723 |
| 0.50 | 0.5000000000 | 7.3748050993 | 11.008921786 |
| 1.00 | 0.2500000000 | 21.7733119873 | 12.091537311 |
| 2.00 | 0.1250000000 | 62.4984397829 | 13.145993904 |
| 10.00 | 0.0250000000 | 703.8439691548 | 15.567409008 |

Also certified: \(\delta=1.2207776338377108\times10^{-4}\), \(a_*=\log(1/\delta)=9.010852311502157\), \(\pi=3.141592653589793238\), \(\sqrt3=1.732050807568877294\), \(\sqrt3\pi=5.441398092703\), \(\Phi(1/8192)=2.30149097\times10^{-4}\), \(2/137=0.014598540146\), \(t_1/t_0=2\log128/\log(63/32)=14.32547591\), \(2\log548/\log(63/32)=18.61909135\).

**Proposition 2 (`PROVED`).** \(\theta_3(x)\) is strictly decreasing in \(x>0\) (termwise derivative \(-n^2e^{-xn^2}\), or termwise strict decrease since at least one term decreases strictly and none increases); hence \(\theta_{\rm free}(x)\) is strictly decreasing in \(x\), and \(\Omega_{\rm crit}(\beta)=\log(\theta_{\rm free}(1/(4\beta))/\delta)\) is strictly increasing in \(\beta>0\). Therefore for every \(\beta\ge0.21\),
\[
\Omega_{\rm crit}(\beta)\ \ge\ \Omega_{\rm crit}(0.21)\ =\ 9.509613594\ldots,\qquad
\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\ge\Omega_{\rm crit}^0(0.21)=\Omega_{\rm crit}(0.0525).
\]
*Proof.* Strict monotonicity just proved plus the certified enclosure \(\Omega_{\rm crit}(0.21)\in[9.5096135939,9.5096135941]\). The zero-flux identity is \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\) with \(x=1/(4\beta)\), i.e. \(\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\) (certified at \(\beta=1\): \(\Omega_{\rm crit}(0.25)=9.837230643=\Omega_{\rm crit}^0(1)\)). ∎

**Corollary 3 (universal β≥0.21 consumer rule; `PROVED-CONDITIONAL` on (P)+(R_hol)).** For every box \(s\) with \(\beta_{\rm eff}(s)\ge0.21\): if \(\Omega(s)<9.509613594\ldots\), then \(X_N(s)>1/8192\) for all sufficiently large \(N\). Hence every bounded effective holonomy potential with oscillation \(<9.5096\) is excluded as a lift on the entire \(\beta_{\rm eff}\ge0.21\) range.

**Corollary 4 (\((B_{\rm tun})\) witness bound; `PROVED-CONDITIONAL` on (P)+(R_hol) on \((0,s_C]\)).** Let \(s_C>0\) be such that \(\beta_{\rm eff}(s_C)=0.21\) (up to the \(o(1)\) in the tuning). If the oscillation bound \(\Omega(s)<9.5096\) holds for every \(s\le s_C\), then no \(t_0\le s_C\) can witness \((B_{\rm tun})\). Every witness of \((B_{\rm tun})\) must lie at \(t_0>s_C\). With \(\beta_{\rm eff}(s)=c_1(C(h)-\log s)+o(1)\),
\[
s_C=\exp\!\bigl(C(h)-0.21/c_1\bigr)(1+o(1))=e^{C(h)}e^{-0.565259\ldots}(1+o(1))=0.568212869\,e^{C(h)}(1+o(1)).
\]
In the one-loop scale variable \(u=s\Lambda\) with \(\beta_{\rm eff}=-c_1\log(u/C_\Lambda)\), the reduced domain is \(u\le u_C:=C_\Lambda e^{-0.21/c_1}=0.568212869\,C_\Lambda\); the single-mode gapped countermodel of §4 first satisfies \((B^\circ)\) at \(u_1=a_*+1=10.010852312\). The no-decision gap has ratio \(u_1/u_C=17.62\ldots\).

**Corollary 5 (one-loop residual targets; `PROVED`-model + `PROVED-CONDITIONAL` on reduction).** Take \(U_s=U_{1\ell}+V_X\), where \(U_{1\ell}(d)=\pi^{-2}\sum_{m\ne0}(1-\cos(2\pi m\cdot d))/|m|^4\) is the full periodic one-loop potential and \(V_X\) a bounded remainder. Then \(\operatorname{osc}U_s\le\Omega_{1\ell}+\operatorname{osc}V_X\). The global maximum for every rectangular shape is (`PROVED`, report) \(U_{1\ell}(\tfrac12,\tfrac12,\tfrac12)=\Omega_{1\ell}=2.066494150941\ldots\). With \(\Omega_{\rm crit}(\beta)\) from the certified table, failure is forced whenever
\[
\operatorname{osc}V_X<\Omega_{\rm crit}(\beta)-\Omega_{1\ell}
=\begin{cases}
8.5803903 &(\beta=0.4),\\
10.0250432 &(\beta=1),\\
11.0794998 &(\beta=2),
\end{cases}
\qquad\text{all sectors},
\]
and with \(\Omega_{\rm crit}^0(\beta)-\Omega_{1\ell}=5.7033\,(\beta=0.4),\ 7.7707\,(\beta=1),\ 8.9424\,(\beta=2)\) in the zero-flux sector. These are the residual nonperturbative oscillation targets a lift would have to supply.

**Corollary 6 (sharp non-adiabatic constant-mode allowances; inherited certified values).** For the full non-adiabatic constant-mode Hamiltonian \(\widehat H_{\rm cl}=(4\beta)^{-1}(-\Delta_V)+\beta W(V)\), any bounded \(SO(3)\)-invariant added potential of oscillation \(\Omega\) obeys \(\theta(\widehat H_{\rm cl}+U)\ge e^{-\Omega}B_K(\beta)\). Exact rational certificates give at \(\beta=1\): \(K=10,a=1.1\): \(B_K\ge3.555958\times10^{-2}=291.29\delta\), \(\Omega\le5.6743\) cannot lift; \(K=20,a=1.05\): \(B_K\ge4.525360\times10^{-2}=370.69\delta\), allowance \(5.9154\); \(K=28,a=1.1\): \(B_K\ge5.309180\times10^{-2}=434.90\delta\), allowance \(6.0751\); \(K=28,a=1\): allowance \(6.0637\); \(K=34,a=1\): \(B_K\ge79.63\delta\), allowance \(4.37743\) (report/007). The explicit radial extension \(\widetilde V_{nz}(V)=U_{1\ell}(d(V))-2\pi|d(V)|\), \(d_i=\min(|v_i|,\pi-|v_i|)/\pi\), is \(SO(3)\)-invariant, agrees with \(V_{nz}\) on commuting triples, has range \([-3.374903942,0]\) (oscillation \(3.374903942=3.374903941761\ldots=\sqrt3\pi-\Omega_{1\ell}\)), and is below every \(K\ge10\) allowance; adding it at \(\beta=1\) still fails \((B^\circ)\) by a factor \(>2.72\) at \(K=34\) (`PROVED` model).

---

## 3. Certified values and inherited-constant audit (summary for consumers)

| Constant / statement | Value or inequality | Label | Source |
|---|---:|---|---|
| \(c\) | \(1/8192=1.220703125\times10^{-4}\) | `PROVED` | exact |
| \(\delta=e^c-1\) | \(1.2207776338377108\times10^{-4}\) | `PROVED` certified | this slot |
| \(a_*=\log(1/\delta)\) | \(9.010852311502157\) | `PROVED` certified | this slot; matches report/366 |
| \(\theta_{\rm free}\) threshold | \(\Omega_{\rm crit}(1)=12.091537311\); \(\Omega_{\rm crit}^0(1)=9.837230643\) | `PROVED` certified | this slot; matches report/432 |
| universal \(\beta\ge0.21\) threshold | \(\Omega_{\rm crit}(0.21)=9.509613594\) | `PROVED` certified (new) | this slot |
| one-loop oscillation | \(\Omega_{1\ell}=2.066494150941\ldots\) | `PROVED` (report) | inherited; enclosed/ordered |
| \(V_{nz}\) chart osc | \(3.374903941761\ldots=\sqrt3\pi-\Omega_{1\ell}\) | `PROVED` arithmetic + `NUMERICAL` range | report/005/007/011 |
| residual at \(\beta=1\) | \(10.0250432\) all / \(7.770736\) zero-flux | `NUMERICAL` difference, exact thresholds certified | this slot + report |
| non-adiabatic \(K\) allowances at \(\beta=1\) | \(5.6743\) (K=10), \(6.0751\) (K=28), \(4.37743\) (K=34) | exact rational + certified inertia | report/007 |
| K=10 margin at \(\beta=0.21\) | \(B_{\rm lb}/\delta_{\rm ub}=8.2555\), \(\log=2.110879645\) | exact rational (report) + certified log | this slot |
| crude compact-cutoff cost at \(\beta=0.21\) | \(0.2615+0.0351=0.2966\) | `NUMERICAL` budget | report, report |
| compact quotient transfer in \([0.21,0.25)\) | margin \(2.1109>7\times0.2966\) | `PROOF SKETCH WITH GAPS` | earlier working reports; not closed here |
| \(\Phi(1/8192)\) | \(2.30149097\times10^{-4}<2/137\) | `PROVED` certified | this slot; matches MAC_REFEREE |
| \((B^\circ)\) box-ratio threshold | \(t_1/t_0\ge14.32547591\) (and linear \(18.61909135\)) | `PROVED` certified | this slot; MAC_REFEREE |

Audit notes: the inherited values match the certified enclosures at every printed digit. The K=10 \(\beta=0.21\) log-margin \(2.1109\) exceeds the crude compact-cutoff budget by a factor \(7.1\); this is numerical evidence only and is not promoted to a theorem. The K=84/210 Ritz levels remain `NUMERICAL` and are not used in consumer constants. In `report` the one-loop maximum is `PROVED` for all rectangular shapes via the Jacobi triple product; the \(V_{nz}\) range itself is `NUMERICAL` on the Weyl cell with proved corner/centre values.

---

## 4. Independence countermodel: reduced-model failure does not decide \((B_{\rm tun})\) or \(E\)

**Theorem 7 (`PROVED` in the abstract positive-spectrum principal class; `COUNTEREXAMPLE` to reduced-model-only inferences).** Fix any \(c\in(0,\infty)\), \(\Lambda>0\), one-loop relation \(\beta_{\rm eff}(s)=-c_1\log(s\Lambda/C_\Lambda)\), and normalize \(C_\Lambda:=e^{0.21/c_1}\) so that \(\{\beta_{\rm eff}\ge0.21\}=\{u:=s\Lambda\le1\}\). Consider principal spectral families whose trace is exactly \(X_{\rm cont}(u)=\log(1+e^{-\varepsilon(u)})\) with one strictly positive excitation of dimensionless energy \(\varepsilon(u)>0\) (realized at finite \(N\) by eigenvalues \(r_0=1\), \(r_1=e^{-\varepsilon(u)/N}\), so (P) holds exactly).

- **Model E (confining large-\(s\) gap):** \(\varepsilon(u)=0.5\) for \(0<u\le0.5\) and \(\varepsilon(u)=u\) for \(u\ge0.5\). For every \(u\le1\) (i.e. every \(\beta_{\rm eff}\ge0.21\)), \(\varepsilon(u)\le1\) and
  \[
  X_{\rm cont}(u)\ge\log(1+e^{-1})=0.31326\ldots\ >\ \log(1+\delta)=1/8192\qquad(\text{indeed }e^{-1}>3013\,\delta),
  \]
  so the reduced-model domain fails \((B^\circ)\) everywhere. Yet at \(u_1:=a_*+1=10.010852312\ldots\) one has \(\varepsilon(u)=u\) and \(X_{\rm cont}(u_1)=\log(1+e^{-u_1})<1/8192\) (certified: \(e^{-u_1}<3.5\times10^{-5}<\delta\)); since \(X_N(u_1)\to X_{\rm cont}(u_1)<c\), (P) yields \((B^\circ)\) at the fixed box \(s_1=u_1/\Lambda\) for all large \(N\), hence \((B_{\rm tun})\) with witness \(t_0=s_1\). By the `MAC_REFEREE` positive-system algebra, \(X(T_0)\le1/8192\) implies \(D(2T_0)\le\Phi(1/8192)=2.30149\times10^{-4}<2/137\) for this class, so the Smith-shaped defect bound holds as well.
- **Model F (massless non-confining):** \(\varepsilon(u)=0.5\) for all \(u>0\). Then \(X_{\rm cont}(u)\ge\log(1+e^{-0.5})=0.46747\ldots>c\) for every \(u>0\), so no \(s>0\) satisfies \((B^\circ)\) eventually and \((B_{\rm tun})\) fails; yet the same reduced-domain failure holds for all \(\beta_{\rm eff}\ge0.21\).

Both models have positive spectra, positive transfer eigenvalues and satisfy the exact finite-\(N\) spectral identity. Therefore the assertion "reduced-model / constant-mode trace exceeds \(\delta\) on \(\beta_{\rm eff}\ge0.21\)" is compatible with both \((B_{\rm tun})\wedge E\)-shaped defect and \(\neg(B_{\rm tun})\). Any consumer theorem deciding \((B_{\rm tun})\) or \(E\) from C01 must add an all-\(s\) hypothesis (including the strong-coupling large-\(s\) region), a nonperturbative gap, or actual Wilson dynamics.

*Proof.* All inequalities are elementary; Model E's pass at \(u_1\) is strict and certified: \(\log(1+e^{-(a_*+1)})=4.4908891\times10^{-5}<c=1.220703125\times10^{-4}\) in `consumer_checks.log` §C. Model F fails because \(e^{-0.5}=0.60653066>\delta\). The defect bound is the algebraic theorem of `MAC_REFEREE` applied to the single-excitation positive torus system. ∎

**Scope note.** These are abstract spectral families, not 4D SU(2) Wilson models and not counterexamples to actual Wilson \((B_{\rm tun})\)/\(E\). Their role is statement fidelity: they prove no implication from the C01 reduced-domain failure alone to a decision of the actual-Wilson targets exists.

---

## 5. Consumer map to existence / UV / OPE / Lean and public DAG

`consumer_dag_audit.py` builds and validates the 29-node/23-edge consumer DAG (`consumer_dag.json`; 9 PASS, 0 FAIL): acyclic (Kahn), C01 reduced-model nodes isolated from mass-gap routeI, UV branch and OPE branch, no positive path from C01 reduced failure to any actual-Wilson target or Smith \(E\), and the positive path \((B^\circ)\to(B_{\rm tun})\to\text{MAC\_ALONG}\to\text{Smith defect}\) present.

| Consumer node / route | Relation to C01 | Exact statement and status |
|---|---|---|
| **mass-gap route: pinned \((B^\circ)\)** | Direct negative transfer under (P)+(R_hol) | Theorem 1 / Corollaries 3-4. `PROVED-CONDITIONAL`; actual Wilson `OPEN`. |
| **mass-gap route: \((B_{\rm tun})\)** | Constraint on witness via Corollary 4; positive implication \((B^\circ)\Rightarrow(B_{\rm tun})\) | Any witness needs \(t_0>s_C\) if the β≥0.21 reduced failure holds all the way to \(s_C\). `PROVED-CONDITIONAL`; actual \((B_{\rm tun})\) `OPEN`. |
| **Smith \(E\) defect** | Only positive path: \((B^\circ)\) at \(T_0\) gives \(D(2T_0)\le\Phi(1/8192)<2/137\); along tuning needs \(t_1/t_0\ge14.325476\), trajectory match M2, admissible boxes | `MAC_REFEREE` algebra `PROVED`; along-tuning `PROVED-CONDITIONAL`; actual \(E\), (P), M2 `OPEN`. C01 failure has **no** path to \(E\). |
| **Existence Branch A** (`O4c`, \(c_2\), `(SI+)`, CFN, L10) | No C01 input, no edge | Isolated; unchanged `OPEN` (report). |
| **Existence Branch C** (`(I1)`, `(I2)`, OPE, Ward) | No C01 input, no edge | Isolated; unchanged `OPEN`. |
| **mass-gap routeI** (`(H2)_diag`, `(BL)`, SDPI, fibre margin) | No C01 input, no edge | Isolated; unchanged `OPEN`. |
| **Lean** | Finite rational cores only | `LEAN_RATIONAL_CORE`: δ/interval brackets, exact rational Ritz matrices/inertia, numerical inequalities (e.g. \(8.2555>1\), \(2.30149\times10^{-4}<2/137\)); `LEAN_INFINITE_PART`: compact quotient/min-max/infinite-dimensional reduction and (P) remain unformalized `OPEN`. No Lean claim is made here; F1/F2 own files. |
| **External / public** | No new external input | External survey unchanged; no external result used as proof input. Credit baseline from report README/report applies. |

**Non-circularity audit (5 candidate cycles blocked).**
1. `(R_hol)/(P)` do not mention \((B^\circ)\), \((B_{\rm tun})\) or \(E\); the min-max proof uses only operator inequality and free theta sums. No self-support.
2. Local-chart Ritz certificates use exact rational Wishart moments and Sylvester inertia only; they do not use the oscillation criterion or any Wilson input. The β-scaling is an explicit unitary operator identity.
3. The transfer theorem is used only to constrain/refute boxes; no step feeds a failure conclusion back into \((P)\), \((R_{\rm hol})\), or the Smith-defect positive implication.
4. The positive consumer path \((B^\circ)\to(B_{\rm tun})\to\) defect is downstream of `MAC_REFEREE` and never used as a premise of C01. The DAG contains no cycle (verified).
5. The independence models are transported through the same spectral identity as (P); they do not assume either side of \((B_{\rm tun})\). The DAG has no edge from C01 reduced failure to Smith \(E\)/Wall-II/UV/OPE/actual-Wilson.

---

## 6. Statement-fidelity and overclaim guard for public C01 text

| Risk | Correct statement | Label |
|---|---|---|
| Presenting the constant-mode result as actual 4D Wilson \((B^\circ)\) failure | Constant-mode/zero-mode QM only; transfer needs (P)+(R_hol)+actual bounded oscillation control, which is `OPEN`. | `OPEN` actual; model `PROVED-CONDITIONAL` |
| Treating β≥0.21 reduced failure as \(\neg(B_{\rm tun})\) or \(\neg E\) | False by Theorem 7 (Models E/F); only excludes witnesses \(t_0\le s_C\) under an all-\(s\) bound on that range. | `COUNTEREXAMPLE` to that inference |
| Calling the \(V_{nz}\) chart value 10.882796 | Fundamental period-\(\pi\) cell: \(3.374903941761=\sqrt3\pi-\Omega_{1\ell}\); doubled chart is an artifact. The radial extension is explicit; whether it equals the actual noncommuting one-loop determinant is `OPEN`. | `PROVED` arithmetic / `OPEN` noncommuting determinant |
| Adding \(U_{1\ell}\) or \(2|\alpha|\) to \(H_{\rm cl}\) | Double counting: \(2|\alpha|\) is the \(n=0\) transverse zero-point piece already inside \(H_{\rm cl}\); only \(V_{nz}\), or \(U_{1\ell}\) in a disjoint reduced model, may be added. | `PROVED` bookkeeping |
| Quoting K=84/210 as certified | K=10/20/28 exact rational at β=1 and scaling; K=34 exact inertia at β=1; K=84/210 are `NUMERICAL`. | labels |
| Quoting compact quotient proof | Local-chart all-β≥0.21 is `PROVED`; compact transfer at β∈[0.21,0.25) remains `PROOF SKETCH WITH GAPS` (margin 2.1109 vs crude cost 0.2966); full compact periodicized toron Hamiltonian `OPEN`. | `PROOF SKETCH WITH GAPS` |
| Mixing (B°) thresholds | All-sector \(\Omega_{\rm crit}(1)=12.091537311\); zero-flux \(\Omega_{\rm crit}^0(1)=9.837230643\); universal β≥0.21 all-sector min \(9.509613594\). Do not compare across flux sectors or shapes without matching normalization. | `PROVED` certified |

---

## 7. Files, reproduction, labels

- `REPORT.md` - this report.
- `consumer_checks.py` → `consumer_checks.log` - 80-digit outward-rounded Decimal interval arithmetic; **18 PASS, 0 FAIL**; deterministic, reads no files. Sections A (constants/θ-thresholds), B (consumer constants incl. Φ(1/8192), box ratios), C (independence countermodel arithmetic).
- `consumer_dag_audit.py` → `consumer_dag_audit.log`, `consumer_dag.json` - **9 PASS, 0 FAIL**; acyclic 29-node consumer DAG, isolation and positive-path checks.
- Reproduction: `python3 consumer_checks.py && python3 consumer_dag_audit.py` (pure Python 3 stdlib, ~5 s total).

**Final labels.**
- `PROVED`: min-max trace inequality; strict monotonicity of \(\Omega_{\rm crit}\); interval-certified constants (\(\Omega_{\rm crit}(0.21)=9.509613594\ldots\), table, δ, \(a_*\), Φ, box ratios); exact \(V_{nz}\) corner/chart arithmetic; independence theorem in the abstract positive-spectrum class; DAG acyclicity/isolation.
- `PROVED-CONDITIONAL`: Theorems 1, Corollaries 3-6 and the witness bound, conditional on (P)+(R_hol) (and the named reduction); positive \((B^\circ)\Rightarrow\) Smith-defect path conditional on M2/admissibility.
- `PROOF SKETCH WITH GAPS`: compact constant-mode quotient transfer in \([0.21,0.25)\); full compact periodicized toron Hamiltonian; noncommuting one-loop determinant identification.
- `NUMERICAL`: inherited K=84/210 Ritz levels; \(V_{nz}\) Weyl-cell range extrema grid; compact-cutoff crude cost budget.
- `COUNTEREXAMPLE`: Model E/F (abstract positive-spectrum class) to reduced-model-only inferences; doubled-chart \(10.882796\) as a physical \(V_{nz}\) oscillation.
- `OPEN`: actual 4D SU(2) Wilson \((B^\circ)\), \((B_{\rm tun})\), Smith \(E\), (P), (R_hol), actual nonperturbative \(V_{\rm eff}^{(s)}\), noncommuting determinant, mass-gap route/II and Clay targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
