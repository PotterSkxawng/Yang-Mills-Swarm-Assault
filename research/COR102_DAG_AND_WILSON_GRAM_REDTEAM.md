# Adversarial audit of the Cor. 102 dependency DAG, sharp-constant claims, and the actual-Wilson Gram inputs

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **C07-L4 (conditional chain): `PROVED-CONDITIONAL` after one quantifier repair.** The chain `block algebra -> sharp Gram closure -> exact-product optimizer -> Cor. 102 / Theorem 101 propagation -> BP(n_k, varpi) -> continuum gap` is acyclic and semantically non-circular, with open leaves `(H1)`, `(M1)-(M4)`, and the A' diagonal-limit/nontriviality/regularity package. **Quantifier erratum X1-E1 (`COUNTEREXAMPLE` to the stated proof step):** the Cor. 102 rate is `min(varpi0, 1/C_A)/Gamma`; the claimed reduction to `min(1/2, 1/u)/Gamma` requires `varpi0 >= 1/2`. It fails at `varpi0 = 1/4` (rate `1/4 < 1/2` at zero-cost parameters) and at `varpi0 = 1` (rate `2/3 > Phi_max = 1/2` via `u = 3/2`), so the optimizer `Phi_max` is specifically tied to the Cor. 166 input `varpi0 = 1/2`. **Sharpness-class adjudication (`PROVED` algebra):** inside literal Cor. 102 at `varpi0 = 1/2`, no level-dependent `C_{A,j}` beats `Phi_max = 0.063245731872...` (X1 Proposition); the scale-resolved Theorem 101 with level-dependent `C_{A,j}` has the strictly larger sharp constant `1/U = 0.1166251783...` (recurrence independently verified); the finite-horizon `k=1` rate is exactly `1/6`. Thus "sharp constant" must name its class; the level-uniform single-`Gamma` Cor. 102 value is not the sharp rate of the full forward bootstrap. |
| Scope | Exact Hilbert-block algebra, exact rational/interval certificates, and conditional consumer propagation. No actual 4D SU(2) Wilson estimate is proved or refuted; no continuum mass-gap or Clay claim. |
| Constants | `m* = 1.400063625031...`; `Phi_max = 0.063245731872...` certified in `(0.063245729, 0.063245734509)`; `Gamma_inf = 6.587885199773...`, `log Gamma_inf = 1.885232386507...`; `K_1^{*,ex} in (0.59417, 0.59418)`; `K_1**(p=2) in (2.0834, 2.0835)` (and `4x` scaling at `n0=4`); `Phi_n2 = 0.2539024355...`; `m_*^{Cor102} = 1.0956e-4`, `m_*^{imp} = 2.6748e-4`, ratio `625/256` at `ell=2`; `0.1166251783 < 1/U < 0.1166251784`; ceiling certificate `8/(625e^2) < 61407/23338112 < log(3425/3416)`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (**83 PASS / 0 FAIL**). |
| One-line public summary | Hostile audit of the Cor. 102 bootstrap DAG and actual-Wilson Gram target: one quantifier erratum repaired, sharp-constant classes separated, three source/constant errata recorded, and `(M1)-(M4)` remain open. |
| Opening exploited | Sharp-closure, exact-product optimizer, general-block threshold, consumer-bridge, level-dependent Theorem 101, and finite-level optimizer reports, plus the Cor. 102/Theorem 101 source statements and the C12/C14 seed dossiers. |
| Result / ledger item moved | **C07-L4:** from overstated "full Cor. 102 chain with sharp constants" to `PROVED-CONDITIONAL` with repaired hypothesis `varpi0 >= 1/2`, a verified acyclic 11-node DAG, and class-specific sharp constants (`Phi_max = 0.0632457...` for literal Cor. 102; `1/U = 0.116625...` for Theorem 101; `1/6` at finite `k=1`). **C07-L1:** confirmed `OPEN` for actual Wilson with the exact failing leaves `(M1)-(M4)` and no accidental proof through conditional constants. |

---

## 1. Ledger verdict at a glance

