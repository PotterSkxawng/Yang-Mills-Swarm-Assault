# report (E2 Exploit-Bridge, Opening 26) - Gauge compression, physical torons and testbeds: transferable budget and consumer map

**Slot:** report · **Opening 26:** Gauge compression/physical torons and testbeds · **Role:** E2 Exploit-Bridge
**Date:** 2026-12-23 · **Workdir (all writes):** `the working archive`

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: all Opening-26 targets `OPEN`.** No proof or refutation of `(H2)`, `(BL)`, `h_Xavg`, the mass gap, or nonperturbative toron fluctuations is produced. What this slot delivers is an exact **gauge-quotient transfer budget**, three dimension-independent gauge-invariant testbed statements, an exact 3D Z2 't Hooft-flux sector table, and an explicit map of which downstream walls the transfer moves and which it does not.

2. **Transfer theorem T1 (full-space penalty budget) - `PROVED` (pure linear algebra, extends report/206/208).** Write the gauge average `Pi`, `A'=Ran Pi`, and `L^2(mu')=A' oplus A'^perp`. All H2/BL/X_avg operators commute with `Pi`; on `A'^perp` one has `Q=0`, `P=I`, `T_c=0`. Let `lambda_min^perp := inf sigma(L'|_{A'^perp})` and `lambda_perp^{gi} := inf sigma(P L' P|_{P A'})`. Then
   \[
   \lambda_\perp^{\rm full}=\min(\lambda_\perp^{gi},\lambda_{\min}^\perp),\qquad
   C_A^{\min,\rm full}=\max\!\big(C_A^{\min,gi},\,1/\lambda_{\min}^\perp\big),\qquad
   C_B^{\min,\rm full}(C_A)=C_B^{\min,gi}(C_A)\ \text{for }C_A\ge 1/\lambda_{\min}^\perp,
   \]
   and no `C_B` is feasible below that floor. The other Schur data `epsilon_parallel = inf sigma(U^*L'U)` and `ell = ||P L' U||` are identical in full space and on `A'`. Thus the full-space vs invariant discrepancy is a **single explicit additive floor `1/lambda_min^perp` in `C_A` only**, not a change to the Schur/leakage constant `C_B`.

3. **Transfer theorem T2 (product-Haar pure-sector floor) - `PROVED`.** For product Haar measure at `beta_W=0`, any compact gauge group `G`, any dimension `d>=1`, cube side `n'>=2` on a torus with `n'<M`: in the Peter-Weyl basis, `L'` is diagonal on link matrix-coefficient supports `S`, with eigenvalue `lambda_S = |union_{e in S} An(e)|/n'^d`, where `An(e)` is the set of cube anchors whose cube contains link `e`. Every nonempty `S` has `|union An(e)| >= n'^d`, and a single nontrivial link attains `n'^d` (in `A'^perp` what is excluded is only the gauge-invariant all-link/holonomy sector). Hence
   \[
   \boxed{\ \lambda_{\min}^{\perp}=1,\qquad C_A^{\min,\rm full}=1,\qquad C_A^{\min,gi}=\frac{n'}{n'+2}\ }\qquad(\beta_W=0),
   \]
   using the exact product-Haar gauge-invariant value `n'/(n'+2)` of report/H2_REP (also quoted in report), with `C_B^{\min,gi}=1`. The sharp full-space inflation factor is exactly `(n'+2)/n' = 1+2/n'` (factor `2` at `n'=2`); removing pure gauge saves exactly this factor and nothing else at `beta_W=0`.

4. **Transfer theorem T3 (gauge-quotient Schur/fibre dictionary for `alpha_D` and `kappa`) - `PROVED` abstractly; finite-`beta` values `OPEN`.** The Schur/fibre operators `A, B_c, C, D, T` of `H2_CROSS_BOUND`/report/141 commute with `Pi` and split as `X = X_gi oplus X_perp` on `A' oplus A'^perp`. Therefore
   \[
   \alpha_D:=\|D^{-1}\|=\max(\alpha_D^{gi},\alpha_D^\perp),\quad
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|=\max(\kappa^{gi},\kappa^\perp)
   \]
   (with a block absent or `C`-image zero interpreted as `0`/no contribution). The physical H2/Schur target of Opening 14/15 is the `A'` block only; `alpha_D^\perp` is gauge-variant noise. A naive full-space computation of `alpha_D` or `kappa` can be dominated or made infinite by `A'^perp` and must not be quoted as the physical fibre margin. Actual-Wilson `alpha_D^{gi}, kappa^{gi}` bounds remain `OPEN`.

