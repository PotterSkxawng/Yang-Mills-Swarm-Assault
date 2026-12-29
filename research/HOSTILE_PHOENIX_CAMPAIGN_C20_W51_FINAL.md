# Hostile Yang-Mills Campaign: Independent Proof and Refutation from Scratch - Final Verdict

**Scope line.** This report synthesizes an independent adversarial attack on the 4D SU(2) pure Yang-Mills mass-gap problem. Every actual 4D SU(2) Wilson existence, uniqueness, continuum, mass-gap and Clay statement remains **OPEN**. Results below are exact abstract transfer-operator theorems, exact finite-volume statements about the actual 4D SU(2) Wilson weight, finite-state/model counterexamples, or line-locked external triage, and are typed as such.

**One-line verdict.** The campaign repairs the shortest constructive mass-gap bridge to a three-hypothesis conditional theorem with a necessary nontriviality clause, extends exact finite-volume actual-Wilson no-go and certified star-kernel results, confirms the adversarial audit with errata, and delivers an explicit open cut-set and obstruction list rather than a Clay proof.

---

## 1. Verdict at a glance

| Item | Result | Label | Actual-Wilson scope |
|---|---|---|---|
| Constructive-QFT proof blueprint | `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial reflection-positive continuum theory with unique vacuum and mass gap `>= c`; `(NT)` is logically necessary by an exact rational trivial-limit family sharing eigenvalues and gap with a nontrivial companion; `(UG-W)_sub` is equivalently a uniform one-step Poincare inequality `C_f(1) <= exp(-c/N) Var(f)` | `PROVED` abstract; `PROVED-CONDITIONAL` for actual Wilson; `COUNTEREXAMPLE` finite-state model class | `(E-OS)_sub`, `(UG-W)_sub(c)`, `(NT-W)` all `OPEN` for actual 4D SU(2) Wilson |
| All-coupling single-link Wilson closure no-go | On `Lambda_L=(Z/LZ)^4`, `L>=4`, every real `beta != 0`, the exact single-link marginal of the actual 4D SU(2) Wilson weight is not single-plaquette Wilson form with arbitrary per-plaquette couplings; six-link central-flip `Delta` annihilates every single-plaquette character while `Delta log W_beta = C_6(x) > 0` for every `x=beta/2 != 0`; two independent proofs via a Bessel product (`phi'(u)=360u^2/[(1+9u)(1+4u)(1+u)]>0`) and the exact positive polynomial `(1+36t)(1+4t)^15-(1+16t)^6`; `C_2(x)>0` for all `x!=0`, certified `C_4` sign change near `beta=1.263`, star-kernel bounded-body non-factorization | `PROVED` / `COUNTEREXAMPLE` finite-volume actual Wilson local marginal | Actual 4D finite-torus local marginal only; global RG tail, continuum, gap `OPEN` |
| Star-kernel cumulants and sign change | Exact rational series through degree 32 for connected central-sign cumulants `C_2, C_4, C_6` of the six-plaquette star integral; certified intervals at canonical `beta = 1/2, 1, 2, 4` with signs `(+,-,+)` at `beta=1/2,1` and `(+,+,+)` at `beta=2,4`; unique `C_4` zero at canonical `beta = 1.263165886448...`; convention erratum to the prior-wave coupling labels | `PROVED` exact series plus certified interval computation | Actual finite-volume local star kernel only |
| Extended pair-loop closure failure | Exact rational series for the actual finite-torus single-link marginal: `[x^4] log Z_g` has 136 monomials including nonzero disjoint quadratic pair-loop products (45 monomials, coefficient `-1/12`, 12-link Fourier component `S4=1040/81`), so linear pair-loop closure fails at order `x^4`; at `x^6` every perfect-matching cubic monomial has coefficient `1/24` (`S6=-44/27`), so quadratic pair-loop closure fails at order `x^6` (formal analytic germ at `beta=0`) | `PROVED` / `COUNTEREXAMPLE` finite-volume actual Wilson local germ | Actual finite-torus local marginal at sufficiently small nonzero `beta`; all-coupling extended/global RG tail, continuum, gap `OPEN` |
| Strategy-B DtN/Schur RG obstruction | In every exactly solvable toy named by the strategy (1D Ising, massive/massless lattice Gaussian scalar, 2D SU(2) Yang-Mills, SU(2) one-link rotor), the DtN/Schur operator is an explicit spectral function of the exact transfer operator and the fixed-point gap equals the exact known gap (zero in the massless case); fixed-coupling multiplicity no-go: even with coupling bounded below by `c>0` and `C=cS` saturated, any eliminated block `D` of dimension `>=2` has relative gap `< (1+c)/d -> 0` (`c=1/2,d=800` witness `Delta<1/801`) | `PROVED` finite-dimensional/toy/model obstruction | Finite-dimensional blocks and solvable toys only; actual 4D Wilson Lemma B2/B3 not claimed impossible in general |
| Consumer contract v2, Lean core, clean rerun | E/H2 cards `PROVED-CONDITIONAL` on quoted inputs; exact finite-`n` H2 rate `m(n)=varpi/(e^2(2+1/n)^4 ell)` with baseline `n=2` and improved `n->infinity` limit; six-leaf OPEN input set complete/sufficient but NOT inclusion-minimal (two minimal route requirements, five minimal cut sets); 107 kernel-checked Lean theorems with zero sorry/standard axioms plus 130 exact checks; 19-suite hash-pinned clean rerun 1,923/0 with 19/19 tamper tests caught | `PROVED-CONDITIONAL` / `PROVED` finite algebra + reproducibility | Actual 4D SU(2) Wilson existence, uniqueness, mass gap and Clay remain `OPEN` |
| Global Hessian spectrum and sharpened curvature bracket | Exact per-plaquette Hessian floor `4` (old envelope `5` loose); global `Hess V_beta >= -24 beta g`, canonical `CD(2-24 beta, infinity)` for `beta<1/12`; explicit fully frustrated critical point `U*` (every plaquette holonomy `-I`) on every even torus, global maximum `V_beta(U*)=12 beta V`, `Hess V_beta(U*)=-beta Q` with bottom eigenvalue `-16 beta` multiplicity 9, Morse index `9(V-1)`, horizontal nullity 12; `CD` fails for every `beta>1/8`; bracket `1/12 <= beta_CD <= 1/8`; 4D `Z_2` exhaustive `2^49` enumeration infeasible and not claimed | `PROVED` finite-volume spectral/curvature | Actual finite-volume 4D SU(2) Wilson with canonical product metric only; exact `beta_CD`, quotient Ricci, continuum and gap `OPEN` |
| Audit, errata, external triage | Inherited constants and claims survive with explicit errata; factor-7 flux gap withdrawn; `S1_5` strictly stronger than `E`; `E` is not mass-gap-equivalent; improved H2 constant requires `n_k -> infinity`; displayed CB1 false below `eps_c`; `g` increasing only on `[0,ln2]`; external proofs remain conditional or `CLAIMED`, none supplies actual 4D Wilson existence or gap | `PROVED` line-locked audit/constant checks; external `CLAIMED` | No actual-Wilson theorem imported or promoted |

