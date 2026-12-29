# Consumer Contract v3 for E, the Mass Gap, and H2: Repaired Draft Audit, Inverse Seed Thresholds, Corrected Channel Margin, and Cross-Route Constants

## Summary

This report delivers a consumer-ready, scope-locked package for the conditional E-seed (terminal clustering / mass gap), the two mass-gap routes, and the H2 compression frontier. It repairs an unfinished earlier draft contract whose checker fails 10 of its 453 self-checks, replaces the coarse seed card by an exact-optimal dyadic transfer with an inverse seed-threshold theorem, compares the certified constants of the two mass-gap routes, and propagates a Taylor-order correction to the weighted OPE channel margin (`kappa<2`, not `kappa<1`). All statements are exact rational/algebraic/kinematic theorems or source-locked conditional implications. No actual four-dimensional SU(2) Wilson input is proved or refuted; `(I1)`, the weighted density floor, the residual-frame OPE with coincident `{0,4,5}` subtraction, `(I2)`, `E`, the seed `D_N<=2/137`, `(H2)`, scalar/full Wightman reconstruction, the mass gap, and the Clay problem remain open.

All finite certificates below were recomputed with a deterministic pure-standard-library Python script; every reported bracket and inequality is exact rational arithmetic. The final check log records 375 passed checks and 0 failures.

## 1. Repair of the draft consumer contract

An earlier draft consumer checker had no accompanying report. Rerunning it produces **443 passed / 10 failed** checks. All ten failures are test or graph-model defects; no numerical constant is wrong:

1. The `q_n n` monotonicity grid includes `n=1`, where `q_1*1=81 > q_2*2=625/8`; the exact statement holds for every `n>=2`.
2. A boundary-threshold sample uses `a=1`, so `K_delta^*=n_0(1-a)^2/2=0` is asserted positive; `K_delta^*>=0` always, and is positive for `a<1` (for example `9/8` at `n_0=3,a=1/2`).
3. The separator coefficients are asserted decreasing, but `c_b=(1-b^{-2})^2/4` is strictly increasing for `b>=2`: `c_2=9/64`, `c_4=225/1024`, `c_8=3969/16384`, with limit `1/4`.
4. The 21-node DAG omits the edge `SEED -> H`, breaking the `GAP_H` and `RECON` ancestor/root checks. Adding it gives `GAP_H` ancestors `{H,SEED}`, `GAP_H` roots `{SEED}`, and `RECON` roots `{BAL,SEED,I2}`.
5-10. The refined DAG keeps a thematic `I1_EXT -> OPE_EXT` edge while expecting the four-node `CHANNEL_IB` source set. In the AND-parent model `CHANNEL_IB <- {I1_EXT,OPE_EXT,SUB,FLOOR}` has four roots and every one is a single-node cut; in the thematic-edge model the graph roots are three (`{I1_EXT,SUB,FLOOR}`), while `OPE_EXT` is still a single-node cut because excluding it makes `CHANNEL_IB` underivable. All four named hypotheses are load-bearing in either presentation.

The repaired checker certifies both presentations and reproduces each original failure alongside its corrected assertion.

## 2. E-card: exact-optimal transfer and inverse seed thresholds

Put `rho(u)=(6+u)/(6-2u)`, `y(u)=u rho(u)`, `g(u)=y(u)^2/(2-y(u)^2)`, `phi(u)=2u+g(u)`. For a seed threshold `s`, the greedy four-step tuple is `b_k=phi^k(s)/s`, `c_k=g(phi^k(s))/s^2`, with
```
C_opt(s)=8c_0+4c_1+2c_2+c_3,       q(s)=s C_opt(s)=sum_{k=0}^3 2^{3-k} g(phi^k(s))/s.
```
`C_opt(s)` is the exact minimum over admissible four-step scalar-envelope tuples at threshold `s`. At `s_*=2/137`:
- `C_opt(2/137)` is an exact rational with a 1449-digit numerator and 1447-digit denominator, bracketed by `681822091741/10^10 < C_opt < 681822091742/10^10` (`68.18220917410440074478...`).
- `q_opt=(2/137)C_opt` satisfies `995360717870137/10^15 < q_opt < 995360717870138/10^15` (`0.99536071787013723715...`), and `1-q_opt>463/100000`.
- Exact rational enclosure: `465007/10^8 < -log q_opt < 465008/10^8`, i.e. `0.00465 < -log q_opt < 0.00465008`. Hence `-log q_opt > 93/20000 > 29/6250 > 23/5000 > log(3425/3416)`.
- Therefore, under the open seed hypothesis `sup_{N>=K} D_N(h;ell_0) <= 2/137`, the greedy tuple at `s_*` yields gap rate
  `gap >= ell_0^{-1} log(1/q_opt) > 93/(20000 ell_0)=0.00465/ell_0`.
  The earlier printed bounds `m >= ell_0^{-1} log(3425/3416)` and `23/(5000 ell_0)` are strictly improved; the comparison constants `C_*=1708/25`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, and `log(3425/3416) in (26311/10^7,26312/10^7)` remain valid.