5. **1D/2D exact gauge-invariant testbeds - `PROVED` (finite algebra; `TOY` geometry).**
   - **1D:** the straight-path block map preserves the holonomy `W` exactly, so on `A'` (functions of conjugacy class of `W`) `Q=I`, `P=0`, `S=0`. At `beta=0` on the 4->2 Z2 chain with canonical `d=1` normalization `L'=n'^{-1} sum_x (I-P_x)`, the exact frontiers are `gi: (C_A=0, C_B=1)` and `full: (C_A=1, C_B=1)`, and `S(1,1)` holds in both; exact `Fraction` PSD certificates confirm T1/T2. **Erratum to report's 1D toy:** its `exact_1d_compression.py` uses `(1/4) sum_x (I-P_x)` for the 1D chain (the `d=2` exponent at `n'=2` instead of `d=1`'s `1/2`), doubling all forms; its printed 1D constants `(0,2)` and `(2,2)` and "both fail `S(1,1)`" are a normalization artifact. The counterexample to full-space equivalence survives (frontiers `(0,1)` vs `(1,1)`), but its numerical values should be halved/relabelled.
   - **2D:** on the degenerate 4x2->2x1 torus at `m=1/2`, exact orbit enumeration confirms 512 fine orbits, 4 flat orbits, `W_tot=131584`, flat fraction `6561/32896=0.19944674`; the single-link trial has exact `Var/E'=1`, and the `gi C_A^{min}=1` (earlier working reports) already equals the full floor `1/lambda_min^perp <=1`, so this degenerate toy has `C_A^{min,full}=C_A^{min,gi}=1` and (by T1) **identical** `C_B` frontiers: it is blind to the full-vs-gi gap. The clean 2D product-Haar separation is the square 4x4->2x2 torus (`n'=2`): `gi C_A^{min}=1/2, C_B=1` (report, `NUMERICAL`/exact forms), while T2 gives `full C_A^{min}=1` (`PROVED`).

6. **3D exact 't Hooft-flux-sector table (Z2 gauge, 2x2x2 torus) - `PROVED` exact integer polynomials.** Gauge-fixing 7 tree links leaves 17 free bits = 131072 orbits; the 8 flux classes `w in Z2^3` give exact sector polynomials `Z_w(m)=sum_orbits prod_p (1+m eta^w_p sigma_p)` (full coefficients in `flux_polys.txt`). They depend only on the Hamming weight `|w|`, are palindromic (`m^k <-> m^{24-k}`), equal `2^17` at `m=0`, and split first at order `m^4`: `[m^4]\,(Z_w-Z_0)=-4|w| 2^17`. At `m=1/2`: `Z_{|w|=0}=36737377/128`, `Z_1=22593825/128`, `Z_2=15667425/128`, `Z_3=11763873/128`; ratios to vacuum `0.6150, 0.4265, 0.3202`. This is the discrete flux-sector analogue of Misumi's twisted-sector selection: a twisted sector is a different frustrated Gibbs measure, not a subspace of the periodic one.

7. **What moves downstream:** T1/T2 fix the exact constant budget between full-space and invariant H2 and propagate the corner-covariance erratum (`B_c^*C_c(K_*)B_c=(2/(8+m^2))I_3 <= (1/4)I_3`, not `>=`, at `m^2>0`) to consumers; T3 tells Openings 14/15/16 to state `alpha_D, kappa, (W)` on `A'`; the 3D flux table and twisted-measure lemma move Opening 5's flux/twist budget to `sup_w` over cocycle classes. **No breakthrough claim is made; actual Wilson Openings 13-16, 5, 17, 32 and the Clay problem remain `OPEN`.**

---

## 1. Gauge-quotient transfer theorems

### 1.1 Setting and inherited exact reduction

Fine torus `Lambda_M`, coarse `Lambda_L` (`M=2L`, `b=2`), straight-path block map `c_{y,mu}(U)=U_{2y,mu}U_{2y+e_mu,mu}`, cube form `E'_{n'}(f)=n'^{-4} sum_{x in Lambda_M} mu'|f-P'_x f|^2`, `L'=n'^{-4} sum_x(I-P'_x)`, `Q=U U^*`, `P=I-Q`, `T_c=U L_c U^*`, `U F=F o c`. Let `mu'` be any `G^{V'}`-gauge-invariant probability measure (in particular Wilson at any finite `beta_W`), `A'=L^2(mu')^{G^{V'}}`, `A'^perp` its orthogonal complement, `Pi` the gauge average. `L_c` is `n^{-4} sum_{y in Lambda_L}(I-P_y^c)`.