---

## 2. Repaired constructive-QFT chain

### 2.1 Exact hypotheses and theorem

Let `T_k` be the normalized positive self-adjoint Wilson transfer operator on gauge-invariant spatial wavefunctions on a finite torus, with ordered eigenvalues `1=lambda_{0,k} > lambda_{1,k} >= ... >= 0`, `gamma_k = -log lambda_{1,k} > 0`, and rescaled gap `Delta_k = N_k gamma_k`.

- **`(E-OS)_sub`:** there is a scaling sequence `(N_k,s_k)` with `N_k,s_k -> infinity` and an OS-admissible reflection-positive translation-invariant limit state `omega` with the stated continuity, regularity and Euclidean-invariance clauses.
- **`(UG-W)_sub(c)`:** there exist `c>0` and a scaling subsequence along which `Delta_k >= c` eventually.
- **`(NT)`:** some bounded local real gauge-invariant observable has `Var_omega(f) > 0`; equivalently, in finite volume, `(NT-W)` asks for a uniform lower bound `Var_{omega_k}(f) >= v > 0` along the sequence.

**Theorem (abstract).** `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial reflection-positive continuum theory with unique vacuum and mass gap at least `c`.

**Proof spine.** (i) Finite-volume spectral-variance identity `C_f(t) = sum_{j>=1} lambda_j^t w_j`, `Var(f)=sum w_j`, and the exact one-step Poincare equivalence: `gamma >= c/N` iff `C_f(1) <= exp(-c/N) Var(f)` for every bounded real local `f`. (ii) Exponential decay `|C_f(tau)| <= C_f exp(-c tau)` forces the spectral projection `P_{[0,c)}(H) = |Omega><Omega|`, giving a unique vacuum and excited spectrum in `[c,infinity)`. (iii) `(NT)` supplies a nonzero vector in `Omega^{perp}`, so the theory is nontrivial. (iv) Only a scaling subsequence is used, so the inherited all-boxes uniformity is stronger than necessary.

### 2.2 Why `(NT)` cannot be dropped

For `N >= 2`, set `p_N = 2(N-1)/(N(2N+1))`, `q_N = 2/(N(2N+1))` and

```
K_N = [[1-p_N, p_N], [q_N, 1-q_N]],   pi_N = (1/N, 1-1/N).
```

Then `K_N` is strictly positive, stochastic, reversible with `pi_N`, with eigenvalues `1` and `r_N = (2N-1)/(2N+1)`. Hence `Delta_N = N log((2N+1)/(2N-1))` satisfies `1 < Delta_N <= 2N/(2N-1) -> 1`. For every observable `f=(f_1,f_2)`, `Var = ((N-1)/N^2)(f_1-f_2)^2 <= (f_1-f_2)^2/N` and `C_f(t) = Var * r_N^t`; all limiting correlations factorize, so the limit is the trivial one-dimensional state with `H=0`. The family also satisfies the one-box trace bound `X_N(10)=log(1+r_N^{10N}) <= log(1+e^{-10}) < log(1+delta) = c = 1/8192`. A companion symmetric family `p_N=q_N=1/(2N+1)` has the same eigenvalues and gap, but `Var=1/4`, `C_f(N) -> e^{-1}/4`, nontrivial limit and gap exactly `1`. More generally the full two-state reversible family `K_N(t)=[[1-t s_N,t s_N],[(1-t)s_N,1-(1-t)s_N]]`, `s_N=2/(2N+1)`, `t in [0,1]`, has spectrum `{1,r_N}` and all power traces `1+r_N^n` independent of `t`, while the limit along `t_N -> t_*` is trivial exactly for `t_* in {0,1}` and is a nontrivial two-level OS theory with exact mass gap `1` for `0 < t_* < 1`. Spectral/trace data alone therefore do not determine nontriviality; the Perron weight does. This is a finite-state model-class theorem only.

---

## 3. Exact finite-volume actual-Wilson results

### 3.1 All-coupling failure of single-link Wilson closure

Target bridge lemma: after integrating out one link `g` of the actual 4D SU(2) Wilson weight `w_beta = exp((beta/2) sum_P chi_{1/2}(U_P))` on `Lambda_L`, `L>=4`, the marginal would have the form `log W_beta = C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)`.

- `g` lies in six plaquettes; removing `g` from each gives six pairwise-disjoint three-link paths `B_p` (18 distinct links on `L=4,5`).
- Choose one distinguished link `ell_p` in each path and let `T_p` multiply `ell_p` by the central element `-I`; `Delta = prod_p (T_p - I)` kills every constant and every single-plaquette character, because each remaining plaquette has four links and omits at least two distinguished links.
- On the central background `B_p = epsilon_p I`, the six-plaquette star integral is `F(x sum_p epsilon_p)` with `F(y)=I_1(2y)/y`, so `Delta log W_beta = C_6(x) = 2(G(6x)-6G(4x)+15G(2x))`, `G=log F`. The Hadamard product `F(t) = prod_n (1+t^2/alpha_n^2)` gives `C_6(x) = 2 sum_n phi((2x)^2/alpha_n^2)` with `phi(u)=log(1+9u)-6log(1+4u)+15log(1+u)`, `phi(0)=0` and `phi'(u)=360u^2/[(1+9u)(1+4u)(1+u)]>0`.
- Therefore `C_6(x)>0` for every real `x != 0`, so the closure lemma fails for every real nonzero coupling `beta`, including `beta=1`. At `beta=0` the marginal is tree product Haar and closure holds. This strengthens the earlier small-coupling Fourier-support no-go (`beta^2/8` coefficient, 15 six-link loops) and the exact formal series `C_6(x)=320x^6-3584x^8+(163072/5)x^10+...`. Global multi-loop RG tail, continuum and mass gap remain `OPEN`.

