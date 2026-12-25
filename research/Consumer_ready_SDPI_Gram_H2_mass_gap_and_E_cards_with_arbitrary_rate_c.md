# Integrator card

- **Exact claims/labels:**
  1. **Card H2-report (consumer-ready SDPI Gram -> `(H2)_diag` -> `BP`):** one-step Gram/closure and exact-product optimizer algebra are `PROVED` algebra; realization of `(H2)_diag` and `BP(n_k, R)` are `PROVED-CONDITIONAL` on named open Wilson inputs. Consumer objective is the literal Cor. 102 rate `min(varpi0, 1/(u0+m))/Gamma_h^{(p)}(m)` for every coarse accuracy `varpi0>0`, finite or infinite horizon `h`, and both leakage branches `p=1,2` (consumes the companion arbitrary-coarse-rate theorem and finite-horizon `n^{-2}` theorem). Exact closed forms: saturation threshold `varpi0_* = 1/(u0+m_root)`; `R_{h,p}(beta)=beta/Gamma_h^{(p)}(1/beta-u0)` for `0<beta<=varpi0_*`, and `R_{h,p}(beta)=1/(u_root Gamma_h^{(p)}(m_root))` for `beta>=varpi0_*`; degenerate `K1=0` supremum `min(beta,1/u0)/P_h(K0/n0)`.
  2. **Card MG-report (consumer-ready mass-gap constants):** for any `BP(n_k,varpi)` output, literal Cor. 102 gives `m_*^{Cor102}=16 varpi/(625 e^2 ell)`; repaired Theorem A'/B2 gives `m_*^{imp}=varpi/(16 e^2 ell)=(625/256)m_*^{Cor102}`, `ell=n0 a0`. `PROVED-CONDITIONAL`; both require separate Def. 44 diagonal-limit existence, nontriviality `H != C Omega`, and uniform `Z`/AC regularity. Actual Wilson mass gap `OPEN`.
  3. **Card E-report (consumer-ready `E` statement and separation):** no implication exists between the SDPI Gram/`(H2)`/Cor. 102 route and `E`/FVC in either direction. Quoted consumer interface: `GAP <- {BAL,R47,E_HYP}`, `GAP_SEED <- {BAL,R47,E_SEED}` with `E_SEED => E_HYP` sharpened constants `C_new=426149/6250`, `q_new=426149/428125=1-1976/428125`, derived rate `>= ell_0^{-1} log(1/q_new) > 23/(5000 ell_0) > ell_0^{-1} log(3425/3416)`; `E_HYP` and `E_SEED` are not equivalent; both `OPEN` for actual Wilson, as are `SC-W`/`FT-W`.
  4. **Consumer-scope and overclaim register (`ERRATUM`/`COUNTEREXAMPLE`/`OPEN`):** eight line-locked corrections (Section 5), including the `varpi0`-cap overclaim in the prior `varpi0=1/2`-only cards, a parameter/value mismatch in a prior sharp-closure table row, the corrected `p=2` first-order exchange rate, and two precision errors in the latest companion reports. All actual-Wilson roots remain `OPEN`.
- **Scope:** consumer theorem statements, exact constants, scope lock, and overclaim register only. Exact Hilbert-block algebra and exact rational/interval arithmetic are `PROVED`; consumer propagation is `PROVED-CONDITIONAL`; no actual 4D SU(2) Wilson estimate, continuum mass gap, existence theorem, or Clay claim is proved. No toy/finite/model calibration is promoted to Wilson.
- **Key constants:** `u0=1+a`; `u=u0+m`; `m_root` solves `q_h^{(p)}(m)=1`; `varpi0_*=1/(u0+m_root)`; `m_*^{Cor102}=16 varpi/(625 e^2 ell)`; `m_*^{imp}=varpi/(16 e^2 ell)`; ratio `625/256`; `ell=n0 a0`; `E_SEED` constants `C_new=426149/6250`, `q_new=426149/428125`.
- **Certified consumer constants (benchmark `(K0,K1,n0,a)=(0,1,2,0)` unless stated, `ell=2`):** `p=1`, infinite horizon: `m_root in (1.400063625,1.400063626)`, `varpi0_* in (0.4166556207,0.4166556209)`, certified here `Phi_max in (0.06324572,0.06324575)` (companion bracket `(0.06324573184,0.06324573190)`); `m_Cor102 in (1.0956e-4,1.0957e-4)`, `m_imp in (2.6748e-4,2.6749e-4)`. `p=1`, `h=1`: `m_root=1/sqrt(2)`, `varpi0_*=2-sqrt(2)`, `R_1(beta)=beta(1-beta)/(2-beta)` on `(0,2-sqrt(2)]`, `3-2sqrt(2)` above; `R_1(1/2)=1/6`, `R_1(1/4)=3/28`, `R_1(11/20)=99/580`. `p=2`, finite: `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`; thresholds `K_1^{(1,2)}=4`, `K_1^{(2,2)}=n_0^2(sqrt(73)-5)/6`; `K_1=1` is boundary for every `h`; infinite limit `Phi_inf=0.2539024355...` (`m_Cor102 in (4.390e-4,4.400e-4)`, `m_imp in (1.073e-3,1.075e-3)`). `K_1=1/16` calibration (`p=2`): `n_0=2`, `Phi_1=63/130`, `Phi_2=3213/6682`, `Phi_inf=0.479593...`; `n_0=4`, `255/514`, `52173/105370`, `0.494819...`. Arbitrary coarse rate, `p=1` infinite: `varpi0=1/4` saturation at `m=3`, `R in (0.0526150,0.0526152)`, `m_Cor102 in (9.11e-5,9.12e-5)`; `varpi0=31108/100000`, saturation at `m=17223/7777`, `R in (0.058946,0.058947)`, `m_Cor102 in (1.020e-4,1.022e-4)`.
- **Files:** `REPORT.md`; `CONSUMER_THEOREMS.md`; `checks.py` (pure stdlib, deterministic, no file reads); `checks.log`; `CLAIM.md`.
- **One-line public summary:** Consumer-ready H2, mass-gap and E theorem cards with exact constants for every coarse rate, finite horizon and both leakage branches, an explicit actual-Wilson scope lock, and a certified overclaim register.
- **Opening exploited:** prior consumer contract stated only the infinite-horizon `p=1`, `varpi0=1/2` cards; the wave's corrected `varpi0` quantifier, arbitrary-coarse-rate optimizer, finite-horizon `n^{-2}` optimizer, and corrected dependency DAG leave the consumer cards and overclaim register stale.
- **Result / ledger item moved:** **C07-L8** moves from seed `OPEN` to `PROVED-CONDITIONAL` consumer bridge for H2 / mass gap / E with exact arbitrary-`varpi0`, finite-horizon and `p=1,2` constants, explicit open-root list, and certified scope/overclaim register; **C07-L4** consumer half updated to the corrected DAG and arbitrary-rate theorem; scope enforcement for **C07-L1/C07-L7** (no toy/finite/model promotion). All actual-Wilson inputs remain `OPEN`.