The function `q(s)` is continuous and strictly increasing on its domain, with `q(0+)=0`; its unique root `q(s_opt)=1` is bracketed by
```
14658165750861829/10^18 < s_opt < 14658165750861830/10^18,   s_opt=0.014658165750861829...
```
and the ordering `2/137 < 25/1708 < s_opt < 1466/100000 < 6250/426149 = 1/C_new` holds. A four-step scalar-envelope certificate exists at threshold `s` iff `s<s_opt`.

### Theorem (inverse seed threshold)

Fix any target gap rate `g>0`. There is a unique `s_g in (0,s_opt)` with `-log q(s_g)=g`. For any defect bound `delta := sup_{N>=K}D_N(h;ell_0) in (0,s_opt)`, the optimal four-step envelope certifies a gap rate `>=g/ell_0` if and only if `delta <= s_g` (strict `>` rate iff `delta<s_g`). The threshold `s_g` is strictly decreasing in `g`.

*Proof.* `q` is continuous and strictly increasing from `0` to `1` on `(0,s_opt)`, so `-log q` is continuous and strictly decreasing from `+infinity` to `0`; existence and uniqueness follow from the intermediate value theorem. The greedy tuple at threshold `delta` is admissible and gives `m=ell_0^{-1}log(1/q(delta))`; monotonicity of `q` gives the iff, and strict monotonicity in `g` follows. ∎

Certified width-`10^{-12}` brackets (each verified by exact rational signs `-log q(lo)>g>-log q(hi)` using the positive series `-log(1-x)=sum x^k/k` with `k<=14` and geometric tail bound `x^15/(15(1-x))`):

| target rate `g` | bracket for `s_g` | decimal | relation to `2/137` |
|---|---:|---|---|
| `93/20000 = 0.00465` | `[14598541131/10^12, 3649635283/250000000000]` | `[0.014598541131, 0.014598541132]` | above by more than `9/10^10` |
| `29/6250 = 0.00464` | `[7299334567/500000000000, 2919733827/200000000000]` | `[0.014598669134, 0.014598669135]` | above |
| `23/5000 = 0.00460` | `[3649795289/250000000000, 14599181157/10^12]` | `[0.014599181156, 0.014599181157]` | above |
| `1/200 = 0.00500` | `[14594061623/10^12, 1824257703/125000000000]` | `[0.014594061623, 0.014594061624]` | below |
| `1/100 = 0.01000` | `[290603927/20000000000, 14530196351/10^12]` | `[0.014530196350, 0.014530196351]` | below |

The brackets are strictly ordered as `g` increases. In particular, the `2/137` seed is not tight for the certified target `93/20000`: it has certified slack of about `9.86*10^{-10}` in the defect threshold, while targets `1/200` and `1/100` require strictly smaller seed bounds.

## 3. Mass-gap routes and certified constant comparison

**Route A (via `E`/`H`).** `H` gives `ker H=C Omega`, `spec H subset {0} U [m,infinity)` and coordinate clustering at rate `m/2`; adding `(I2)` gives the joint spectrum and scalar-sector Wightman reconstruction on `H_0` for fields `D_0`. With the exact optimal seed certificate, `m >= ell_0^{-1} log(1/q_opt) > 93/(20000 ell_0)`.