### 3.2 Certified star-kernel cumulants and `C_4` sign change

In canonical normalization `S = beta sum_p (1-chi_f)`, `chi_f = (1/2) tr U_p`, `x=beta/2`, the six-plaquette star kernel is `W_x(A_1,...,A_6)=int dU prod_k exp(x chi_{1/2}(U A_k))`. Exact rational power series through degree 32 yield

```
G(y) = y^2/2 - y^4/24 + y^6/144 - y^8/720 + 13 y^10/43200 + ...
C_2(x) = 4 x^2 - (100/3) x^4 + (2408/9) x^6 - ...
C_4(x) = -16 x^4 + (640/3) x^6 - (9856/5) x^8 + ...
C_6(x) = 320 x^6 - 3584 x^8 + (163072/5) x^10 + ...
```

Independent fusion check: singlet multiplicities `M_2=1, M_4=2, M_6=5`, finite differences `delta_2=8, delta_4=384, delta_6=46080`, leading coefficients `4,-16,320`. Rigorous rational Bessel/atanh interval enclosures and independent exact product signs certify at canonical couplings:

| canonical `beta` | `x` | `C_2` | `C_4` | `C_6` | signs |
|---:|---:|---:|---:|---:|---|
| 1/2 | 1/4 | [0.16333357259232973169, 0.16333357259232973170] | [-0.02994021608530558885, -0.02994021608530558884] | [0.04356876275057429318, 0.04356876275057429319] | `(+,-,+)` |
| 1 | 1/2 | [0.31180508045374029364, 0.31180508045374029365] | [-0.07356891534555480677, -0.07356891534555480676] | [0.93865207189493916266, 0.93865207189493916267] | `(+,-,+)` |
| 2 | 1 | [0.38957406894093805321, 0.38957406894093805322] | [0.69041062489121365875, 0.69041062489121365876] | [8.32285603583548566050, 8.32285603583548566051] | `(+,+,+)` |
| 4 | 2 | [0.41379389562238133547, 0.41379389562238133548] | [4.86068785376876903731, 4.86068785376876903732] | [37.03457553438728366289, 37.03457553438728366290] | `(+,+,+)` |

