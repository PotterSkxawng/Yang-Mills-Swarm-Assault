# report - B1 Consumer Bridge: fixed-box trace at crossover, sector-trace gap tightening, and mass-gap route/mass-gap routeI transfer constants

**Slot:** report (Campaign C02, Bridge/Consumer 1) · **Wave:** report
**Scope:** Consumer-chain map for C02 (actual fixed-box 4D Wilson transfer spectrum/trace at crossover), with new certified computation on the `1^3` slice, exact purity-trace and mass-gap route constants, and mass-gap routeI bridge audit. Workdir confined to this campaign slot; public candidates submitted only through the release pipeline.

**Labels (strict):** `PROVED` (exact algebra/inequalities incl. finite verification), `PROVED-CONDITIONAL` (algebra plus stored truncated entries; quadrature excluded, as in the inherited data), `NUMERICAL` (float/Decimal display), `COUNTEREXAMPLE` (explicit finite/model-class witness), `OPEN` (actual 4D SU(2) Wilson targets). No actual 4D SU(2) Wilson fixed-box trace, `(B°)`, `E`, or mass-gap routeI input is proved here.

---

## 0. Bottom line

1. **New certified computation (`PROVED-CONDITIONAL` on stored report `nmax=4` truncated entries):** the sector-wise trace-tail top bound
   \[
   \lambda_{\max}(T_e)\le \lambda_{\max}(P_eT_eP_e)+\operatorname{Tr}(Q_eT_eQ_e)\le \lambda_e^P+\delta_e,
   \qquad \delta_e=e^{3\beta}\tau_e(\beta),
   \]
   applied to all seven flux sectors (previously used only for the neutral sector `000`) raises the certified flux-gap lower bound at `beta=2` from
   \[
   \Delta_{\rm flux}^{\rm lo}: 0.13431519\longrightarrow 0.34336075\quad(2.556\times),
   \]
   and at `beta=1.5` from `0.51517269` to `0.64061869` (`1.2435×`). The all-`T` trace certificate improves `T_cert(2)` from `78` to `32` (`T_cert(1.5)` `20→17`; `1.3`: `15→13`) and `X_26^up(2)` from `0.1188` to `8.3525e-4` (sector-split `7.9786e-4`, still `6.54 c`; `c=1/8192`). It still does not certify `X_26<=c`.
2. **Exact nmax=4 ceiling diagnosis (`PROVED-CONDITIONAL`):** with zero truncation tails, the truncated `nmax=4` entries alone give `Delta_flux^max=log(lambda_0^P/lambda_flux,max^P)=0.3973827` and the `k=4` all-`T` bound gives `X_26^up,ideal=1.17325e-4<c=1.22070e-4` (margin 3.9%). Thus the remaining obstruction at `beta=2` is the raw `e^{3 beta}` trace-tail width (`theta4` upper `1.5945` vs lower `0.6483`, `delta_{100}=4.5878`), not the all-`T` inequality or truncation rank. Exact requirements: with current `Delta_flux^lo=0.34336`, `k=4` would need `theta4^hi<=0.2332` (impossible since `theta4^lo>=0.6483`); tail-free needs `Delta_flux_lo>=0.39560` and `theta4^hi<=0.7642`, while `k=1,2` cannot reach `T=26` even at `Delta_flux^max` because their truncated trace amplitudes require `Delta>=0.4458` and `0.4121` respectively.
3. **Exact purity-trace sandwich (`PROVED`; sharpens the report consolidation of report):** for any positive trace-class transfer spectrum with simple Perron eigenvalue `1`, excited weights `a_j`, `theta=sum a_j`, `X=log(1+theta)`, `Q=(1+sum a_j^2)/(1+theta)^2`:
   \[
   1-Q\le \varepsilon_*:=\frac{2\delta}{(1+\delta)^2}=M_1\ \Longrightarrow\ X\le c,\qquad
   X\le c\ \Longrightarrow\ 1-Q\le M_\infty:=1-e^{-2c},
   \]
   with `delta=e^c-1`, exact window `M_inf-eps_* = delta^2/(1+delta)^2 = 1.4899342334e-8`. Both thresholds are sharp (rank-one kernel attains `eps_*`; `N` equal excited weights `delta/N` tend to `M_inf`). Inside the window purity alone does not decide `X<=c`: at `q0=2441/10^7=0.0002441`, a rank-one spectrum with `2t/(1+t)^2=q0` has `t=0.0001220798>delta` (`X>c`) while a spread `N=10^6` spectrum with the same purity has `theta=0.0001220723<delta` (`X<c`). (`COUNTEREXAMPLE` in the positive-kernel class.)