**Lemma 1.1 (reduction) - `PROVED` (report Thm 2.1(1); report/201/203/206; reproved in report/208).** `P'_x, L', Q, T_c, M_x=U^*P'_xU, P_T, D_x=M_x-P_T, S=sum D_x, A=sum(I-P_T)` commute with the appropriate gauge average, so `A'` and `A'^perp` are reducing and the v7 Def. 99 H2 inequality on mean-zero `A'` is exactly its compression. **Missing correction (`COUNTEREXAMPLE`, report/203/208):** compression on `A'` is *not* equivalent to the same inequality on all of `L^2(mu')`, and the full-space Pareto frontier differs.

### 1.2 Theorem T1 - exact full-space penalty budget

**Theorem 1.2 (`PROVED`).** With `lambda_min^perp := inf sigma(L'|_{A'^perp}) > 0` (positive for every finite `beta_W` and every finite torus since `ker L'={constants}` on `A'` and `L'` is block-diagonal; `lambda_min^perp>0` on the finite-dimensional complement),
1. `lambda_perp^{full} := inf sigma(P L' P|_{P L^2_0}) = min(lambda_perp^{gi}, lambda_min^perp)`.
2. `S^{full}(n',n;C_A,C_B)  <=>  S^{gi}(n',n;C_A,C_B)  and  C_A >= 1/lambda_min^perp.`
3. `C_A^{min,full}=max(C_A^{min,gi}, 1/lambda_min^perp)` and for every `C_A >= 1/lambda_min^perp`, `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)`; for `C_A < 1/lambda_min^perp` no `C_B` works.
4. Schur data `epsilon_parallel = inf sigma(U^*L'U)` and `ell=||P L'U||` are unchanged between full space and `A'`.

*Proof.* Operators commute with `Pi`, so `L'=L'_{gi} oplus L'_perp`, `Q=Q_{gi} oplus 0`, `P=P_{gi} oplus I`, `T_c=T_{c,gi} oplus 0`. On `A'^perp` the inequality `L' >= C_A^{-1}P + C_B^{-1}T_c` is `L'_{perp} >= C_A^{-1}I`, equivalent to `C_A >= 1/lambda_min^perp`; it has no `C_B` term. On `A'` it is the compressed inequality. `U` has image in `A'`, so `P_full L' U = P_{gi} L' U`, and `U^*L'U` is the same on `A'`. If `C_A >= 1/lambda_min^perp`, the `C_A^{min}` claim follows from the Schur formula `C_A^{min}=1/lambda_perp` (H2_SCHUR_ATTACK Thm 1.2) and `C_B^{min}` depends only on `(L'_{gi}, U, L_c)` through the Schur complement. QED.

**Consequence for consumers.** Any existing estimate proved on all of `L^2(mu')` implies the gauge-invariant `S(C_A,C_B)` with the same constants (one-sided). The converse costs exactly `C_A >= 1/lambda_min^perp` and nothing in `C_B`. Published full-space `C_A` constants therefore overestimate the physical minimum by at most the exact floor `1/lambda_min^perp`; the physical target is the `A'` compression.

### 1.3 Theorem T2 - product-Haar pure-sector spectral floor (`beta_W=0`)

**Theorem 1.3 (`PROVED` for the spectral statement; `C_A^{min,gi}=n'/(n'+2)` quotes the exact `PROVED` report/H2_REP theorem).** Let `mu'=Tensor_e Haar_G` on a fine torus with `M>n'` (every cube is proper) and `G` compact (or finite) with Peter-Weyl decomposition `L^2(G)=oplus_rho V_rho^* otimes V_rho`. Consider the orthonormal product basis `prod_e D^{rho_e}_{m_e n_e}(g_e)`.
1. For a support set `S={e: rho_e != trivial}`, `P'_x f = 0` if `V'_x` contains at least one link of `S` (the Haar integral of a nontrivial matrix coefficient over that link is zero), and `P'_x f = f` otherwise. Hence
   \[
   L' f = \lambda_S f,\qquad \lambda_S=\frac{|\bigcup_{e\in S}\mathrm{An}(e)|}{n'^d},
   \]
   where `An(e)={anchors x: e in V'_x}` has `|An(e)|=n'^d`.