Since `G` is log-convex, `C_4'(x)=6G'(6x)-16G'(4x)+14G'(2x)` is certified in `[0.776332146870510, 1.085179800561493]` on `[63/100,16/25]`, giving a unique `C_4` zero in the rational bracket `x in [2712628085859/4294967296000, 135631404293/214748364800]`, i.e. canonical `beta = 1.263165886448230...`. Correction to the prior wave: labels `beta_W=1,2,4` under the convention `beta_W=4x` are canonical `beta=1/2,1,2`; canonical `beta=4` is newly certified.

### 3.3 Global Hessian spectrum and sharpened curvature bracket

For the actual finite-volume 4D SU(2) Wilson action `V_beta = beta sum_p (1 - chi_f(U_p))` with the canonical product bi-invariant metric (`Ric=2g` on each link factor):

- **Sharp per-plaquette floor.** For every `P=p_0+p in SU(2)` and four tangent vectors `B_1,...,B_4 in su(2)`, `p_0|S|^2 - 2 p.K >= -4 sum_i |B_i|^2`, with equality at `P=-I` and all `B_i` equal. The exact constant is `4`, not the previously quoted envelope `5` (the two extrema used for `5` cannot be saturated simultaneously).
- **Global floor.** Summing over the six plaquettes per link gives `Hess V_beta >= -24 beta g`; hence `CD(2-24 beta, infinity)` holds for `0 <= beta < 1/12`, with Langevin Poincare gap at least `2-24 beta` and log-Sobolev constant at most `2/(2-24 beta)`.
- **Fully frustrated critical point.** On every even-side periodic torus there is an explicit central configuration `U*` with link entries `(+/-)I` and every plaquette holonomy `-I`; it is a critical point and global maximum with `V_beta(U*)=12 beta V`. At `U*`, `Hess V_beta(X,X)=-beta Q(X)` with `Q=d^*d` the lattice curl Laplacian. For each Lie-algebra color and Fourier momentum `k != 0`, `Q` has eigenvalue `lambda(k)=sum_mu 4 sin^2(k_mu/2) <= 16`, equality only at `k=(pi,...,pi)`; the one-dimensional kernel is the gradient direction. Thus the bottom Hessian eigenvalue is `-16 beta` with multiplicity `9`; on the gauge-horizontal space at `U*`, the Morse index is `9(V-1)` and the nullity is `12` (harmonic 1-forms), while the gauge orbit contributes `3(V-1)` exact-form zeros. For `L=2`: `V=16, E=64, P=96`, total tangent dimension `192`, gauge orbit `45`, horizontal dimension `147`, index `135`, horizontal nullity `12`, total nullity `57`.
- **Curvature ceiling and sharpened bracket.** For the `lambda=16` horizontal multi-link mode `X`, `(Ric+Hess V_beta)(X,X)=(2-16 beta)|X|^2`; therefore `CD(rho, infinity)` fails for every `rho>0` and every `beta>1/8`. Combined with the global floor, `1/12 <= beta_CD <= 1/8` in place of the previous `[1/15,1/3]`. The exact `beta_CD` inside `[1/12,1/8]` remains `OPEN`.
- **4D finite-group obstruction note.** On the 4D `L=2` `Z_2` torus, `V=16, E=64, P=96` and the gauge-fixed dimension is `E-V+1=49`, so exhaustive enumeration would require `2^49` states (versus `2^17` in 3D). No 4D `Z_2` landscape table is claimed.