4. **mass-gap route consumer chain with exact constants (`PROVED` algebra/transfer; conditional only in the quoted v4/MAC inputs and the open Wilson `(B°)`):** on the cube torus `X(S)<=c` gives `b_3(S)<=2c=1/4096<2/137` (exact ratio `8192/137`); uniform four-torus `X_i<=c` gives `sum_i w_i 2log(1+X_i)<=30c=15/4096<2/137` (exact ratio `8192/2055=3.986`). Along a tuning, `(B°)` at `T0<=N t0` gives `D(2S_N)<=512 X(S_N)<8u^{S_N/(2T0)}` with `u=32/63`, and the exact threshold condition
   \[
   8u^{R/2}<2/137\iff 548^2\,32^R<63^R
   \]
   holds for `R=19` and fails for `R=18`; `R_min=2 ln548/ln(63/32)=18.6190913...`. Thus `t1/t0>=19` suffices analytically (report/MAC-20 used `20`; `20` remains the safe even-side choice).
5. **mass-gap routeI consumer bridge:** C02 supplies a mass-gap route thermal/multiplicity datum of `FB` type; it does not supply `(H2)_diag`, `BP_loc`, or the transfer-to-cube bridge `RB`. Exact constants: `(H1)` from Cor. 166 gives `ϖ=min(1/2,1/C_A)/Γ`; continuum gap formula `m_*=16ϖ/(625e^2 ell)`; separators `D(flat)=45ln2=31.1916≫2/137` and inert multiplicity `M>=3` gives `D=15lnM-14>=2.4792>2/137` (budget `M<=exp((14+2/137)/15)=2.54545`). Actual Wilson `(B°)`, `(H2)_diag`, `BP_loc`, `E` remain `OPEN`.

---

## 1. New lemma and certified sector-gap computation

### 1.1 Sector top bound (`PROVED`)

**Lemma.** Let `T>=0` on `H=P⊕Q`, `B=PTP`, `D=QTQ`. Then
\[
\lambda_{\max}(T)\le \lambda_{\max}(B)+\operatorname{Tr}(D).
\]
*Proof.* For `x=x_P+x_Q` a unit eigenvector at `lambda=lambda_max(T)`, positivity of `T` gives `|<x_P,T x_Q>| <= sqrt(<x_P,T x_P><x_Q,T x_Q>)` by Cauchy-Schwarz in the `T` inner product. Now `<x_P,T x_P>=<x_P,B x_P><=lambda_max(B)||x_P||^2`, `<x_Q,T x_Q>=<x_Q,D x_Q><=Tr(D)||x_Q||^2`, and
`lambda=<x,Tx>=<x_P,Bx_P>+2Re<x_P,Tx_Q>+<x_Q,Dx_Q> <= (sqrt(lambda_max(B))||x_P||+sqrt(Tr D)||x_Q||)^2 <= lambda_max(B)+Tr(D)` by Cauchy-Schwarz in `R^2`. ∎

On the 4D `1^3` Wilson transfer slice `T=D_c^{1/2}KD_c^{1/2}` with `0<=K<=e^{3 beta}` and sector projections `P_e` (`n_i<=nmax`), the trace-tail lemma gives `Tr(Q_eT_eQ_e)<=delta_e:=e^{3 beta}tau_e`. Combined with the inherited operator-norm tail `(sqrt(lambda_e^P)+sqrt(mu_e))^2`,
\[
\lambda_{\max}(T_e)\le U_e:=\min\bigl(\lambda_e^P+\delta_e,\ (\sqrt{\lambda_e^P}+\sqrt{\mu_e})^2\bigr),
\]
and since `lambda_0(T_0)>=lambda_0^P` (compression top eigenvalue is a lower bound), the certified flux gap is
\[
\Delta_{\rm flux}^{\rm lo,new}:=\min_{e\ne0}\log\frac{\lambda_0^P}{U_e}.
\]
The same algebra is verified on 20 deterministic random positive PSD blocks (`bridge_checks.py` §5, max violation `-0.7793 <=0`).

