# State-dependent DS1 allowance, N=2/N=3 sharpness, and exact UV-transfer trajectory constants

**Scope.** This note is exact rational/interval algebra on the abstract Smith admitted-history system (the two-loop allowance DS1, one-loop transient DS2, and the window band). It is **not** a proof of actual 4D SU(2) Wilson existence, UV-OS transfer, continuum limit, or mass gap; those remain open.

## Summary of claims

Let `A=A_L>0`, `E>=0`, `eta=C_1 phi(gamma)<=A/2`, `phi(g)=g^2(1+log(1/g))^{20}`, `gamma=10^{-5}` (`gamma^{-2}=10^{10}`), and `beta=1/10` so `R1=beta(2+beta)=21/100`, `R2=21/121`. Write `delta_n=B_n-nA` (`delta_0=0`, `|delta_n|<=E`) and `eps_j=mathcal B_{j+1}-b_j`.

1. **Uniform-eta band and sufficient criterion (proved).** For `t=n-m`, `u_m-u_n=A t+delta_n-delta_m+sum_{j=m}^{n-1}eps_j`. With `|eps_j|<=eta`,
   `(A-eta)t-2E <= u_m-u_n <= (A+eta)t+2E`.
   Put `D_eta=A+eta+2E` and `rho_eta=max(0,2E-A+eta)`. For terminal `h=u_N>=h_1=gamma^{-2}+2E`, every prefix satisfies `u_n>=h-rho_eta`, and `D_eta/(h-rho_eta)<=R1` suffices for both trajectory comparisons.

2. **N=2 non-sharpness (counterexample/erratum).** The above criterion is not sharp on histories of length `N=2`. Since `delta_0=0`, for `N=2` the attainable bounds are
   `u_0/u_1 <= 1+(A+E+eta)/(h-rho_eta)`, `u_1/u_2 <= 1+D_eta/h`, `u_0/(2u_2) <= 1+(2A+E+2eta)/(2h)`, and `u_2/u_1 <= 1+rho_eta/(h-rho_eta)`.
   At `A=10^9`, `E=375*10^6`, `eta=5*10^8=A/2`, `h=10,750,000,000`, `D_eta/(h-rho_eta)=2250/10500=3/14=0.214285...>21/100`, yet all four bounds are strictly below their `(1+beta)^2` limits, so no `N=2` history violates either comparison.

3. **N=3 sharpness in the uniform-allowance class (proved).** The 3-step history `delta=(0,-E,+E,-E)`, `eps=(0,+eta,-eta)` satisfies all DS1/DS2 bounds and the floor, with `u_2=h-rho_eta`, `u_1=u_2+D_eta`, `u_0=u_1+A-E`. Its ratio `u_1/u_2=1+D_eta/(h-rho_eta)=17/14=1.214285...>121/100=(1+beta)^2` violates the first comparison at `(1,2)`. Thus sharpness requires `N=3`.

4. **Literal DS1 is strictly state-dependent (proved, certified intervals).** Smith's literal step allowance is `C_1 phi(g_j)=eta*R(u_j)`, where
   `R(u)=phi(u^{-1/2})/phi(gamma^{-1/2})=(gamma^{-2}/u)[(2+log u)/(2+log gamma^{-2})]^{20}`,
   strictly decreasing for `u>=gamma^{-2}`. Hence `|eps_j|<eta` whenever `u_j>gamma^{-2}`. The uniform `N=3` witness uses `eps_1=+eta` at `u_1>gamma^{-2}`, so it is not literal-DS1 admissible. If `F_h(mu):=eta*R(h-rho(mu))` obeys `F_h(mu)<=mu` with `rho(mu)=max(0,2E-A+mu)`, then every literal-DS1 history has allowances `<=mu` and `(A+2E+mu)/(h-rho(mu))<=R1` suffices.

5. **Concrete strict-non-sharpness window.** At `h=10,930,000,000`, the uniform-eta criterion fails: `D_eta/(h-rho_eta)=75/356=0.210674...>21/100`. Yet `mu=494,000,000=247*eta/250` satisfies certified `F_h(mu)<=mu`, and the improved criterion gives `(A+2E+mu)/(h-rho(mu))=374/1781=0.209994...<21/100`. Thus the uniform-eta criterion is strictly non-sharp on literal-DS1 histories.

6. **Literal-DS1 violation at the sharp boundary.** At `h=10,750,000,000`, solve `u_2=h+A-2E-eta*R(u_2)` and `u_1=u_2+A+2E+eta*R(u_1)`, with `eps_1=+eta*R(u_1)`, `eps_2=-eta*R(u_2)`. Rigorous rational enclosures give `u_2 in [10504931188,10504951188]`, `mu_2/eta~0.990117624`, `mu_1/eta~0.951788202`, and failing ratio `u_1/u_2~1.211890201>21/100`, strictly below the uniform prediction `17/14`. The literal N=3 witness is admissible with all allowances `<eta`.

7. **Sharp R47 all-window lower-half threshold in the eta-band.** The `(0.31)` lower half on every window is `u_{N-m}-h >= (A/4)m` for all `m>=1`. The eta-band gives `u_{N-m}-h >= (A-eta)m-2E`, so the condition holds for all `m>=1` iff `E <= 3A/8 - eta/2`. At `A=10^9`, `eta=5*10^8` this threshold is `125,000,000`; `E=375,000,000` exceeds it, and the `m=1` extremal has `u_{N-1}-h=A-2E-eta=-1.25e9<-A/4`. Under literal DS1, `eta` is further replaced at the extremal step by `eta*R(u_{N-1})`.

## Verification

The companion pure-stdlib check suite uses exact `Fraction` arithmetic and rigorous rational interval enclosures for `log` (atanh series with explicit remainder bounds). It reports **55 PASS / 0 FAIL**, covering all constants, the `N=2` bounds, the `N=3` uniform witness, literal-DS1 inadmissibility of the uniform witness, the certified literal witness brackets, the improved invariant window, the R47 threshold, corruption controls, and read-only source-line hash anchors.

**Credit.** A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), deposited source snapshot. Prior internal campaign results are used only as openings. Actual 4D SU(2) Wilson existence, UV-OS transfer, continuum measure, mass gap, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