### 3.4 Other inherited finite-volume/model facts

- Exact strong-coupling coefficient `<chi_f>(beta)=beta/4+c_3(L) beta^3+O(beta^4)` with `c_3(L>=3)=-1/96` and `c_3(L=2)=-5/768=-1/96+1/256` (unique closed four-plaquette `2x2` slice contributes `1/256`); zero-coupling moments `E[chi_f^2]=1/4`, `E[chi_f^4]=1/8`.
- Finite-volume 4D SU(2) Wilson curvature before the sharpening above: linkwise `Ric+Hess V_beta >= (2-6 beta) g` with exact threshold `beta=1/3`; explicit `L=-I` witness; positive-`rho` linkwise `CD` fails already at `beta=1/3` (closed linkwise failure set `[1/3,infinity)`), non-convex at every `beta>0`. The sharpened global floor `-24 beta`, failure threshold `1/8` and bracket `[1/12,1/8]` in Sec. 3.3 supersede the earlier global `-30 beta`, `1/15` and `1/3` bounds but keep the linkwise threshold valid. Boundary certificates also extend the sharp finite-data obstructions to explicit positive rational trace pairs at `K=4,5` and an exact four-point `Q(sqrt5)` Gauss witness with `W_8` mismatch `-1`.
- Trace-only transfer bootstrap is not identifiable: the Thue-Morse pair of dimension `2^(m-1)=2^K` has equal normalized traces through order `K` and differs at `K+1`; explicit positive rational `4x4` pair has spectra `{0,3,5,6}` vs `{1,2,4,7}`, traces `14,70,368` vs `14,70,416`, gaps `log(6/5)` vs `log(7/4)`.
- Finite loop moments do not determine the next loop: a positive four-atom class measure matches Haar `W_1..W_5` and differs at `W_6` by `+1/2`; minimal atoms `r_N=ceil((N+1)/2)`, three-atom `nu_3` gives `W_6=-1` (Gauss mismatch).
- Exact RG does not close on single-plaquette Wilson form in 2D: the Wilson-fit mismatch is `-x^4/24` at `j=1` and `-x^6/72` at `j=3/2`.
- Naive Schur-complement gap persistence is false: for every `epsilon in (0,1)` and `delta_S in (0,1]`, the relative-gap infimum is `0`; rational 2x2 witness `T=[[101/100,1/10],[1/10,1]]` has gap about `0.1812 < 0.99`; sharp scalar bound `rho_min(c)=2 sqrt(c(1+c))-2c`; the `(1-c)` bound holds iff `c>=1/3`. Even with fixed coupling `c>0` and `C=cS` saturated, multiplicity `>=2` in the eliminated block gives relative gap `< (1+c)/d -> 0`; the scalar bound is not stable under one extra eliminated mode.
- Extended RG closure: at order `x^4` the actual single-link marginal contains nonzero disjoint quadratic pair-loop products (coefficient `-1/12`, 12-link Fourier component), so linear pair-loop closure fails; at order `x^6` perfect-matching cubic pair-loop products have coefficient `1/24` (18-link component), so quadratic pair-loop closure fails. This is a formal-germ statement on finite tori at small `beta`; the all-coupling extended/global RG tail is `OPEN`.