---

## 1. Opening -> result -> ledger change

**Opening.** The prior consumer contract (`REPORT.md` of the previous wave) gave Cards H2/MG/E and errata C-1..C-9, but its H2/MG cards used the capped objective `min(1/2,1/u)/Gamma_h(m)` tied to the restricted Cor. 166 input `BP(n0,1/2)` and the infinite-horizon `p=1` benchmark. The hostile audit then showed that the literal Cor. 102 rate is `min(varpi0,1/C_A)/Gamma`: for `varpi0<1/2` the capped card overstates the rate, and for `varpi0>1/2` it is not the Cor. 102 optimum. Two companion report reports now close the algebra: one gives the exact piecewise optimizer for every `varpi0>0`, finite and infinite horizon, `p=1,2`, and a corrected 18-node DAG; the other gives the exact finite-horizon `n^{-2}` optimizer, thresholds `K_1^{(k,2)}` and counterexample to using the infinite optimizer at finite scale. Consumers had no updated theorem cards, no arbitrary-`varpi0` gap constants, no finite-horizon `p=2` gap constants, and no line-locked register of the resulting overclaims.

**Result.** This report supplies:

1. **Cards H2-report / MG-report / E-report** (Section 3): consumer-ready statements, quantifiers, constants, and open roots for H2, mass gap, and E.
2. **Exact piecewise consumer law** for every coarse rate `beta=varpi0>0`, horizon `h`, and branch `p in {1,2}` (Section 3.1), with the `K1=0` degenerate case and the `varpi0=1/2` specialization.
3. **Certified arbitrary-`varpi0` and finite-horizon `p=2` gap constants** (Section 4): e.g. at `varpi0=1/4` the true optimum is `0.052615...`, strictly below the old capped card value `0.0632457...`; at `varpi0=31108/100000` the true optimum is `0.058946...`; at `p=2,k=1` the exact rate is `3/10` with exact gap formulas `m_Cor102=12/(3125 e^2)`, `m_imp=3/(320 e^2)` at `ell=2`.
4. **Overclaim/scope register** (Section 5) with eight corrections, each certified in exact rational arithmetic, and the actual-Wilson open-root matrix (Section 6).
5. **Independent exact checks** (`checks.py`): pure Python 3 standard library, deterministic, no file reads; **90 PASS / 0 FAIL** in `checks.log`.

**Ledger change.** C07-L8: seed `OPEN` -> `PROVED-CONDITIONAL` consumer bridge for E / mass gap / H2 with every missing Wilson estimate named and `OPEN`; C07-L4 consumer half: updated to corrected DAG and arbitrary-rate theorem; C07-L1/C07-L7 scope: enforced, no actual-Wilson or toy-to-Wilson promotion. C07-L1/L2/L3/L5/L6 actual-Wilson inputs remain `OPEN`.

---

## 2. Consumer dependency DAG and non-circularity