### 1.2 Stored-data table (`PROVED-CONDITIONAL` on report truncated entries; quadrature excluded)

All numbers recomputed from stored report `nmax=4` summaries by `sector_gap.py` (pure stdlib; log `sector_gap.log`). Selected rows `beta`:

| `beta` | `Delta_flux^lo` old | `Delta_flux^lo` new | `Delta_0^lo` | `T_cert` old (all/T) | `T_cert` new (all/T, split) | `X_26^up` old / new all / new split |
|---:|---:|---:|---:|---:|---:|---:|
| 0.05 | 4.357428 | 4.357497 | 9.141064 | 3 | 3 | tiny |
| 0.10 | 3.640482 | 3.640769 | 7.727711 | 3 | 3 | tiny |
| 0.20 | 2.902098 | 2.903341 | 6.291646 | 4 | 4 | tiny |
| 0.30 | 2.454434 | 2.457448 | 5.435843 | 5 | 5 | tiny |
| 0.50 | 1.867826 | 1.877408 | 4.340055 | 6 | 6 | tiny |
| 0.70 | 1.466431 | 1.487523 | 3.618099 | 7 | 7 | tiny |
| 1.00 | 1.028294 | 1.077686 | 2.860137 | 10 | 10 | `2.06e-12` |
| 1.30 | 0.698442 | 0.789834 | 2.321875 | 15 | 13 | `3.87e-9` |
| 1.50 | 0.515173 | 0.640619 | 2.038901 | 20 | 17 | `2.09e-7` |
| 2.00 | 0.134315 | 0.343361 | 1.495530 | 78 | 32 | `0.1188 / 8.352e-4 / 7.979e-4` |

At `beta=2`: `lambda_0^P=122.979397`, `lambda_0^hi=124.562542`, `theta1^hi=8.784924`, `theta2^hi=3.168604`, `theta4` bracket `[0.648279,1.594515]`; bottleneck flux sector `(1,0,0)` has `lambda^P=82.651599`, `delta=4.587803`, `U_old=107.522663`, `U_new=87.239402`; `dflux_new/dflux_old=2.556381`. For the sector-split certificate at `beta=2`, `(theta0(1,2,4), thetaflux(1,2,4)) = ((0.8159,0.1419,0.3078),(7.9690,3.0267,2.5043))`; neutral trace is negligible at `T=26`, so the split gain is small (`8.353e-4 -> 7.979e-4`). At `beta=1.5`, `X_16^split=1.26777e-4>c` and `X_17^split=6.68094e-5<c`, certifying `T_cert=17` (numerical `T_min=16`, within one step).

### 1.3 Tail-free ceiling at `beta=2` (`PROVED-CONDITIONAL`)

Setting all tails to zero in the same `nmax=4` bound class:
- `Delta_flux^max=log(lambda_0^P/lambda_flux,max^P)=log(122.979397/82.651599)=0.397382667`.
- Truncated trace amplitudes `theta^P=(theta_1^P,theta_2^P,theta_4^P)=(8.44507,2.41202,0.734807)`.
- `X_26^up,ideal = min_k theta_k^P e^{-(26-k)Delta_flux^max} = 0.734807 e^{-22*0.397382667}=1.1732466e-4 < c=1.2207031e-4` (attained at `k=4`).
- Exact needs at `T=26`: `k=4` requires `Delta_flux_lo >= log(theta4/ delta)/22`; with `theta4_P=0.734807` this is `0.39560` (inside the allowed max `0.39738`), while with actual `Delta=0.34336` it requires `theta4^hi<=delta e^{22*0.34336}=0.2332` (contradicts `theta4^lo=0.6483`). `k=2` needs `Delta>=0.41214>Delta_max`; `k=1` needs `Delta>=0.44579>Delta_max` with truncated amplitudes. Hence `k=4` is the unique possible route at `nmax=4`, and it fails only because the raw `e^{3 beta}` tails inflate `theta4` and shrink `Delta_flux`.