| Item | Adversarial verdict | Label | Exact reason |
|---|---|---|---|
| C07-L4: dependency DAG non-circular | **Survives** with range caveat | `PROVED-CONDITIONAL` | 11-node graph acyclic (rank/Kahn/sink/open-leaf checks). `(H1)` is supplied by the independent restricted Cor. 166 window (`k>=12`, `0<=beta_k<=k+2`, `2n0+4<=L_{0,k}<=exp(2^k/(17k))`, straight-path block maps); all-tori `(H1)` is not. `(M4)` is an exogenous root; any derivation of intermediate-law `(M1)-(M3)` from the downstream `BP` would be circular and is absent. |
| C07-L4: conditional consumer rate | **Refuted as stated; repaired** | `COUNTEREXAMPLE` + `PROVED-CONDITIONAL` | The step `min(varpi0,1/C_A) >= min(1/2,1/u)` is false for `varpi0 < 1/2`; and `Phi_max` is not optimal for `varpi0 > 1/2` because `u<2` can give a larger rate. With the actual Cor. 166 input `varpi0 = 1/2`, the claimed formula and all constants stand. |
| C07-L4: "sharp constants" | **Class-dependent, not absolute** | `PROVED` algebra | Literal Cor. 102 with `varpi0=1/2`: `Phi_max = 0.063245731872...` is sharp even allowing level-dependent `C_{A,j}` (X1 Proposition). Scale-resolved Theorem 101 with level-dependent `C_{A,j}`: `1/U = 0.1166251783...` is sharp (recurrence verified). Finite horizon `k=1`: `Phi_1 = 1/6` exactly. |
| C07-L4: `m_*^{imp}` attribution | **Clarification** | `PROVED-CONDITIONAL` | Cor. 102 itself yields only `16*varpi/(625 e^2 ell)`; `m_*^{imp} = varpi/(16 e^2 ell)` is the repaired Theorem A'/B2 rate requiring the separate Def. 44 diagonal-limit, nontriviality, and `Z`/AC regularity inputs. |
| C07-L1: actual-Wilson all-f level-uniform Gram `(M1)-(M4)` | **Remains OPEN; no proof claimed** | `OPEN` | All-f upper bounds `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` (or `/n^2`), `(M3)` margin `alpha<=1+a` (or `alpha<=1-c/n`, `c<1`), `(M4)` intermediate non-Wilson laws, and all-tori `(H1)` are unproved. Known Wilson facts are zero-coupling identities, trial lower bounds, and scale-independent top-step estimates only. |

---

## 2. Acyclic DAG and non-circularity audit (C07-L4)

The 11 nodes are `BLOCK_LEMMA`, `SCHUR_GRAM`, `SHARP_CLOSURE`, `NMINUS2_CLOSURE`, `EXACT_PRODUCT`, `COR102_BOOTSTRAP`, `TOWER_GAP`, `TARGET_4D_SU2`, and the open leaves `OPEN_H1`, `OPEN_M`, `OPEN_A_PRIME`. The listed edges (producer -> consumer) are exactly those in the leading report; `checks.py` S8.8-S8.11 re-verify that every edge strictly increases the rank `0,...,6`, Kahn's algorithm visits all 11 nodes, `TARGET_4D_SU2` is a sink, and no conditional node produces an open leaf. The graph is therefore acyclic.

Semantic edge audit (the part a graph certificate cannot do):

