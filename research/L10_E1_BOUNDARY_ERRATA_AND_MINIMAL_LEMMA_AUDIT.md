# Boundary-case audit of L10/E1 step-homogeneity, sign, and normalization errata, and minimal local lemmas

**Scope.** This note audits the errata and minimal-local-lemma package for the conditional L10 / `(E1)` / `(SI+)` chain for 4D SU(2) Wilson theory. All new results are exact abstract difference-equation identities or finite-dimensional / scalar model-class statements. No actual 4D SU(2) Wilson input is proved or refuted: `(SI+)` / bounded moving coboundary for the block map, literal L10 / `(E1)`, `B_eff <= B_L` / `= B_L`, the scalar sequence `b_k^0 = c_{2,k}^0(R_*^G)`, Gaussian-orbit transient constancy, the named Smith/Balaban readings, and the mass gap remain `OPEN`. No model-class result is a 4D Wilson counterexample.

## Summary

1. **Re-certified (exact arithmetic; 70 checks pass, 0 fail).** The prior L5 errata survive exact rational / Decimal re-derivation: normalization repair (`a_k(0)=0` dropped; alternating gap `1/4`; exact un-normalized primitive), canonical residual sign `-r_k + theta_k/u_{k+1}` (the printed `+r_k` form differs by exactly `2r_k`), uniqueness error non-summable but `o(N)` (`~(log N)^{M+1}/(A(M+1))`), `b_k = A_L` lock non-minimal for T1/T2 (alternating `eta_k=(-1)^k/10`), barrier `h_min=1467` (`S_lo(1466)=0.25007896>1/4`, `S_hi(1467)=0.24996645<1/4` in an independent bracket), saturated block offsets `2^{1-k}` with partial sums `4(1-2^{-N})`, minimax prefixes `k<=0:0`, `k<=1:1/2`, `k<=2:3/4`, `k<=n:1-2^{-n}` and full value `1`, Gaussian saturated offsets `2^{-(k+2)}` with sum `<1/2` and `1/(2h)`, `C_v` test `478/675 < 317/100` and coefficient-wise `C_v^{286} <= C_v^{284} <= C_v^{277}`, Smith order-only ratios `10^{141.30}` / `10^{65.65}`, and the Jordan `lambda I + N_8` adapted-norm contraction (`Lip <= 3/4` in a weighted norm with `eps=1/4`).
2. **New sharp counterexample (finite-dimensional model class).** Period-2 alternating Jordan shears in `R^2`:
   `A = [[1/2, 3/4], [0, 1/2]]`, `B = A^T`, `F_even = A`, `F_odd = B`, `c_k(delta) = B_0 + ell(delta)`, `ell(x,y)=x`.
   Each `F_k` has spectral radius `1/2`, Euclidean `Lip = 1`, and maps `B_r` into itself; yet no norm makes both strict contractions (`BA = [[1/4,3/8],[3/8,13/16]]` has eigenvalue `1` at `v=(1,2)`, and `ell(I+A)v = 3`). The scalar condition `(C_const)` holds with `M_0=0` (`c_k(0)=B_0` constant), and the tube is invariant, but any bounded moving primitive `a_k` would satisfy `a_{2m}(tv) = a_0(tv) + 3mt`, a contradiction. The boundary is sharp: at shear `a=1/2` an exact bounded period-2 primitive exists. This is a fixed-period, fixed-dimension boundary witness distinct from the non-uniform scalar family `rho_k=(k+1)/(k+2)`; it shows the fixed-Banach-norm contraction clause of `(L2)` is necessary and cannot be weakened to per-step spectral radius `<1` or `Lip <= 1`.
