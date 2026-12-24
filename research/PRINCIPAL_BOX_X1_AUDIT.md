# earlier report (X1 Red-Team) - Adversarial audit of `(ALIM-mod-C)+(SCH_p)` and actual-Wilson `(CTL)_s`

## Integrator card

- **Exact claims / labels:**
  1. **C02-L4 conditional lead SURVIVES with explicit repairs (`PROVED-CONDITIONAL`, abstract/conditional; actual Wilson `OPEN`).** On a floor-compatible fixed coarse torus (`N_0 s in Z`, `N_K=L^K N_0`, `L>=2`), `(ALIM-mod-C)+(SCH_p)` implies sectorwise all-`t` trace convergence `L_{e,N_0}(t;A_K) -> L_{e,infty}(t)<infty` for every `e` and `t>0`, i.e. `(CTL)_s` along the block ray `{N_K}`. The proof survives after replacing the invalid earlier report step-(iv) tail inference by Lemma S.
  2. **Step-(iv) inequality as printed in earlier report is false (`COUNTEREXAMPLE`, exact rational).** From `sup_K sum_j r_{K,j}^p <= C_p` alone one cannot infer `sum_{j>J} r_{K,j}^p -> 0` uniformly in `K`: `r_{K,j}=1/K` for `j<=K`, `p=1`, has total `1` but tail `(K-2)/K -> 1`. Repair: monotonicity + `0<=r<=1` gives Lemma S `sum_{j>J} r_{K,j}^t <= C_p (C_p/J)^{(t-p)/p}` for `t>p>0`.
  3. **earlier report step-(v) parenthetical "strictly positive kernel => injective" is false (`COUNTEREXAMPLE`, exact rational).** `J_n/n` is strictly positive, rank one, eigenvalue `0` with multiplicity `n-1`; the analytic kernel `1+(1/2)cos(x-y) >= 1/2` has rank at most 3. Injectivity of the limit operator is an independent hypothesis for `(P)`.
  4. **`(ALIM-mod-C)` alone does not imply `(SCH_p)`; a precise extra hypothesis `(ANL)` is needed (`ERRATUM` + `PROVED` analytic-kernel lemma).** Real-domain uniform action convergence modulo constants gives Hilbert-Schmidt convergence only. Uniform holomorphic extension of the shifted actions/kernels to a **fixed** complex tube with a uniform bound `(ANL)` implies uniform Schatten-`p` bounds for all `p>0` with stretched-exponential singular-value tails. Without `(ANL)`, the 2D U(1) analytic-action family has uniform `C^2` convergence and `(P)` but fails `(SCH_p)` for every `p<1/4` (exact threshold `t_U=1/4`).
  5. **Quantifier / floor audit (`ERRATUM`):** earlier report Theorem C implicitly requires `N_0 s in Z` for exact all-`K` fixed-torus blocking (`T_{L^K N_0}=L^K T_{N_0}` iff `N_0 s in Z`); otherwise floor drift breaks the fixed coarse torus (witness `s=7/10, L=3, N_0=2`: `T_6=4 != 3T_2=3`). Even on compatible rays, ray convergence for every geometric ray does not imply full-sequence `(CTL)_s` (prime-indicator obstruction); full-sequence C02-L1 needs an additional uniformity/time-set theorem (`(U)+(I)`, dense-time+`(U)`, or Theorem AP). For irrational `s` no positive floor-compatible `N_0` exists.
  6. **Audit of earlier report (C02-L4 lead report).** Its main abstract results (exact identity `||R_{K,e}||_p^p=delta_{e,0}+L_{e,N_K}(p/N_0)`, equivalence `(SCH_p) <=> (U)_ray`, analytic-kernel bound given `(ANL)`, failure from `(ALIM-mod-C)` alone, and OPEN verdict for actual Wilson) **survive** with two repairs: (a) its report text/Theorem 3 proof quotes three reversed rational inequalities (`(6/5)^4>2`, `(11/10)^8>2`, `(26/25)^20>2`) and false constants (`2^{1/4}-1>1/5`, `2^{1/8}-1>1/10`, `2^{1/20}-1>1/25`); its own `checks.py` already uses the correct witnesses `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2`, so the qualitative threshold `t_U=c` survives with corrected constants `1/3, 1/6, 1/15`; (b) its kernel/operator normalization omits the additive constant `c_K` in the holomorphic kernel bound and inserts a spurious `e^{|c_K|}` in the Theorem 4 kernel-difference estimate; work with shifted actions `A_K-c_K` or normalized kernels to repair.
  7. **Inherited earlier report sharpness clarifier (`ERRATUM`):** in `R_K=P_n+K^{-2}(I-P_n)`, `n=K^3+1`, the HS distance `||R_K-P_n||_HS^2=1/K -> 0` is to the `K`-dependent projection `P_n`, not to a fixed operator `P`; `||P_n-P_1||_HS^2=2-2/n -> 2` and `Tr(P_n P)->0` for fixed positive rank-one `P` with summable `v`. Lemma S's true sharpness (pointwise eigenvalue convergence + uniform Schatten-`p` for `p>=3/2` yet `Tr_exc R_K=K`) is unaffected.
  8. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No actual-Wilson proof or counterexample of principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, or mass gap is produced. C02-L1 remains `OPEN`; C02-L4's actual-Wilson hypotheses `(ALIM-mod-C)`, `(SCH_p)`/`(U)_ray`, `(ANL)`, and injectivity are all `OPEN`.