1. **Block algebra -> closure -> product.** The scalar extremizer `(A,C,D,B_c) = (9/100, 1/10, 10/9, 99/1000)` gives `S=81/1000`, `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90`, and frontier `77/60 = C_B*(n=10; K0=K1=1, u=3, m=2)`. The non-scalar example gives `beta(2)=6/5 < 60/49 = beta + delta^2/(2-alpha)` with gap `6/245`. These are independent of any Wilson measure (`PROVED`, S1.1-S1.7).
2. **Exact-product optimizer -> Cor. 102.** The optimizer `Phi(m)=min(1/2,1/(1+a+m))/Gamma_inf(m)` and thresholds use only `(K0,K1,n0,a)` and the scalar frontier. Exact bracketing gives `q(1.4000636)>1>q(1.4000637)` (S3.1), `0.063245729 < Phi_max < 0.0632457345` (S3.3-S3.5), and `0.59417<K_1^{*,ex}<0.59418`, `2.0834<K_1**(p=2)<2.0835` (S2.1-S2.2). No measure input enters.
3. **Cor. 102 -> tower gap.** Cor. 102 consumes `BP(n_0,varpi_0)` and split constants `(C_{A,j},C_{B,j})`; it does not consume its own output `BP(n_k,varpi)`. The coarsest-scale supply for `(H1)` is the independent one-link convolution estimate of Cor. 166, not Cor. 102.
4. **`(H1)` range.** The restricted Cor. 166 input applies only to straight-path block maps on diagonal even tori with `k>=12`, `0<=beta_k<=k+2`, `2n0+4<=L_{0,k}<=exp(2^k/(17k))`, and gives `BP(n_0,1/2)`. At `k=12` this permits `beta_k<=14` and `log10 L_{0,max}~8.72` (S8.3). Outside this family all-tori `(H1)` is an open leaf, not a theorem.
5. **`(M4)` exogenous.** The intermediate laws `mu^{(j)}` are non-Wilson for `0<j<k`; no top-step Wilson estimate supplies their split bounds. The DAG's acyclicity is necessary but not sufficient: it does not encode the missing numerical side condition `varpi0>=1/2` identified in Section 3. Once that side condition is added, the conditional chain is non-circular.

---

## 3. Quantifier erratum X1-E1 in the Cor. 102 consumer

The source Cor. 102 statement is: if `(H1)` `BP(n_0,varpi_0)` holds for the coarsest law and `(H2)` split constants satisfy `C_{A,j}<=C_A` and every suffix product `prod_{i=j}^k C_{B,i}<=Gamma` for a single `Gamma>=1`, then

```
BP(n_k, varpi),    varpi = min(varpi0, 1/C_A) / Gamma.
```

The leading report sets `C_A = u` and claims `varpi >= min(1/2, 1/u)/Gamma = Phi(m)` "since `min(varpi0,1/C_A) >= min(1/2,1/u)`". That inequality is false:

- **Lower side (`varpi0 < 1/2`):** take the zero-cost parameters `(K0,K1,n0,a)=(0,0,2,0)`, `u=2`, `m=1`, `Gamma=1`, where `Phi_max=1/2`. If `(H1)` holds only with `varpi0=1/4`, Cor. 102 guarantees `varpi=1/4`, not `1/2`. `BP(n,1/2)` implies `BP(n,1/4)`, not conversely (S0.1, S0.4, S0.5, S0.8).
- **Upper side (`varpi0 > 1/2`):** with `varpi0=1` and the same zero-cost parameters, choosing `u=3/2` (`m=1/2`), `C_A=3/2`, `C_B=1`, `Gamma=1` gives `varpi = min(1, 2/3) = 2/3 > Phi_max=1/2`. The capped objective `min(1/2,1/u)/Gamma` is not the Cor. 102 optimum when `varpi0>1/2` (S0.7).

**Repair.** Either:
- keep the Cor. 166 input **`varpi0 = 1/2`** (or assume `varpi0>=1/2` for a valid lower bound) and use `Phi(m)=min(1/2,1/u)/Gamma_inf(m)` - the framework of all quoted constants; or
- state the rate as `min(varpi0, 1/2, 1/u)/Gamma_inf(m)` and re-optimize in `m` (for `0<varpi0<1/2`, the numerator cap is `varpi0`, not `1/2`).

The consumer-bridge report repeats the invalid inequality when it states `varpi=min(varpi0,1/u*)/prod C_B >= Phi_max` and when its missing-input table lists `(H1)` as `BP(n0,varpi0)` with only `varpi0>0`. On the actual Cor. 166 route (`varpi0=1/2`), the claimed numbers `Phi_max`, `m_*`, `m_*^{imp}` remain correct (S0.3, S0.6).