```
ALG (block algebra, Gram closure, exact product, arbitrary-rate optimizer)   [PROVED]
  +  M1, M2, M3, M4  (level-uniform Wilson/intermediate estimates)         [OPEN]
  +  H1  (coarse BP(n0,beta), beta>0; restricted Cor.166 gives beta=1/2)   [OPEN all tori]
        |
        v
H2_COND: (H2)_diag split with C_A=u*, C_B=C_B^{*(p)}(n_j;m*), BP(n_k,R_{k,p}(beta))
                                                                   [PROVED-CONDITIONAL]
        |  +  BP output varpi = R_{k,p}(beta)
        |  +  Def44 diagonal limit + nontriviality + Z/AC regularity   [OPEN]
        v
MG: literal Cor.102  m_*^{Cor102}=16 varpi/(625 e^2 ell)
    repaired A'/B2   m_*^{imp}=varpi/(16 e^2 ell)=(625/256)m_*^{Cor102}
                                                                   [PROVED-CONDITIONAL]

E branch (independent):
BAL + R47 + E_HYP   -> GAP      [PROVED-CONDITIONAL, quoted]
BAL + R47 + E_SEED  -> GAP_SEED [PROVED-CONDITIONAL, quoted; E_SEED => E_HYP]
No edge: E/FVC <-> H2/BP/MG; no edge: H2/BP/MG -> E_SEED/E_HYP/GAP.
```

The graph is a finite structural reading of the theorem frontiers, certified acyclic on its 15-node consumer abstraction (`checks.py` S6): the mass-gap ancestors exclude `E_SEED`, `E_HYP`, `BAL`, `R47`; the E-gap ancestors exclude `H1`, `H2_COND`, `BP`, `MG`, `ALG`, `M1-M4`; `H2_COND` has exact frontier `{ALG,M1,M2,M3,M4,H1}`. `Def44`/regularity enter only at the continuum gap node and are never produced downstream. Actual-Wilson existence/uniqueness, `BP_loc`, `E`, `SC-W`, `FT-W` remain `OPEN`.

---

## 3. Consumer-ready theorem cards

### 3.1 Card H2-report

**Theorem H2-earlier report (one-step Gram closure; `PROVED` algebra, quoted from the sharp chain).** Let `T=[[A,C],[C*,D]]>0`, `S=A-CD^{-1}C*>0`, `D_A=D-C*A^{-1}C>0`, with `alpha=||D_A^{-1}||`, `beta0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C*A^{-1/2}||`. Then `beta<=beta0/(1-kappa)` and `delta^2<=alpha*beta*kappa`. Under `alpha<=u-m` with `u=u0+m`, `u0=1+a`, `m>0`, `r=u/m`, `beta0<=1+K0/n`, and (`p=1`) `kappa<=K1/n`, `n>K1`, the split inequality holds with
```
C_B^{*(1)}(n)=(1+K0/n)(1+r K1/(n-K1));
```
under (`p=2`) `kappa<=K1/n^2`, `n^2>K1`, it holds with
```
C_B^{*(2)}(n)=(1+K0/n)(1+r K1/(n^2-K1)).
```
The constants are sharp on scalar blocks; equality in `beta=beta0/(1-kappa)` holds on scalar blocks only (general blocks obey `<=`).

**Theorem H2-earlier report (consumer optimizer for arbitrary coarse rate; `PROVED` algebra/analysis, companion theorem consumed).** Fix `p in {1,2}`, horizon `h in {1,2,...,infinity}`, `K0>=0`, `K1>0`, `n_j=2^j n0`, `n_j^p>K1` for `j<h`, `a>=0`, `u0=1+a`, `m>0`, `u=u0+m`, `r=u/m`. Put
```
C_{B,j}^{(p)}(m)=(1+K0/n_j)(1+r K1/(n_j^p-K1)),
Gamma_h^{(p)}(m)=prod_{j=0}^{h-1} C_{B,j}^{(p)}(m),
q_h^{(p)}(m)=((u0+m)/m) sum_{j=0}^{h-1} (u0 K1)/(m n_j^p+u0 K1).
```
Then `q_h^{(p)}` is continuous and strictly decreasing from `+infinity` to `0`, with unique root `m_root=m_{h,p}^{root}>0`. Set `u_root=u0+m_root`, `varpi0_*=1/u_root`. For every coarse rate `beta>0`, the exact maximum of the literal Cor. 102 objective is
```
R_{h,p}(beta) := max_{m>0} min(beta,1/(u0+m)) / Gamma_h^{(p)}(m)
  = beta / Gamma_h^{(p)}(1/beta - u0),         if 0 < beta <= varpi0_*,
  = 1 / (u_root Gamma_h^{(p)}(m_root)),        if beta >= varpi0_*.
```
The maximizer is `m*=1/beta-u0` (`u*=1/beta`) in the first branch and `m*=m_root` in the second; at `beta=varpi0_*` they coincide. `R_{h,p}` is continuous, strictly increasing on `(0,varpi0_*)`, and constant on `[varpi0_*,infinity)`. If `K1=0`, `Gamma_h^{(p)}(m)=P_h(K0/n0)=prod_{j=0}^{h-1}(1+K0/n_j)` and
```
sup_{m>0} min(beta,1/(u0+m))/Gamma_h = min(beta,1/u0)/P_h(K0/n0),
```
attained for `beta<1/u0` on any `0<m<=1/beta-u0`, and a non-attained supremum for `beta>=1/u0`.