- **Scope:** abstract positive spectral/trace-class analysis, exact rational/finite checks, and cited/independently rechecked 2D U(1) gauge counterexample. No toy, finite-group, reduced-model, or conditional result is presented as an actual 4D Wilson theorem.
- **Constants verified:** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1` bracketed in `(1.2207776338377107e-4, 1.2207776338377108e-4)`; `a*=log(1/delta)` in `(9.010852309639436, 9.010852313364802)` (contains `9.010852311502157`); `log2/c in (5678,5679)` (`~5678.262`), `log2>c`; pinning margins `(32/63)^8/64=6.9230179e-5<c` and `(32/63)^{15/2}/64=9.7138355e-5<c`; `2/137>c`; `3416/3425<1`; equality `X_cont=c` is undecided by one-sided perturbations `theta=delta e^{±1/N}`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, no file reads; **42 PASS / 0 FAIL**).
- **One-line public summary:** Adversarial audit confirms the conditional `(ALIM-mod-C)+(SCH_p)` route on a compatible coarse block ray after repairing its Schatten-tail step, isolates the required uniform analytic-tube hypothesis and the failure of strict-positivity injectivity, records floor/ray and normalization errata, and keeps actual 4D Wilson `(CTL)_s`/`(P)` open.
- **Opening exploited:** earlier report §5 `(ALIM-mod-C)`/Theorem C; earlier report Lemma 2.1/Cor. 2.2 + 2D gauge UV-tail counterexamples; earlier report Lemma S + sharp matrix family; earlier report Theorem 1/R1-R5; earlier report prime all-ray obstruction; earlier report/048 quantifier/consumer theorems; earlier report landed C02-L4 report; report C02 ledger/lane board.
- **Ledger item moved:** C02-L4: all proof steps of the conditional lead are adjudicated and repaired; the analytic-kernel implication is made precise with `(ANL)`, and the actual-Wilson hypotheses remain `OPEN` (not closed). C02-L1: ray-only `(ALIM-mod-C)+(SCH_p)` cannot close full-sequence `(CTL)_s` over all `s/e/t` without a separate cross-ray/floor theorem; actual-Wilson target remains `OPEN`; route obstructions are exact. Cross-note to C02-L5 (`N_0 s in Z`) and C02-L8 constants (unchanged; also flags the ledger row that listed earlier report next to C02-L8 versus the mission/LANES assignment L4+L1).

---

## 1. Setting and exact statements

Fix `s>0`, `N_0>=1`, `L>=2`, `N_K=L^K N_0`, and `T_N=floor(N s)`, `s_N=T_N/N -> s`. On the principal spatial torus of side `2T_N` with lattice spacing `1/N`, let `R_{N,s}=T_{N,s}/||T||` be the normalized positive trace-class Wilson transfer operator, `H_{N,s}=-N log R_{N,s}`, with centre sectors `e in Z_2^3`, ordered excited levels `E_{e,j}^{(N,s)}` (`j>=j_e`, `j_0=1`, `j_e=0` for `e!=0`), and
`L_{e,N}^{(s)}(t)=sum_{j>=j_e} e^{-t E_{e,j}^{(N,s)}}` (`t>0`).

- `(CTL)_s`: for every `e` and every `t>0`, `L_{e,N}^{(s)}(t)` converges in `[0,infty)`.
- `(P)`: ordered finite spectral convergence `E_{e,j}^{(N,s)} -> E_{e,j}^{(infty,s)}<infty` for every `e,j` (under `(CTL)_s`, equivalent to infinitely many limit atoms in every sector, earlier report Theorem 1).
- `(U)`: `forall t>0 sup_N L_{e,N}^{(s)}(t)<infty`; `(U)_ray` restricts to `N_K=L^K N_0`.
- `(ALIM-mod-C)_{s,L,N_0}`: exact coarse actions `A_K=B_L^K A_{W,beta_{N_K}}` on the fixed coarse torus (`N_0 s in Z`, spatial side `2T_0`, `T_0=N_0 s`) satisfy `A_K-A_infty-c_K -> 0` uniformly on every compact local link cylinder (including twisted spatial boundary conditions) with range uniformly bounded in `K`; `A_infty` continuous finite-range gauge-invariant positive.
- `(SCH_p)`: for every `p>0`, `sup_K ||R_{K,e}||_p<infty` for every sector, where `R_{K,e}=Pi_e T_{A_K}Pi_e/lambda_1(A_K)` and `||R_{K,e}||_p^p=sum_j r_{K,e,j}^p` for the positive compact operator (including vacuum where present).
- `(ANL)`: the shifted actions `A_K-c_K` and `A_infty` extend holomorphically to a fixed complex tube of radius `rho>0` around the compact real link-configuration space, uniformly bounded in `K` there (in particular `sup_K sup_z |Re(A_K-c_K)(z)|<=M<infty`).

Exact straight-path block identity (quoted; all `L>=2`): `r^{coarse}_{e,j}=(r^{fine}_{e,j})^L`, `E_{e,j}^{(N/L,s)}(B_L A)=E_{e,j}^{(N,s)}(A)`, `L_{e,N/L}^{(s)}(t;B_L A)=L_{e,N}^{(s)}(t;A)` on exact torus rescaling; composition `B_M B_L=B_{L o M}`. Iterating `K` times gives `r^{coarse,K}_{e,j}=(r^{fine}_{e,j})^{L^K}=e^{-E_{e,j}^{(N_K,s)}/N_0}` and hence
`||R_{K,e}||_p^p = delta_{e,0} + L_{e,N_K}^{(s)}(p/N_0)`.   (1)

---

## 2. Adversarial audit of earlier report Theorem C, step by step

### 2.1 Step (i): twisted partition functions
Under `(ALIM-mod-C)` the action difference on every twisted finite-time cylinder is `c_K+O(epsilon_K)` with `epsilon_K -> 0`; compact integration and dominated convergence give `Z_K(M;k)e^{?} -> Z_infty(M;k)` after the constant cancels in the normalized ratio `Tr(C_k R_K^M)`. Fourier over `k in Z_2^3` gives twisted-sector integer-time trace convergence. **Verdict: valid under the stated twisted-cylinder hypothesis**, provided the floor-compatible fixed coarse torus is assumed (`N_0 s in Z`; see §3). The displayed `e^{?}` is a typo for the cancelled constant factor; no mathematical gap.

### 2.2 Step (ii): kernel convergence and Hilbert-Schmidt
Uniform convergence of the shifted action gives uniform convergence of the slab/temporal kernel `K_K(U,U')`; positivity and `A_infty` finite give a simple top eigenvalue `lambda_1(A_K) -> lambda_1(A_infty)>0` (Perron-Frobenius/Jentzsch), so normalized kernels converge uniformly, hence in `L^2(X x X)`; sector projections `Pi_e` are finite linear combinations of centre-twist unitaries, so `||R_{K,e}-R_{infty,e}||_HS -> 0`. **Verdict: valid** (normalization by shifted action/normalized kernels; see earlier report erratum in §5 on the unshifted kernel bound).

### 2.3 Step (iii): eigenvalue convergence
For self-adjoint Hilbert-Schmidt operators, Hoffman-Wielandt/Weyl gives
`sum_j (r_{K,e,j}-r_{infty,e,j})^2 <= ||R_{K,e}-R_{infty,e}||_HS^2 -> 0`, hence `r_{K,e,j}->r_{infty,e,j}` for each fixed `j`. **Verdict: valid.**

### 2.4 Step (iv): Schatten tail - printed inference false, repaired
earlier report writes: "By `(SCH_p)`, `sum_j r_{K,e,j}^p <= C_p` uniformly, so `sum_{j>J} r_{K,e,j}^t <= sum_{j>J} r_{K,e,j}^p -> 0` uniformly in `K` as `J->infty`." The last arrow is invalid: a uniform bound on the total `p`-mass does not give a uniform tail decay in `J`.

**Exact counterexample (`checks.py` S1, PASS).** For `K>=2`, set `r_{K,j}=1/K` for `1<=j<=K`, `0` otherwise. At `p=1`, `sum_j r_{K,j}=1` for every `K` (`C_1=1`), but for fixed `J=2`, `sum_{j>2} r_{K,j}=(K-2)/K -> 1`, not `0` uniformly in `K`. So the displayed inequality chain cannot hold. (The conclusion would still be true with the corrected Lemma S below.)

**Repaired lemma (Lemma S; proved in earlier report §4, independently rechecked here).** If `0<=r_{K,j}<=1` are nondecreasing in `j`, `r_{K,j}->r_{infty,j}` for each `j`, and `sup_K sum_j r_{K,j}^p <= C_p`, then for every `t>p>0`
`sum_{j>J} r_{K,j}^t <= C_p (C_p/J)^{(t-p)/p} -> 0` uniformly in `K`: monotonicity gives `J r_{K,J}^p <= sum_{i<=J} r_{K,i}^p <= C_p`, so for `j>J`, `r_{K,j} <= (C_p/J)^{1/p}` and `sum_{j>J} r_{K,j}^t = sum_{j>J} r_{K,j}^p r_{K,j}^{t-p} <= C_p(C_p/J)^{(t-p)/p}`. Splitting the first `J` terms (termwise convergence) and the uniform tail gives `Tr R_{K,e}^{t N_0} -> Tr R_{infty,e}^{t N_0}` for every `t>0`, choosing `p in (0,t N_0)` (with `(SCH_p)` supplying `C_p` for that `p`, indeed for every `p>0`). `checks.py` S1 verifies the bound for `K=2..39`, all `J<K`, and verifies the uniform decay at `J=2`. **Verdict: conclusion survives; printed step (iv) must be replaced by Lemma S.**

Note: a single fixed `p_0` bound is not enough for all `t>0`; for `t<=p_0` the `p_0`-sum can stay large (earlier report sharp family: `p_0=3/2`, `Tr_exc R_K^{3/2}=1`, `Tr_exc R_K=K`). `(SCH_p)` must hold for all `p>0` (or arbitrarily small `p` for small `t`).

### 2.5 Step (v): `(P)` from injectivity - strict positivity is not injectivity
With `(CTL)_s` in hand, earlier report Theorem 1 gives: `(P) <=>` every sector limit has infinitely many atoms `<=> lim_{t downarrow 0} L_{infty}(t)=infty`. Injectivity of the compact limit operator `R_{infty,e}` implies no zero eigenvalue, hence infinitely many positive eigenvalues (a compact injective operator on an infinite-dimensional sector space has infinite rank), hence infinitely many atoms and `(P)`. **This suffices.**

But the parenthetical "in particular if its kernel is strictly positive" is **false**:
- exact finite positive matrix `J_n/n` (`n=2,3,5`, `checks.py` S3): all entries `1/n>0`, row sum `1`, rank one (`2x2` minors vanish), eigenvalues `1` (simple) and `0` multiplicity `n-1` (e.g. null vector `e_1-e_2`). This is the one-link kernel analogue of a constant kernel `K(x,y)=1`.
- continuous analytic kernel `K_epsilon(x,y)=1+epsilon cos(x-y)` on the circle with `epsilon=1/2` is strictly positive (`>=1/2`), has rank at most `3`, and kills `sin(2x)`, `cos(2x)`, ... (`checks.py` S3).

Thus injectivity (or an equivalent no-zero-eigenvalue/positive-Fourier-decay property) must be assumed separately; strict positivity of the kernel alone does not give `(P)`. This is an erratum to earlier report's step-(v) commentary, not to the trace-convergence theorem.

### 2.6 What `(ALIM-mod-C)` alone gives, and the exact analytic-kernel lemma
Without a uniform Schatten bound, earlier report Theorem 4 (and earlier report step (ii)-(iii)) gives only `||R_{K,e}-R_{infty,e}||_HS -> 0` and pointwise ordered eigenvalue convergence along the ray; the trace series may diverge for small `t` because eigenvalue mass can pile up at large labels (earlier report Theorems 4.1-4.2; earlier report Theorem 3).

**Lemma AK (uniform fixed-tube analyticity implies `(SCH_p)`; `PROVED` abstract).** Let `X` be the compact real-analytic spatial link-configuration manifold of real dimension `D=dim X<infty` (e.g. `X=SU(2)^{3(2T_0)^3}`). Let `K_K:X x X -> C` be continuous kernels of integral operators on `L^2(X)` (normalized Haar) that extend holomorphically to a fixed complex neighborhood `X_C(rho) x X_C(rho)` of the compact real domain with a uniform bound `|K_K|<=M_0` for all `K`. Then there are constants `C,c>0` independent of `K` such that the ordered singular values satisfy `s_j(T_K) <= C exp(-c j^{1/(2D)})` (equivalently stretched-exponential decay), hence `sup_K ||T_K||_p^p <= C_p <infty` for every `p>0`.

*Proof outline.* Cover `X` by finitely many real-analytic coordinate charts with a smooth partition of unity and holomorphic local coordinates on polydiscs of radius `2rho`; shrink to `rho`. For each chart pair, the holomorphic kernel composed with the charts has total-degree-`m` Taylor polynomial with uniform error `<= M_X (m+1)^{2D} 2^{-m}` on the real domain (Cauchy estimates on the `2rho` polydisc: coefficient bound `M_0(2rho)^{-|nu|}`, sum over `|nu|>=m+1` of `binom(|nu|+2D-1,2D-1)2^{-|nu|}`). Multiplying by the partition-of-unity factors keeps the approximation of rank `r_m <= R^2 binom(m+2D,2D) <= C_X'(m+1)^{2D}`. By Eckart-Young/Mirsky, `s_{r_m+1}(T_K) <= epsilon_m`, so block summation over `r_{m-1}<j<=r_m` yields `sum_j s_j^p <= s_1^p + sum_{m>=1} r_m epsilon_{m-1}^p < infty` for every `p>0`, uniformly in `K`. Optimizing `j ~ r_m ~ m^{2D}` gives `s_j <= C exp(-c j^{1/(2D)})`. Restricting to a sector `Pi_e` (compression by a projection) or multiplying by a finite combination of centre twists preserves the bound; normalizing by `lambda_1(A_K)>=lambda_0>0` gives the same for `R_{K,e}`. ∎

**Corollary (`(ALIM-mod-C)+(ANL)` ⇒ ray `(CTL)_s+(P)` under injectivity).** If `(ALIM-mod-C)` holds and `(ANL)` holds for the shifted actions on the fixed coarse torus, then the transfer kernels satisfy Lemma AK, so `(SCH_p)` holds; together with §2.4 and injectivity of `R_{infty,e}` on every sector, the ray `(CTL)_s+(P)` follows. **Verdict: conditional implication valid; `(ANL)` is not implied by `(ALIM-mod-C)` as stated** (which only assumes real-domain continuity/uniform convergence). For actual Wilson coarse actions `(ANL)` is OPEN (the shrink of complex analytic domain with `K` is uncontrolled; see below).

**`(ALIM-mod-C)` alone cannot replace `(SCH_p)` (`COUNTEREXAMPLE`, 2D gauge; earlier report Theorem 4.1, rechecked in `checks.py` S5).** Let `q=1/2`, `a_K=2^{-K}`, `M_K=2^{floor(K/4)}`, `f_K(theta)=f_infty(theta)+2a_K sum_{m=1}^{M_K} cos(m theta)` on `U(1)`, `A_K=-log(f_K/||f_K||_infty)`. Then `f_K>0`, actions converge uniformly in `C^2` (not `C^3`) to the analytic `A_infty`, `(P)` and HS convergence hold; the normalized eigenvalues are `q^m+a_K (1<=m<=M_K, mult 2)` and `q^m (m>M_K, mult 2)`. Exact checks: for `p=1/8`, `(M_K a_K^{1/8})^8 = 2^K -> infty` for `K=20,40,80,160`; at `p=1/4`, `(M_K a_K^{1/4})^4=1` (critical, bounded); at `p=1/2`, `(M_K a_K^{1/2})^2 = 2^{-K/2} -> 0`. Hence `(SCH_p)` fails for all `p<1/4`, and `(CTL)` fails on `(0,1/4)`, despite `(ALIM-mod-C)` with analytic positive actions. Thus `(SCH_p)` is genuinely independent of real-domain action convergence; `(ANL)` (fixed complex strip) is the exact type of extra input Lemma AK uses. Scope: 2D U(1) gauge counterexample, not actual 4D Wilson.

---

## 3. Floor compatibility, ray quantifiers, and the gap to C02-L1

### 3.1 Floor-compatible fixed coarse torus
`T_N=floor(N s)`. Exact straight-path blocking on the principal box requires `T_{L^K N_0}=L^K T_{N_0}` for all `K`. Write `N_0 s=m+theta`, `m in Z`, `0<=theta<1`; then `T_{L^K N_0}=L^K m+floor(L^K theta)`, so equality for all `K>=1` holds iff `theta=0`, i.e. `N_0 s in Z` (earlier report R5; exact enumeration in `checks.py` S4 over 15,180 single-step rational cases and 1,386 all-`K` cases; witness `s=7/10,L=3,N_0=2`: `T_6=4 != 3 T_2=3`). For rational `s=p/q` in lowest terms this means `q|N_0`; for irrational `s` no positive `N_0` works. Consequences:
- earlier report Theorem C's phrase "fixed coarse torus (`N_0` fixed, torus side `S=2sN_0`, lattice spacing `1/N_0`)" silently assumes `sN_0 in Z` (so `2T_0=2sN_0` is an integer number of coarse links). This must be stated explicitly; otherwise `A_K` is not the exact block pushforward on a fixed torus. For `N_0 s not in Z`, floor corrections (C02-L5) are required and not supplied by Theorem C.
- Along a compatible ray, `A_K=B_L^K A_{W,beta_{L^K N_0}}` lives on the fixed coarse torus, and the exact identity (1) holds.

### 3.2 Ray convergence does not imply full-sequence `(CTL)_s`
Even if `(ALIM-mod-C)+(SCH_p)` (or its `(ANL)` corollary) is proved for every compatible ray `{L^K N_0}` (`L>=2`, `N_0 s in Z`) and every `s`, the conclusion is convergence restricted to each ray. It does not yield C02-L1's full-sequence `(CTL)_s` for all `s/e/t`:
- **Prime obstruction (exact sample in `checks.py` S4; earlier report Theorem 1).** Let `a_N=1` on primes, `0` otherwise. For every `L>=2,N_0>=1`, `a_{L^K N_0}=0` for all `K>=2` (if `N_0=1`) or all `K>=1` (if `N_0>=2`); yet `a_2=1 != a_4=0`, so `a_N` does not converge. A spectral family with `E_{N,1}=1+1_{N prime}` and `E_{N,j}=log N+(j-1)` (`j>=2`) has `(U)` and converges to the same limit `e^{-2t}` along every geometric ray, but fails `(CTL)` on primes versus composites. Hence ray-wise closure of C02-L4, even for all rays, is not a proof of C02-L1.
- **Sufficient bridges that would upgrade ray/finite information (all conditional):**
  * `(U)+(I)`: uniform exponential tightness at all `t>0` plus convergence of integer-time traces `L_N(m)` for every integer `m>=1` implies full `(CTL)` (Blaschke/Montel, earlier report Theorem 1; real-variable Muntz-Laplace proof earlier report Theorem 2).
  * Dense-time convergence `D subset (0,infty)` dense implies all-`t` convergence (no `(U)` needed for the limit identity, but finiteness needs tightness; earlier report Theorem B, earlier report).
  * Theorem AP (earlier report): `(U)` plus convergence at all multiples of one `s_0>0` (or any zero set with `sum_z 1/z = infty`) implies `(CTL)`.
  * Boundary time caveat (earlier report R2): a single-time bound `sup_N L_N(s)<infty` (e.g. `(B_tun)` at `s`) only controls `t>s`; the endpoint `t=s` additionally needs uniform integrability/small-time control. So a single-time trace `X_N(s)<=c` alone cannot be used as `(CTL)_s` at `t=s`.
- Irrational `s` has no floor-compatible ray at all; rational `s` has rays only for `N_0` multiples of the denominator `q`. Full-sequence claims therefore require either floor-correction continuity (C02-L5) or a direct `(U)+(I)`/Theorem AP proof.

**Verdict for C02-L1 route:** `(ALIM-mod-C)+(SCH_p)` as stated in C02-L4 is a ray-local theorem; it is a **necessary/structural component** but cannot by itself close C02-L1's all-`s/e/t` full-sequence target. The actual-Wilson hypotheses are OPEN and no actual principal-tuned divergence/obstruction is known.

---

## 4. Line-locked audit of the landed C02-L4 lead (earlier report)

earlier report (`the working archive report/REPORT.md`) landed after this audit began; its claims were checked line-by-line against the present analysis and exact checks.

**Survives:**
1. Exact identity `||R_{K,e}||_p^p = delta_{e,0} + L_{e,N_K}^{(s)}(p/N_0)` and `(SCH_p) <=> (U)_ray` (its Theorem 1): matches (1); proof uses exact block pushforward and energy preservation. `checks.py` S1 exact fractions confirm the algebraic content.
2. Lemma AK-style analytic-kernel bound given a fixed complex tube (its Theorem 2) and Corollary 2.1 (`(ALIM-mod-C)+(ANL) => ray (CTL)_s+(P)` if limit injective): conclusion and Taylor rank/error strategy agree with §2.6. Its `checks.py` exact Taylor combinatorics and `q=1/16,p=1/4` circle sum `=3` check out conceptually; the key hypothesis `(ANL)` is explicit in its Theorem 2 (not hidden).
3. Failure of `(ALIM-mod-C)` alone to imply `(SCH_p)` and exact threshold `t_U=c` via 2D U(1)/SU(2) families (its Theorem 3): qualitative statement and threshold logic agree with earlier report and our checks S5. Its SU(2) positivity bound and analytic-strip shrink argument are consistent.
4. Minimal missing actual-Wilson inputs `(F1)=(ALIM-mod-C)`, `(F2)/(SCH_p)=(U)_ray`, `(F3)=(ANL)`, `(F4)=injectivity`; all OPEN; full-sequence caveat is stated (its Theorem 5). No actual-Wilson overclaim was found.

**Errata / repairs required in earlier report:**
- **E-028-1 (reversed lower-bound inequalities, report text vs its own `checks.py`).** Its REPORT.md §0 item 3, Theorem 3 proof, and §4 selected numbers claim:
  `(6/5)^4>2 => 2^{1/4}-1>1/5`; `(11/10)^8>2 => 2^{1/8}-1>1/10`; `(26/25)^20>2 => 2^{1/20}-1>1/25`. All three inequalities have the inequality backwards: `(1+c)^m>2` implies `2^{1/m}-1<c` (an upper, not lower, bound on `2^{1/m}-1`). Actual values: `2^{1/4}-1=0.189207...<0.2`, `2^{1/8}-1=0.090508...<0.1`, `2^{1/20}-1=0.035265...<0.04`. Its own `checks.py` lines 54-59 already use the correct reversed witnesses `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2` (visible in its `checks.log` S0) yielding `2^{1/4}-1>1/6`, `2^{1/8}-1>1/12`, `2^{1/20}-1>1/30`; and its checks use scaled lower constants `1/3`, `1/6`, `1/15`. Corrected report constants: `D_K(1/8) >= (1/6)(1-K/M_K)2^{K/8}`, `D_K(1/4) >= (1/3)(1-K/M_K)` (so `>= (2/5)...` is too strong; use `1/3`), and SU(2) `D_K(1/20) >= (1/15)(1-K/D_K)2^{K/20}`. Divergence and exact threshold `t_U=1/4` (U(1)), `t_U=1/10` (SU(2)) survive unchanged.
- **E-028-2 (kernel/operator constant normalization).** Its Theorem 2 defines `K_K(U,U')=int exp(-A_K(U,V,U')) dV` and claims `|K_K|<=e^M Vol` from `(2.3)` on `A_K-c_K`; the unshifted kernel carries the factor `e^{-c_K}`. Define instead the shifted kernel `K_{A_K-c_K}=int exp(-(A_K-c_K)) dV` (or work with normalized kernels); positivity of `A_K` and convergence mod constants bound `c_K` below by `-||A_infty||_infty`, so the bound can be repaired with `M` replaced by `M+||A_infty||_infty`. In its Theorem 4 proof the displayed estimate `|e^{-(A_K-c_K)}-e^{-A_infty}| <= e^{|c_K|} e^{...} epsilon_K` has a spurious `e^{|c_K|}` (and mixes shifted/unshifted actions); the correct estimate is `<= e^{||A_infty||_infty+epsilon_K} epsilon_K` for the shifted action, or compare normalized kernels. Conclusions of Theorems 2 and 4 remain valid.
- **E-028-3 (minor wording/index).** In Theorem 2 Taylor proof the remainder sum runs over `|nu|>=m+1` (not only `=m+1`), and the final bound carries a harmless larger constant. The phrase "uniform `C^r` for every preassigned finite `r`" means `forall r exists a family` (with `c<1/(r+1)`); no single fixed `c>0` family converges in all `C^r` simultaneously (strip shrink). Also `r_m` rank bound in the report is `binom(m+2D,2D)` per chart pair; consistent with §2.6.
- **E-028-4 (HS clarifier inherited from earlier report).** Its sharp positive-matrix family `R_K=P_n+K^{-2}(I-P_n)`, `n=K^3+1`, has `||R_K-P_n||_HS^2=1/K ->0` to the `K`-dependent `P_n`, not to a fixed projection `P`. Checked exactly: `||P_n-P_1||_HS^2=2-2/n ->2`; for fixed positive rank-one `P=vv^T` with `v_i=(3/5)(4/5)^{i-1}` (`sum v_i^2=1`, `sum v_i=3`), `Tr(P_n P)=(sum_{i<=n}v_i)^2/n <= 9/n ->0`. The sharpness for Lemma S (pointwise eigenvalue convergence, uniform Schatten-`p` for `p>=3/2`, `Tr_exc R_K=K`, `Tr_exc R_K^{3/2}=1`) is unaffected.

---

## 5. Inherited errata ledger (seed reports and sibling lead)

| ID | Source | Defect | Repair / status |
|---|---|---|---|
| E1 | earlier report Theorem C step (iv) | uniform `sum r^p<=C_p` does not imply uniform tail `sum_{j>J} r^p ->0` | replace with Lemma S monotonicity tail bound `C_p(C_p/J)^{(t-p)/p}` for `t>p`; conclusion survives (`PROVED` repair; exact counterexample in checks S1) |
| E2 | earlier report step (v) commentary | "strictly positive kernel => injective" false | assume injectivity separately; counterexamples `J_n/n` and `1+(1/2)cos(x-y)` in checks S3 |
| E3 | earlier report `(ALIM-mod-C)` analytic-kernel remark | real-domain `(ALIM-mod-C)` alone does not imply `(SCH_p)` | add uniform fixed-tube holomorphic bound `(ANL)`; Lemma AK proves sufficiency; 2D gauge counterexample proves independence (checks S5) |
| E4 | earlier report Theorem C statement | fixed coarse torus implicitly requires `N_0 s in Z`; conclusion only along block ray | state `N_0 s in Z`; add floor-correction/cross-ray theorem for full `(CTL)_s`; prime obstruction (checks S4) shows ray-only insufficiency |
| E5 | earlier report §0/§4 sharpness | `||R_K-P||_HS^2=1/K` uses `K`-dependent `P_n`, not fixed `P` | reword to `P_n`; pointwise + uniform Schatten sharpness survives; fixed-P distance checks in S2 |
| E6 | earlier report REPORT.md Theorem 3/§4 | three reversed rational witnesses `(6/5)^4>2`, `(11/10)^8>2`, `(26/25)^20>2` and false lower constants `1/5,1/10,1/25`; its own `checks.py` uses correct `<2` witnesses | replace report text by `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2` and constants `1/3,1/6,1/15`; qualitative Theorem 3 survives |
| E7 | earlier report Theorem 2/4 proofs | unshifted kernel loses additive constant; spurious `e^{|c_K|}` in difference bound | shift actions `A_K-c_K` / normalize kernels; use `e^{||A_infty||+epsilon}`; conclusions survive |
| E8 | earlier report R2/R4/R5, earlier report T5b | boundary time `t=s`, `(FV-LIM)_tr/_inf`, equality `X_cont=c` one-sided ambiguity | inherited results confirmed; no contradiction found; strict `<c` and all-`t` requirements recorded in §3 |

No other conflict with seed claims was found: constants `c,delta,a*,2/137`, the `(CTL)<=>(U)+(V)<=>(U)+(I)` equivalence, dense-time/integer-time/Theorem AP, and the 2D SU(2)/Z/U(1) benchmark limits reproduce consistently.

---

## 6. Actual 4D SU(2) Wilson status and open leaves

**`OPEN` unchanged.** No actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, or mass gap theorem/counterexample is claimed. The exact missing inputs for the leading route are:

1. **(M1) `(ALIM-mod-C)` for exact Wilson coarse actions** `A_K=B_L^K A_{W,beta_{L^K N_0}}` on a floor-compatible fixed coarse torus (`N_0 s in Z`): uniform `L^infty` convergence modulo constants including twisted boundary conditions and uniform range. Unknown for actual Wilson; not refuted.
2. **(M2) `(SCH_p)` / `(U)_ray`**: for every `p>0`, uniform coarse Schatten bound `sup_K ||R_{K,e}||_p<infty`; equivalently ray-restricted uniform tightness `sup_K L_{e,N_K}^{(s)}(t)<infty` for all `t>0` via `t=p/N_0` (earlier report Theorem 1). A sufficient stronger input is `(ANL)` (uniform fixed complex tube for shifted actions), which implies `(M2)` by Lemma AK/earlier report Theorem 2; verification for Wilson is OPEN. Finite-order real `C^r` convergence cannot imply `(M2)` even in 2D gauge.
3. **(M3) injectivity** of `R_{infty,e}` on every sector for `(P)`/no-escape; not implied by strict positivity of the kernel.
4. **(M4) cross-ray/full-sequence uniformity** to upgrade ray results to C02-L1's all-`s/e/t` statement: e.g. `(U)+(I)`, dense-time+`(U)`, or Theorem AP for all `s/e`; plus floor-correction continuity for `N_0 s not in Z` (irrational `s` has no compatible ray).
5. No actual principal-tuned Wilson divergence/obstruction was constructed; the known escape regimes are 2D/abstract/fixed-bare-coupling, not 4D principal-tuned counterexamples.

**Consumer note (C02-L8 context, unchanged constants).** Under `(CTL)_s` at a fixed `s`, `X_N(s)->X_cont(s)=log(1+theta_infty(s))`; strict margin `X_cont(s)<c=1/8192` gives `(B_tun)` (no `(P)` needed), equality `X_cont(s)=c` is undecided by limits (one-sided families `theta=delta e^{±1/N}`, checks S7), and a single-time `(B_tun)` bound does not give the boundary `t=s` (earlier report R2). Our audit changes no consumer constant; `a*=log(1/delta)=9.010852311502...`, pinning margins, and `2/137` all verified (S0). It does not move C02-L8 beyond confirming constants; the ledger row listing earlier report next to C02-L8 appears to be a lane-board bookkeeping mismatch with `earlier report.md`/`LANES.md` (L4+L1).

---

## 7. Certified computation (`checks.py` -> `checks.log`)

Pure Python 3 stdlib (`fractions`, `math`, `sys`), deterministic, no file reads; **42 PASS / 0 FAIL**. Reproduce: `cd the working archive report && python3 checks.py > checks.log`.

- **S0 (constants):** exact `c=1/8192`; rational Taylor bracket for `delta=e^c-1` inside `(1.2207776338377107e-4, 1.2207776338377108e-4)`; `log2` series bracket; `a*` bracket containing `9.010852311502157`; `log2/c in (5678,5679)`; pinning margins `<c` (exact/squared); `2/137>c`, `3416/3425<1`.
- **S1 (step iv / Lemma S):** exact counterexample family `r_{K,j}=1/K` (`K<=f`), uniform `sum r=1`, tail `(K-2)/K->1`; Lemma S bound `sum_{j>J}r^2<=1/J` verified for `K=2..39`, `J<K`; sharp family trace identities `Tr(1)=K`, `Tr(2)=1/K`, `Tr(3/2)=1`.
- **S2 (HS clarifier):** `||R_K-P_n||_HS^2=1/K`; `||P_n-P_1||_HS^2=2-2/n->2`; fixed positive rank-one `v=(3/5)(4/5)^{i-1}` with `sum v_i^2=1`, `sum v_i=3`, `Tr(P_n P)<=9/n->0`.
- **S3 (positivity non-injectivity):** exact `J_n/n` (`n=2,3,5`) strictly positive, row sum 1, rank 1, null vector; kernel `1+(1/2)cos(x-y)>=1/2` finite rank.
- **S4 (floor/rays):** witness `s=7/10,L=3,N_0=2`; exact single-step criterion on 15,180 rational cases; all-`K` ray iff `N_0 s in Z` on 1,386 cases; prime indicator vanishes on `K>=2` rays (`L<=10,N_0<=24`) yet `a_2=1,a_4=0`.
- **S5 (2D U(1) `(ALIM)` vs `(SCH_p)`):** exact powers verifying `p=1/8` growth `2^{K/8}`, `p=1/4` critical constant, `p=1/2` decay; `C^2` condition `c(r+1)<1` for `r<=2`.
- **S6 (analytic-kernel toy):** circle kernel `sum_{m in Z} r^{|m|}e^{im(theta-phi)}`, `r=1/2`: exact `C_p=1+2r^p/(1-r^p)` and geometric HS tail `2r^{2(N+1)}/(1-r^2)` (stretched exponential analog).
- **S7 (strict-margin consumers):** `theta=delta(1±1/N)` and `theta=delta e^{±1/N}` one-sided pass/fail with limit `c`.

---

## 8. Labels, credits, and reproducibility

| Claim | Label | Location |
|---|---|---|
| Theorem C conditional `(ALIM-mod-C)+(SCH_p) => ray (CTL)_s` with repaired Lemma S tail | `PROVED-CONDITIONAL` (abstract; actual Wilson `OPEN`) | §2.1-2.4 |
| Step-(iv) uniform-tail inference false; Lemma S tail bound | `PROVED`/`COUNTEREXAMPLE` exact | §2.4, checks S1 |
| Strictly positive kernel does not imply injectivity; injectivity needed for `(P)` | `PROVED`/`COUNTEREXAMPLE` exact | §2.5, checks S3 |
| Lemma AK: uniform fixed-tube analyticity `(ANL)` implies all-`p` Schatten bounds; `(ALIM)` alone insufficient (2D gauge) | `PROVED` abstract + `COUNTEREXAMPLE` 2D gauge | §2.6, checks S5/S6 |
| Floor compatibility `N_0 s in Z`; ray-only insufficiency; prime obstruction | `PROVED`/`COUNTEREXAMPLE` abstract/exact | §3, checks S4 |
| earlier report C02-L4 lead Theorems 1/2/4/5 (+ Cor. 2.1) | SURVIVES with errata E-028-1..4 | §4 |
| earlier report S5 sharpness clarifier (HS to `P_n`, not fixed `P`) | `ERRATUM` exact | §4, checks S2 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap | **`OPEN`** | §5-6 |

**Internal credits (no new external data; no unlicensed material copied):** earlier report §5 `(ALIM-mod-C)`/Theorem C; earlier report Lemma 2.1/Cor. 2.2 and Theorems 4.1-4.2; earlier report Lemma S and §4; earlier report Theorem 1/R1-R5; earlier report Theorem 1-2; earlier report T1-T5; earlier report Theorem AP/consumer package; earlier report landed lead report. External comparators remain as recorded in those reports (an external public claim October package pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Cohen one-phase note cite-only; unlicensed `arhancanli/yang-mills-mass-gap` cite-only; 3D comparators), none used as a 4D Wilson estimate. All checks are exact rational or documented finite arithmetic; `checks.log` records every PASS.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