---

## 4. Sharp-constant classes (X1 Proposition and reconciliation)

Three different propagation formulas share the same split data, so "sharp" must name the class.

### 4.1 Proposition X1 (`PROVED`). Literal Cor. 102 at `varpi0=1/2` is not improved by level-dependent `C_{A,j}`

Fix `u0=1+a`, `K0,K1>=0`, `n0>K1` (`p=1`) or `n0^2>K1` (`p=2`), and let `B_j(u)=(1+K0/n_{j-1})(1+ (u/(u-u0)) K1/(n_{j-1}^p-K1))` be the sharp scalar frontier at level `j` (`u>u0`), with `n_{j-1}=2^{j-1}n0`. Suppose tower data satisfy the scalar-frontier bounds: `C_{A,j}>u0`, `C_{B,j}>=B_j(C_{A,j})`, and are fed to literal Cor. 102 with a single `C_A>=sup_j C_{A,j}` and a single uniform `Gamma>=sup_{k,j} prod_{i=j}^k C_{B,i}`.

Because `B_j` is strictly decreasing in `u` (verified sample: `B(1.5)=4 > B(2.4)=19/7`, S9.9), `C_{B,j}>=B_j(C_{A,j})>=B_j(C_A)`. Hence the full product `prod_{i=1}^k C_{B,i} >= prod_{i=1}^k B_i(C_A)`, an increasing sequence with limit `Gamma_inf(C_A-u0)` as `k->infinity`; uniformity forces `Gamma >= Gamma_inf(C_A-u0)`. With `varpi0=1/2`:
- if `C_A>=2`, the Cor. 102 rate is at most `min(1/2,1/C_A)/Gamma_inf(C_A-u0)=Phi(C_A-u0)<=Phi_max`;
- if `u0<C_A<2` (only possible for `a<1`), `C_A-u0<1-a`, the numerator is `1/2`, `Phi(m)=1/(2 Gamma_inf(m))` is increasing on `(0,1-a]`, so the rate is at most `Phi(1-a)<=Phi_max`. At the benchmark, `Phi(1)<=1/(2*Gamma_6)<0.0625<Phi_max` (S9.10).

Thus `Phi_max = 0.063245731872...` is the exact sharp constant of the literal Cor. 102 formula at `varpi0=1/2`, optimized over all level-dependent `C_{A,j}` sequences in the scalar-frontier class, and it is attained by the constant-`C_A` optimizer. Scalar blocks at each level attain `B_j(C_A)`, so no universal improvement exists in the three-norm class. This does not contradict Section 4.2: Theorem 101 is a strictly sharper formula than its Cor. 102 relaxation.

### 4.2 Scale-resolved Theorem 101 (`PROVED` recurrence; independently verified)

Theorem 101 keeps every suffix product and gives `varpi_k = min(1/(2P_k), min_{1<=j<=k} 1/(C_{A,j} Gamma_{j+1}^{(k)})) = (1/P_k) min(1/2, min_j P_j/C_{A,j})`. With level-dependent `C_{A,j}=U_j`, `C_{B,j}=U_j/U_{j-1}`, where `U_0=2` and `U_j` is the larger root of
```
U^2 - [u0 + U_{j-1} a_j (1+c_j)] U + U_{j-1} a_j u0 = 0,
```
with `a_j=1+K0/n_{j-1}` and `c_j=K1/(n_{j-1}^p-K1)`, the product telescopes (`Gamma_1=U_k/2`) and all terms equal `1/U_k`; `U_k` increases to a finite `U`, giving `BP(n_k,1/U)` uniformly. The report's finite-horizon and uniform optimality proof is correct; one proof line needs repair (at `a>=1` `U_0=2<=u0=1+a`, so `h_1(U_0)` and `B_1(U_0)>1` are undefined; handle `j=1` separately: for `a<1` the stated argument works, for `a>=1`, `U_1>u0>=U_0` directly). Its Step 4 also retains a drafting fragment ("`P_0^*:=m v_0?` no; better use the direct induction below") that should be deleted.