2. If `S != emptyset`, `|union_e An(e)| >= |An(e_0)| = n'^d`, so `lambda_S >= 1`; a single nontrivial link has `lambda=1`. A single-link matrix coefficient is not gauge invariant (the nontrivial representation transforms by left/right multiplication at its endpoints; only `S=emptyset` constants and the gauge-invariant all-link holonomy sector are fixed by `G^V`). Therefore `lambda_min^perp=1`.
3. By T1, `C_A^{min,full}=max(C_A^{min,gi},1)`. The exact product-Haar value is `C_A^{min,gi}=n/(n+1)=n'/(n'+2) <= 1` with `C_B^{min,gi}=1` (H2_REP; report), hence `C_A^{min,full}=1` and the ratio is exactly `(n'+2)/n'=1+2/n'`.

*Checks (`checks_bridge.py` S1):* exact 16-state 1D Z2 full matrices: `Lf` commutes with `Pi`; `gi h` has `Q_h=1`, `E'_h=2`, `E^c_h=2`; full single-link `Q=0`, `E'=1`, `Var=1`; exact rational LDL certificates `Lf>=Q`, `Lf>=Tc`, `Lf-P-Tc>=0` on full mean-zero. The canonical 1D frontiers are `(0,1)` vs `(1,1)`, confirming T1 with `lambda_min^perp=1`.

*Scope caveat (`OPEN`).* At `beta_W>0` the Wilson density is not product, `L'` is not diagonal in product characters, and no uniform-in-`(L,n')` lower bound on `lambda_min^perp` is proved. `1/lambda_min^perp` is an explicit finite-`beta` object whose actual-Wilson bound is `OPEN`. It is not an obstruction to `(H2)` by itself; it is a gauge-variant pure-sector floor that any full-space phrasing must pay.

### 1.4 Theorem T3 - gauge-quotient Schur / fibre dictionary

**Theorem 1.4 (`PROVED` abstract algebra).** In the Schur decomposition of `H2_SCHUR_ATTACK`/`H2_CROSS_BOUND`, all operators `A, B_c, C, D, T` commute with the gauge average `Pi` (they are built from `P, U, L', P_T, L_c`), so `X=X_{gi} oplus X_perp` with `X_{gi}=Pi X Pi`, `X_perp=(I-Pi)X(I-Pi)`. Consequently for `D>0` the norm identity
\[
\|D^{-1}\|=\max(\|D_{gi}^{-1}\|,\|D_\perp^{-1}\|),\qquad
\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|=\max(\kappa_{gi},\kappa_\perp)
\]
holds (empty/zero blocks omitted), and `alpha_D^\perp` (respectively `kappa_\perp`) can be dominated by gauge-variant modes. **Downstream instruction:** state R2 target `alpha_D <= alpha_0` and weighted/coherence targets `kappa <= K/n`, `(W)` on the gauge-invariant block `A'`; do not use a full-space `alpha_D` or `kappa` as the physical constant. For product Haar `D_perp` may vanish on single-link matrix coefficients (a zero mode of the fibre operator on `A'^perp`), making the naive full-space `alpha_D=infinity` while the physical block is finite (`PROVED` possibility; actual value at finite `beta_W` `OPEN`).

---

## 2. Gauge-invariant 1D/2D/3D testbeds

### 2.1 1D gauge theory: holonomy is `c`-measurable

**Theorem 2.1 (`PROVED`, any compact `G`, product Haar).** On a 1D periodic lattice with `E=M` links and `M=2L` even, gauge orbits are classified by the conjugacy class of the holonomy `W=U_0U_1...U_{M-1}`. The `b=2` straight-path coarse holonomy is `W_c=prod_{y=0}^{L-1}(U_{2y}U_{2y+1})=W` exactly (ordered product, links appear once). Hence every gauge-invariant `f` on the fine torus is a function of `W`, hence of `W_c=W`, hence `f in Ran U`, so `Q=I` on `A'`, `P|_{A'}=0`, `S=0`, `H_2` has no fibre term, and `(BL)`/`(X_avg)` hold trivially on `A'`. For product Haar (and any `L>n`) `P'_x f=0` on nonconstant holonomy characters for every cube (inside product averaged to zero), giving `E'_{n'}(f)=n'^{-1} M Var(f)` and `E^c_n(f)=n^{-1} L Var(f)`, equal since `M/n'=2L/(2n)=L/n`; thus `C_B=1`. The full-space floor is `C_A=1/lambda_min^perp=1` by T2. **Lower-dimensional moral:** in 1D the gauge-invariant quotient trivializes `(H2)` and `(BL)` completely; nontrivial H2 loss first requires `d>=2`. 3D/2D/4D product-Haar testbeds share the same `lambda_min^perp=1` and `C_A^{min,gi}=n'/(n'+2)`, so all dimensions differ only in finite-`beta` dynamics, not in the product-Haar compression budget.