---

## 4. Consumer cut-set and exact constants

- **E-contract:** `E <=> (B_*(x))` for every `x in [delta_10^max, x_*]` is proved conditional on quoted finite-volume inputs, with `D_*=2/137`, `C_*=1708/25`, `q_max=C_*D_*=3416/3425`, `delta_10^max=(25/1708)(3416/3425)^1024=9.8926626483e-4`, `delta_11^max=6.6861213784e-5 < 1/8192 < 1/4097 < delta_10^max < 13/5000 < x_*`, `x_* = 0.002711571818314...` the unique root of `Phi_*(x)=2/137`, `s_*=e^{x_*}-1=0.002715251454...`, rational alternative `x_0=13/5000` with `Phi_*(x_0)=0.013389842535 < 2/137`, and `log(1/q_max)=0.002631196`. `E` is a finite-volume statement and is not equivalent to the mass gap.
- **H2-contract:** `(H1)+(H2)_diag` gives `BP(n_k,varpi)` with `varpi=min(varpi_0,1/C_A)/Gamma` and exact finite-`n` rate `m(n)=varpi/(e^2 (2+1/n)^4 ell)`. Baseline `m_*=16 varpi/(625 e^2 ell)` is exactly `n=2` (attained, sharp for bounded `n_k`); improved `m_*^{imp}=varpi/(16 e^2 ell)` is the `n_k -> infinity` limit (factor `625/256=2.44140625`; baseline/improved `256/625=0.4096`).
- **Flux and terminal constants:** `q_* = f^{-1}(1/548) = 9.132425171340e-4` for `f(t)=2log(1+t)-log(1+t^2)`; flux gaps generic `log(1/q_*)=6.998509`, orbit-3 `8.097121`, exact sevenfold `8.944419`; factor-7 `8.9435/8.9444` withdrawn. `S1_5` is strictly stronger than `E`: counterexample `D=0.014596763<2/137` with `theta(l0/32)/s_5=2^(31/32)=1.957144>1`.
- **Terminal-landing constants:** `c=1/8192`, `delta=e^c-1=1.2207776338377108e-4`, `a_*=log(1/delta)=9.0108523115...`, `eps_c=log(1+delta^2)=1.49029802017345e-8`, `2c-1/4097=1/16781312`, `x_M=g^{-1}(1/4097)=1.220479662138e-4` with `g(X)=2X-log(1+(e^X-1)^2)` increasing only on `[0,ln2]` (`g'(1)=-0.3634576607`). `B°` does not imply `M°` at the same box.
- **Six OPEN actual-Wilson leaves (complete and sufficient, but NOT inclusion-minimal):** the consumer DAG has exactly two inclusion-minimal route requirements (`{E, SmithExistence, SmithOS}` and `{H2_diag, Def44, AC, SmithExistence, SmithOS}`) and five inclusion-minimal cut sets (`{SmithExistence}`, `{SmithOS}`, `{E,H2_diag}`, `{E,Def44}`, `{E,AC}`). The leaves are: (1) `E`/`(B_*(x))`/FVC equivalence class; (2) `(H2)_diag` along the straight-path dyadic tower with uniform `C_A` and summable product `Gamma`; (3) `Def.-44` diagonal limit existence and nontriviality `H != C Omega`; (4) uniform `Z`/AC regularity; (5) Smith existence stack (Balaban `(B1)-(B3)`, `(I1)` OPE, `(I2)` increment-birth/stress, `(SP)`/UV transfer, literal L10 containment); (6) Smith OS/Wightman extras (E1 covariance, E4 clustering, stress-tensor/OPE short-distance law, reconstruction). No route to the Clay mass gap avoids the relevant minimal cut set, and none of the leaves is proved for actual 4D SU(2) Wilson.