**Red-team note:** this corrects any reading of report's "finite-box truncation-ceiling no-go" as an all-`T`-algebra obstruction. The all-`T` algebra at tail-free exact entries would already certify `T=26`; the obstruction at `nmax=4` is specifically the `e^{3 beta}` trace-tail width (and quadrature is still excluded from `PROVED`). Breaking it requires C06 (adaptive/volume-uniform tail majorants) or exact rational truncated entries, not a new `k`-inequality.

---

## 2. Sharp purity-trace sandwich (`PROVED`) and window counterexample

Let `theta=sum_{j>=1} a_j`, `Sigma=sum a_j^2`, `Q=(1+Sigma)/(1+theta)^2`. Since `a_j>=0`, `Sigma<=theta^2`, so
`1-Q=(2theta+theta^2-Sigma)/(1+theta)^2 >= 2theta/(1+theta)^2`.
The function `g(theta)=2theta/(1+theta)^2` is strictly increasing on `[0,1]`.
- If `X<=c` (`theta<=delta`), then `1-Q <= 1-1/(1+theta)^2 <= 1-1/(1+delta)^2 = 1-e^{-2c}=M_inf` (using `Sigma>=0` and `1+delta=e^c`).
- If `1-Q<=eps_*:=2delta/(1+delta)^2`, then `g(theta)<=g(delta)`, hence `theta<=delta` and `X<=c`.
Sharpness: the `2x2` positive stochastic kernel with eigenvalues `1,delta` has `X=c` and `1-Q=2delta/(1+delta)^2=eps_*`; `N` equal excited weights `delta/N` have `1-Q=M_N(delta) uparrow M_inf=1-e^{-2c}` as `N->infinity`. Exact window width `M_inf-eps_*=delta^2/(1+delta)^2=1.4899342334e-8` (identity; 90-digit check).

**Window counterexample (`COUNTEREXAMPLE`, positive trace-class class):** at `q0=2441/10^7 in (eps_*,M_inf)` (exact check `eps_*<q0<M_inf`):
- rank-one excited weight `t_+=(1-q0-sqrt(1-2q0))/q0=0.000122079801 > delta=0.000122077763` gives `X>c`;
- spread `N=10^6` equal weights with the same purity `q0` has total `theta=0.000122072349<delta`, hence `X<c`.
Thus no single purity threshold inside the window decides the one-box trace criterion; the sharp sufficient purity threshold is `eps_*=M_1` and the sharp necessary one is `M_inf`.

**Gap constants (report comparators, verified):** `a_*=ln(1/delta)=9.0108523115`; `G(1/450)=2ln(15+4sqrt14)=6.8001688282<a_*`; `G(1/69)=ln(68+sqrt4623)=4.9126008156<a_*`. Therefore `X<=c` already forces the stronger gap `sE_1>=a_*`; purity thresholds `1/450,1/69` add no stronger gap input.

---

## 3. mass-gap route consumer chain (exact constants and necessary missing lemmas)

1. **One-torus defect.** On `T_3`, `b_3(S)=2X(S)-X(2S)>=X(S)` and `b_3<=2X(S)`. If `X(S)<=c`, then `b_3(S)<=2c=1/4096=2.4414e-4<2/137=0.014599` (exact factor `8192/137=59.80`). Also `theta_3<=delta<t_3=0.007353207`, every zero/flux gap `S Delta>=log(1/delta)=9.01085` exceeds the sharp per-torus necessary `log(1/t_3)=4.91262`, and flux gap exceeds `log(7/t_3)=6.85853`; twists exceed `r_min`. So one-box trace bound is **strictly stronger** than all same-torus FVC necessary constants for weight `w_3=1`.
2. **Four-torus single-time sufficient budget.** If all four tori satisfy `X_i(S)<=c`, FVC single-time envelope gives
   `D_N<=sum_i w_i 2log(1+X_i)<=30 log(1+delta)=30c=15/4096=0.0036621<2/137=0.014599` (exact integer check `15*137=2055<8192`, margin `8192/2055=3.986`). Hence `D_N<=2/137` directly; target `c=1/8192` is `4.0×` below the uniform four-torus sufficient `eta_*=e^{1/2055}-1=0.00048674` and `60×` below the `T_3` necessary `t_3`.