Independent recurrence check at the benchmark `(K0,K1,n0,a,p)=(0,1,2,0,1)`:
- `U_1=(5+sqrt(17))/2=4.5615528128...`, `U=8.5744777791...`, `1/U=0.1166251783...` (in `(0.1166251783,0.1166251784)`), telescoping `B_j(U_j)=U_j/U_{j-1}` for `j=1..29` at 50-digit precision (S9.1-S9.4);
- `n^{-2}` benchmark: `U_1=3` exactly, `0.2952739208<1/U<0.2952739209` (S9.5);
- applying literal Cor. 102 to this level-dependent sequence instead gives only `2/U^2=0.0272...<1/U`, illustrating precisely why the Cor. 102 relaxation loses the constant (S9.6).

### 4.3 Finite horizon

At finite horizon `k=1` in the single-`Gamma` level-uniform class, `Phi_1(1)=1/6` exactly and the `k=1` boundary threshold is `K_1^{(1)}=2` (S9.7-S9.8). Hence the ordering `Phi_inf = 0.0632457319 < Phi_1 = 1/6` and `Phi_inf < 1/U = 0.116625...`. The earlier "exact sharp conditional rate of this closure" phrase is valid only for the infinite-horizon literal Cor. 102 single-`Gamma` class at level-uniform `C_A`; it must not be cited as the sharp rate of Theorem 101 or of finite-`k` Cor. 102.

| Propagation class (benchmark, `n0=2,a=0,ell=2`) | Sharp / certified constant | Status |
|---|---|---|
| Literal Cor. 102 single-`Gamma`, infinite horizon, level-uniform `C_A` (and all level-dependent `C_{A,j}`, by Proposition X1) | `Phi_max = 0.063245731872...` | `PROVED` algebra + certified bracket; `varpi0=1/2` |
| Literal Cor. 102, finite horizon `k=1` | `1/6 = 0.166666...` | `PROVED` exact (S9.7) |
| Scale-resolved Theorem 101, constant `C_A` (reported by the level-dependent lane) | `0.1103821305...` | `NUMERICAL` in source; not re-derived here |
| Scale-resolved Theorem 101, level-dependent `C_{A,j}` | `1/U = 0.1166251783...` | `PROVED` recurrence + certified bracket independently rechecked (S9.1-S9.4) |

---

## 5. Constant certification and errata

### 5.1 Verified constants (`checks.py`)

| Quantity | Certified value / bracket | Check |
|---|---|---|
| Scalar extremizer invariants and frontier | `S=81/1000, alpha=1, beta0=11/10, kappa=1/10, beta=11/9, delta^2=11/90`; frontier `77/60` at `u=3`; fails at `CB=1` | S1.4-S1.6 |
| General-block strict Schur gain | `beta=2 < 8/3=beta0/(1-kappa)` | S1.2 |
| Non-scalar Gram gap | `beta(2)=6/5 < 60/49=beta+delta^2/(2-alpha)`, gap `6/245` | S1.3 |
| `p=1` boundary threshold | `0.59417 < K_1^{*,ex} < 0.59418` (value `0.594173794563...`) | S2.1 |
| `p=2` boundary threshold | `2.0834 < K_1** < 2.0835` (value `2.083448863991...`); `n0=4` bracket `[8.3336,8.3340]`; ratio in `(3.506,3.507)` | S2.2, S2.6, S2.7 |
| `a=0.5` boundary threshold | in `(0.0907096, 0.0907097)` | S2.8 |
| Optimizer root | `q(1.4000636)>1>q(1.4000637)` exact Fraction with tail | S3.1 |
| `Phi_max` | `0.063245729 < Phi_max < 0.063245734509`; decimal `0.0632457318718...`; `Phi(7/5)>0.0632457` | S3.3-S3.6 |
| `Gamma_inf`, `G0(1,2)` | `Gamma_inf=6.587885199773...`, `log Gamma_inf=1.885232386507...`; `G0(1,2)=2.3842310...<e` | S3.6, S3.8 |
| `n^{-2}` benchmark | `m*=1` boundary; `log Gamma=0.6776580173...`; `Phi=0.2539024355...`; `Phi>0.2539024` certified | S4.1-S4.2 |
| `n^{-2}` interior `K1=2.5` | `m* in (1.115642,1.115643)`; `Phi=0.076157706...` | S4.3-S4.4 |
| Cor. 102 gap arithmetic | `m_*^{imp}/m_*^{Cor102}=625/256`; certified `Phi>0.06324` gives `m_*^{Cor102}>1.09e-4`, `m_*^{imp}>2.67e-4`; certified `Phi>0.063245729` gives `>1.0956e-4` and `>2.6748e-4` at `ell=2` | S3.3, S3.5, S6.5 |
| Ceiling certificate | `8/(625e^2) < 8/(625 E_lo^2)=0.0017322916... < 61407/23338112 < log(3425/3416)`, `E_lo=sum_{k<=30}1/k!`; Smith-match `varpi_req` in `(0.759,0.760)>1/2` (literal) and `(0.311,0.312)<1/2` (repaired) | S6.1-S6.6 |
| `K1=1/2` boundary | `Phi=0.1816863120...` | S3.9 |