*Specialization `beta=1/2`.* `m_c=1/beta-u0=1-a`; the boundary branch applies iff `u_root<=2` (equivalently `q_h^{(p)}(1-a)<=1`), recovering the prior `min(1/2,1/u)/Gamma_h` boundary/interior dichotomy. Thus the prior capped card is exactly the `beta=1/2` slice of Theorem H2-earlier report.

**Certified benchmark values (`(K0,K1,n0,a)=(0,1,2,0)`, exact rational brackets).**
- `p=1`, `h=infinity`: `m_root in (1.400063625,1.400063626)`, `varpi0_* in (0.4166556207,0.4166556209)`, `Phi_max=R_{inf,1}(1/2) in (0.06324572,0.06324575)` (companion tight bracket `(0.06324573184,0.06324573190)`).
- `p=1`, `h=1`: `m_root=1/sqrt(2) in (0.707106781,0.707106782)`, `varpi0_*=2-sqrt(2) in (0.585786437,0.585786438)`; `R_1(beta)=beta(1-beta)/(2-beta)` for `0<beta<=2-sqrt(2)`, and `R_1(beta)=3-2sqrt(2) in (0.171572873,0.171572877)` for `beta>=2-sqrt(2)`; exact values `R_1(1/2)=1/6`, `R_1(1/4)=3/28`, `R_1(11/20)=99/580`.
- `p=1`, `h=2`: `m_root in (1.05454,1.05455)`; universal rate in `(0.10008785,0.10008883)` (companion bracket).
- `p=2`, finite `h=k`: `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210` at `K1=1` (boundary `m=1` for all `k`); finite thresholds `K_1^{(1,2)}=4`, `K_1^{(2,2)}=n_0^2(sqrt(73)-5)/6` at `a=0`, `K_1^{(2,2)} in (2.362669,2.362670)` at `n0=2`, decreasing to `K_1^{**}=2.08344886...`; infinite `Phi_inf=0.2539024355...` in `(0.2539024,0.2539025)`.
- `p=2`, `K1=1/16`, `K0=0`, `a=0` (single-edge calibration only, not an all-`f` Wilson bound): `n0=2`: `Phi_1=63/130`, `Phi_2=3213/6682`, `Phi_inf=0.479593489... in (0.4795934,0.4795936)`; `n0=4`: `Phi_1=255/514`, `Phi_2=52173/105370`, `Phi_inf=0.494818679...`.

**Theorem H2-earlier report (`(H2)_diag` realization and `BP` output; `PROVED-CONDITIONAL`).** Fix `p in {1,2}`, horizon `h=k` (or all `j>=0` for a uniform infinite statement), `a>=0`, `K0,K1>=0`, `n0^p>K1` (otherwise restart at the first dyadic level `j0` where `n_{j0}^p>K1` and absorb the finite prefix into the product), `ell=n0 a0`, `n_j=2^j n0`. Assume on a torus/tuning family:
- `(H1)` coarse `BP(n0,beta)` for some `beta>0` (the restricted Cor. 166 straight-path window supplies `beta=1/2` only in `k>=12`, `0<=beta_k<=k+2`, even `2n0+4<=L_{0,k}<=exp(2^k/(17k))`; all-tori `(H1)` is `OPEN`);
- `(M1)-(M3)` at every split level `j=0,...,k-1` and every intermediate tower law: `alpha_j <= u-m = 1+a = u0` (`a>=0`, `m>0` fixed), `beta_{0,j} <= 1+K0/n_j`, `kappa_j <= K1/n_j^p` (for `p=2`: `n_j^2>K1`);
- for a level-uniform statement, `(M4)` the same constants `(K0,K1,a,m)` on all intermediate non-Wilson laws uniformly along tuning;
- for the continuum gap, the separate Def. 44 diagonal-limit existence, nontriviality `H != C Omega`, and uniform `Z`/AC regularity package.

Choose `m*=m_{h,p}^*` from Theorem H2-earlier report for `(h=k,beta)`, set `C_A=u*=u0+m*`, `C_{B,j}=C_{B,j}^{(p)}(m*)`. Then the split inequalities `S(n_{j+1},n_j; C_A, C_{B,j})` hold for every `j<k`, every suffix product is bounded by the corresponding `Gamma`, and Cor. 102 yields
```
BP(n_k, varpi),    varpi = R_{k,p}(beta) > 0,
```
with `R_{k,p}` given by the explicit piecewise formula above. This is the consumer-ready `(H2)_diag` conclusion with exact constants. If the infinite optimizer is used, every suffix product is bounded by `Gamma_inf^{(p)}(m*)` and the rate `R_{inf,p}(beta)` holds uniformly for every `k`.

**Labels.** Theorem H2-earlier report and H2-earlier report: `PROVED` algebra (consumed companion proofs; exact identities rechecked in `checks.py`). Theorem H2-earlier report: `PROVED-CONDITIONAL` on `(H1)`, `(M1)-(M4)` and the A' package, all `OPEN` for actual 4D SU(2) Wilson.

### 3.2 Card MG-report