3. **New non-load-bearing errata.**
   - **Weighted-forcing sign convention.** The forced identity in the weighted-forcing note is exact only under its own convention `u_{k+1}=u_k-A_L-[c+eps]/u_k+r_k`; the canonical residual convention has `-r_k`, so cross-citation requires `r_k -> -r_k`. Absolute bounds are unchanged.
   - **Standalone T3 biconditional.** The sharpened-constant note's T3 says `beta^B_{k+1}=A_L+B_L/u_k+r_k` holds with fixed `B` iff `c_{2,k}(R_k^G)=B` for all `k`, and calls `delta_0=0` sufficient. Read without the T2 premise (`B=B_L`), this is false: `R_*^G=0`, `c_2(delta)=B_L-1/2+delta`, `F(delta)=delta/2`, centered `delta_0=0` gives `c_{2,k}=B_L-1/2=:B` constant (printed condition holds), yet literal `(E1)` with target `B_L` fails with residual ratio `(1/2)u/(1+log u)^{32}` (`log10 = 24.0478` at `u=10^{100}`, `M=32`). Corrected T3: `B=B_L` (T2), raw leading lock `b_k=A_L`, and orbitwise `c_k(F_k o ... o F_1 delta_0)=B_L` for every `k`; centering is sufficient only when `B_eff=c_2(R_*^G)=B_L`.
   - **Parameter scope of `k_* = 0`.** The transient layer `k_*` vanishes iff `C_{a,1}u_0 <= C_r(1+log U_*)^M`. It is `0` at the declared test tuple `(C_{a,1}=2,rho=1/2,u_0=200,C_r=1,M=32,U_*=10)`, but not from `(M=32,u_0=200)` alone: `U_*=1` gives `k_*=9`; the boundary `rho=0` gives `0`.
4. **Normalization note.** `4/h` is the block-model normalization of the general saturated bound `C_{a,1}/h = [||ell||r/(1-rho)+||Q||r^2/(1-rho^2)]/h`; the fixed-`theta` Gaussian saturated model gives `1/(2h)` (minimax `1/8`, partial sum `<1/2`). The two models must not be mixed.
5. **Consolidated minimal local lemma (abstract, `PROVED`).** The `L_min^mov` (fixed `F`, Lipschitz `c_k`), `L_min^red` (time-dependent `F_k`, quadratic `c_k^0` plus absorbable `u`-defect), and `L_min^++` (bounded leading primitive with moving coboundary) packages are specializations of one clean statement with time-dependent uniformly contracting `F_k`, uniformly Lipschitz `c_k`, scalar bounded partial sums `(C_const)`, tube closure, and step margin, with the corrected exact-orbit transient clause and the repaired `(L2)` witness above.

---

## 1. Setup and constants

`G=SU(2)`, Wilson normalization `u_k = g_k^{-2} = beta_W = 4x`, odd block factor `L >= 13` (`L=3` illustrative), `u_{k+1} = u_k - beta^B_{k+1}`. Constants:
```
c_G = 11/(3 pi^2),   c_* = 17/(3 pi^4),   gamma_2 = c_*/c_G^2 = 51/121,
A_L = c_G log L,      B_L = c_* log L,     B_L/A_L = 17/(11 pi^2),
A_L(13) = 0.952906917895741,   B_L(13) = 0.149213105997897,
c_* - 0.058 = 1.7390e-4.
```
`(T1)` forward containment `B<=B_L`; `(T2)` two-sided normal-form window `B=B_L`; `(T3)` literal physical-coordinate `(E1)` with target `B_L`.

## 2. Re-certification of errata and prior corrections

### 2.1 Normalization
Alternating model `c_k(0)=3/10` (even), `4/5` (odd), `c_k(delta)=c_k(0)+delta/4`, `F(delta)=delta/2`, `B=11/20`: `a_k(delta)=alpha_k+beta delta`, `beta=-1/2`, `alpha_even=0`, `alpha_odd=-1/4` satisfies the exact coboundary `a_{k+1}(F delta)-a_k(delta)=c_k(delta)-B` at both parities (checked on 5 rational `delta`). `a_odd(0)=-1/4 != 0`; `max(|3/10-B|,|4/5-B|) >= 1/4` for every `B` (exact and grid). With `a_k(0)=0`, the defect ratio `(1/4)u/(1+log u)^{32}` is `10^{23.7468}` at `u=10^{100}`, `M=32`, impossible for fixed `C_theta`. Repair: `sup_k |a_k(0)| <= C_a < infinity`, which holds here with `C_a=1/4` and is all the proofs use.

### 2.2 Sign identities
Canonical identity: with `beta_{k+1}=A+c/u+r`, `u_{k+1}=u_k-beta_{k+1}`, `a_{k+1}=a_k+c-B+theta`, `v_k=u_k+a_k/u_k`,
```
e_k := v_{k+1}-v_k+A+B/v_k = -r_k + theta_k/u_{k+1}
       + (c_k+a_k-B) beta_{k+1}/(u_k u_{k+1}) - B a_k/(u_k^2 v_k).
```
Verified exactly over `Q` on four signed tuples. The printed form with `+r_k` differs from `e_k` by exactly `2 r_k` on all tuples (non-load-bearing sign-convention erratum). The two-scale identity
```
e_k = B(1/v_k - 1/u_{k+1}) + (a_k+c_k)(1/u_{k+1} - 1/u_k) + theta_k/u_{k+1} - r_k
```
is exact over `Q` on four tuples with `eta_k, alpha_k` present.