**Route B (Wall-II via H2/BP).** Under `(H2)_diag`/`BP(n_0,varpi_0)`, uniform `C_A`, suffix bound `prod_{i=j}^k C_{B,i}<=Gamma`, splitting constants, diagonal limit/nontriviality, and uniform `Z_k`/AC regularity:
```
varpi = min(varpi_0,1/C_A)/Gamma,
m_*   = 16 varpi/(625 e^2 ell)      (official),
m_imp = varpi/(16 e^2 ell)          (improved for n_k -> infinity),
m_imp/m_* = 625/256 = 2.44140625.
```
The level-uniform SDPI form has `K=K_beta+K_delta/m`, `Gamma_inf<=e^{K/n_0}`, boundary threshold `K_delta^*=n_0(1-a)^2/2`, boundary optimum `u=2,m=1-a`, and interior optimizer `m^*=(c+sqrt(c^2+4c(1+a)))/2` with `c=K_delta/n_0`. Also `q_n=(2+1/n)^4` satisfies `q_2=625/16`, `q_1=81>625/16`, `q_n` decreasing for `n>=2`, `q_n n` strictly increasing for `n>=2`, and `q_n n<=(625/16)ell` for `2<=n<=ell`, so `m_n>=m_*`. Route B is independent of `E`.

**Theorem (Route A dominates Route B constants at equal scale).** Let `ell_0=ell` be the common coarse scale and `0<varpi<=1/2` (as in the Cor.102 form `varpi=min(1/2,1/C_A)/Gamma`). Then
```
m_A(Route A, seed 2/137) > 93/(20000 ell) > 1/(32 e^2 ell) >= m_imp(Route B) > m_*(Route B).
```
*Proof.* Since `varpi<=1/2`, `16varpi/(625e^2ell)<=8/(625e^2ell)` and `varpi/(16e^2ell)<=1/(32e^2ell)`. Using only `e^2>7` (immediate from `e^2=1+2+2+4/3+2/3+4/15+...=7+4/15+...`): `8/(625e^2)<93/20000` iff `160000<58125e^2`, and `58125*7=406875>160000`; `1/(32e^2)<93/20000` iff `20000<2976e^2`, and `2976*7=20832>20000`; and `8/625<1/32`. ∎

This compares certified numerical lower bounds only, not logical implications or optimality of Route B, and neither route's actual-Wilson hypotheses are proved.

## 4. H2 card

**Compression theorem.** With `Pi=R'` the fine gauge average on a finite torus, `L^2(mu')=A' (+) A'^perp`, `A'=Ran Pi`. The full-space inequality `L' >= C_A^{-1}P + C_B^{-1}T_c` is equivalent to the compressed inequality on `A'` together with `C_A >= 1/lambda_min^perp`, where `lambda_min^perp=inf sigma(L'|_{A'^perp})`. Hence
```
C_A^{min,full} = max(C_A^{min,gi},1/lambda_min^perp),
C_B^{min,full}(C_A) = C_B^{min,gi}(C_A) for C_A >= 1/lambda_min^perp,
```
and no `C_B` works below that floor; Schur data are unchanged. `lambda_min^perp<=1`; at product Haar `lambda_min^perp=1`, and the 4D `beta=0` proper-cube inflation is exactly `(n'+2)/n'` in `C_A` and nothing in `C_B`. This is a `beta=0` product-Haar statement, not a Wilson theorem.

**Constrained-class separators.**
- For every nontrivial finite group `G`, the full-support layered pure-link `G`-model has `E=0`, coarse `(H1) BP(n_0,1)`, rank-one temporal transfer and reflection positivity, yet `C_A Gamma >= (1-b^{-2})^2 m^2 (L_0/n_0)`. At `m=1/2` the coefficient is increasing in `b>=2` (`9/64`, `225/1024`, `3969/16384`, limit `1/4`) and diverges along dyadic `L_0=2^j` for every fixed `b`. Adding `BP_loc(n',15/16)` does not help in the layered models.
- For every nontrivial finite `G`, the flat-coarse Haar-refinement law has `(H2)` constants `(1,1,1)`, `BP_loc(n_k,1)`, and exact defect `D(G)=15log(N_G/|G|)` with `N_G=|Hom(Z^4,G)|>=4|G|-3>=5/2`. Certified: `13.74<15log(5/2)<13.75` and `15log(5/2)>2/137`. Thus `(H2)_diag+BP_loc` does not imply `E`.
- `(H1)+(H2)_diag+BP_loc => E` is unrefuted in the flat family (a single holonomy conjugacy class gives `D<=0`).
- Low-dimensional/testbed constants (the 2D Z2 `4x4->2x2` frontier `(1/2,1/4)`, twisted/flux tables, Gaussian models) are finite/testbed results only. `C_B^{min}=1` is a uniform large-torus infimum, not a fixed-torus bound; the exact `4x4` Z2 testbed has `C_B^{min}=1/4`. Actual-Wilson `(H2)` on `A'` at `beta_W>0` remains open.