**Canonical 1D Z2 4->2 exact values (`checks_bridge.py` S1; `PROVED`):**

| space | `C_A^min` | `C_B^min` | `S(1,1)` | witness |
|---|---:|---:|---|---|
| gauge-invariant `A'` (canonical `L'=1/2 sum_x(I-P_x)`) | `0` (P=0) | `1` | holds | holonomy `h=(-1)^{sum U}`: `Q h=h`, `E'=2`, `E^c=2` |
| full `L^2` mean-zero | `1` | `1` | holds | single link `f0=(-1)^{U_0}`: `Qf0=0`, `E'=1`, `Var=1`; `Lf>=Q,Tc` exact PSD |
| report printed (uses `L'=1/4 sum`) | `0` / `2` | `2` / `2` | printed false/true by halves | factor-2 convention mismatch (`1/4` is `n'^{-2}`, not `n'^{-1}`) |

### 2.2 2D Z2 gauge torus (exact finite enumeration)

- **4x2->2x1 (`n'=2,n=1`, sub-legal `TOY`; 512 fine orbits, 8 coarse orbits, fibre size 64).** At `m=tanh beta=1/2`: weights `W_a=prod_p(2+sigma_p)`, `W_tot=131584`, 4 flat orbits, `W_flat=26244`, fraction `6561/32896=0.19944674` (`PROVED`, checks S4; matches report table `m=0:1/128`, `m=4/5:43046721/58388608`). Single-link mode: exact `Var(f0)/E'(f0)=1` (`full_floor_2d.py`; rational exact, printed 1.0), so `lambda_min^perp<=1` and `C_A^{min,full}>=1`. Since the degenerate y-direction already gives `C_A^{min,gi}=1.0000000` (earlier working reports), T1 yields `C_A^{min,full}=1` and equal `C_B` frontiers; this toy cannot separate full vs gauge-invariant frontiers. Its finite-`beta` H2 data of earlier working reports (`C_B^sep=1.1245136`, `min eig S(1,1)=-0.222899`, `C_B^min(C_A=1)=1.12080`, `PROVED` one-sided rational witnesses + `NUMERICAL`) are for the gauge-invariant forms and remain the reference finite-`m` numbers; no new full-space frontier is claimed here beyond `C_A^{min,full}=1`.
- **4x4->2x2 (`n'=2,n=1`, still below v7 legal `L>=2n+4=8`, `TOY`).** report exact-orbit/float-Lanczos (`NUMERICAL`): `m=0: gi C_A^min=0.5, C_B^sep=1, S(1,1)` holds with slack; `m=0.2: 0.500581/1.011751`, `m=0.5: 0.524384/1.114911`, `m=0.8: 0.607978/1.744327`. At `m=0`, T2 (`PROVED`) gives `full C_A^min=1`, so this square torus is the clean finite Z2 witness that the full-space floor strictly exceeds the gauge-invariant constant (`1` vs `0.5`, factor 2). At `m>0` the exact `lambda_min^perp` and full-space frontier are `OPEN` (the 131072-orbit full-space eigproblem was not run here).
- **Flat toron sectors** retain equal weight per holonomy sector in 2D Z2 because Wilson weight depends only on plaquettes; exact flat orbit counts/fractions are in the table above. On the exact flat law `Q=I` and `E'=E^c=0`; torons are retained by gauge projection, and the finite-`beta` Pareto loss comes from non-flat fibre sectors, not from the 4 flat orbits (report/208).

### 2.3 3D Z2 gauge 2x2x2: exact 't Hooft flux-sector polynomials