### 5.2 Numeric erratum X1-E3 in the sharp-closure table

The sharp-closure table row at the exact threshold `K_1=0.5941737946`, `n_0=2,a=0,K_0=0` prints `log Gamma_inf = 1.208978`, `Phi_max = 0.149251`. Direct exact product bracketing gives `Phi in (0.1491964395, 0.1491964396)` and `log Gamma_inf = 1.2093442749...` (S5.1-S5.3); the exact-product optimizer report already lists `1.209344275` and `0.149196439`, so the sharp-closure table row is a stale numeric entry. All other rows of the sharp-closure, optimizer, and exact-product tables rechecked at their displayed precision; the `K1=2.5` `n^{-2}` row also matches (`Phi=0.0761577`, `log Gamma=1.825590468`). The error is non-load-bearing but must be corrected before the table is cited.

### 5.3 Consumer-bridge first-order exchange erratum X1-E2 (`p=2`)

The consumer-bridge report's Proposition 7 states `log Phi_max(tK0,tK1) = -log 2 - (2K0+4K1)/n0 * t + O(t^2)` "for both `p=1,2`" and concludes "one unit of `K1` costs twice one unit of `K0`". For `p=2` the exact first-order coefficient is `2K0/n0 + 8K1/(3n0^2)`, because `sum_l 1/(n_l^2) = 4/(3n0^2)`, not `2/n0`. At `n0=2`, the `K1` slope is `-2/3` (numerical finite-difference `-0.666667`), while the claimed formula gives `-2` (S7.1-S7.3); the cost ratio of `K1` to `K0` is `4/(3n0)=2/3`, so `K1` is cheaper than `K0` at `n0=2` (and at all `n0>=2`), not twice as expensive. The `p=1` formula is correct (`K1` slope `-2` at `n0=2`, S7.2-S7.3). The tail bound `L_2=8K1/(3(n0^2-K1))` and the budget tables in the bridge report are unaffected; the error is confined to the derivative claim.

### 5.4 Source-fidelity and scope errata

