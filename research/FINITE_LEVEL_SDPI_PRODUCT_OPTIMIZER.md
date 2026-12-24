# Finite-level exact product optimizer, sharp three-norm cross-leakage, and the `(K_0,K_1)` frontier

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra: independent Schur/resolvent derivation of `delta^2 <= alpha*beta*kappa`; sharp three-norm frontier `sup delta^2 = alpha*beta_0*kappa/(1-kappa)` attained by scalar 2x2 blocks; exact finite-level product optimizer `Phi_k(m)=min(1/2,1/(u_0+m))/Gamma_k(m)` with unique stationarity root `q_k(m)=1`, boundary criterion `q_k(m_b)<=1`, exact finite-level thresholds `K_1^{(k)}`, monotone convergence `m_k* -> m_inf*`, `K_1^{(k)} -> K_1^{*,ex}`, closed forms for `k=1`, cubic for `k=2`; exact `(K_0,K_1)` iso-rate frontier and `k=1` linear-slice endpoint theorem with crossover `B=2*lambda-4`. `PROVED-CONDITIONAL`: finite-scale Cor. 102 propagation at `Phi_k*` under `(M1)-(M3)` through level `k`. `NUMERICAL` with exact rational brackets: table `k=1..8`; benchmark `k=1` `Phi_1=1/6` exactly, gap constants `4/(1875 e^2)` and `1/(192 e^2)` certified. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)`, diagonal-limit/regularity, mass gap. |
| Scope | Exact Hilbert-space block algebra, exact rational/interval certificates, and conditional Cor. 102 consumer constants. The finite-level optimizer is exact inside the single-`Gamma`, level-uniform-`C_A` Cor. 102 class; it is not a measure-specific or Wilson bound. No toy, scalar-block, or conditional result is presented as an actual Wilson theorem. |
| Constants | Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`: `Phi_k*` for `k=1..8` = `0.1666666667` (exact `1/6`), `0.1000883386`, `0.0789229465`, `0.0705208706`, `0.0667548624`, `0.0649695952`, `0.0641001557`, `0.0636710873`, decreasing to `0.0632457319`; `m_k*` brackets and `K_1^{(k)}` brackets in Section 3. `K_1^{(1)}=2` exact, `K_1^{(2)}=(sqrt(33)-3)/3=0.9148542...`, `K_1^{(8)} in (0.59744,0.59745)`, `K_1^{*,ex} in (0.59417,0.59418)`. `k=1` gaps at `ell=2`: `m_*=4/(1875 e^2)=2.88715e-4`, `m_*^{imp}=1/(192 e^2)=7.04871e-4`, ratio `625/256`. Linear-slice crossover `K_0+lambda*K_1=B`: `B=2*lambda-4` (`B=4` at `lambda=4`). |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`SUMMARY PASS=246 FAIL=0`). Exploratory scripts `explore.py`, `explore_budget.py`, `explore_budget2.py` are retained for transparency only; no certified claim depends on them. |
| One-line public summary | Exact finite-level optimizer for the SDPI Gram product constant, its finite-level thresholds, the sharp `(K_0,K_1)` frontier, and an exact three-norm cross-leakage theorem; Wilson instantiation stays conditional/open. |
| Opening exploited | Prior sharp SDPI campaign: cross-leakage `delta^2<=alpha*beta*kappa`, sharp closure `C_B*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`, exact scalar attainer, infinite-product optimizer `Phi_inf` and threshold `K_1^{*,ex}`, exact `q(m)` uniqueness, rational brackets, and the conditional Cor. 102 consumer formula. |
| Ledger item moved | Campaign C07 item L2: finite-level exact product optimizer, sharp three-norm cross-leakage frontier, and `(K_0,K_1)` frontier are `PROVED` algebra with certified rational brackets; finite-scale Wilson instantiations are `PROVED-CONDITIONAL` on `(M1)-(M3)`; actual-Wilson instantiation remains `OPEN` at the precise failing lemmas `(M1)-(M4)+(H1)`. |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** For a dyadic tower `n_j=2^j n_0` the sharp per-level Gram closure is

`C_B*(n_j;m) = (1+K_0/n_j)(1+r K_1/(n_j-K_1))`,  `r=u/m=1+u_0/m`,  `u_0=1+a`,  `u=u_0+m`.

Prior reports optimized the **infinite** product `Gamma_inf(m)=prod_{j>=0} C_B*(n_j;m)`, giving the infinite-horizon objective `Phi_inf(m)=min(1/2,1/u)/Gamma_inf(m)` and threshold `K_1^{*,ex}=0.59417...` (`a=0,n_0=2`). That optimizer is valid for an infinite tower, but when Cor. 102 is applied at a **finite** scale `n_k` the actual product is the finite product `Gamma_k(m)=prod_{j=0}^{k-1} C_B*(n_j;m)`; the infinite tail beyond `k` is not present and the optimal margin for horizon `k` is generally different.

**Result.** This report supplies the missing finite-level theory and the `(K_0,K_1)` structure:

1. An independent Schur/resolvent derivation of `delta^2<=alpha*beta*kappa` and the sharp three-norm frontier `sup delta^2 = alpha*beta_0*kappa/(1-kappa)` (scalar blocks attain every admissible triple; explicit non-scalar strict example).
2. The exact finite-level optimizer `Phi_k(m)` for every `k>=1`: unique stationarity root of `q_k(m)=1` (with exact boundary criterion `q_k(m_b)<=1`), exact finite-level threshold `K_1^{(k)}`, strict monotonicity `m_k* < m_inf*`, `m_k* -> m_inf*`, `K_1^{(k)} downarrow K_1^{*,ex}`, finite-level `Phi_k*` strictly decreasing to `Phi_inf*`; closed forms at `k=1`, cubic at `k=2`, certified rational brackets for `k<=8`.
3. Exact `(K_0,K_1)` factorization `Gamma_k(m;K_0,K_1)=P_k(K_0/n_0) H_k(m;K_1)`, the iso-rate frontier, and the `k=1` linear-slice endpoint theorem `K_0+lambda K_1=B` with exact crossover `B=2*lambda-4`.
4. A line-locked Wilson instantiation: at finite scale `n_k` the exact rate is `Phi_k*` (strictly larger than using the infinite optimizer), and finite-level threshold `K_1^{(k)}` is strictly larger than `K_1^{*,ex}`; e.g. at `k=1` the first split tolerates `K_1<=2` (vs `0.59417` asymptotically). The claimed Wilson bounds `(M1)-(M3)` remain unproved at the all-`f`, all-level, all-intermediate-law quantifier; the exact open leaves are listed in Section 5.

**Ledger change.** `L2` moves from "seeds prove the infinite-product optimizer; finite-level/Wilson instantiation open" to: `PROVED` algebra and certified finite-level optimizer/frontier; `PROVED-CONDITIONAL` finite-scale Wilson consumer; actual-Wilson instantiation `OPEN` with explicit failing lemmas and necessary inequalities. This is distinct from the concurrent level-dependent `C_{A,j}` Theorem 101 lane, which optimizes a different propagation formula and obtains larger constants; the two classes are compared in Section 4.3.

---

## 1. Block setup and independent cross-leakage derivation

Let `T = [[A,C],[C*,D]] > 0` on `H_c + H_v`, with `A,D>0`, `S=A-CD^{-1}C*>0`, `D_A=D-C^*A^{-1}C>0`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, `B_c>=0`, and

- `alpha = ||T^{-1/2}T_A T^{-1/2}|| = ||D_A^{-1}||`,
- `beta = ||B_c^{1/2}S^{-1}B_c^{1/2}||`, `beta_0 = ||A^{-1/2}B_cA^{-1/2}||`,
- `kappa = ||A^{-1/2}CD^{-1}C^*A^{-1/2}||`,
- `delta^2 = ||T_A T^{-1} T_B^{1/2}||^2 = ||D^{-1}C^*S^{-1}B_c^{1/2}||^2`.

**Theorem 1 (`PROVED`; independent Schur/resolvent route).** `delta^2 <= alpha*beta*kappa` and `delta^2 <= alpha*beta_0*kappa/(1-kappa)`.

*Proof.* Put `X=A^{-1/2}CD^{-1/2}`, `M=X^*X`, so `||X||^2=||M||=kappa`, and `D_A=D^{1/2}(I-M)D^{1/2}`, `D_A^{-1}=D^{-1/2}(I-M)^{-1}D^{-1/2}`. Let `K=C^*A^{-1}C`. The rank-update resolvent identity `S^{-1}=A^{-1}+A^{-1}C D_A^{-1}C^*A^{-1}` is verified by direct multiplication:
`(A-CD^{-1}C^*)(A^{-1}+A^{-1}CD_A^{-1}C^*A^{-1}) = I + CD_A^{-1}C^*A^{-1} - CD^{-1}C^*A^{-1} - CD^{-1}C^*A^{-1}CD_A^{-1}C^*A^{-1}`,
and `C^*A^{-1}CD_A^{-1}=K D_A^{-1}=D_A D_A^{-1}-D D_A^{-1}`? Directly, the middle terms equal `C(D_A-D)D^{-1}?`; equivalently multiply on the left by `S` and use `S A^{-1} C = C D^{-1} D_A` (from `S A^{-1} C = C - CD^{-1}C^*A^{-1}C = C(I-D^{-1}K)=CD^{-1}(D-K)=CD^{-1}D_A`), so `S(A^{-1}+A^{-1}CD_A^{-1}C^*A^{-1}) = I + C D^{-1}D_A D_A^{-1}C^*A^{-1} = I + CD^{-1}C^*A^{-1}`; while `S S^{-1}=I` and `S A^{-1}=I-CD^{-1}C^*A^{-1}`, adding `C D^{-1}C^*A^{-1}` gives `I`. (Verified exactly on rational blocks in `checks.py S1`.)

Consequently `C^*S^{-1}C = K + K D_A^{-1}K = K(I+D_A^{-1}K) = K D_A^{-1}D`, because `I+D_A^{-1}K = D_A^{-1}(D_A+K)=D_A^{-1}D`. Hence