**Construction (`PROVED`, checks S3).** Torus `Lambda=(Z/2)^3`: `V=8` sites, `E=24` links, 24 plaquettes (3 orientations x 8 sites). Gauge-fixing a BFS spanning tree of 7 links leaves 17 free bits = 131072 gauge orbits. A `Z2` 't Hooft flux class `w in H^2(T^3,Z2)=Z2^3` is represented on the primal lattice by a closed plaquette sign cocycle `eta^w` (product around every cube `+1`); a nontrivial winding-`z` representative flips the two `xy`-plaquettes at a fixed dual `(x,y)` column (`z=0,1`), minimal support 2 plaquettes; winding `x,y` analogous. All 8 representatives verified closed; flux through a coordinate slice is `(-1)^{w_i}`; alternate positions give identical polynomials (cohomology invariance checked for winding-z).

**Exact sector partition polynomials** `Z_w(m)=sum_{orbits} prod_p (1 + m eta^w_p sigma_p)` (`m=tanh beta`; common `cosh` factors omitted; coefficients for all powers in `flux_polys.txt`):

| `|w|` (`w` Hamming weight) | `[m^0, m^4, m^6, m^8, m^{10}, m^{12}]` | `Z_w(1/2)` | `Z_w(1/2)/Z_0(1/2)` |
|---:|---|---:|---:|
| 0 (`000`) | `131072, 786432, 1048576, 14548992, 15728640, 69730304` | `36737377/128 = 287010.757812` | `1` |
| 1 (`100=010=001`) | `131072, 262144, 1048576, 4063232, -1048576, -8912896` | `22593825/128 = 176514.257812` | `0.61502` |
| 2 (`110=101=011`) | `131072, -262144, 1048576, -2228224, -1048576, 4718592` | `15667425/128 = 122401.757812` | `0.42647` |
| 3 (`111`) | `131072, -786432, 1048576, -4325376, 15728640, -23592960` | `11763873/128 = 91905.257812` | `0.32020` |

All polynomials have only even powers, are palindromic (`c_k=c_{24-k}`; self-dual), satisfy `Z_w(0)=2^{17}`, share `[m^6]=1048576`, and satisfy
\[
[m^4]\,(Z_w-Z_0)=-4|w|\cdot 2^{17},\qquad
[m^0]=[m^{24}]=2^{17}.
\]
The first splitting order `m^4` equals the minimal area (`4` plaquettes) of a nontrivial closed 2-cycle on the 2x2x2 torus (a coordinate slice), as expected from high-temperature expansion: `Z_eta-Z_0` weighs closed 2-cycles by `(-1)^{intersection(eta,A)}`. The exact polynomials coincide within each Hamming-weight class and differ across classes (`PROVED` exact integer arithmetic). **This is a Z2 abelian discrete flux-sector benchmark, not SU(2) Wilson**; no H2 constants are computed in 3D (`OPEN`).

---

## 3. Toron and flux-sector bridge (Opening 5 / Opening 17 / Misumi comparator)

1. **Flat physical torons (`PROVED` finite algebra + quoted SU(2) identity).** Constant commuting SU(2) links `U_{x,mu}=exp(i theta_mu tau_3)` have trivial plaquettes (zero action), nontrivial Polyakov traces `2cos(2L theta_mu)`, and the `b=2` straight-path block map sends `A_mu -> 2A_mu`, preserving the length-`2L` winding holonomy. Gauge projection retains torons; on the exact flat law `Q=I` on `A'` and `S(n',n;1,1)` holds (v7 Prop. 132(iii); report; report/201/207). Flat sectors are physical but benign; **fluctuations around torons and their uniform control remain `OPEN`** (mass-gap route/principal-box problem; the earlier working reports cell correction `sqrt(3)pi=5.441398` and `Omega_1l=2.066494...` are not affected here).

2. **Twisted / flux-sector measure lemma (`PROVED`).** For a finite lattice on a torus, choose a closed plaquette sign cocycle `eta` with cohomology class `w in H^2(T^d,Z2)` (possibly combined with a center twist for SU(2)). The sector Gibbs measure weights plaquettes by `exp(beta sum_p eta_p ReTr U_p)` (or the corresponding Z2 weight `prod_p(1+m eta_p sigma_p)`); `w=0` is the periodic vacuum sector. Different classes are **different measures**, not orthogonal subspaces of a single measure, and `Z_w` is cohomology-invariant. Any estimate uniform over sectors must be proved for every class, and the sharp sector-uniform constant is
   \[
   C_{\bullet}^{\min,\rm uniform}=\max_{w\in H^2} C_{\bullet}^{\min}(\mu_{\eta^w})
   \]
   (`PROVED` tautology from definitions; sector values `OPEN` for actual SU(2)). The 3D Z2 table exhibits the exact mechanism and shows trivial-sector data do not determine twisted sectors (`Z_1/Z_0=0.615` already at `m=1/2`). At `m=0` all sectors coincide (`2^{17}`), so splitting is a finite-coupling effect starting at `m^4` on 2x2x2.

