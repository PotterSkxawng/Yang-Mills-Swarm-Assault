# Sharp SDPI Gram, cross-leakage and Cor. 102 chain: source-locked verdict and five concrete attacks

## Integrator card

- **One-line public summary:** Source-locked reconciliation of the sharp SDPI Gram/Cor. 102 conditional chain - exact constants, three propagation strengths, quantifier/edge locks, and five concrete proof-or-refutation attacks.
- **Ledger item moved:** Full Cor. 102 chain with sharp constants and a non-circular dependency DAG (`PROVED-CONDITIONAL` consumer assembly; every algebraic/local edge `PROVED`; all actual-Wilson roots remain `OPEN`).
- **Labels:** `PROVED` (exact Hilbert-block algebra, finite-n product/optimizer algebra, certified rational inequalities under displayed hypotheses); `PROVED-CONDITIONAL` (Cor. 102/Theorem 101 consumer propagation from `(H1)+(M1)-(M4)+A'/B2`); `NUMERICAL` (Decimal diagnostics matching cited certified brackets); `ERRATUM`/`COUNTEREXAMPLE` (strict general-block inequality, overlapping-block Gram, K0=0 product-Gaussian witness, separate-bound cancellation witness); `OPEN` (actual 4D SU(2) Wilson all-f `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/nontriviality/regularity, mass gap).
- **Scope:** Abstract positive Hilbert-block SDPI/Gram algebra; dyadic-tower exact products and optimizers; exact conditional consumer constants. No actual 4D SU(2) Wilson estimate, continuum gap, or Clay claim is proved.
- **Key constants (benchmark `K0=0,K1=1,n0=2,a=0`, `ell=2` unless noted):**
  - `C_B*(n)=(1+K0/n)(1+rK1/(n-K1))`, `r=u/m`, `n>K1`; scalar extremizer at `(alpha,beta0,kappa,beta,delta^2)=(1,11/10,1/10,11/9,11/90)`, frontier `77/60` at `u=3`.
  - Exact-product simplified optimum `m*=1.400063625`, `log Gamma_inf=1.8852323865`, `varpi_ex=0.063245731872` (certified bracket `0.063245729235..0.063245734509`); exact boundary threshold `K1**=0.59417379456` (`p=1`, vs leading `0.5`) and `2.0834488640` (`n^-2` branch); `n^-2` benchmark `log Gamma=0.67765802`, `Phi=0.2539024`.
  - Exact index-resolved Theorem 101 uniform-margin kink `u_b=(5+sqrt17)/2=4.561552813`, `m_c=3.561552813`, certified `varpi in [0.110380740627,0.110388166255]` (`1.74529x` simplified exact-product optimum; same-`m` ratio `u_b/2=2.280776406`).
  - Level-dependent backward-greedy schedule: `W* in [8.574462891,8.574478149]`, `varpi*=1/W* in [0.116625173285,0.116625380826]` (`1.8439x` simplified, `1.0565x` uniform kink, `4.5291x` old certified lower bound `0.02575`).
  - Literal Cor. 102 ceiling `8/(625e^2)=0.0017322916/ell < log(3425/3416)/ell=0.0026311958/ell`; Smith match needs `varpi_req=0.759455>1/2` (impossible). Repaired `m_*^imp=varpi/(16e^2 ell)` needs `varpi>=0.31107` (greedy `K1=0.25` gives `0.331806`, `K1=1/3` gives `0.294925`, benchmark `K1=1` gives `0.116625`).
  - Product-Gaussian all-chaos testbed: `R_coh<=n'^3` (repaired); `kappa<=1/n'=1/(2n)` (`K1=1/2` `n^-1` branch); single-edge sector `K1=1/16` (`n^-2`); adjacent-pair `kappa_adj=1/[2(n'+2)^2-1]`, `n'^2 kappa_adj -> 1/2`, so candidate all-chaos `n^-2` constant `K1=1/8`. Witness `K0=0` fails: `beta0=1.006778955` at `n=64` requires `K0>=0.433853154`. Separate-bound cancellation witness `beta=299/280`, `eps_D=1/16`, `beta(1-eps_D)=897/896`, `kappa=1/897`.
- **Files:** `REPORT.md` (this public report), `checks.py` (pure-stdlib deterministic exact-rational/Decimal checks), `checks.log` (PASS/FAIL log). Exact source-credit ledger retained in the campaign archive.
- **Opening exploited:** newest post-seed sharpening of the SDPI Gram chain: exact finite-n product optimizer; exact index-resolved Theorem 101 propagation; level-dependent greedy margins; mixed/vanishing-margin closures; product-Gaussian cross-`A` Gram repair and `kappa` fiber identity; exact 4D one-step blocked-law Wilson defect germ.

---

## 1. Line-locked source verdict on the Cor. 102 chain

### 1.1 Reconstructed non-circular dependency DAG

The chain is acyclic and splits into three independent layers:

1. **Measure-side inputs (all `OPEN` for actual Wilson).**
   - `(H1)` coarsest block Poincare `BP(n0,varpi0)`.
   - `(M1)` all-`f` `beta_0<=1+K0/n`, `(M2)` `kappa<=K1/n` (or `n^-2`), `(M3)` fixed margin `alpha<=1+a`, `(M4)` uniformity on every intermediate non-Wilson tower law and along tuning.
   - Repaired `A'/B2` side conditions: diagonal-limit existence, nontriviality, uniform `Z`/AC regularity.
2. **Exact algebra (all `PROVED`).**
   - Block lemma `delta^2<=alpha*beta*kappa` (sharp scalar equality; strict for general blocks, e.g. `beta=2<8/3=beta_0/(1-kappa)` on the explicit `4x4` block `A=D=I2, C=diag(1/2,0), Bc=diag(1,2)`).
   - Exact general-block Gram threshold: `T-T_A/C_A-T_B/C_B>=0 iff C_A>alpha` and `C_B>=beta(C_A)`, with `beta(C_A)<=beta+delta^2/(C_A-alpha)` (scalar equality; strict gap `6/245` on a rational `4x4` block).
   - Sharp level closure `C_B*(n)=(1+K0/n)(1+rK1/(n-K1))`, `n>K1`; `n^-2` variant `C_B**(n)=(1+K0/n)(1+rK1/(n^2-K1))`; mixed/vanishing-margin extensions `C_B^mix=(1+K0/n)(1+uK1/((mn+c)(1-K1/n)))`, `C_B^van=(1+K0/n)(1+uK1/(c n^{p-1}(1-K1/n^p)))`.
   - Exact dyadic product `Gamma_inf(m)`, exact boundary/interior threshold, exact `K0` factorization `Gamma_inf(K0)=G0(K0,n0)Gamma_inf(0)`, and q-Pochhammer representation `Gamma(t)=(-x;1/2)_inf(-y/t;1/2)_inf/(y;1/2)_inf`.
   - Exact index-resolved propagation (Theorem 101): `varpi_k=min(varpi0/Gamma1, min_{1<=j<=k} 1/(C_{A,j}Gamma_{j+1}))`; for uniform `C_A=u>=2` and `varpi0=1/2`, `varpi_k=(1/Gamma1)min(1/2,C_{B,1}/u)`.
3. **Consumer propagation (`PROVED-CONDITIONAL`).**
   - `BP(n_k,varpi)` plus repaired Theorem A'/B2 gives `m_*=16varpi/(625e^2 ell)` (literal Cor. 102 with `varpi` capped by `min(varpi0,1/C_A)/Gamma`) and `m_*^imp=varpi/(16e^2 ell)=(625/256)m_*` (repaired output, not literal Cor. 102).

**Non-circularity verdict:** none of the algebra edges uses `BP`, `(H1)`, or `(M1)-(M4)`; the optimizer constants depend only on scalar bounds `(alpha,beta_0,kappa)`; scalar extremizers prove no universal improvement in that box is possible without extra measure-specific structure. Circularity would enter only if one used `BP` to prove uniformity of intermediate laws or to manufacture `(H1)`; no cited proof does. The open roots are exactly `(H1)` all-tori, `(M1)-(M4)`, and the `A'/B2` limit/regularity package.

### 1.2 Edge locks and errata (all load-bearing constants rechecked)

| Lock | Verdict | Content |
|---|---|---|
| Scalar equality vs general inequality | `PROVED` / `ERRATUM` | `beta=beta_0/(1-kappa)` and `delta^2=alpha*beta*kappa` are scalar identities; in general only `beta<=beta_0/(1-kappa)` and `delta^2<=alpha*beta*kappa`. Closure and constants unaffected (the proof used only `<=`). |
| `/4` vs `/16` optimizer thresholds | `PROVED` reconciliation | `K1*=n0(1-a)^2/[4(1+a)]` is exact for the sharp closure `C_B*`; `n0(1-a)^2/[16(1+a)]` is exact for the older lossy Lean closure `1+[K0+(2+4r)K1]/n` valid under `n>=max(4,K0+2K1)`. They belong to different closures; a claim that `/16` supersedes `/4` is `ERRATUM`. |
| Leading vs exact finite-`n` | `PROVED` / `NUMERICAL` | Leading `K1*=0.5`, `varpi=e^-phi/phi^2=0.0757393` are asymptotic, not finite-`n` certified. Exact `K1**=0.59417379456`, `varpi=0.063245731872`; earlier rigorous lower bound `0.02575` is valid but `2.456x` loose. At `K1=0.55>0.5` boundary `m=1` is still exact-product optimal. |
| `n^-2` branch | `PROVED` + certified | `C_B**` is strictly sharper than `C_B*` in the natural `(W)=>kappa=O(n^-2)` regime; first-order exponent `K_inf=K0` independent of `K1,r`. Threshold `2.0834488640` (vs lossy `0.375`); benchmark `C_B**(2)=5/3`, `C_B**(4)=17/15`, `log Gamma=0.67765802`, `Phi=0.2539024`. |
| Propagation strength | `PROVED` | Literal Cor. 102 simplified `min(varpi0,1/C_A)/Gamma` is valid but discards suffix structure. Exact Theorem 101 index-resolved formula is strictly better in the interior branch (`u>2`), equal at `u=2`. At the benchmark kink: same-`m` ratio `u_b/2=2.280776406`; vs optimized simplified exact-product optimum `0.110382132/0.063245732=1.74529`; greedy adds another `1.0565x` to `0.116625178`. |
| Quantifier of `(H1)` | `OPEN` / `ERRATUM` lock | Literal Cor. 102 asks `(H1)` on an infinite set of tori `L_k` for each fixed `k`; the quoted Cor. 166 supplies only the finite range `L_{0,k}<=exp(2^k/(17k))`. Literal instantiation therefore needs either an infinite-set `(H1)` or the Theorem 101 + repaired A' one-diagonal-torus-per-`k` packaging. All-tori `(H1)` remains `OPEN`. |
| Start level `n0<=K1` | `PROVED` lock | `C_B*` requires `n>K1`. If `n0<=K1`, finitely many early levels must be absorbed (requiring finite `C_{B,j}` or assumed split inequality) or the tower must restart at `j_start=min{j:2^j n0>K1}`, multiplying `ell` by `2^{j_start}` and weakening the gap. |
| Negative `K0` tail | `COUNTEREXAMPLE` / `ERRATUM` | If `K0<0`, the full product `prod_{j=1}^k C_{B,j}` need not bound suffix products `prod_{i=j}^k C_{B,i}`. Repair: replace `K0` by `K0^+` or take `Gamma=sup_{j<=k} prod_{i=j}^k C_{B,i}`. All nonnegative-`K0` claims stand. |
| Product-bound domain | `PROVED` lock | The closed-form `log Gamma<=2K_inf/n0+8rK1^2/(3n0^2)` tail bound requires `n0>=2K1` (or levels with `n_k>=2K1`); it is not a universal bound for interior rows with `n0<2K1`. Use the exact product there. |
| Smith constant factor | `ERRATUM` | At `ell=2`, required `varpi` to match `log(3425/3416)/ell` is `0.759456` (literal Cor. 102; impossible since `varpi<=1/2`) and `0.311073` (repaired `m_*^imp`), not `1.52`. Conclusion that literal Cor. 102 cannot reach the Smith rate survives. |
| Scope of `m_*^imp` | `PROVED-CONDITIONAL` lock | `m_*^imp` is the repaired Theorem A'/B2 constant, not a literal Cor. 102 theorem; it additionally uses diagonal-limit existence, nontriviality, and uniform AC/`Z_k` regularity. Both `m_*` and `m_*^imp` are conditional outputs. |
| `C_A^0=1` no-margin branch | `PROVED` / `COUNTEREXAMPLE` | Quantitative `alpha<=1-c/n` with `kappa<=K1/n^2` gives exact `C_B=1+K_no(n)/n`, `K_no(n)->K0+K1/c` (factor-4 improvement over old `K0+4K1/c`), attained by scalar blocks. `c>=1` is incompatible with product-Haar lower bound `alpha>=n/(n+1)+O(beta_W^2)>1-1/n`; feasible `c<1` is `OPEN` for actual Wilson. |
| Tower summability | `PROVED` | Exact criterion `sup Gamma_k<inf iff sum x_j<inf`; dyadic any `p>0`; polynomial `pq>1` worst-case sharp; critical `pq=1` exact `k^c/Gamma(1+c)`; polylog `pq>1` or (`pq=1,ps>1`). Literal Cor. 102 is dyadic side-2. |

### 1.3 Verdict

- **Cor. 102 chain:** `PROVED-CONDITIONAL` as an acyclic consumer assembly with exact constants; the sharpest uniform-margin-looking consumer in the same hypotheses at benchmark is the level-dependent greedy schedule `varpi*=0.116625178...`, not the literal Cor. 102 simplified value `0.063245732...`. The literal Cor. 102 rate cannot reach the Smith direct-chain constant for any admissible `(C_A,Gamma)`; the repaired `m_*^imp` can in principle, requiring `varpi>=0.31107`.
- **Actual Wilson:** unchanged `OPEN` for `(M1)-(M4)`, all-tori `(H1)`, and `A'/B2` side conditions. No actual-Wilson mass gap or continuum claim.
- **Checks:** `checks.py` -> `checks.log`, pure Python stdlib exact rational/Decimal, **37 PASS / 0 FAIL**, covering local block identities/extremizers, threshold brackets (`p=1,p=2`), exact-product lower bound `>0.06324` at rational `m=7/5`, `n^-2` benchmark, `K0` factor `2.384231029`, Theorem 101/Cor. 102 ratios, ceiling/Smith arithmetic, and higher-chaos/intermediate-law exact facts.

---

## 2. Top-five concrete attack register (exact credits in campaign archive)

Each attack names one decisive test and a kill/proof criterion. Credits below are public theorem/section credits; exact source-file line credits are retained in the campaign credit ledger.

### Attack 1 - Close or refute the product-Gaussian all-chaos `C=1` proof (testbed `(M1)/(M2)`)
- **Opening:** Exact cross-`A` Gram formula `K_{ij}=P(A cup B)1[agree]-P(A)P(B)` (entry `1/8` for `A={e}, A'={e,f}`) and repair theorem `R_coh<=n'^3` via the pair certificate `C_{ij}>=2K_{ij}` (higher-chaos campaign chief report §1; corrected transverse table and two-edge theorem in the higher-chaos scout report §2). The old `A`-seam orthogonality is false (`COUNTEREXAMPLE` to that proof step), but exhaustive exact search finds no violation (best `R_coh/n'^3=0.9809615` at `alpha=(4,4,4,4)`).
- **Concrete attack:** Prove the general multi-path bound using the 3-state per-edge kernel `K_e=[[1,q,q],[q,q,0],[q,0,q]]` plus cube-cut marginal counts (`n'^3` cubes per edge-sign), OR find a multi-path support with exact `R_coh>n'^3` via the exact Fraction evaluator.
- **Kill/proof criterion:** One exact-`Fraction` support with `R_coh/n'^3>1` kills the `C=1` product-Gaussian theorem (and the `K1=1/2` `n^-1` route); a general Bernstein/marginal proof closes all-chaos product-Gaussian `(M1)/(M2)` testbed (not actual Wilson). Consequence if closed: `kappa<=1/n'=1/(2n)` (`K1=1/2`, `n^-1`), or via the exact fiber identity `kappa=1-1/[beta_sdpi(1-eps_D)]` (higher-chaos bridge report §0.1) improve to `n^-2`.

### Attack 2 - Prove or refute the `n^-2` all-chaos `kappa` bound via joint cancellation (cross-leakage and `n^-2` branch)
- **Opening:** Exact all-chaos fiber identity `kappa_beta=1-1/(m1 E1)=1-1/[beta_sdpi,beta(1-eps_D,beta)]`; adjacent-pair family `kappa_adj=1/[2(n'+2)^2-1]` (`n'=4,6,8,10: 1/71,1/127,1/199,1/287`, so `n'^2 kappa_adj->1/2`); cancellation witness `beta=299/280, eps_D=1/16, product=897/896, kappa=1/897` showing separate `beta` and `eps_D` bounds lose the `O(1/n'^2)` scale (higher-chaos bridge report §0.2-0.3). Compare all-chaos coherence composition `kappa<=alpha_D W<=alpha0 K_W/(4n^2)` (`K1=alpha0 K_W/4`, `n^-2` closure report §0.3), the single-edge sector `K1=1/16` (`n^-2`), and adjacent-pair candidate `K1=1/8` in the `kappa<=K1/n^2` convention.
- **Concrete attack:** Prove `sup_beta kappa_beta=kappa_adj` for all chaos degrees and legal tori (then `K1=1/8` `n^-2`, improving `1/4` and `1/16` sector values), or find a fiber/support exceeding the adjacent pair.
- **Kill/proof criterion:** Exact rational fiber with `kappa>1/[2(n'+2)^2-1]` refutes the candidate extremizer; an all-`beta` Bernstein/Sturm certificate proves it. Actual-Wilson `(M2)` remains `OPEN`; any toy result must be labelled testbed only.

### Attack 3 - Lock the Cor. 102 quantifier and formalize the non-circular chain (full Cor. 102 DAG)
- **Opening:** Exact index-resolved Theorem 101 formula and uniform-margin kink (`varpi=0.110382132...`, ratio `u_b/2=2.280776406` at same `m`, `1.74529x` optimized simplified); greedy optimality `W* in [8.574462891,8.574478149]`, `varpi*=0.116625178...` (`1.8439x` simplified, `1.0565x` kink); quantifier lock that Cor. 166 gives only finitely many `L_k` per fixed `k` while literal Cor. 102 asks an infinite set; Schmidt ceiling certificate `8/(625e^2)<61407/23338112<log(3425/3416)`. (Sharp closure reports; exact-product, index-resolved, greedy schedule, and adversarial audit reports.)
- **Concrete attack:** (i) Prove an all-tori `(H1)` upgrade or a sharp counterexample showing finite-set Cor. 166 cannot instantiate literal Cor. 102; (ii) formalize the Theorem 101 + greedy + repaired A' DAG with explicit side-condition hypotheses in a kernel-checked rational core, keeping `(M1)-(M4)/(H1)/A'` as theorem premises; (iii) eliminate or lock the `n0<=K1`, `K0<0`, and `n0<2K1` edge cases in the theorem statement.
- **Kill/proof criterion:** A valid quantifier-matched `(H1)` theorem or an explicit model where Cor. 166's window fails while the Theorem 101 repaired packaging still gives `BP` closes the packaging; an unresolvable `A'` regularity/nontriviality obstruction must be named as the minimal missing lemma. Actual-Wilson `m_*` remains `OPEN` until the roots are supplied.

### Attack 4 - Force uniformity on intermediate non-Wilson laws (`M4`) or exhibit the failing rung (intermediate-law uniformity)
- **Opening:** Exact 4D one-step straight-path blocked-law Wilson defect germ `report=(19/3456)t^8+O(t^10)=(19/884736)beta^8+O(beta^10)>0` (rigidity/consumer report §0.4; exact rational derived from area-4/area-8 activities); exact SU(2) density rigidity with center-mixture exception and finite-order smooth non-Wilson separators (`report=0` yet `report!=0`, etc.); higher-chaos testbed maxima `(15/14,1/100,1/16,1/48,1/71)` at `m=2`; mixed/vanishing-margin closures and `c>=1` obstruction; 2D character tower `r_n^{(j)}=r_n(beta_0)^{4^j}` and LC4D surrogate `beta_W<~1.4`.
- **Concrete attack:** Compute exact `(K0,K1)` (or `kappa` directly) on the first non-Wilson blocked rung using the `report=19/884736 beta^8` defect germ and the exact `kappa=1-1/[beta(1-eps_D)]` identity; test whether intermediate laws satisfy uniform `(M1)-(M4)` with finite constants, or construct a blocked-law sequence where the required `K0` or `K1` grows with level (violating `(M4)`). Use the separate-bound cancellation witness to reject proofs that bound `beta` and `eps_D` independently.
- **Kill/proof criterion:** Exact rational rung with required `K0_j` or `K1_j` unbounded kills `(M4)` for the sharp-closure class (not actual Wilson unless realized on the Wilson tower); a uniform all-rung certificate with explicit constants supplies the first genuine intermediate-law input. No toy-to-Wilson leak allowed.

### Attack 5 - Attack the actual-Wilson roots `(M1)/(M3)` and coarse `(H1)/A'` (actual-Wilson inputs and coarse boundary)
- **Opening:** Product-Gaussian `K0=0` counterexample `beta0=E^c/E'=1.006778955...` at `n=64`, forcing `K0>=0.433853154...` even in the benign product-Gaussian class; scalar attainer shows no improvement from `(alpha,beta_0,kappa)` alone; no external 4D weak-coupling SDPI/H2 estimate found in the external watch; non-Abelian Griffiths inequalities are disproved for 4D SU(3) on periodic `M>=63` via an explicit 62-link loop (Toru Tanaka, Hexagon `2612.04204v1`, Dec 19 2026, CC BY 4.0; geometry/Lean source audit only, not SU(2), finite volume). Certified rational dual-certificate methodology exists for SU(3) plaquette bounds at `beta=6` (Yi Yu, Zenodo DOI `10.5281/zenodo.25530047`, unrefereed, fixed spacing; cite-only template, not an input).
- **Concrete attack:** (i) Extend the exact product-Gaussian/all-chaos `K0` lower bound to a genuine growth/no-growth theorem for `beta_0` (prove finite `K0` or sharpen the `0.433853` lower bound; block any `K0=0` shortcut). (ii) For `(M3)`, combine the product-Haar lower bound `alpha>=n/(n+1)+O(beta_W^2)` with feasible `c<1`; prove a uniform `alpha<=1+a` margin or find a hidden-holonomy/fibre mode breaking it. (iii) For `(H1)`/`A'`, test Cor. 166's finite window against all tori and separate the diagonal-limit existence/nontriviality/regularity premises; avoid any route relying on non-Abelian Griffiths/FKG inequalities after the SU(3) disproof.
- **Kill/proof criterion:** A Wilson-specific proof of any of `(M1)`, `(M3)`, all-tori `(H1)`, or the `A'` package changes the actual-Wilson open-problem root; an explicit Wilson or blocked-law counterexample/kill shows the sharp-closure route fails and isolates the exact missing lemma. External results above are context/red-team guards only and prove no SU(2) Wilson statement.

---

## 3. Labels

- `PROVED`: positive-block identities and `delta^2<=alpha*beta*kappa`; scalar extremizer/attainers and strict general-block counterexamples; exact general-block Gram threshold; sharp closures `C_B*`, `C_B**`, mixed/vanishing margin; exact dyadic product, threshold equations, `K0` factorization and optimizer unimodality; Theorem 101 exact propagation algebra; greedy optimality; tower summability; exact rational bracket and ceiling certificates in `checks.py`; higher-chaos cross-`A` Gram formula, two-edge theorem, all-m finite-torus stabilization, fiber identity, adjacent-pair and cancellation-witness formulas, blocked-law defect germ at leading order.
- `PROVED-CONDITIONAL`: Cor. 102 / Theorem 101 consumer propagation and gap constants on `(H1)+(M1)-(M4)+A'/B2`; repaired `m_*^imp` on the same plus diagonal-limit/nontriviality/regularity; consumer bridge rules.
- `NUMERICAL`: Decimal diagnostics matching cited certified brackets (`m*`, `varpi`, `log Gamma`, greedy `varpi`, `K1` budget table).
- `ERRATUM` / `COUNTEREXAMPLE`: general `beta` equality wording; `/16` vs `/4` route-map claim; leading optimizer as finite-`n` value; `A`-seam orthogonality; `K0=0` product-Gaussian witness; separate-bound cancellation witness; negative-`K0` tail; Smith factor-2/`0.759456`; `c>=1` incompatibility; flat-angle vs SU(2)-Haar density realization; `1/81 != 1/25` sector typo.
- `OPEN`: actual 4D SU(2) Wilson all-`f` level-uniform `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit existence/nontriviality/uniform regularity, actual-Wilson coherence/fibre margin, any continuum mass gap or Clay claim; product-Gaussian general-`L` all-m tail proof; SU(2) 2-link character block constants; full intermediate-law classification.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