**Theorem MG-earlier report (literal Cor. 102 continuum consumer; `PROVED-CONDITIONAL`).** Assume Theorem H2-earlier report and separately: existence of a Def. 44 diagonal limit `(H,Omega)` along the chosen diagonal sequence; nontriviality `H != C Omega`; uniform `Z`/AC regularity of the canonical smeared observables required by the consumer theorem. Then for every such limit, literal v7 Cor. 102 gives
```
ker H = C Omega,  0 simple,  sigma(H) subset {0} union [m_*^{Cor102}, infinity),
m_*^{Cor102} = 16 varpi / (625 e^2 ell),   ell=n0 a0,
```
and on each finite torus the transfer gap on `Omega^perp` is at least `16 varpi/(625 e^2 n_k)`. If the limit is nontrivial, `sigma(H) intersect [m_*^{Cor102},infinity)` is nonempty, so the mass gap is at least `m_*^{Cor102}`.

**Theorem MG-earlier report (repaired Theorem A'/B2 consumer; `PROVED-CONDITIONAL`).** Under the same hypotheses (in particular the repaired A'/B2 side conditions), the same `BP(n_k,varpi)` output gives
```
m_*^{imp} = varpi / (16 e^2 ell) = (625/256) m_*^{Cor102},     ell=n0 a0.
```
The two constants are distinct consumer theorems. Citing "Cor. 102" alone requires `16/625`; citing `1/16` requires the repaired A'/B2 side conditions. Exact ratio `(1/16)/(16/625)=625/256=2.44140625`.

**Consumer gap table (`ell=2`, exact rational brackets; `NUMERICAL` decimals of exact enclosures).**

| Case | rate `varpi` bracket | `m_*^{Cor102}` bracket | `m_*^{imp}` bracket |
|---|---:|---:|---:|
| `p=1`, inf, `K1=1`, `beta=1/2` | `(0.06324572,0.06324575)` | `(1.0956e-4,1.0957e-4)` | `(2.6748e-4,2.6749e-4)` |
| `p=1`, inf, `K1=1`, `beta=1/4` | `(0.0526150,0.0526152)` | `(9.11e-5,9.12e-5)` | follows by `625/256` |
| `p=1`, inf, `K1=1`, `beta=31108/100000` | `(0.058946,0.058947)` | `(1.020e-4,1.022e-4)` | follows by `625/256` |
| `p=2`, `k=1`, `K1=1`, `beta=1/2` | `3/10` exact | `(5.196e-4,5.197e-4)`; exact `12/(3125 e^2)` | `(1.2687e-3,1.2688e-3)`; exact `3/(320 e^2)` |
| `p=2`, `k=2`, `K1=1`, `beta=1/2` | `9/34` exact | `(4.585e-4,4.586e-4)` | `(1.1195e-3,1.1196e-3)` |
| `p=2`, inf, `K1=1`, `beta=1/2` | `(0.2539024,0.2539025)` | `(4.390e-4,4.400e-4)` | `(1.073e-3,1.075e-3)` |

**Ceiling and Smith comparison (`PROVED` exact arithmetic).** Since `varpi<=beta` and `varpi<=1/2` on the Cor. 166 route `beta=1/2`, literal Cor. 102 obeys `m_*^{Cor102} ell <= 8/(625 e^2)=0.00173229...`, below the Smith direct-chain reference `log(3425/3416)=0.00263119...`; exact certificate
```
8/(625 e^2) < 61407/23338112 = 9/3416 - (1/2)(9/3416)^2 < log(3425/3416).
```
The repaired A'/B2 ceiling `1/(32 e^2)=0.00422923...` exceeds the reference in principle, but matching it requires `varpi >= varpi_S = 16 e^2 log(3425/3416) in (0.31107,0.31108) < 1/2`; literal Cor. 102 requires `<= (625 e^2/16)log(3425/3416) > 1/2`, unreachable with `beta=1/2`. At the `K1=1` benchmark `varpi=0.0632457...`; at the rational strengthening `beta=31108/100000` the exact optimized rate is only `0.058946...` (coarse cap binds), showing that reaching `varpi_S` requires smaller `K1` (e.g. via the budget tables) and not merely a larger `beta`. All such statements are conditional consumer arithmetic, not Wilson estimates.

### 3.3 Card E-report

**Fact E-earlier report (no cross-branch arrow; `QUOTE`/`PROVED` separation).** The SDPI Gram chain, `(H2)_diag`, `BP(n_k,varpi)` and the Cor. 102 / A' gap output provide **no** implication to `E`, FVC, `(B0)`, or any transfer thermal/purity bound; conversely `E`/FVC provides no `(H2)_diag` or `BP` bound. The consumer abstraction certifies both branches have disjoint ancestor sets (`checks.py` S6).