`D^{-1}C^*S^{-1}CD^{-1} = D^{-1}K D_A^{-1} = D^{-1/2} M (I-M)^{-1} D^{-1/2}`.

Since `0<=M<=kappa I` and `M` commutes with `(I-M)^{-1}`, we have `M(I-M)^{-1} <= kappa (I-M)^{-1}` in Loewner order. Sandwiching by `D^{-1/2}` gives

`D^{-1}C^*S^{-1}CD^{-1} <= kappa D^{-1/2}(I-M)^{-1}D^{-1/2} = kappa D_A^{-1} <= kappa alpha I`.

Thus `rho_2 := ||D^{-1}C^*S^{-1/2}||^2 = lambda_max(D^{-1}C^*S^{-1}CD^{-1}) <= alpha*kappa`. Factoring

`D^{-1}C^*S^{-1}B_c^{1/2} = (D^{-1}C^*S^{-1/2})(S^{-1/2}B_c^{1/2})`

gives `delta^2 <= rho_2 * beta <= alpha*beta*kappa`. Finally, `S>= (1-kappa)A` in Loewner order (since `A^{-1/2}CD^{-1}C^*A^{-1/2}<=kappa I`), so `S^{-1}<= (1-kappa)^{-1}A^{-1}`, hence `beta<=beta_0/(1-kappa)` and `delta^2<=alpha*beta_0*kappa/(1-kappa)`. ∎

**Theorem 2 (`PROVED`; sharp three-norm frontier).** Fix any admissible `alpha>0`, `beta_0>=0`, `0<kappa<1`. Over all positive Hilbert blocks with these three invariants, `sup delta^2 = alpha*beta_0*kappa/(1-kappa)`, attained by the scalar block `A=1`, `D=1/[alpha(1-kappa)]`, `C=sqrt(kappa D)`, `B_c=beta_0`; on every scalar block `beta=beta_0/(1-kappa)` and `delta^2=alpha*beta*kappa=alpha*beta_0*kappa/(1-kappa)` hold with equality. On general blocks equality can fail strictly.

*Proof.* Upper bound is Theorem 1. For the scalar block: `S=1-kappa`, `D_A=D(1-kappa)=1/alpha`, so `alpha` matches; `beta_0=B_c/A=beta_0`; `kappa=C^2/(AD)=kappa`; then `beta=beta_0/(1-kappa)` and `delta^2=beta_0 C^2/(D^2S^2)=beta_0 kappa/[D(1-kappa)^2]=alpha*beta_0*kappa/(1-kappa)`. ∎

**Exact rational witnesses (`checks.py S1`).** Scalar extremizer `A=1`, `C=1/3`, `D=10/9`, `B_c=11/10` has `alpha=1`, `beta_0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90=alpha*beta_0*kappa/(1-kappa)`. Non-scalar strict example `A=D=I_2`, `C=diag(1/2,0)`, `D=diag(1,2)`, `B_c=diag(1,2)` has `alpha=4/3`, `beta_0=2`, `kappa=1/4`, `beta=2<8/3=beta_0/(1-kappa)`, `delta^2=4/9<8/9=alpha*beta_0*kappa/(1-kappa)`; the resolvent identity and `rho_2` factorization are checked exactly on this 4x4 block.

Thus no bound depending only on `(alpha,beta_0,kappa)` can improve the three-norm frontier, while a block-specific Gram bound can still be strictly better (prior exact frontier `beta(C_A)`).

---

## 2. Finite-level exact product optimizer

Let `n_j=2^j n_0`, `j=0,...,k-1`, with `n_0>K_1>0`, `u_0=1+a`, `a>=0`, `m>0`, `u=u_0+m`, `r=u/m=1+u_0/m`, `K_0>=0`. At level `j` the scalar-bound closure is

`C_B*(n_j;m) = (1+K_0/n_j)(1+r K_1/(n_j-K_1))`,

and the **finite-level** product and Cor. 102 objective are

`Gamma_k(m;K_0,K_1) = prod_{j=0}^{k-1} C_B*(n_j;m) = P_k(K_0/n_0) H_k(m;K_1)`,
`Phi_k(m) = min(1/2, 1/(u_0+m)) / Gamma_k(m)`,

where `P_k(x)=prod_{j=0}^{k-1}(1+x/2^j)` and `H_k(m;K_1)=prod_{j=0}^{k-1}(1+r K_1/(n_j-K_1))`. Put `x_j=K_1/n_j` and

`q_k(m) := ((u_0+m)/m) * sum_{j=0}^{k-1} (u_0 x_j)/(m+u_0 x_j) = ((u_0+m)/m) sum_{j=0}^{k-1} K_1/(m n_j + u_0 K_1)`.

**Theorem 3 (`PROVED`; finite-level optimizer).** Fix `k>=1`, `K_0>=0`, `K_1>0`, `n_0>K_1`, `u_0=1+a`. Then:

1. `q_k` is strictly decreasing on `(0,infinity)` with `q_k(0+)=+infinity`, `q_k(infinity)=0`; it has a unique root `m_k^{root}>0`.
2. For `u>2` (i.e. `m>m_b:=1-a` when `a<1`), `d/dm log Phi_k(m) = (q_k(m)-1)/(u_0+m)`. For `a<1` and `m<=m_b` (`u<=2`), `Phi_k(m)=(2 Gamma_k(m))^{-1}` is strictly increasing in `m` (since `Gamma_k` strictly decreases in `m`). Hence:
   - if `a<1` and `q_k(m_b)<=1`, the unique maximizer is the boundary `m_k*=m_b`, `u_k*=2`;
   - otherwise (`a>=1`, or `a<1` and `q_k(m_b)>1`), the unique maximizer is `m_k*=m_k^{root}>m_b`.
3. `m_k*` and the boundary threshold are independent of `K_0`; `Phi_k(m;K_0)=Phi_k(m;0)/P_k(K_0/n_0)` for every `m`.
4. The finite-level boundary threshold `K_1^{(k)}` (the unique `K_1` with `q_k(m_b;K_1)=1`; for `a=0`: `sum_{j=0}^{k-1} K_1/(n_0 2^j+K_1)=1/2`) satisfies `K_1^{(k)} downarrow K_1^{*,ex}` as `k->infinity`, with strict decrease if `K_1>0`. For `a=0,n_0=2`: `K_1^{(1)}=2`, `K_1^{(2)}=(sqrt(33)-3)/3=0.9148542155...`, and the exact brackets below.
5. `m_k^{root} < m_inf^{root}` strictly for every finite `k` when `K_1>0` (since `q_k<q_inf` termwise); more generally the optimal finite-level margin satisfies `|m_k*| <= m_inf*` (with equality only when both are boundary `m_b`). When the infinite optimizer is interior, `m_k* uparrow m_inf*` as `k->infinity`.
6. `Phi_k* := max_m Phi_k(m)` is strictly decreasing in `k` (for `K_1>0`) and converges to `Phi_inf* = max_m Phi_inf(m)`. For every finite `k`, `Phi_k* >= Phi_k(m_inf*) = Phi_inf(m_inf*) * tail_k(m_inf*) > Phi_inf*`, where `tail_k(m)=prod_{j>=k} C_B*(n_j;m)>1`; the inequality is strict for `K_1>0`.