1. **`beta = beta0/(1-kappa)` wording (X1-E4a):** the exact-product optimizer report's Lemma A still asserts equality for every positive block. The exact 4x4 example (`beta=2<8/3`) refutes equality; only `beta<=beta0/(1-kappa)` holds, with equality on scalar/rank-one blocks (S8.1). All proofs in that report use only `<=`; the strong three-norm frontier `delta^2<=alpha*beta0*kappa/(1-kappa)` remains valid.
2. **Notation collision (X1-E4b):** `K_1^{**}` denotes both the `p=1` exact-product threshold `0.5941737946...` and the `p=2` threshold `2.083448864...` (S8.2). Use superscripts with branch labels (`K_1^{*,ex,(1)}`, `K_1^{*,ex,(2)}`).
3. **Cor. 102 ceiling scope (X1-E4c):** the ceiling `8/(625e^2 ell)` follows from Cor. 102 only with `varpi0<=1/2` (as stated in one seed report) or with `C_A>=2` (always true for the SDPI optimizer, whose `u*>=2`). Literal Cor. 102 without either normalization allows `varpi0<=4` (Theorem 64) and `C_A` arbitrarily small, giving the abstract arithmetic ceiling `64/(625e^2 ell)=0.013858...`, eight times larger (S6.8). The Smith-match comparison at `8/(625e^2)=0.001732...<log(3425/3416)=0.002631...` is correct in its stated scoped form.
4. **`m_*^{imp}` attribution:** the improved rate `varpi/(16e^2 ell)` is not a literal Cor. 102 conclusion; it is repaired Theorem A'/B2 and requires the separate Def. 44 diagonal-limit existence, nontriviality, and uniform `Z`/AC regularity hypotheses. Reports that list it under "Cor. 102 gives" should say "repaired Theorem A'/B2 gives".
5. **`K_1=0, a>=1` optimizer edge:** the objective has a supremum `1/(1+a)/G0` as `m->0+` not attained at any `m>0`; state it as a supremum (or allow `m->0+` as a limit), not as an optimizer `m*`.
6. **Cor. 166 range in consumer statements:** where `(H1)` is said to be "supplied by Cor. 166", state the full range: `k>=12`, `0<=beta_k<=k+2`, even `2n0+4<=L_{0,k}<=exp(2^k/(17k))`, straight-path block maps. The leading report's later ledger entry does list this range; its consumer-theorem section only says "restricted".

---

## 6. Actual-Wilson C07-L1 audit: quantifier-locked `(M1)-(M4)`

**Verdict: `OPEN`. No all-f level-uniform Gram theorem for actual 4D SU(2) Wilson exists in the audited corpus, and none is proved or refuted here.** The conditional theorem's open roots are exactly:

| Root | Required statement (constant independent of level `j`, torus `L`, tuning `beta_k`) | What is actually proved for Wilson | Why it is insufficient |
|---|---|---|---|
| `(M1)` | All coarse gauge-invariant `g`, all intermediate laws `mu^{(j)}`: `beta0_j <= 1+K0/n_{j-1}` | `beta0=1` at `beta_W=0`; single-loop/dense-cover trials give lower bounds `beta>=1+O(beta_W^2/n^2)`; top-step scale-independent `beta=1+O(beta_W)` | Trials bound `beta0` from below, not above; `O(beta_W)` does not decay in `n`; no all-`f` upper bound. Dense-cover coefficient correction: `3/512` at `n=2`, not `7/512` (S8.5). |
| `(M2)` | All vertical `h`, all `g`: `kappa_j <= K1/n_{j-1}` (stronger target `K1/n_{j-1}^2`) | Trial `delta^2` lower bound `7 beta_W^2/(256 n^4)+...`; single-edge sector `kappa<=1/(4n+1)^2<=1/(16n^2)` at top-step/trial scale; shell constant `R=O(n^4)` gives only `kappa=O(beta_W^2)` independent of `n` | `delta^2` trial is a lower bound on one vector, not an operator-norm upper bound on `kappa`; `O(beta_W^2)` is not summable in `n`; `1/16` is not all-`f`. |
| `(M3)` | Fixed margin `alpha_j<=1+a` with `a>=0` fixed, or no-margin `alpha_j<=1-c/n` (`c<1`) | Top-step strong-coupling `alpha<=1+O(beta_W)` in a fixed small-coupling window; product-Haar `alpha(0)=n/(n+1)`; trial `alpha>=n/(n+1)+...` | The fixed-margin top-step estimate is scale-independent only at one Wilson step and fails along tuning `beta_k->infinity`; at `C_A^0=1`, `alpha<=1-c/n` is unproved and `c>=1` is impossible because `n/(n+1)>1-1/n` for all finite `n` (S1.12). Vanishing margin also fails without a quantitative gap: `C_B^{min}(n)=3+2/(n^2-1)->3` at `u=2,K1=1` (S1.10-S1.11). |
| `(M4)` | Uniformity of `(M1)-(M3)` on every intermediate non-Wilson law `mu^{(j)}_{k,L}`, `0<j<k`, and along `beta_k` up to `k+2` | Nothing all-`f`; top-step Wilson estimates do not iterate; intermediate laws are non-Wilson already at low order | The Gram induction consumes split constants at every rung; a theorem for the top Wilson law alone does not supply them. Summability variants are abstract scalar-block characterizations only, not Wilson estimates. |
| `(H1)` | Coarse `BP(n0,varpi0)` on all tori in `L_k` with uniform `varpi0>0` (and the fixed value `varpi0=1/2` in the seed formula) | Restricted Cor. 166: `BP(n0,1/2)` on diagonal straight-path coarse laws for `k>=12`, `0<=beta_k<=k+2`, even `2n0+4<=L0<=exp(2^k/(17k))` | Not all tori: the ceiling on `L0` is finite for each `k`, the coupling window is finite for each `k`, and other block maps/tunings are outside the theorem. This is the only `(H1)` supply, and it is independent of Cor. 102. |
| A' side conditions | Def. 44 diagonal-limit existence, nontriviality `H != C*Omega`, uniform `Z`/AC regularity | None for canonical smeared Wilson observables | Required for the continuum gap and for the improved constant; Cor. 102 alone gives `BP` and the worst-case `16 varpi/(625 e^2 ell)` gap bound for every existing continuum limit, not existence/nontriviality. |