**Fact E-earlier report (quoted E consumer interface; `PROVED-CONDITIONAL` on quoted external inputs).**
- `E_HYP` (Smith Hypothesis 10.16: terminal clustering at some rate `m>0`, equivalently `ker H=C Omega` and `spec H subset {0} union [m,infinity)`) is the hypothesis used by the existence/UV-OS gap theorem; frontier `GAP <- {BAL,R47,E_HYP}`.
- `E_SEED` is the sufficient finite-box seed `D_N(h;ell_0)<=2/137` for all `N>=K` at one admissible `ell_0` plus dyadic sides `ell_N=2^{j_N}ell_0`, `N2^{-j_N}->0`; frontier `GAP_SEED <- {BAL,R47,E_SEED}`. One-way implication only: `E_SEED => E_HYP` under `{BAL,R47}`, with sharpened constants `C_new=426149/6250`, `q_new=C_new*(2/137)=426149/428125=1-1976/428125<1`, derived rate `m_{ell_0}=ell_0^{-1}log(1/Q) >= ell_0^{-1}log(1/q_new) > 23/(5000 ell_0) > ell_0^{-1}log(3425/3416)` (`1-q_new=1976/428125 > 23/5000 > 9/3416 > log(3425/3416)`). Exact frontier `{BAL,R47,E_SEED}`, `PROVED-CONDITIONAL`.
- `E_HYP` and `E_SEED` are not equivalent; consumers must not merge the two frontiers. `BAL` is `PRINTED_INPUT`; `R47` is `PROOF SKETCH WITH GAPS`; `E_HYP`, `E_SEED`, `I1`, `I2`, `H1`, `H2`, `BP_loc`, `FB`, `RB` are `OPEN` for actual Wilson.
- `(H2)+BP_loc` does not imply `E` (closed-flat/inert-multiplicity model separators), and `E`/FVC does not imply `(H2)` (constrained pure-link spatial-fibre separator); both are model-class separators only. Actual-Wilson `SC-W` and `FT-W` are `OPEN`.

**Fact E-earlier report (what a Wilson consumer would need).** `SC-W` (single-slice/spatial-fibre conditional variance and Schur bounds at all scales/intermediate laws) is needed for `E/FVC => (H2)`; `FT-W` (finite-box thermal/multiplicity and unique-vacuum trace bounds) is needed for `(H2)/BP_loc => E`; both `OPEN`. `E_HYP`/`E_SEED` are `OPEN` for actual Wilson; no actual-Wilson `E` theorem follows from this campaign.

---

## 4. Arbitrary coarse rate and finite-horizon constants: exact checks

`checks.py` is pure Python 3 standard library (`fractions` only; no file reads), deterministic. It independently re-derives the consumer quantities from the displayed equations and certifies with exact rational arithmetic:

- **S1** scalar extremizer `S=81/1000, alpha=1, beta0=11/10, kappa=1/10, beta=11/9, delta^2=11/90`, frontier `77/60`; strict 4x4 Schur `beta=2<8/3`; `C_A^0=1` obstruction `n/(n+1)>1-1/n`.
- **S2** roots/thresholds: `q(1.4000636)>1>q(1.4000637)`; `K_1^{*,ex} in (0.59417,0.59418)`; `K_1^{**} in (2.0834,2.0835)`; `n0^2` scaling at `n0=4`.
- **S3** finite `p=2` and `p=1`: exact thresholds `K_1^{(1,2)}=4`, `K_1^{(2,2)} in (2.362669,2.362670)`, `K_1^{(1,1)}=2`, `K_1^{(2,1)} in (0.91485,0.91486)`; exact rates `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`; `p=2` infinite `Phi in (0.2539024,0.2539025)`; `K1=1/16` calibration `Phi in (0.4795934,0.4795936)`.
- **S4** arbitrary `beta`: `beta=1/2` interior root and `Phi` bracket; `beta=1/4` saturation at `m=3`, `R in (0.0526150,0.0526152)`, strictly below the old capped card value; `beta=31108/100000`, `m_s=17223/7777`, `R in (0.058946,0.058947)`; `beta=1` same interior root; zero-cost upper-side `2/3>1/2`; finite `h=1` exact law and values `1/6,3/28,99/580`, `3-2sqrt(2)` bracket, `h=2` root bracket.
- **S5** H2/mass-gap condensate: benchmark `m_Cor102 in (1.0956e-4,1.0957e-4)`, `m_imp in (2.6748e-4,2.6749e-4)`; exact ratio `625/256`; `p=2 k=1,2` and infinite gap brackets; arbitrary-`beta` gap brackets; literal ceiling certificate; repaired Smith threshold `varpi_S in (0.31107,0.31108) < 1/2`; literal threshold `>1/2`; `E_SEED` sharpened constants and chain `1-q_new=1976/428125 > 23/5000 > 9/3416 > log(3425/3416)`.
- **S6** consumer DAG acyclic (15 nodes), exact frontiers, cross-branch separation, and four negative controls (wrong root endpoint, wrong ceiling direction, irreflexive strict inequality, finite-rate monotonicity reversal).

Run: `python3 checks.py > checks.log 2>&1`; final line: `SUMMARY PASS=90 FAIL=0`.

---

## 5. Overclaim, erratum and scope register

Carried-forward resolved errata from the prior consumer contract remain in force (general-block `beta=beta0/(1-kappa)` inequality wording; printed general-`a` boundary equation; literal vs repaired gap constants; threshold naming hierarchy; crude tower-bound scope; full-range `(H2)_diag` false conditional on `(GC*)`; scalar-class sharpness scope; `c=1` no-margin branch infeasible; resolved single-edge sector typo). New/updated report items:

| ID | Source / claim | Finding | Corrected consumer statement |
|---|---|---|---|
| E-1 | Prior Cards H2/MG used `min(1/2,1/u)/Gamma` with `(H1)` stated only as `BP(n0,varpi0)` | **ERRATUM/overclaim** (`COUNTEREXAMPLE` for `varpi0<1/2`; non-optimal for `varpi0>1/2`): at benchmark `varpi0=1/4` the old formula reports `0.0632457...` while the exact Cor. 102 optimum is `0.0526150...`; at `varpi0=1` zero-cost `m=1/2` attains `2/3>1/2` | Use the exact piecewise law `R_{h,p}(beta)` of Theorem H2-earlier report for arbitrary `beta>0`; the capped formula is valid only as the `beta=1/2` slice (or as a lower bound when `beta>=1/2` and one deliberately imposes the extra 1/2 cap). All output rates obey `varpi<=beta`. |
| E-2 | Prior sharp-closure table row printed parameter tuple `(K0,K1,n0,a)=(0,1,2,0.5)` together with `m*=1.34686...` and `Phi=0.1215775...` | **ERRATUM**: those values are for `K1=1/2`, not `K1=1`. Certified: at `a=1/2,K1=1/2`, `m* in (1.346858,1.346859)`, `Phi in (0.1215774,0.121578)`; at `a=1/2,K1=1`, `m* in (2.100095,2.100096)` and true `Phi<0.04264` (`0.0421638...`) | Split the row: label the existing numbers `K1=1/2`; for `K1=1,a=0.5` use `m*=2.1000954...`, `Phi=0.0421638...`. |
| E-3 | Prior bridge first-order exchange claim `(2K0+4K1)/n0` "for both `p=1,2`"; "one unit of `K1` costs twice one unit of `K0`" | **ERRATUM** (`COUNTEREXAMPLE` at `p=2`): correct first-order coefficient is `2K0/n0 + 8K1/(3n0^2)`; at `n0=2`, `K1` slope is `-2/3` vs `K0` slope `-2`, cost ratio `4/(3n0)=2/3` (`K1` is cheaper, not twice as expensive) | Use `2K0/n0+8K1/(3n0^2)` for `p=2`; the prior `p=1` formula is correct; the closed-form budget theorem `L_2=8K1/(3(n0^2-K1))` and budget tables are unaffected. |
| E-4 | Companion arbitrary-rate report's upgraded consumer hypothesis printed `alpha_j <= u0-m` after defining `u0=1+a`, `u=u0+m` | **ERRATUM/precision**: the split theorem hypothesis is `alpha_j <= u-m = 1+a = u0`, not `u0-m` (which is strictly stronger and inconsistent with the displayed closure margin) | State the M3 consumer hypothesis as `alpha_j <= 1+a = u0` (`alpha_j <= u-m` with `u=u0+m`); do not shrink the admissible margin to `1+a-m`. |
| E-5 | Companion finite-horizon `n^{-2}` report remark: without `varpi0=1/2` "the repaired statement uses `min(varpi0,1/2,1/u)/Gamma`" | **Precision**: literal Cor. 102 has no extra `1/2` cap; `min(varpi0,1/2,1/u)/Gamma` is a conservative lower-bound repair, not the exact arbitrary-`varpi0` optimum (e.g. `varpi0=1` zero-cost attains `2/3`) | Use the exact `min(varpi0,1/u)/Gamma_h` law and piecewise `R_{h,p}(varpi0)` of Theorem H2-earlier report; cite the capped expression only as a valid conservative lower bound. |
| E-6 | Calling `Phi_max=0.0632457...` "the exact sharp conditional rate of this closure" | **Scope/overclaim**: sharp only for the literal Cor. 102 single-`Gamma` level-uniform-`C_A` class at `varpi0=1/2` (and every `varpi0>=varpi0_*`); scale-resolved Theorem 101 with level-dependent `C_{A,j}` gives `1/U=0.1166251783...` and constant-`C_A` Theorem 101 gives `0.1103821305...`; finite `h=1` Cor. 102 gives `1/6` | Always name the class and horizon. `Phi_max` is not the sharp rate of Theorem 101 or of finite-horizon Cor. 102. |
| E-7 | Treating `m_*^{imp}` as a literal Cor. 102 conclusion; conflating `(H2)+BP_loc` with `E` | **ERRATUM/scope** (carried): `m_*^{imp}=varpi/(16e^2 ell)` is repaired Theorem A'/B2 requiring separate A' side conditions; `E_HYP` != `E_SEED`; no arrow either way between H2/Cor. 102 and E/FVC | Use distinct constants and distinct frontiers; actual Wilson `(M1)-(M4)`, all-tori `(H1)`, A', `E_HYP`, `E_SEED`, `SC-W`, `FT-W` are `OPEN`. |
| E-8 | Finite-horizon `K1=1/16` calibration (`Phi_1=63/130`, `255/514`, etc.) or `K1=1` benchmark rates cited as Wilson estimates | **Scope**: these are scalar-frontier algebra / conditional consumer calibrations; `K1=1/16` is the single-edge Hermite sector value, not an all-`f` Wilson `(M2)` bound; `K1=1` is not a proved Wilson budget | Label all such numbers `NUMERICAL`/`PROVED-CONDITIONAL`; no toy, finite-model, scalar-block, or sector value is an actual-Wilson theorem. |