*Proof.* (1) Each summand `u_0K_1/(m n_j+u_0K_1)` is strictly decreasing in `m` (derivative `-u_0^2K_1 n_j/(m n_j+u_0K_1)^2<0`); multiplying by `(u_0+m)/m = 1+u_0/m` (also strictly decreasing positive) gives a strictly decreasing `q_k`, with limits `+infinity` (the sum tends to `k` as `m->0+)` and `0`. (2) Write each factor as `(1+r K_1/(n_j-K_1)) = (m n_j+u_0K_1)/(m(n_j-K_1))`. Its logarithmic derivative is `n_j/(m n_j+u_0K_1) - 1/m = -u_0K_1/[m(m n_j+u_0K_1)]`, so `d/dm log H_k = -(u_0K_1/m) sum_j 1/(m n_j+u_0K_1)`. Therefore for `u>2`,
`d/dm log Phi_k = -1/(u_0+m) + (u_0K_1/m) sum_j 1/(m n_j+u_0K_1) = (q_k(m)-1)/(u_0+m)`.
For `a<1` and `m<=m_b`, the numerator is the constant `1/2`, and `Phi_k=1/(2Gamma_k)` is strictly increasing because every factor of `Gamma_k` strictly decreases in `m`. Hence the sign at `m_b` and uniqueness of the root of `q_k=1` give the boundary/interior classification. (3) factorization is immediate. (4) `q_k(m_b;K_1)` is strictly increasing continuous in `K_1` from `0` to `k>1` as `K_1` increases (each summand `u_0 x_j/(m_b+u_0 x_j)` increases in `x_j`), so its root is unique; `q_k <= q_{k+1}` termwise gives `K_1^{(k)} >= K_1^{(k+1)}`; termwise convergence to `q_inf` gives convergence to the infinite threshold `K_1^{*,ex}`. (5) `q_k<q_inf` termwise; both are strictly decreasing, so `q_k(m_inf^{root})<1=q_inf(m_inf^{root})` implies `m_k^{root}<m_inf^{root}`; boundary/root comparison extends this to the maximizers. Pointwise convergence and continuity give `m_k* uparrow m_inf*` when the infinite optimizer is interior. (6) For each `m`, `Gamma_{k+1}(m)=Gamma_k(m) C_B*(n_k;m)>Gamma_k(m)` for `K_1>0`, so `Phi_{k+1}(m)<Phi_k(m)` for all `m`; hence `Phi_k*` strictly decreases. The explicit geometric tail bound makes the convergence uniform on compact `m`-intervals, so the maxima converge to `Phi_inf*`; and `Phi_k* >= Phi_k(m_inf*) = Phi_inf(m_inf*) * tail_k(m_inf*) > Phi_inf*` because `Gamma_k(m_inf*)<Gamma_inf(m_inf*)`. ∎

**Closed forms at `k=1` (`PROVED`).** Set `x=K_1/n_0`. Since `q_1(m)=((u_0+m)/m) u_0 x/(m+u_0x)`, `q_1(m)=1 iff m^2=u_0^2 x`, so `m_1^{root}=u_0 sqrt(x)`. For `a<1`, boundary `m_b=1-a` is optimal iff `K_1 <= K_1^{(1)} := n_0(1-a)^2/u_0^2`; in that case `m_1*=m_b`, `u=2`, `r=2/(1-a)`, and

`Phi_1* = 1 / [2 (1+K_0/n_0)(1 + (2/(1-a)) K_1/(n_0-K_1))]`.

In the interior (`K_1>K_1^{(1)}` or `a>=1`), `m_1*=u_0 sqrt(x)`, `r=1+1/sqrt(x)`, `1+rK_1/(n_0-K_1)=1/(1-sqrt(x))`, and

`Phi_1* = (1-sqrt(x)) / [u_0(1+sqrt(x))(1+K_0/n_0)]`.

At benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`: `K_1^{(1)}=2`, so `K_1=1` is in the boundary regime; `m_1*=1`, `Gamma_1=3`, and `Phi_1*=1/6` **exactly**.

**Closed form at `k=2` (`PROVED` for the benchmark).** At `a=0,n_0=2,K_1=1`, `q_2(m)=1` clears to `8m^3-7m-2=0`; on `m>1` the cubic is strictly increasing (`24m^2-7>0`), with `P(1)=-1<0`, so it has a unique root `m_2*=1.054546675598...` in `(1.05454,1.05455)` (exact sign check). The finite-level boundary equation `q_2(1;K_1)=1` is `3K_1^2+6K_1-8=0`, so `K_1^{(2)}=(sqrt(33)-3)/3=0.914854215512...` in `(0.91485,0.91486)`.

**Certified finite-level table (`K_0=0,K_1=1,n_0=2,a=0`; exact rational brackets in `checks.py S3`).** Labels: optimizer equation `PROVED`; decimal displays `NUMERICAL`; every bracket and value comparison exact `Fraction`.

| `k` | `m_k*` bracket / value | `Phi_k*` certified lower bound (at bracket midpoint) | finite threshold `K_1^{(k)}` |
|---:|---|---:|---|
| 1 | `1` (boundary, exact) | `1/6 = 0.1666666667` (exact) | `2` (exact) |
| 2 | `(1.05454, 1.05455)` | `0.1000883386` | `(0.91485, 0.91486)` |
| 3 | `(1.22749, 1.22750)` | `0.0789229465` | `(0.72032, 0.72033)` |
| 4 | `(1.31381, 1.31382)` | `0.0705208706` | `(0.65118, 0.65119)` |
| 5 | `(1.35695, 1.35696)` | `0.0667548624` | `(0.62136, 0.62137)` |
| 6 | `(1.37850, 1.37851)` | `0.0649695952` | `(0.60746, 0.60747)` |
| 7 | `(1.38928, 1.38929)` | `0.0641001557` | `(0.60074, 0.60075)` |
| 8 | `(1.39467, 1.39468)` | `0.0636710873` | `(0.59744, 0.59745)` |
| `infinity` (seed) | `(1.4000636, 1.4000637)` | `0.0632457319` | `(0.59417, 0.59418)` |

Exact checks in `S3`: `q_k(low)>1>q_k(high)`, `q_k(1)>1` for all `k>=2` (interior), strict ordering `m_2<...<m_8<m_inf`, strict ordering `K_1^{(2)}>...>K_1^{(8)}>K_1^{*,ex}`, and for every `k=2..8` the exact rational value `Phi_k(midpoint)` is strictly greater than `Phi_k(m_inf_lo)` (evaluated at the lower bracket endpoint of `m_inf`, hence an upper bound on `Phi_k(m_inf*)` by monotonicity for `m>m_k*`). The exact rational gains over using the infinite optimizer `m_inf` at the same finite horizon are `1.08573` (`k=1`), `1.02459` (`k=2`), `1.00577` (`k=3`), `1.00141` (`k=4`), `1.00035` (`k=5`), `1.000086` (`k=6`), `1.000022` (`k=7`), `1.000005` (`k=8`) (NUMERICAL ratios; the underlying strict inequalities are exact). Thus the seed prescription "optimize the infinite product" is **strictly suboptimal at every finite scale**, with the largest finite correction at the first split.

---

## 3. Joint `(K_0,K_1)` optimization and exact frontier

### 3.1 Exact factorization and iso-rate frontier (`PROVED`)

For every finite `k`, `Gamma_k(m;K_0,K_1)=P_k(K_0/n_0) H_k(m;K_1)`. Both `P_k` and `H_k` are strictly increasing, and `P_k(0)=H_k(0)=1`. Fix `m` and a target rate `0<varpi<min(1/2,1/(u_0+m))`. The exact admissible frontier is

`P_k(K_0/n_0) H_k(m;K_1) <= min(1/2,1/(u_0+m))/varpi`.

For fixed `K_1` (resp. `K_0`), `P_k` maps `[0,infinity)` bijectively onto `[1,infinity)`, and `H_k` maps `[0,n_0)` bijectively onto `[1,infinity)`. Hence the frontier has the exact closed-form parameterizations

`K_0^{max}(K_1;m,varpi) = n_0 P_k^{-1}( R_k / H_k(m;K_1) )`,  `R_k := min(1/2,1/(u_0+m))/varpi`,
`K_1^{max}(K_0;m,varpi) = H_k^{-1}( R_k / P_k(K_0/n_0) )`.

The set of rates achievable with fixed `(K_0,K_1)` is `(0, Phi_k*(K_0,K_1)]`; the union over `m` gives the joint frontier. At `K_1=0`, `H_k=1`, `m` is irrelevant (take `m<=1-a` if `a<1`), and `Phi_k=P_k(K_0/n_0)^{-1} max_{m} min(1/2,1/(u_0+m))`, equal to `1/(2P_k(K_0/n_0))` for `a<1`.

**Explicit `k=1` frontier (`PROVED`).** With `a=0`, boundary branch `K_1<=K_1^{(1)}=n_0`, `m=1`, `Phi_1 = 1/[2(1+K_0/n_0)(n_0+K_1)/(n_0-K_1)]`. For a target `0<varpi<1/2`,

`K_0^{max}(K_1) = n_0 [ (1/(2*varpi)) (n_0-K_1)/(n_0+K_1) - 1 ]`,  `0<=K_1<=min(n_0, n_0(1-2*varpi)/(1+2*varpi))`.

In the interior branch (`K_1>K_1^{(1)}`, or `a>=1`), `sqrt(x)` enters through `Phi_1*=(1-sqrt(K_1/n_0))/[u_0(1+sqrt(K_1/n_0))(1+K_0/n_0)]`; solving for `K_0` is explicit as well. Exact rational boundary-frontier identity checks at `(n_0,K_1,varpi)=(2,1/2,1/10)`, `(2,1,1/8)`, `(4,1,1/10)` are in `checks.py S4` (rate equals target on the frontier, fails just above, passes just below).

**Unconstrained degeneration (`PROVED`).** With no lower constraints on `(K_0,K_1)`, both constants are upper-bound penalties: `Phi_k` is strictly decreasing in `K_0` and in `K_1`, so the unconstrained maximum is the degenerate point `K_0=K_1=0` with rate `1/2` (`a<1`, any `m<=1-a`) or `1/(1+a)` (`a>=1`, supremum as `m->0+`). Thus "optimized `K_0,K_1`" is meaningful only as the Pareto frontier above, not as a free maximization.

### 3.2 Exact linear-slice theorem at `k=1` (`PROVED`)

Fix `a=0,n_0=2,k=1` and a line `K_0+lambda*K_1=B` with `lambda>0`, `0<B<2*lambda` (so `0<=K_1<=B/lambda<2`; the boundary branch is exact throughout the segment). Then

`Phi(K_1) = [2(1+(B-lambda*K_1)/2)]^{-1} * (2-K_1)/(2+K_1)`.

With `g(t)=log Phi(t)` on `[0,B/lambda]`,

`g'(t) = N(t) / [(2+B-lambda*t)(2-t)(2+t)]`,
`N(t) = lambda*t^2 - 4*lambda*t + 8 + 4B - 4*lambda = lambda(t-2)^2 + 8 + 4B - 8*lambda`.

Since `N'(t)=2*lambda*(t-2)<0` on `[0,2)`, `N` is strictly decreasing; hence `g'` changes sign at most once, from `+` to `-`. Therefore `g` is monotone or has a single interior maximum, and its **minimum** on `[0,B/lambda]` is attained at one of the two endpoint allocations:

- `K_0`-vertex `(K_0,K_1)=(B,0)`: `Phi_0(B)=1/(2+B)`;
- `K_1`-vertex `(K_0,K_1)=(0,B/lambda)`: `Phi_1(B)=(2*lambda-B)/(2(2*lambda+B))`.

Exact comparison: `Phi_0(B)-Phi_1(B) = B(B+4-2*lambda) / positive`. Thus for `lambda>2` the exact crossover is `B=2*lambda-4` (`B=4` at `lambda=4`; both endpoints then give `1/6`), with the `K_1`-vertex strictly better for `0<B<2*lambda-4` and the `K_0`-vertex strictly better for `2*lambda-4<B<2*lambda`. No mixed point on the slice attains the endpoint maximum. At `lambda=4,B=4`, the mixed point `(K_0,K_1)=(2,1/2)` gives `Gamma_1=10/3`, `Phi=3/20<1/6` exactly (`checks.py S5`). This is an exact statement about the shape of the `(K_0,K_1)` frontier on a linear slice; it is not a general-`k` endpoint claim (for larger `k` the log-product need not be concave along slices, and we make no such claim).

### 3.3 Relation to the concurrent level-dependent Theorem 101 lane (`SCOPE`)

A separate lane (report `research/LEVEL_DEPENDENT_THEOREM101_SPLIT_OPTIMUM.md`) optimizes the scale-resolved Theorem 101 formula over level-dependent `C_{A,j}`, yielding at benchmark `k=1` the rate `1/U_1 = 2/(5+sqrt(17)) = 0.219223...` (`U_1=(5+sqrt17)/2`) and asymptotically `1/U=0.116625...`. Our finite-level numbers `Phi_k*` (`1/6=0.166667` at `k=1`, decreasing to `0.0632457`) optimize a different class: the **single-`Gamma`, level-uniform-`C_A` Cor. 102 formula** at finite horizon `k`. Neither class dominates the other as a claim about the other formula: Theorem 101 uses more scale information and is larger; Cor. 102 single-`Gamma` is the formula whose exact product optimizer was requested here. The infinite-optimizer seed value `0.0632457` is the `k->infinity` limit of `Phi_k*`; the finite-horizon `Phi_k*` is the exact best constant of the Cor. 102 single-`Gamma` relaxation at scale `n_k`.

---

## 4. Wilson instantiation: finite-scale conditional theorem and exact obstructions

### 4.1 Finite-scale consumer theorem (`PROVED-CONDITIONAL`)

Fix `k>=1`, `n_j=2^j n_0`, `a_0>0`, `ell=n_0 a_0`, `K_0>=0`, `K_1>0`, `n_0>K_1`. Assume on a torus/tuning family:

- `(H1)` `BP(n_0,varpi_0)` on the coarsest block-variable law (e.g. the restricted Corollary 166 window gives `varpi_0=1/2`);
- `(M1)-(M3)` for every level `j=0,...,k-1` and every intermediate tower law: `alpha_j <= 1+a` (`a>=0`), `beta_{0,j} <= 1+K_0/n_j`, `kappa_j <= K_1/n_j`;
- (for a uniform statement, `(M4)`: the same `a,K_0,K_1` on all intermediate non-Wilson laws; for the finite-scale statement only levels `0..k-1` are needed);
- the separate diagonal-limit/nontriviality/regularity package for the continuum consumer.

Let `m_k*` be the finite-level optimizer of Theorem 3 (`m_1*=1` at benchmark `a=0,K_1<=n_0`), `u_k*=u_0+m_k*`, `C_B,j=C_B*(n_j;m_k*)`. Then `S(n_{j+1},n_j;u_k*,C_B,j)` holds at every level `j<k`, `Gamma_k(m_k*) <= Gamma_inf(m_k*)` is sharper than the infinite product, and Cor. 102 gives

`BP(n_k, Phi_k*)`,  `Phi_k*=min(1/2,1/u_k*)/Gamma_k(m_k*)`,

with conditional gap constants `m_*^{Cor102}=16 Phi_k*/(625 e^2 ell)`, `m_*^{imp}=Phi_k*/(16 e^2 ell)=(625/256)m_*^{Cor102}`. In particular, for any fixed finite `k` the best rate obtainable in this Cor. 102 class is exactly `Phi_k*`, not `Phi_inf*`, and the admissible boundary `K_1` range is enlarged from `K_1<=K_1^{*,ex}` to `K_1<=K_1^{(k)}`. At benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `k=1,ell=2`:

`Phi_1*=1/6`,  `m_*^{Cor102}=4/(1875 e^2)`,  `m_*^{imp}=1/(192 e^2)`.

Exact rational brackets using `e in (27182818/10^7, 27182819/10^7)` (`checks.py S6`):

`2.887152557e-4 < m_*^{Cor102} < 2.887152770e-4`,  `7.048712298e-4 < m_*^{imp} < 7.048712816e-4`.

For comparison, the seed infinite-optimizer value `Phi_inf*=0.0632457` gives `m_*^{Cor102}=1.0956e-4`, `m_*^{imp}=2.6748e-4`; at the first split the finite-level optimizer raises the conditional rate by `1.0857x`.

### 4.2 Exact Wilson-side necessary conditions and thresholds

1. **Level-uniform `alpha <= 1+a` forces `a>=0` (`PROVED` implication from quoted trial lower bound).** The single-fine-plaquette trial gives at product Haar `alpha >= n/(n+1) -> 1` (and `R_A(n,beta_W)=n/(n+1)+beta_W^2/[16(n+1)^2]+O(beta_W^4)` at strong coupling). Hence for any `a<0`, `alpha<=1+a<1` fails for all large `n`; a level-uniform Wilson instantiation must take `a>=0`, and `a=0` is the boundary uniform-margin choice. (`R_A(n,beta_W)->1` as `n->infinity` for fixed `beta_W`.)
2. **Finite-level `K_1` budget is strictly larger than the infinite threshold.** At `a=0,n_0=2`, `K_1^{(1)}=2` means the first split admits every `K_1 in (0,2)` in the boundary branch, whereas the infinite optimizer requires `K_1<=0.59417...` for boundary optimality; if one used `K_1 in (0.59417,2]` at `k=1`, the infinite prescription would wrongly switch to an interior formula and understate the rate. The finite-level thresholds decrease monotonically: `2, 0.91485, 0.72033, 0.65118, 0.62137, 0.60747, 0.60075, 0.59744, ... -> 0.59417`.
3. **Necessary `K_1` from a `delta^2` lower bound (`PROVED` algebra).** For any block satisfying `beta_0<=1+K_0/n`, `kappa<=K_1/n`, the sharp three-norm frontier gives
   `delta^2 <= alpha*beta_0*kappa/(1-kappa) <= (1+a)(1+K_0/n) K_1/(n-K_1)`.
   Therefore any certificate at level `n` must obey `K_1 >= n*delta^2 / [(1+a)(1+K_0/n)+delta^2]`. With the quoted trial lower-bound scaling `delta^2_trial = 7*beta_W^2/(256 n^4)+beta_W^4/(256 n^2)+...` (leading strong-coupling terms; exact trial coefficient, all-`f` upper bound still `PROOF SKETCH`), this gives an explicit, positive necessary `K_1` budget at finite `n`, tending to `0` as `n->infinity` at fixed `beta_W`; it is not a no-go for any fixed positive `K_1`, but it pins the exact finite-`n` target.
4. **Failing Wilson lemmas (`OPEN`, unchanged).** No all-`f` level-uniform upper bounds are proved for `beta_0` (`(M1)`), `kappa` (`(M2)`), `alpha` margin (`(M3)`), or uniformity on intermediate non-Wilson tower laws (`(M4)`); the trial computations give lower bounds on `delta^2` and trial coefficient estimates, not operator-norm upper bounds on `kappa` or `beta_0`. `(H1)` on all tori and the diagonal-limit/nontriviality/regularity package are separate open leaves. Consequently actual 4D SU(2) Wilson instantiation of the optimizer is **`OPEN`**; the finite-scale theorem above is `PROVED-CONDITIONAL`, and the scalar-block optimizer results are not actual Wilson estimates.

---

## 5. Ledger adjudication

| Item | Status after this report | Reason |
|---|---|---|
| L2 cross-leakage and optimized K0,K1 | `PROVED` algebra + certified finite-level frontier; Wilson `OPEN` | Independent proof, sharp three-norm frontier, exact finite-level optimizer/factorization/frontier, k=1 closed forms, k=2 cubic, exact brackets `k<=8`; Wilson needs `(M1)-(M4)+(H1)`. |
| L2 finite-level exact product optimizer | `PROVED` algebra; `PROVED-CONDITIONAL` consumer | Theorem 3 exact for every finite `k`; finite-horizon `Phi_k*` strictly exceeds infinite-optimizer value at each finite scale; benchmark table certified in `checks.py`. |
| L2 Wilson instantiation | `OPEN` (conditional finite-scale constants proved) | `a>=0` necessary from quoted `R_A`; finite thresholds `K_1^{(k)}` and `k=1` gap constants certified; no actual all-`f` `(M1)-(M4)` or `(H1)` theorem. |

---

## 6. Files, reproducibility, credit, and labels

- `the working archive report/CLAIM.md` - claim written before deep work.
- `the working archive report/REPORT.md` - this report.
- `the working archive report/checks.py` -> `checks.log` - pure Python 3 standard library, deterministic, no file reads, exact `Fraction` arithmetic for every certificate; `SUMMARY PASS=246 FAIL=0`. Sections: `S1` independent cross-leakage identities, scalar extremizer and 4x4 strict example; `S2` `q_k` monotonicity and `k=1` closed forms; `S3` finite-level optimizer brackets, value comparisons, `k=2` cubic and threshold, monotonicity; `S4` `K_0` factorization, `P_k` log-concavity, `H_k` log-convexity, `k=1` explicit frontier; `S5` linear-slice endpoint theorem and crossover; `S6` `k=1` gap brackets, `e` rational bracket, `K_1` lower-bound equivalence, `n_0` scaling.
- `explore.py`, `explore_budget.py`, `explore_budget2.py` - exploratory scripts retained for transparency only; no certified claim relies on them.
- Credit (internal prior algebra credited through the campaign ledger and cited reports; no files copied): sharp block lemma and infinite-product optimizer from prior report C12 reports, general-block frontier and rational brackets, Lean sharp-converse/sector audit, Corollary 102 / Theorem 101 statements, and the concurrent level-dependent Theorem 101 report. External context as in the prior reports (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpoge-Sussman cite-only; KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; Yi Yu Zenodo 25530047 cite-only). No external papers or unlicensed material were copied or used as proof inputs.
- Labels: `PROVED` - Theorems 1-3 and all exact rational identities/brackets and strict comparisons; `PROVED-CONDITIONAL` - finite-scale Cor. 102 propagation under `(M1)-(M3)` and the A' side conditions; `NUMERICAL` - decimals of bracketed optimizer/threshold/gap values and ratios; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/nontriviality/regularity, mass gap, continuum existence.
- Public submission: via `the release process/submit_public.py --wave report --slot earlier report --title "Finite-level exact product optimizer and sharp (K0,K1) frontier for SDPI Gram" --summary "Exact finite-horizon optimizer, thresholds, three-norm cross-leakage frontier, and conditional Wilson constants; actual Wilson inputs remain open" --theme principal --src the working archive report/REPORT.md --dest research/FINITE_LEVEL_SDPI_PRODUCT_OPTIMIZER.md` (integrator owns review/commit/push; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