## 5. Corrected channel margin and consumer propagation

For Taylor order `m`, weighted residual order `w`, channel dimension `d`, weight-floor loss `s_j^{-kappa}` and damping `a^theta`, the step-`j` contribution carries `L^m s_j^{m+d-w}` (from the exact Taylor-order raw table), giving raw factor `R_m(w,d)=a^{w-7+theta}L^m sum_j s_j^{m+d-w-kappa}` and exponent
```
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta).
```
The earlier formula `max(7-w-theta,7-d+kappa-theta)` is the `m=0` specialization only. Exact checks: at `m=1,w=6,d=6,kappa=0`, `R_1=a^{-1}L(1-a)/(L-1)=R_0(7,6)`; at `kappa=3/2`, `R_1` scales as `a^{-3/2}` (exponent `3/2`), whereas the old formula predicts `5/2`. Exact sums were verified for `L=16`, `N=1..5`, and `kappa in {0,1/4,1/2,3/4,1,5/4,3/2,7/4}`.

After exact `{0,4,5}` subtraction and B4 order-zero elimination, the surviving worst channels are order-zero `d>=7` (`w=7`) with exponent `max(0,kappa)` and first-order `m=1` channels at every even `d>=6` (`w=6`, nonzero under `B4`, `SO(4)` and `O(4)`) with worst `d=6` exponent `max(1,kappa)`. Hence
```
sigma_fixed(kappa) = max(1,kappa),      sigma_fixed(kappa)<2  iff  kappa<2.
```
At `kappa=0` this is the familiar unweighted `sigma=1`; for `0<kappa<=1` it remains `1`; for `1<kappa<2` it equals `kappa`. The per-step `(IB_eta)` tolerance is `kappa+eta <= m+d-5+theta`, i.e. `kappa+eta<=2` for both critical channels, so the exact window is `(0,1)` for `0<=kappa<=1` (the `(FT1)` range caps `eta<1`), and `(0,2-kappa]` if the net log power `Q<=0`, otherwise `(0,2-kappa)`, for `1<kappa<2`. The `sigma=0` upgrade is rejected; removing or subtracting the first-order `d_C=6` channel alone does not lower `sigma_fixed` because other `m=1` even-`d>=8` channels and order-zero `d=7` sustain `max(1,kappa)`.

**Consumer consequences.**
1. Any consumer line stating `sigma=1+kappa, kappa<1` is superseded: use `sigma_fixed(kappa)=max(1,kappa)` with threshold `kappa<2` (unweighted `sigma=1` at `kappa=0` is unchanged).
2. The exact atom-mass quantile-floor criterion is accepted: feasibility is equivalent to `Q_j(1-eps)>=c s_j^kappa(log)^K`, with sharp constant `C_*=f_j/Q_j(1-eps)`. Under the corrected margin its positive floor exponent condition is **`kappa_eff(eps):=limsup_j log Q_j(1-eps)/log s_j < 2`**, not `<1`.
3. The scale-adaptive criterion shifts from `m(kappa(m)+eta-1)` to `m(kappa(m)+eta-2)`: for physical-scale profiles `kappa(m),P(m),K(m)`, the corrected sufficient/necessary criterion in the deterministic channel model is
   `sup_{m>=1} [ m(kappa(m)+eta-2) + (P(m)-K(m)) log_L(1+m log L) ] < infinity`,
   uniformly in coarse scale, with the endpoint modified by log powers as before. Constant `kappa` recovers `eta<=2-kappa` if `P<=K` and `eta<2-kappa` if `P>K`, intersected with `(0,1)`, so `kappa<2` is exactly the nonempty-window condition.