---

## 6. Actual-Wilson open-root matrix (consumer-locked)

| Input | Exact required statement (constants independent of level `j`, torus `L`, tuning) | Status | Consumer node |
|---|---|---|---|
| `(M1)` | All coarse gauge-invariant `g`, all intermediate block laws: `beta_{0,j}=||A_j^{-1/2}B_{c,j}A_j^{-1/2}|| <= 1+K0/n_{j-1}` | `OPEN` | H2-earlier report |
| `(M2)` | All vertical `h`, all `g`: `kappa_j=||A_j^{-1/2}C_jD_j^{-1}C_j^*A_j^{-1/2}|| <= K1/n_{j-1}` (`p=1`) or `<= K1/n_{j-1}^2` (`p=2`), with `n_{j-1}^p>K1` | `OPEN` | H2-earlier report |
| `(M3)` | Fixed margin `alpha_j=||D_{A,j}^{-1}|| <= 1+a = u0` (`a>=0` fixed; equivalently `alpha_j<=u-m` with `u=u0+m`, `m>0`), or critical/no-margin branches `alpha_j<=u-c/n_{j-1}` with exact constants; `C_A^0=1` and vanishing-margin closures are obstructed | `OPEN` | H2-earlier report |
| `(M4)` | Uniformity of `(M1)-(M3)` on every intermediate non-Wilson law `mu^{(j)}` along tuning `beta_k->infinity` | `OPEN` | H2-earlier report |
| `(H1)` | Coarse `BP(n0,beta)` on all tori in `L_k` with fixed `beta>0`; restricted Cor. 166 gives only the stated diagonal window with `beta=1/2`; all-tori `(H1)` unproved; full-range `(H2)_diag` false conditional on `(GC*)` | `OPEN` (all tori) | H2-earlier report |
| `Def44`/A' | Def. 44 diagonal-limit existence, nontriviality `H != C Omega`, uniform `Z`/AC regularity for canonical smeared observables | `OPEN` | MG-earlier report/2 |
| `SC-W`, `FT-W` | Actual-Wilson single-slice/spatial-fibre conditional variance+Schur bounds, and finite-box thermal/multiplicity+unique-vacuum trace bounds | `OPEN` | E-report / cross-wall |
| `E_HYP`, `E_SEED`, `BAL`, `R47` | Terminal clustering at some `m>0`; finite-box seed `D_N(h;ell_0)<=2/137` eventually; Balaban package; Smith Remark 4.7 reading | `OPEN` / `PRINTED_INPUT` / `PROOF SKETCH WITH GAPS` as labeled | E-report |

**Close/refute criterion.** Producing all-`f`, level-uniform, torus/tuning-uniform `(M1)-(M4)` plus `(H1)` on actual-Wilson intermediate laws would close the conditional consumer chain to an actual-Wilson gap proof modulo the A' side conditions; an explicit actual-Wilson or intermediate-law counterexample to any `(M1)-(M4)` refutes the corresponding branch. Both remain `OPEN`; this report supplies consumer-ready statements, constants, scope lock and exact checks only.

---

## 7. Labels, provenance, reproducibility

- **Labels.** `PROVED`: exact block algebra identities and one-step Gram threshold (quoted and rechecked on rational witnesses); exact product/optimizer identities and rational/interval certificates in `checks.py`; consumer DAG acyclicity/separation. `PROVED-CONDITIONAL`: Cards H2-earlier report, MG-earlier report/2 and the quoted E-report interface on their named open frontiers. `NUMERICAL`: decimal displays of certified rational brackets. `COUNTEREXAMPLE`/`ERRATUM`: E-1..E-8 and carried-forward resolved errata. `OPEN`: all actual 4D SU(2) Wilson inputs `(M1)-(M4)`, all-tori `(H1)`, A' side conditions, `SC-W`, `FT-W`, `E_HYP`, `E_SEED`, mass gap, existence, Clay.
- **Credit.** Internal mathematical inputs credited through the campaign ledger: sharp block/cross-leakage algebra, exact-product and finite-level optimizer, `n^{-2}` branch and finite-horizon optimizer, hostile audit quantifier repair, corrected DAG and arbitrary-coarse-rate theorem, prior consumer contracts, finite-box/seed consumer constants. External context only as recorded in prior reports (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only; Alpoge-Sussman cite-only; KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization`, Apache-2.0, strong-coupling area law only; Yi Yu Zenodo 25530047 cite-only; One Cube Hexagon `2610.00341v7` quoted constants). No external code or unlicensed material was copied; all checks are original pure-stdlib work.
- **Reproduce.** `python3 checks.py > checks.log 2>&1`; expect `SUMMARY PASS=90 FAIL=0`, exit 0. `CONSUMER_THEOREMS.md` is the compact card copy for downstream consumers.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