3. **Along-tuning conversion `(B°)->E` (MAC).** With `(B°)` at `T0<=N t0`, v4 Thm 13(a) gives `X(S_N)<u^{S_N/(2T0)}/64`, `u=32/63`; MAC(2) gives `D(2S_N)<=512X(S_N)`. At `S_N=N t1`, this gives `D(2S_N)<8u^{R/2}` with `R=t1/t0`. Exact integer test: `8u^{R/2}<2/137 <=> 548^2 32^R<63^R`; false at `R=18` (`548^2*32^18 >63^18`), true at `R=19` and `20`. Exact `R_min=2ln548/ln(63/32)=18.6190913457`. So `t1/t0>=19` suffices analytically; if an even lattice-side integer is required, `R=20` remains safe (margin exact at `R=20`: `8*(32/63)^10=0.009145<2/137`, ratio 1.596). Actual Wilson `(B°)` itself is `OPEN`.
4. **Sharpness of doubling.** The same-box implication `X(S)<=c => D(S)<=2/137` is false: the Round-2 product toy `Z(n)=1+e^{-|n|/54}` has `X(3)=6.144e-6<=c` but `D(3)=3.2226>2/137`, while `D(6)=6.04e-10<=2/137`. Thus the consumer must use the doubled side/tuned ratio, not same-box E.

---

## 4. mass-gap routeI consumer bridge and exact missing lemmas

- **Verified mass-gap routeI implication (quoted v7 Cor. 102/Thm. 84, constants exact):** `(H1)` `BP(n0,1/2)` (Cor. 166) plus `(H2)_diag` with uniform `C_A,Gamma` gives `BP(n_k,varpi)` with `varpi=min(1/2,1/C_A)/Gamma`, hence `BP_loc`, hence continuum spectral gap `m_*=16 varpi/(625 e^2 ell)` for every Def.-44 limit. None of this gives `E` or a transfer trace bound.
- **Separators (`PROVED`/quoted, model class):** the pure-link closed-flat gauge law satisfies `(H2)` and `BP_loc` yet has `D=45 ln2=31.1916>2/137`; inert-label multiplicity with `M` labels has `D=15 ln M-14+o(1)`, so any asymptotic `M>=3` fails (`M=3: 2.47918>2/137`), giving asymptotic budget `M<=exp((14+2/137)/15)=2.54545`. Thus `BP_loc+(H2)` cannot replace the thermal/multiplicity input `FB`.
- **C02's exact position:** the box trace bound `X_N(s)<=c` along a tuning is a quantitative `FB`/`(B_tun)` datum in mass-gap route language. Proving it for actual Wilson would yield `E` by the mass-gap route MAC chain (conditional only on tuning/v4 decay quote), independently of mass-gap routeI. Conversely, a mass-gap routeI-only proof still needs `RB` (transfer/cube bridge) and `FB` (thermal/multiplicity + unique vacuum). No mass-gap routeI target (`(H2)_diag`, `BP_loc`, `M2`, `(W)`, `alpha_D`, SDPI, `(X_avg)`) is closed by our computation.

---

## 5. Connection to C01-C25 campaigns (named transfer/missing lemma)