**Weighted-forcing convention (new erratum).** Under its own convention `u_{k+1} = u_k - A_L - [c+eps]/u_k + r_k` and `a_{k+1}=a_k+c-B+da_k`,
```
e_k = -eps/u_k + r_k + da_k/u_k
      + a_{k+1}(u_k-u_{k+1})/(u_k u_{k+1}) - B a_k/(u_k^2 v_k)
```
is exact (verified over `Q` on four tuples). Composing with the canonical convention requires `r_k -> -r_k`; absolute-value bounds are unchanged.

### 2.3 Uniqueness
The error `O(u_k^{-1}(1+log u_k)^M)` is not summable. On the model shooting band `u_k=1+(N-k)/2`, `M=0` partial sums at `N=1000,5000` give ratio `1.268`, and `S(5000)=15.190` exceeds the integral lower bound `(1/A)log((h+AN)/(h+A)) = 14.838`; general `M` grows as `(log N)^{M+1}/(A(M+1))`. It is `o(N)`: `(log N)^{33}/N` has `log10 = 30.11` at `N=10^6` (uniqueness numerically invisible) and `-12.44` at `N=e^{200}`; hence `N(B-B')+o(N)` bounded forces `B=B'`.

### 2.4 Lock, rates, order arithmetic
Alternating `eta_k=(-1)^k/10`: partial sums stay in `{0,1/10}`; raw fixed-coordinate `(E1)` residual ratio `0.1u/(1+log u)^{32}` has `log10 = 23.3489` at `u=10^{100}`, `M=32`. The lock `b_k=A_L` remains necessary only for raw `(E1)`. Rate: `alpha=1,beta=32` gives ratio `1`; `beta=33` gives `1+log u > 231`. Smith order-only ratio `u(1+0.5 log u)^{20}` gives `log10 = 141.30` (`M=0`) and `65.65` (`M=32`). `C_v`: `478/675` (sharpened) and `317/100` (inherited) at the rational test; coefficient-wise `C_v^{286} <= C_v^{284}(E=0,K=A,Delta=C_a) <= C_v^{277}` on three tuples.

### 2.5 Saturated models, barrier, `k_*`, tube uniformity
- Block saturated: `c_{2,k}-B_L = -2^{1-k}` (`-2,-1,-1/2,...`); `sum_{k<N}2^{1-k}=4(1-2^{-N})`; minimax prefix `k<=n`: `1-2^{-n}` (`0,1/2,3/4,7/8` for `n=0,1,2,3`), full value `1` at `B=B_L-1`.
- Gaussian fixed-`theta` saturated: offsets `-2^{-(k+2)}`, partial sum `(1/2)(1-2^{-40})` at `N=40`; `C_{a,1}/h` gives `1/(2h)` for block `4/h`.
- Barrier: independent Decimal bracket (`L=13,M=2,C_F=1,d=A_L/4,K=1500`) gives `S_lo(1466)=0.25007896>1/4`, `S_hi(1467)=0.24996645<1/4`, conservative relative to reported `0.25007386` / `0.24997155`; `h_min=1467` confirmed.
- `k_*` formula: test tuple gives `0`; exact iff condition `C_{a,1}u_0 <= C_r(1+log U_*)^M`; `U_*=1` gives `9`; `rho=0` handled as `0`.
- Tube-uniformity `N_k` model: `c_{2,k}(0)=1/20` both parities, `B_eff=2/5` vs `1/5`, uniform gap `3/10` on `[-1,3]` against reference `1/20+R/4`.

---

## 3. Standalone T3 biconditional (new exact witness)

The sharpened-constant note's T3 (literal pointwise `(E1)` in physical `u`) states `beta^B_{k+1}=A_L+B_L/u_k+r_k`, `|r_k| <= C_* u_k^{-2}(1+log u_k)^M`, holds with fixed `B` iff `c_{2,k}(R_k^G)=B` for all `k`, with `delta_0=0` listed as sufficient.