Additional structural obstructions confirmed from the seed reports: the `C_A^0=1` fixed-margin route is blocked by the product-Haar lower bound; the scalar-block saturation constructions prove no universal improvement of `C_B*` from the three scalar norms alone; the consumer-bridge report's own lemma shows the C06 fibre margin is a lower bound `alpha_D<=alpha_SDPI`, hence is in the wrong direction to supply `(M3)`. Trial/dense-cover computations must never be promoted to all-`f` upper bounds.

---

## 7. Reproducibility

`checks.py` is pure Python 3 standard library (`fractions`, `decimal`, `math`, `collections`), deterministic, reads no files. Run `python3 checks.py`; `checks.log` records **83 PASS / 0 FAIL**. Sections:
- **S0** Cor. 102 `varpi0` quantifier counterexamples and corrected bound;
- **S1** exact block identities, scalar saturation, strict Schur gain, vanishing margin, `C_A^0=1` obstruction, sector erratum;
- **S2** exact rational brackets for `K_1^{*,ex}`, `K_1**`, `n0^2` scaling, ratio, `a=0.5` threshold;
- **S3-S4** exact `q(m)` bracket, `Phi(7/5)` and `Phi_max` rational brackets, decimal benchmark, `n^{-2}` benchmark and `K1=2.5` interior point;
- **S5** numeric erratum certificate for the threshold table row;
- **S6** exact rational ceiling certificate, Smith-match thresholds, and literal-Cor. 102 ceiling scope;
- **S7** `p=1` vs `p=2` first-order exchange-rate error in the consumer bridge;
- **S8** inherited source-fidelity checks and 11-node DAG rank/Kahn/sink certificate;
- **S9** independent recurrence verification (`U`, `1/U` brackets, telescoping, `p=2` benchmark), finite-`k` `k=1` exact rate, and the X1 Proposition monotonicity/C_A<2 checks.

All claims above are labeled `PROVED` (exact algebra/arithmetic under displayed hypotheses), `PROVED-CONDITIONAL` (consumer chain on named open inputs), `NUMERICAL` (decimal displays of exact bracketed values), `COUNTEREXAMPLE` (explicit rational or parameter counterexamples), or `OPEN` (actual 4D SU(2) Wilson inputs, continuum existence, mass gap). No external code or unlicensed material was used; all checks are original pure-stdlib work.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