---

## 5. Decisive obstructions and killed false routes

1. **Finite-box gap is not volume-uniform:** massless free scalar on a torus has `Delta_s=pi/s -> 0`; one-box trace bound gives only `E_1 >= a_*/s -> 0`.
2. **Lattice-unit gap does not force finite mass:** a `2x2` stochastic transfer family has `gamma=log 2`, `Delta_N=N log 2 -> infinity`, yet physical correlations vanish (ultralocal continuum).
3. **Fixed-beta strong-coupling uniformity is the wrong quantifier:** uniform in `beta` forces an ultralocal limit; the principal-tuning quantifier is different.
4. **Single-link/single-plaquette closure is false:** already at order `beta^2` in 4D (`beta^2/8`, 15 six-link loops), and at every nonzero real coupling via `C_6(x)>0`.
5. **Bakry-Emery curvature certificate fails at weak coupling:** the linkwise coefficient is `2-6 beta`, negative for every `beta>1/3`; the sharpened global analysis gives `CD` only for `beta<1/12` and explicit horizontal failure for every `beta>1/8` at the fully frustrated critical point `U*`; the exact canonical-metric `beta_CD` lies in `[1/12,1/8]` and is `OPEN`.
6. **Single-plaquette heat-bath gap is only a benchmark:** exact gap `1-I_2(2x)/I_1(2x)`; finite-group `Z_2` local heat-bath gap drops from about `0.07280` at `L=2` to `0.05807` at `L=3`, and single-plaquette gap `1/2` is not a volume-uniform lower bound.
7. **Naive Schur-complement/DtN gap persistence is false** (Sec. 3.3), and Strategy-B DtN RG fails in every solvable toy with a fixed-coupling multiplicity no-go for any repair using only coupling/Schur-gap bounds; Wilson-specific cone/transfer lemmas remain `OPEN`.
8. **Nonabelian Griffiths and beta-monotonicity fail:** explicit 62-link SU(3) finite-torus counterexample at `M>=63`; no general use for SU(2).
9. **`g` monotonicity and CB1:** `g` is increasing only on `[0,ln2]`, and displayed CB1 in X form is false for `0 <= eps_* < eps_c`; repaired `(CB1-psi)` and `(CB1-X sharp)` with `2 delta - C >= eps_c`.
10. **External claims do not close the gap:** the newest finite-torus package remains conditional above coupling `0.3626` (orbit bound proved only to `0.3626`, local kernel replay open); Yates Hessian/LSI packages are unrefereed `CLAIMED`; certified SU(3) plaquette bounds at fixed coupling are not SU(2) and not a continuum/gap theorem; upper-endpoint decimal is `0.721947...`, not `0.721948...`; the adjoint/SO(3) `log 8` plateau is a model, not actual SU(2) Wilson.

- **Audit errata (all non-load-bearing, cumulative E1-E12; hostile audits 77/0 and 57/0):** the inherited blueprint Q2 displayed `Delta>=g` should be lattice-unit `gamma>=g` (or `Delta>=gN`) for `e^{-gN tau}` decay; its Lemma 2 spectral projection `P_[0,E]` must isolate the vacuum (`P_[0,m)=|Omega><Omega|`); its Theorem 1 proof line `[0,c)` should be `(0,c)`; one proof line in the repaired one-step Poincare equivalence is miswritten (statement true, repaired statement used); and the inherited curvature report's Corollary 4 single-link angle from `-I` gives `V(s)=6 beta(1+cos s)` (the `-6 beta` critical-point curvature survives). A Schur-witness proof display should read `1/y=m/(m+2)<1`; the prior star-kernel coupling labels `beta_W=4x` are twice the canonical `beta=2x`; and the prior global curvature constants `5`, `-30 beta`, `[1/15,1/3]` are non-sharp and superseded by the global Hessian analysis (`4`, `-24 beta`, `[1/12,1/8]`). Minor prose errata: one report printed 72 checks where the actual log and rerun give 70; one report misstated one higher Taylor coefficient of `phi` while its tests use the correct alternating-sign identity. All substantive theorems survive.