3. **Misumi comparison (`QUOTE` report, not re-audited).** Misumi arXiv:2612.00849 studies SU(2) Wilson on `R^2 x T^2` with unit 't Hooft flux, fixed compact `N`, weak `g_0->0`: vacuum, clustering, area-law upper bound, gap `-> omega_0`, glueball bound state. The `T^2` twist selects a sector analogous to the frustrated cocycle above, but there the flux is fixed and `g_0->0` is weak coupling; it is not a 4D `R^4` result and does not supply any H2 constant. For us it sharpens the quantifier: a twisted-sector proof on `R^2 x T^2` cannot be quoted as a 4D flux-sector-uniform `(H2)` input.

4. **Francescato / 3D transfer-gap comparison (`QUOTE` report, not re-audited).** Francescato Hexagon `2612.00919v3`/`2612.03348v2` gives computer-certificate-assisted 3D SU(2) Wilson transfer gap, dyadic unique periodic limit and area law for `0<beta<=1.80`, conditional on arithmetic/implementation certificate hypotheses; unrefereed; not 4D. It is a comparator for the 3D finite-volume transfer/purity framework, not an input to gauge-invariant H2 or physical toron control. Our exact 3D Z2 flux table and product-Haar T2 are elementary benchmarks for the same quotient/sector bookkeeping.

---

## 4. Downstream consumer map (what this slot moves)

| Downstream target / opening | What moves | Exact budget / caveat | Status moved |
|---|---|---|---|
| **Opening 14 R2** `alpha_D=||D^{-1}||<=a_0`, `lambda_min(D_block)>=lambda_0` | T3: `alpha_D^{full}=max(alpha_D^{gi},alpha_D^\perp)`; only `alpha_D^{gi}` is physical; pure-gauge modes cannot supply or hide it | `D_perp` may vanish on `A'^perp` at `beta=0` (naive full `alpha_D=∞`), physical block finite; actual finite-`beta` bound `OPEN` | state target on `A'`; removes gauge-variant noise |
| **Opening 15** weighted `(W)` / compressed Schur `kappa` | T1+T3: Schur data `epsilon_parallel, ell` unchanged; `kappa=max(kappa_gi,kappa_perp)`; full-space `C_A` floor `1/lambda_min^perp` is the only extra cost; at `beta=0` exact inflation `(n'+2)/n'`; `(W)` must be on `A'` | actual Wilson `kappa_gi<=K/n` and `alpha_D^{gi}` `OPEN`; no exponent threshold moves | exact constant budget; consumer wording frozen |
| **Opening 13/19/16** `(H2)` frontier and `(BL)/(X_avg)` | T1 exact frontier formula; `(BL)` and `(X_avg)` compressions unchanged by gauge; product-Haar exact `C_A^{min,gi}=n'/(n'+2)`, full `=1`, `C_B=1`; corner covariance erratum `co-closed eigenvalue 2/(8+m^2)<=1/4` (report/our S2) | `||S||` and `h_Xavg` equality full vs `A^c` remains `OPEN` except in tested toys; actual Wilson `OPEN` | closes constant accounting; no bound on Wilson |
| **Opening 5** flux/twist sectors (Misumi) | twisted-sector measure lemma; `sup_w` quantifier; exact 3D Z2 2x2x2 sector polynomials with first splitting `m^4`, `Z_w(1/2)` table, `Z_w` self-dual | SU(2) flux-sector H2 constants `OPEN`; 3D Z2 table `TOY`/benchmark | moves flux budget from single-sector to sector-uniform |
| **Opening 17** hidden-holonomy pinning | flat toron/holonomy observables are `c`-measurable (`Q=1`), so exact flat law has no fibre/H2 obstruction; finite-`beta` fibre around torons is the obstruction; report flat fractions quoted | pinning / fluctuations `OPEN`; no Wilson conclusion | isolates target: non-flat fibre, not flat holonomy |
| **Opening 3 / 23 / 24** testbeds | exact 1D holonomy theorem; canonical 1D normalizations; 2D Z2 exact fractions/single-link ratio; 3D flux polynomials; product-Haar T2 in all `d` | all finite toys, never 4D Wilson | reusable exact checks / erratum |