**Exact scalar centered witness.** Let `R_*^G=0`, `delta=R`, `F(delta)=delta/2` (`Lip=1/2`), `c_2(delta)=B_L-1/2+delta` (stationary), centered `delta_0=0`. Then `delta_k=0` and `c_{2,k}=c_2(0)=B_L-1/2` for all `k`; the printed condition holds with fixed `B=B_L-1/2`, yet literal `(E1)` with target `B_L` fails: `c_{2,k}-B_L=-1/2`, residual ratio `(1/2)u_k/(1+log u_k)^M -> infinity` (`log10 = 24.0478` at `u=10^{100},M=32`).

**Corrected T3.** Literal `(E1)` holds iff `B=B_L` and `c_{2,k}(R_k^G)=B_L` for every `k>=0`; centering `delta_0=0` is sufficient only when `B_eff=c_2(R_*^G)=B_L`. Under the corrected condition the forward proof is unchanged (`c_k(delta_k)-B_L=O(L_c/u_k)` absorbed into `u_k^{-2}(1+log u_k)^M`). The standalone printed biconditional is false without the T2 premise; under T2 it is harmless.

---

## 4. Sharp counterexample: weakening `(L2)` contraction to per-step spectral radius `<1` fails in `R^2`

### 4.1 Fixed Jordan tails are not witnesses at fixed dimension
The earlier Jordan-tail barrier note already records that for fixed `M` the block `L_M = lambda I + N_M` (`N_M e_i=e_{i-1}`) admits the weighted norm `||v||_eps = max_i |v_i|/eps^i` in which `(Nv)_i=v_{i+1}` gives `||Nv||_eps <= eps ||v||_eps`, hence `Lip_eps(L_M) <= lambda+eps`. With `lambda=1/2`, `eps=1/4`, `Lip <= 3/4 < 1` (verified on basis and rational test vectors; max ratio `1/2 <= 3/4`). Thus a single fixed Jordan tail satisfies `(L2)` in an adapted norm and is not a witness for dropping fixed-Banach-norm contraction; only an `M`-growing family witnesses the uniform-in-dimension barrier.

### 4.2 Period-2 alternating Jordan shears
Let
```
A = [[1/2, 3/4], [0, 1/2]],   B = A^T = [[1/2, 0], [3/4, 1/2]],
F_k = A (k even), F_k = B (k odd),   Psi_k = 0,
c_k(delta) = B_0 + ell(delta),   ell(x,y) = x.
```
All of the following are exact over `Q`:
1. `char(A)=char(B)=(t-1/2)^2`; spectral radii are `1/2`.
2. `BA = A^T A = [[1/4,3/8],[3/8,13/16]]` has trace `17/16`, determinant `1/16`, characteristic polynomial `(t-1)(t-1/16)`. Hence `||A||_2=||B||_2=1` (Euclidean `Lip=1`), and `F_k(B_r) subset B_r`; the tube is invariant with `rho=1`, `C_psi=0`.
3. No norm makes both strict contractions: if `||A||,||B|| <= rho < 1` in any norm, then `||BA|| <= rho^2 < 1`, contradicting `1 in spec(BA)` (`||BA|| >= spectral radius = 1` in every norm).
4. `BA v = v` for `v=(1,2)` and `ell((I+A)v)=ell((3,3))=3 != 0`.
5. **Obstruction.** Suppose bounded `a_k:B_r->R` satisfy `a_{k+1}(F_k delta)-a_k(delta)=c_k(delta)-B`. At `delta=0` this forces `B=B_0`. Adding the even-`k` and odd-`(k+1)` relations gives, for every even `k`,
   ```
   a_{k+2}(BA delta) - a_k(delta) = ell(delta) + ell(A delta).
   ```
   On `delta=t v` (`t` small nonzero), `BA(tv)=tv` and the right side equals `t(ell(v)+ell(Av))=t(1+2)=3t`; induction gives `a_{2m}(tv)=a_0(tv)+3mt`, contradicting boundedness as `m->infinity`. The argument excludes every bounded nonlinear primitive; the forward linear recurrence from `phi_0=0` independently gives `phi_{2m}(v)=3m`.
6. **Sharpness.** At shear `a=1/2`, `A_2=[[1/2,1/2],[0,1/2]]`, `B_2=A_2^T`, the product has trace `3/4`, determinant `1/16`, spectral radius `(3+sqrt5)/8<1`; an exact bounded period-2 linear primitive exists: `phi_even=(-14/5,-12/5)`, `phi_odd=(-18/5,-6/5)` satisfy `phi_odd A_2-phi_even=ell` and `phi_even B_2-phi_odd=ell` exactly. For general shear `a`, `det(BA-I)=9/16-a^2`, so `a=3/4` is exactly where the two-step product acquires eigenvalue `1`.