---

## 6. External triage summary (no unverified copying)

Top-five concrete attack list carried by the campaign: (A1) force the two hypotheses of the finite-torus certificate and the open coupling strip `>0.3626` into the `(UG-W)` quantifier; (A2) reconcile invariant-sector Hessian/LSI identities with the finite-volume `2-6 beta` curvature ceiling and the `[3/16,1/3]` band; (A3) port the exact rational dual-certificate architecture for SU(3) plaquette bounds to actual SU(2) Wilson at `beta~1` on `L=4,5,6`; (A4) mechanical scan for nonabelian Griffiths/beta-monotonicity or real-trace axial correlator rate misuse; (A5) insert the `q=8` adjoint/SO(3) sector slack into box/toron budgets and enforce centre sensitivity. Each item names the external credit, licence/cite-only status, internal anchor, action and kill criterion.

---

## 7. Reproducibility and scope

- Independent pure-stdlib exact checks: campaign synthesis script **54 PASS / 0 FAIL** (exact rational arithmetic plus 60-digit decimal for `eps_c`, covering the exact C25 model theorems, single-link decimation, terminal/CB1 constants, curvature ceiling, E/H2/flux/S1_5 constants, Schur no-go, and the repaired cutoff-scaling transfer families).
- Owner check suites independently reviewed and replayed where landed: repaired constructive-chain suite 27/0 (independent referee rerun 27/0 and replica 18/0); all-coupling single-link no-go suite 25/0 (rerun 25/0 and replica 11/0) with corroborating independent proof 45/0 (rerun 45/0); extended pair-loop closure suite 44/0; global Hessian/sharpened curvature suite 70/0 (rerun 70/0, replica 16/0) and cross-check/centre-class suite 23/0; two-state classification suite 64/0; hostile audit suites 77/0 and 57/0; boundary suite 71/0; consumer v2 suite 62/0; Lean core 107 kernel-checked theorems (standard axioms only, zero sorry) plus 130/0 Python checks; Strategy-B DtN suite 692/0; star-kernel certification 38/0 with 18 rejected corruptions; external triage suite 32/0 (independently replayed).
- Clean-rerun certificate: 19 hash-pinned suites reproduce in fresh isolated directories with 19/19 targets passing, 1,923/1,923 checks passing, 19/19 single-token tamper tests caught, 38/38 clean runs byte-identical, all companion-log byte matches and all static import/I/O audits clean. Scope remains finite-volume/model/finite-group/consumer checks; no continuum or gap theorem is certified.
- Independent referee table: all seven strongest sibling computational results pass black-box rerun; from-scratch replicas pass 18/18, 11/11 and 16/16; the only issues found are the prose/count errata listed above. A ledger/fidelity audit independently re-derives 102 inherited and in-wave constants with zero mathematical failures; prior-wave reports that landed in parallel overlap some results and are treated as independent re-derivations/sharpening rather than first landings.
- Every accepted statement is labelled and scope-typed. No finite-volume, finite-state, model, finite-group or conditional result is presented as an actual 4D SU(2) Wilson existence or mass-gap theorem.

**Final status.** Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap and the Clay problem remain **OPEN**. The decisive next targets are a proof or refutation of `(UG-W)_sub(c)` along a principal-tuning subsequence paired with `(NT-W)`, the `(E-OS)_sub` existence/OS package, the exact canonical-metric `beta_CD` in `[1/12,1/8]`, quotient-curvature and non-curvature stochastic routes, and closure or refutation of the six-leaf consumer cut-set.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