- **C01 (toron/holonomy):** reduced one-loop/rotor lower bounds kill only weak-coupling branch (`X_free=2.954`, `X_tor~1.5 log beta_eff`); actual Wilson reduced-model bridge `PROOF SKETCH WITH GAPS`. C02 supplies the crossover trace target; C01 supplies no bound at strong box coupling.
- **C03 (`(CTL)_s/(P)/(FV-LIM)`):** needed to pass from our fixed-`N` `1^3` slice to `X_cont(s)` and `(B_tun)`; `(P)` at one good box plus strict `X<s c` suffices (`PROVED-CONDITIONAL`); actual `(P)` `OPEN`.
- **C04 (flux/twist):** our new `Delta_flux^lo` uses exact sector decomposition; C04's sector thermodynamics supplies sharper sector tails/multiplicities needed to push `0.34336→0.39560+`; twist ratios enter FVC separately.
- **C05 (`B°`/tuned box):** our purity sandwich and exact `(B°)` constants feed the zero-free/multiplicity criterion `S_M<=delta <=> q_M-log M_eff>=a_*`; missing multiplicity control `M_eff`.
- **C06 (adaptive truncation/tail engine):** direct owner of the remaining bottleneck; replacing raw `e^{3 beta} tau_e` (`delta_{100}=4.5878`, `theta4` upper `1.5945`) with a volume-uniform/Wilson-tail bound is exactly what is needed to certify `T=26` at `beta=2`. Our ceiling theorem states the exact target `theta4^hi<=0.7642` at `Delta_flux>=0.39560`.
- **C07 (polymer):** strong-coupling windows `beta<=0.539-0.60` far below `beta=2`; cannot supply the crossover slice tail.
- **C09 (series/Borel):** series at `beta<=1` cannot evaluate `beta=2` crossover; use only as cross-check of strong-coupling limits.
- **C10/C11/C12/C13/C14 (mass-gap routeI coherence/fibre/SDPI/H2/chaos):** no direct transfer from box trace; they control mass-gap routeI Gram/Poincare constants and `(H2)_diag`; our Section 4 gives the exact `FB` boundary between the two walls.
- **C15 (gauge compression/torons/testbeds):** supplies gauge-invariant 2D/3D testbeds and compression bounds; our sector projections are the `1^3` analogue; no actual 4D mass-gap routeI claim.
- **C16-C22 (existence-side `O4c`, `c2=B_L`, L10, UV-OS, OPE, dilation):** independent mass-gap route inputs; C02's `(B_tun)` result would land directly at `E` via MAC without these, but none closes `(B_tun)`. If using mass-gap routeI `(H1)+(H2)+BP_loc`, C16-C22 do not supply `FB`.
- **C23 (Lean):** our exact rational identities (`548^2 32^19<63^19`, `30c<2/137`, `15*137<8192`, purity sandwich algebra) are Lean-ready `norm_num`/`ring` cores; no Lean written here.
- **C24 (certified computation):** independent replication target: rerun `sector_gap.py` and `bridge_checks.py`; key check `delta_{100}=4.58780311058`, `U_new=87.23940214`, `dflux_new=0.34336074985`, `ideal_X26=1.1732466e-4`.
- **C25 (moonshot):** our ceiling theorem says any independent proof of actual Wilson `(B_tun)` cannot come from the `nmax=4` raw-`e^{3 beta}` tail class; must use genuinely Wilson-specific tail/positivity or a different `s` window.

---

## 6. Reproducibility and labels

- `bridge_checks.py` → `bridge_checks.log` (pure stdlib, deterministic, reads no files, 90-digit Decimal; checks all exact constants, purity sandwich, MAC integer inequalities, mass-gap routeI separators, PSD block lemma). Output: `ALL BRIDGE CHECKS PASS`.
- `sector_gap.py` → `sector_gap.log` (pure stdlib, deterministic; reads report `nmax=4` stored summaries read-only; computes sector-tightened gaps, `T_cert`, `X_26`, ideal tail-free ceiling). Status: `PROVED-CONDITIONAL` on exact stored truncated entries; quadrature error excluded (same as inherited report data).
- Internal credits: report `1^3` truncated spectra; report trace-tail lemma and `e^{3 beta}tau_e` brackets; report numerical `T_min` table; report all-`T` corollary and old ceiling; report quadrature/norm ceiling audits; report purity constants; report/v4 MAC chain; report/WALLS_BRIDGE_ATTACK mass-gap routeI bridge; external comparators as in report (no new external input). No unlicensed material copied.

**Final labels:** sector top bound, purity-trace sandwich, mass-gap route constants and ceiling algebra `PROVED`; stored-data gap/trace table and tail-free `X_26` `PROVED-CONDITIONAL` on stored truncated entries; window pair `COUNTEREXAMPLE` in positive trace-class class; actual 4D SU(2) Wilson fixed-box trace, `(B°)`, `(B_tun)`, `(H2)_diag`, `BP_loc`, `E`, mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