**Consequence.** `(C_const)` with `M_0=0` and an invariant tube do not imply a bounded moving primitive / fixed-`B` CFN if `(L2)` is weakened from fixed-Banach-norm strict contraction to per-step spectral radius `<1` or Euclidean `Lip<=1` at the boundary. In `R^2`, finitely many linear maps with each spectral radius `<1` need not admit any norm with `sup_k Lip(F_k)<1`; a uniform semigroup bound (a common adapted norm) is the exact fixed-dimension condition, and the `a=3/4` shear pair is a minimal period-2 boundary example. This is a finite-dimensional model-class statement, not a 4D Wilson counterexample.

---

## 5. Consolidated minimal local lemma (abstract, `PROVED`)

**Setting.** `E` real Banach, closed ball `B_r`, `u_k >= U_*`, `A>0`. Assume:
- **(C1)** `beta_{k+1}=u_k-u_{k+1}=A+c_k(delta_k)/u_k+r_k`, `c_k:B_r->R` uniformly bounded (`C_c=sup|c_k|<infinity`) and uniformly Lipschitz (`L_c=sup_k Lip(c_k)<infinity`), `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`.
- **(C2)** `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `sup_k Lip(F_k)<=rho<1` in one fixed norm (equivalently a uniform semigroup bound), `sup_{B_r}||Psi_k||<=C_psi/u_k`, `delta_0 in B_r`, `rho r+C_psi/U_*<=r`.
- **(C3)** scalar bounded partial sums: `exists B in R, M_0<infinity` with `sup_{N>=1}|sum_{k<N}(c_k(0)-B)|<=M_0`.
- **(C4)** step margin `(|B|+C_c+C_a)/U_*+C_r U_*^{-2}(1+log U_*)^M<=A/2` and `U_*>=max(4,3A,4C_a)`.

**Claim.** With `a_k^*(delta) = -sum_{n>=0}[c_{k+n}(F_{k+n-1} o ... o F_k delta)-c_{k+n}(0)]`, `alpha_0=0`, `alpha_{k+1}=alpha_k+c_k(0)-B`, `a_k=alpha_k+a_k^*`, one has `|a_k|<=C_a:=M_0+L_c r/(1-rho)`, `Lip(a_k)<=L_a:=L_c/(1-rho)`, and the exact coboundary
```
a_{k+1}(F_k delta + Psi_k(delta)) - a_k(delta) = c_k(delta) - B + theta_k(delta),
|theta_k(delta)| <= L_a C_psi/u_k.
```
Hence `v_k = u_k + a_k(delta_k)/u_k` obeys `v_{k+1} = v_k - A - B/v_k + e_k`, `|e_k| <= C_v v_k^{-2}(1+log v_k)^M` (explicit `C_v` of the sharpened-constant note, or the two-scale formula under a bounded leading primitive), `B` is unique, and T1/T2/exit follow conditionally on `B<=B_L`, `B=B_L`, `B>B_L`. Literal physical `(E1)` additionally requires the corrected exact-orbit transient clause
```
(T_corr):  B = B_L,  b_k = A_L,  and  c_k(F_k o ... o F_1 delta_0) = B_L for all k >= 0
```
(sufficient: centered `delta_0=0` with `c_2(R_*^G)=B_L`; a moving-coordinate variant replaces the raw lock by a bounded leading primitive).

**Proof.** Convergence and bounds: `|c_{k+n}(F_{k+n-1}...F_k delta)-c_{k+n}(0)| <= L_c rho^n r`; summing gives `|a_k^*| <= L_c r/(1-rho)` and `Lip(a_k^*) <= L_c/(1-rho)` since compositions have Lip `<= rho^n`. Reindexing gives `a_{k+1}^*(F_k delta)-a_k^*(delta)=c_k(delta)-c_k(0)`; replacing `delta` by `F_k delta+Psi_k(delta)` adds `theta_k`, bounded by `Lip(a_{k+1}^*) C_psi/u_k <= L_a C_psi/u_k`. `alpha` contributes `c_k(0)-B`. The CFN substitution is the canonical identity (2.1) above; uniqueness is section 2.3. Converse: if a bounded Lipschitz primitive `A_k` with `theta` tolerance `C_theta u_k^{-1}(1+log u_k)^M` exists and exact-shooting histories reach `u_k -> infinity` at fixed `k`, evaluating at `delta=0` (using `F_k(0)=0`) gives `A_{k+1}(0)-A_k(0)=c_k(0)-B+eta_k`, `|eta_k| <= C_theta u_k^{-1}(1+log u_k)^M + L_A C_psi/u_k`; letting `u_k->infinity` at fixed `k` forces `eta_k=0`, hence bounded partial sums. For `(T_corr)`: at fixed `k`, `delta_k=F_k...F_1 delta_0+O(1/u_k)`, and `c_k` Lipschitz gives `c_k(delta_k)=c_k(F_k...F_1 delta_0)+O(1/u_k)`; hence the raw `(E1)` remainder `(c_k(delta_k)-B_L)/u_k` is absorbable into `u_k^{-2}(1+log u_k)^M` iff the orbit value equals `B_L`; centered `delta_0=0` gives the orbit value `c_k(0)=c_2(R_*^G)=B_L` under `B_eff=B_L`. `b_k=A_L` is needed because a constant nonzero `b_k-A_L` gives an `O(1)` residual. ∎

**Specializations and minimality table (all model class).**

| Clause removed/weakened | Valid witness | Conclusion lost |
|---|---|---|
| `(C2)` fixed-norm strict contraction replaced by per-step spectral radius `<1` / `Lip<=1` | new `R^2` period-2 alternating shears (section 4); non-uniform scalar family `rho_k=(k+1)/(k+2)` | `(C_const)` holds (`M_0=0`) but no bounded moving primitive; tube can stay invariant |
| `(C2)` fixed norm justified by a fixed Jordan block `lambda I+N_8` | invalid witness; adapted weighted norm gives `Lip<=3/4` | only `M`-growing Jordan family witnesses uniformity |
| `(C1)` order replaced by Smith Prop. 4.15 only | order ratio `10^{141.30}` / `10^{65.65}` | remainder `u^{-2}(1+log u)^M` not bounded |
| `(C1)` `c_k` tube-uniform Lipschitz dropped | `N_k` model (section 2.5) | tube-uniform `(NF1')` fails (`B_eff` 2/5 vs 1/5) |
| `(C3)` bounded partial sums dropped | harmonic `1/(k+2)` / block drift | no bounded primitive / terminal drift |
| `(C1)` raw lock `b_k=A_L` dropped | alternating `eta_k` (section 2.4) | only raw fixed-coordinate `(E1)` fails; T1/T2 survive |
| coefficient `B` matching dropped | free `B_eff` Gaussian family | containment/window/exit undecided |
| `(T_corr)` dropped | block/Gaussian saturated models; nonlinear 2D orbit; centered `c_2=B_L-1/2+delta` | T2 holds but literal `(E1)` fails; standalone T3 biconditional false |

All rows are model-class statements; `(C1)-(C4)` sufficiency is `PROVED` abstract; actual Wilson discharges none of `(C1)-(C4)` (`OPEN`).

---

## 6. Reproducibility

A deterministic pure-stdlib check script (`fractions`, `decimal`, `math`; no file reads) accompanies this report in the internal archive and logs **70 PASS / 0 FAIL**. Sections: S0 constants (5); S1 normalization (6); S2 sign conventions (6, including the weighted-forcing convention audit); S3 uniqueness (5); S4 lock/rates/order (6); S5 saturated constants, minimax prefixes, `4/h` vs `1/(2h)`, barrier, `k_*` tuple and `U_*=1` boundary, `C_v` ordering, `N_k` tube-uniformity (26); S6 standalone T3 centered witness (4); S7 Jordan weighted-norm audit and alternating-shear counterexample (12). Fraction identities are exact; Decimal values are finite-precision displays of proved divergences. Every actual 4D SU(2) Wilson target remains `OPEN`.

## 7. Credits

Internal provenance only: prior moving-CFN moving-coboundary, scalar-reduction, sharpened-constant, saturated-transient, barrier, Jordan-tail, and weighted-forcing notes in this research series, plus the clean-room replication and ledger-audit notes. External credits remain as recorded in those notes (Smith Zenodo 24094979 CC-BY-4.0; Balaban RG papers; an external Lean package pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Shoal issues #8/#11; cite-only items); none is used as a new proof input here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