4. Consumer graph frontiers are unchanged; only the floor leaf exponent bound changes from `<1` to `<2`.

## 6. Scope and erratum register

- **Weight-6 multiplicity scope.** Ambient `V6big` (dim 780) gives first-order multiplicity 1373; the bosonic quotient (dim 590) gives 1048; the actual gauge-invariant dictionary `V6` (dim 500) gives `B4` 889 = 36+473+380, `SO(4)` 234, and `O(4)` 120. Kernel: `1373-889=484=159+325`; module kernel `780-500=280=6*15+190`. All three symmetry groups leave the channel nonzero, so only nonzero (not the exact value) is load-bearing for the margin; 1373 is ambient-only and 1048 is the bosonic-quotient value.
- **Density floor.** Exact cubical plaquette count `N_P=6n^2(n+1)^2<=24n^4`; safe band `e^{-2beta N_P}<=rho_B<=e^{2beta N_P}`; positivity-only worst-case floor `e^{-12beta n^2(n+1)^2}>=e^{-48beta n^4}`. The old `768 beta n^4` constant is loose by a factor 16 generally and up to 64 on cubes; the claimed Jensen lower bound `e^{-beta N_P}` is false (single-plaquette witness `U_p=-I`). The Gaussian-determinant small-field obstruction is retracted; the bounded-action floor is a worst-case guarantee only, not a no-go on the quantile floor. The surviving open floor leaves are the quantile floor (`kappa_eff<2`), a large-field mass lower bound, and chart control.
- **Reconstruction and frame covariance.** Wightman reconstruction is scalar-sector `D_0` only. Frame covariance/E1 requires one `E` alternative, one `I2` alternative (direct or via the four-root refinement), and the three extra frame inputs (two-frame Schwinger-Dyson, Ward on frame lists, annulus analyticity on frame lists), giving minimum cut cardinality 5; all-frame lists additionally require `LIST_EXT` (minimum 6). The literal reconstruction theorem statement omits `(I2)`, which enters through `E1`.
- **`(I1)` non-ancestry.** `(I1)` is needed only on the OPE word branch; Ward/F3 use `(I2)` only, and reconstruction uses `(I2)+H`.
- **H2 and toy locks.** Physical H2 lives on `A'`; full-space H2 differs by the exact floor `C_A>=1/lambda_min^perp`. Testbed and constrained-class separators are never actual-Wilson theorems; `C_B^{min}=1` is a large-torus infimum only.
- **Boundary errata carried.** Exact minimal terminal-normalized tower-floor constant is `C_min=max_{0<=j<=N,A} f_j(A)/q_{j,N}(A)` (0 if all floors are 0), not `max(1,max f/q)`; the three-child `(p=5/12;1/6,1/6,1/12)` example has `CP=9/25`, `q=3/20`, `C_min=1/3`; the prior reverse-ratio quantity is not the `L^1->L^q(w)` operator norm; the continuous maximizer of `F(N)=L^{-delta N}(1+N log L)^Q` is `N_c=(Q/delta-1)/log L`; and pointwise `kappa(m)<2` is insufficient without uniform coarse-scale growth control (e.g. `kappa(m)=2-1/m` fails every fixed `eta>0`). Minimax boundary constants: `U_2(1)=(101-14sqrt7)/108 in (9/16,19/32)` and `U_2<=1427/3822=3/8-25/15288` at `C=1/2`.
- **Independent of `(I2)`.** `E` is not implied by `(I2)` or by the OPE refinement; Route A and Route B remain separate.

None of these results discharges an actual four-dimensional SU(2) Wilson input: `(I1)`, the extended OPE input, exact coincident subtraction, the quantile floor, `(I2)`, `E`/Hypothesis 10.16, the seed, `(H2)`/`(H2)_diag` on `A'`, `(H1)`, `BP_loc`, frame `E1` extra inputs, sharp-time fields, scalar/full Wightman reconstruction, the mass gap, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