**Errata propagated (ready for integrator):**
- report `exact_1d_compression.py`: 1D form uses `1/4 sum_x(I-P_x)` instead of canonical `1/n'^1 sum = 1/2 sum`; halve forms: gi `C_B^min=1` (not 2), full `C_A^min=1` (not 2), and `S(1,1)` holds in both canonical 1D spaces (not "both fail"). The qualitative counterexample to full-space frontier equality survives (`(0,1)` vs `(1,1)`).
- earlier working reports corner inequality `B_c^* C_c(K_*) B_c >= (1/4) I_3` is false for `m^2>0`; exact `=(2/(8+m^2)) I_3 <= (1/4) I_3` (`m^2=0,1,10 -> 1/4,2/9,1/9`; report confirmed by our S2). Null vector `(1/2,...,1/2)` is coarse longitudinal pure gauge.
- Opening 26 is distinct from report Opening 23: report..208 settled the compression reduction; this slot only adds the exact full-space penalty budget T1, product-Haar floor T2, Schur/fibre dictionary T3, canonical 1D correction, and 3D flux-sector exact benchmark.

---

## 5. Reproducible files and check summary

All in `the working archive`, pure Python 3 stdlib, deterministic:

- `checks_bridge.py` -> `checks_bridge.log`: **42 PASS / 0 FAIL** (grep `[PASS]` count 42). Sections: **S1** exact 16-state 1D Z2 canonical compression/PSD (11 checks); **S2** exact rational corner covariance `P0^2=P0`, `tr=3`, `P0 1=0`, eigenvalues `1/4,2/9,1/9` (3 checks); **S4** 2D Z2 4x2 exact 512-orbit weights and flat fraction `6561/32896` (3 checks); **S3** 3D Z2 2x2x2 flux-sector cocycle closure, orbit counts, exact polynomial symmetry/position independence and first-splitting checks (25 checks). `flux_polys.txt` gives full degree-24 integer polynomials for the four Hamming-weight classes.
- `full_floor_2d.py` -> `full_floor_2d.log`: exact `Fraction` evaluation of 2D Z2 4x2 at `m=1/2` single-link trial: `W_tot=16842752`, `mean f0=0`, `Var=1`, `E'(f0)=1`, `Var/E'=1.0`, `lambda_min^perp<=1`.
- `REPORT.md`: this report.

**Reproduce:** `cd the working archive && python3 checks_bridge.py > checks_bridge.log && python3 full_floor_2d.py > full_floor_2d.log`.

---

## 6. Explicit OPEN / blockers

1. **Actual 4D SU(2) Wilson:** `(H2)` on `A'`, uniform `alpha_D^{gi}`, `kappa^{gi} <= K/n`, weighted `(W)`, `(BL)`, `(X_avg)`, `(H1)`, mass gap all `OPEN`. T1-T3 are exact algebra/budgets; none bounds an actual-Wilson quantity.
2. **`lambda_min^perp` at finite `beta_W>0`:** positive on each finite torus, but no uniform-in-`(L,n')` lower bound proved; the exact finite-`beta` full-space vs invariant Pareto gap on the square 4x4 2D Z2 torus (`131072` orbits) is `OPEN` (not computed here).
3. **Uniform flux-sector H2 constants:** `sup_w C^{min}(mu_{eta^w})` is `OPEN` for SU(2) and even uncomputed for 3D Z2; the 3D table computes `Z_w` only, not H2 operators.
4. **Toron fluctuations:** control of near-flat physical modes and nonperturbative toron effective potential is the separate mass-gap route/principal-box problem; flat-law `Q=I` does not imply uniform H2.
5. **3D finite-`beta` H2 testbed:** nontrivial 3D Z2 4x4x2/4x2x2 or SU(2) 3D transfer-gap constants not computed; Francescato comparator is conditional/unrefereed and not re-audited.
6. **External inputs:** report survey credits apply (Shoal issues #8/#11; an external public claim Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpoge-Sussman cite-only no licence; rStation papers cite-only; Francescato Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0; Misumi arXiv:2612.00849; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Yi Yu Zenodo 25530047 cite-only; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0; bharathsrivats Apache-2.0; Cohen; and all other sources listed in `the working archive` §7). No external work is claimed as a 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
