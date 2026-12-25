# C12-L1: depth-uniform scalar criterion, exact Gaussian realization, and the two-loop extraction barrier for literal L10

## Integrator card

- **Exact claims and labels.**
  1. **PROVED (abstract, time-dependent contractions).** Under bounded uniformly Lipschitz coefficients `c_k:B_r -> R`, `c_k(0)=:b_k`, and the tail dynamics `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k)<=rho<1`, `||Psi_k||<=C_psi/u_k`, a bounded Lipschitz moving primitive exists iff the scalar centered partial sums are bounded, `sup_N |sum_{j<N}(b_j-B_1)|<infinity`, *provided the coboundary identity/tolerance is depth-uniform* (all admitted histories with `u_k>=U_*`). The canonical primitive `a_k=alpha_k+a_k^*`, `a_k^*(delta)=-sum_{n>=0}[c_{k+n}(F_{k+n-1}...F_k delta)-b_{k+n}]`, satisfies the coboundary with `|theta_k|<=L_a C_psi/u_k` and explicit constants `C_a=M_0+L_c r/(1-rho)`, `L_a=L_c/(1-rho)`, `C_theta=L_a C_psi`.
  2. **PROVED (quantifier correction / counterexample).** If `theta_k` is checked only along one trajectory with `u_k` increasing (trajectory-wise reading), the scalar equivalence is false: `c_k(delta)=B+u_k^{-1}(1+log u_k)^M`, `a_k=0`, `theta_k=-u_k^{-1}(1+log u_k)^M` satisfies the displayed tolerance `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M` yet `sum_{j<N}(c_j(0)-B) ~ (log N)^{M+1}/(M+1)` is unbounded. The same example shows literal u-independent `(SI+)_as^M` fails to collapse unless imposed tube-uniformly.
  3. **PROVED / COUNTEREXAMPLE (exact Gaussian model class).** The exact Gaussian family `M(theta_k,N,s)` with `r_x=1+(theta_k+NR)a_x+b_{x+e}`, `t_x=s a_x b_{x+e}` has `c_k(R)=partial_{a_0}partial_{b_e}F_2|_0=theta_k+NR+s`. With `N=1/4`, `s=1/20`, `R_*=1`, `theta_k=B_L-3/10+eps_k`, `F(delta)=delta/2`, one gets `c_k(R_*+delta)=B_L+eps_k+delta/4` for *every* bounded sequence `(eps_k)`. Hence exact `(SI+)`, bounded moving coboundary, and failure of the scalar criterion are all realized inside one exact Gaussian/Lipschitz/contraction family with identical structural constants, decided solely by `(eps_k)`.
  4. **PROVED (source-level quantitative no-go).** Smith's printed Proposition `s03:prop:twoloop` (audited TeX, 4022 lines, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`) gives only `|beta^B_{j+1}-b_j| <= C_1 g_j^2(1+log(1/g_j))^{20}`, i.e. `O(u_j^{-1}(1+1/2 log u_j)^{20})` in `u=g^{-2}`. This is the same order as the two-loop coefficient `c_j/u_j` and cannot yield the required `O(u_j^{-2}(1+log u_j)^M)` remainder: the print-bound-to-target ratio is `u(1+1/2 log u)^{20}/(1+log u)^M -> infinity` for every finite `M` (`10^{94.02}` at `M=20`, `10^{65.65}` at `M=32`, `u=10^{100}`). The two-loop coefficient `c_{2,k}` is nowhere printed; the printed bounds are compatible with every bounded scalar sequence `c_k` (choose `C_1` larger than the tight `sup|c_k|`).
  5. **PROVED / PROVED-CONDITIONAL (ledger verdict for C12-L1).** Actual-Wilson `(SI+)`/`(SI+)_as^M`/bounded moving coboundary remains **OPEN** unconditionally. The shortest complete proof chain is exactly `(TAIL) + (2L) + (CC) + named Smith/Balaban readings => bounded moving coboundary => moving-CFN T1/T2` with the explicit constants above; the precise failing lemmas are `(2L)` (uniform two-loop extraction to order `u^{-2}(1+log u)^M`, `M=20` current / `32` conservative) and `(CC)` (bounded partial sums of the scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`). Neither is supplied by the printed corpus; full-state autonomy would imply both, but is a structural reading, not a printed theorem.
- **Scope / constants.** Abstract discrepancy equations and exact model-class computations. `G=SU(2)`, `u_k=g_k^{-2}=beta_W`, `L>=13` odd; `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`. Current row-sum remainder exponent `M=20` (`M=4a+8`, `a=3`); `M=32` is a valid conservative envelope. The sharpened moving-CFN constant is `C_v=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`; `C_v^(32)-C_v^(20)=(16/9)2^{20}(2^{12}-1)(C_r+2C_theta)`. No actual 4D SU(2) Wilson estimate is claimed.
- **Files.** Reproducibility script `checks.py` (pure Python 3 stdlib, deterministic, no external reads) and log `checks.log` (**157 PASS / 0 FAIL**).
- **One-line public summary.** The moving-coboundary reduction for literal L10 is exact only with a depth-uniform quantifier, is realized by every bounded scalar sequence inside an exact Gaussian transfer family, and cannot be closed from Smith's printed estimates because the two-loop extraction and the scalar bounded-partial-sum condition are independent missing inputs.
- **Opening exploited.** The inherited moving-coboundary/scalar-reduction chain for literal L10/E1 (`(SI+) => (SI+)_as^M => bounded moving coboundary`, with `(C_const)` iff in the bounded-Lipschitz class), the exact Gaussian mixed-derivative model, and Smith's audited two-loop remainder proposition and one-loop cumulative theorem.
- **Ledger item moved.** C12-L1: the conditional reduction is consolidated into the exact pair `(2L)+(CC)` with a sharp two-loop extraction no-go, a quantifier correction with counterexample, and an exact Gaussian realization proving the alternatives are decided solely by the scalar sequence; unconditional actual-Wilson C12-L1 remains `OPEN` with the precise failing lemmas named. Errata feedback to C12-L5 (quantifier; `M=20` currency) and C12-L8 (exact dependency gates).

## 0. Opening exploited -> result -> ledger status change

**Opening.** The inherited corpus proves an abstract equivalence: in the bounded-Lipschitz class a bounded moving coboundary exists iff `sup_N |sum_{j<N}(c_j(0)-B)|<infinity` (the scalar condition `(C_const)`); the state-dependent quadratic/Lipschitz part is an automatic coboundary; exact `(SI+)` and tube-uniform `(SI+)_as^M` are sufficient, not necessary; and the actual-Wilson scalar sequence `b_k^0=c_{2,k}^0(R_*^G)` is unproved. Smith's printed two-loop proposition gives only `O(g^2(1+log(1/g))^{20})`.

**Result.** We isolate four points that were conflated in the inherited chain. (i) The scalar iff is valid with a depth-uniform quantifier and explicit constants `C_a,L_a,C_theta` (Theorem 1), but fails under a trajectory-wise reading (Proposition 1.2), with an exact counterexample; this also governs the collapse of literal u-independent `(SI+)_as^M`. (ii) The exact Gaussian mixed-derivative family realizes *every* bounded scalar sequence, so bounded moving coboundary versus failure is not a property of the structural/Lipschitz/contraction data (Theorem 2). (iii) Smith's printed two-loop bound cannot produce the C12-L1 one-step expansion or even a bounded two-loop coefficient: the bound is `O(u^{-1}log^{20}u)`, the same order as the term to be extracted, and the ratio to the required `O(u^{-2}log^M u)` remainder diverges like `u(log u)^{-(M-20)}` (Theorem 3). (iv) Therefore the exact shortest proof chain for C12-L1 is `(TAIL)+(2L)+(CC)+named readings`, and the precise failing lemmas are `(2L)` and `(CC)`; actual Wilson remains `OPEN` unconditionally.

**Ledger status change.** C12-L1 is refined from a single vague `OPEN` to `OPEN (two named missing inputs: (2L) and (CC))`, conditional reduction `PROVED` with corrected quantifier and exact constants; model-class non-implication `PROVED`; source-level two-loop extraction no-go `PROVED`. C12-L5 gains the quantifier correction and `M=20` currency; C12-L8 gains the exact `(2L)/(CC)` gate.

## 1. Setting and inherited chain

Fix `G=SU(2)` fundamental, odd block factor `L>=13` (`L=3` illustrative), `u_k=g_k^{-2}=beta_W`, recursion `u_{k+1}=u_k-beta^B_{k+1}`. Put `R_*^G` for the two-loop reference, `delta_k=R_k-R_*^G`, and consider the one-step expansion on a tube `B_r`:
```
(1L)  beta^B_{k+1} = b_k + c_k(delta_k)/u_k + r_k,
      c_k:B_r->R,  b_k=c_k(0),  |r_k| <= C_r u_k^{-2}(1+log u_k)^M,
      L_c:=sup_k Lip(c_k)<infinity,  C_c:=sup_k sup_{B_r}|c_k|<infinity.
```
The leading sequence `b_k` is not the obstruction to a moving coboundary: the printed one-loop theorem gives `|B_n-A_L n|<=E` with `B_n=sum_{j<n}b_j`, so `alpha_k:=B_k-A_L k` is a bounded primitive (`|alpha_k|<=E`, `alpha_{k+1}-alpha_k=b_k-A_L`) that is removed by a bounded additive shift in the coordinate. Only the two-loop coefficient sequence `c_k(0)=b_k^0` of the expansion `(1L)` can obstruct.

Tail dynamics:
```
(TAIL)  delta_{k+1}=F_k(delta_k)+Psi_k(delta_k),  F_k(0)=0,  Lip(F_k)<=rho<1,
        sup_{B_r}||Psi_k||_* <= C_psi/u_k,  rho r + C_psi/U_* <= r,  delta_0 in B_r.
```
Scalar condition:
```
(CC)    exists B_1 in R :  M_0 := sup_{N>=1} |sum_{j=0}^{N-1}(c_j(0)-B_1)| < infinity.
```
Exact `(SI+)` corresponds to `c_k≡c_2` independent of `k` (with `C_theta=0`); the genuine asymptotic weakening with u-dependent coefficients is `c_k(delta;u)=c_2(delta)+eps_k(delta;u)` with `|eps_k|<=C_0 u^{-1}(1+log u)^M`, so `eps_k/u_k=O(u^{-2}(1+log u)^M)` is absorbed by `C_r -> C_r+C_0`. The literal u-independent form `c_k(delta)=c_2(delta)+O(u_k^{-1}(1+log u_k)^M)` is a different, stronger hypothesis; see Proposition 1.2(ii).

## 2. Theorem 1 - depth-uniform scalar criterion and quantifier correction

**Theorem 1 (PROVED).** Assume `c_k` are u-independent with `L_c,C_c<infty`, and `(TAIL)`. Let `R_*^G` be fixed as above.
1. **(Suff.)** If `(CC)` holds, define `alpha_0=0`, `alpha_{k+1}=alpha_k+c_k(0)-B_1`, and
   ```
   a_k^*(delta) := -sum_{n>=0}[c_{k+n}(F_{k+n-1} o ... o F_k delta) - c_{k+n}(0)],   a_k := alpha_k + a_k^*.
   ```
   Then the series converges absolutely and uniformly on `B_r`; `a_k` is affine in `B_1`, independent of `u`, and
   ```
   |a_k(delta)| <= C_a := M_0 + L_c r/(1-rho),   Lip(a_k) <= L_a := L_c/(1-rho),
   a_{k+1}(F_k delta + Psi_k(delta)) - a_k(delta) = c_k(delta) - B_1 + theta_k(delta),
   |theta_k(delta)| <= L_a C_psi/u_k =: C_theta/u_k.
   ```
2. **(Necessity under depth-uniform quantifier.)** Suppose there exist u-independent bounded Lipschitz `a_k:B_r->R` (`sup|a_k|<=C_a`, `Lip(a_k)<=L_a`), `B_1 in R`, and u-independent functions `theta_k:B_r->R` such that the displayed coboundary identity holds for all `delta in B_r` and all admitted histories with `u_k>=U_*`, and `|theta_k(delta)| <= C_theta u_k^{-1}(1+log u_k)^M` for all such histories. Since at each fixed `k` the exact-shooting family has `u_k->infinity` while the left side and `theta_k` are independent of `u`, the bound forces `theta_k(delta)=0`. Evaluating at `delta=0` and using `F_k(0)=0` gives `a_{k+1}(Psi_k(0))-a_k(0)=c_k(0)-B_1`; letting `u_k->infinity` in depth-uniform histories gives `a_{k+1}(0)-a_k(0)=c_k(0)-B_1` because `|a_{k+1}(Psi_k(0))-a_{k+1}(0)|<=L_a C_psi/u_k`. Hence `(CC)` holds with `M_0 <= 2 C_a`; `B_1` is unique.
3. **(Tolerance does not weaken the u-independent theorem.)** In particular, under the depth-uniform quantifier the `theta_k` tolerance in the definition of a bounded moving coboundary is a notational convenience, not extra room for scalar drift: any nonzero fixed `theta_k` is excluded by letting `u_k->infinity` at fixed `k`.

*Proof.* For (1), `|F_{k+n-1}...F_k delta|<=rho^n r`, so `|c_{k+n}(F...delta)-c_{k+n}(0)|<=L_c rho^n r` and the Lipschitz bound follows by summing `L_c rho^n`. Reindexing gives the exact identity `a_{k+1}^*(F_k delta)-a_k^*(delta)=c_k(delta)-c_k(0)`; replacing `delta` by `F_k delta+Psi_k(delta)` adds `theta_k(delta)=a_{k+1}^*(F_k delta+Psi_k(delta))-a_{k+1}^*(F_k delta)`, bounded by `L_a C_psi/u_k`. Adding `alpha` yields the displayed coboundary. For (2), the depth-uniform bound and `u_k->infinity` give `theta_k=0`; then evaluate at `0` and pass to the limit. Uniqueness: two coefficients `B_1,B_1'` with bounded partial sums give `N|B_1-B_1'|<=M_0+M_0'`. ∎

**Proposition 1.2 (quantifier correction; PROVED / COUNTEREXAMPLE in the scalar model class).**
1. **(Trajectory-wise failure.)** Fix `M>=0`, `C_theta=1`, an increasing sequence `u_k>=U_*` with `u_k->infinity` (e.g. `u_k=k+2`), and put
   ```
   c_k(delta) := B + eps_k,   eps_k := u_k^{-1}(1+log u_k)^M,   a_k(delta) := 0,   theta_k := -eps_k.
   ```
   Then `a_k` is bounded and Lipschitz (`C_a=L_a=0`), and along the trajectory `|theta_k| = u_k^{-1}(1+log u_k)^M <= C_theta u_k^{-1}(1+log u_k)^M`. Nevertheless
   ```
   sum_{j<N} (c_j(0)-B) = sum_{j<N} u_j^{-1}(1+log u_j)^M
   ```
   is unbounded: it grows like `(log N)^{M+1}/(M+1)` for `u_k~k` (for `M=0`, like `log N`, verified exactly at `N=128` in the checks). Thus the scalar "iff" is false under a trajectory-wise reading; the identity is a valid bounded moving coboundary with tolerance and yields moving-CFN with zero primitive, because `|c_k(delta_k)-B|/u_k` is already of the allowed `O(u_k^{-2}(1+log u_k)^M)` order.
2. **(Literal u-independent `(SI+)_as^M`.)** If `c_k,c_2` are independent of `u`, the bound `|c_k(delta)-c_2(delta)|<=C_0 u_k^{-1}(1+log u_k)^M` is imposed *tube-uniformly* (as in the seed theorem's "for every admitted history with `u_k>=U_*`"), then for fixed `k,delta` let `u_k->infinity` to get `c_k=c_2`: literal `(SI+)_as^M` collapses to exact `(SI+)`. If instead the bound is imposed only along a single increasing trajectory `u_k`, the sequence `eps_k=u_k^{-1}(1+log u_k)^M` above is a nonzero defect satisfying the bound, and it admits no bounded scalar moving primitive `(CC)` when `u_k~k`. The two readings are inequivalent; the genuine asymptotic weakening must be written with u-dependent coefficients, `c_k(delta;u)=c_2(delta)+eps_k(delta;u)`, and then `eps_k/u_k` is absorbed into `C_r`.

*Proof.* Direct substitution for (1); divergence is the integral test for `sum_{k>=2} (log k)^M/k`. For (2), tube-uniformity vs. single-trajectory reading is exactly the quantifier distinction; the absorbed form follows from `|eps_k(delta_k;u_k)|/u_k <= C_0 u_k^{-2}(1+log u_k)^M`. ∎

**Remark 1.3 (credit to prior audits).** The need for a depth-uniform quantifier in the scalar iff was flagged in the red-team audits of the inherited corpus; Proposition 1.2 supplies an explicit exact counterexample and separates the trajectory-wise tolerance class from the u-dependent asymptotic class.

## 3. Theorem 2 - exact Gaussian realization of every bounded scalar sequence

The exact Gaussian model of the inherited corpus is: on `Z^4`,
```
r_x = 1 + (theta + N R) a_x + b_{x+e},   t_x = s a_x b_{x+e},
W_{A,1} = sum_x r_x phi_x,   W_{A,2} = sum_x t_x phi_x^2.
```
Exact Gaussian integration gives `F_2 = sum_x (t_x + (1/2) r_x^2)` and
```
partial_{a_0} partial_{b_e} F_2 |_0 = theta + N R + s.
```
**Theorem 2 (PROVED polynomial identity / COUNTEREXAMPLE model classes).** Fix rationals `N=1/4`, `s=1/20`, reference `R_*=1`, and an arbitrary bounded sequence `(eps_k)` in `R`. For each `k` set
```
theta_k := B_L - 3/10 + eps_k,   c_k(R) := theta_k + N R + s,   F(delta)=delta/2,   Psi_k=0,
```
and use the abstract one-step expansion `beta^B_{k+1}=A_L+c_k(R_k)/u_k` (so `r_k=0`). Then:
1. `c_k(R_*+delta)=B_L+eps_k+delta/4`. In particular `c_k(0)` in `delta`-coordinates is `b_k^0=B_L+eps_k`, `Lip(c_k)=1/4`, `C_c<=|B_L|+1/4+sup|eps_k|`, `rho=1/2`, `C_psi=0`, and `delta_k=2^{-k}delta_0`. All structural constants are independent of `k` and of the sequence `eps`.
2. The Gaussian model satisfies `(1L)` with `r_k=0`, `L_c=1/4`, and Smith's printed bound `|beta^B_{k+1}-A_L|<=C_1 u_k^{-1}(1+1/2 log u_k)^{20}` for `C_1 := C_c` (since `(1+1/2 log u_k)^{20}>=1` for `u_k>=1`); the leading sequence is `b_j≡A_L`, so the cumulative bound holds with `E=0`.
3. On the centered orbit `delta_0=0` (i.e. `R_0=R_*=1`), `delta_k=0` and `c_k(R_k)=B_L+eps_k=c_k(R_*)` for every `k`. On the pure-Wilson orbit `R_0=0` (`delta_0=-1`), `R_k=1-2^{-k}` and `c_k(R_k)=B_L+eps_k-2^{-(k+2)}`.
4. Every bounded scalar sequence `(eps_k)` is therefore realized by one exact Gaussian transfer family with identical `N,s,F,L_c,rho`; in particular:
   - `eps_k≡0`: exact `(SI+)`, bounded moving coboundary with `a_k=alpha_k=0` and `B_1=B_L`; centered orbit satisfies literal physical E1 with `M=0`.
   - `eps_k=2^{-k}`: not exact `(SI+)`; bounded moving coboundary with `B_1=B_L`, scalar primitive `alpha_k=2(1-2^{-k})`, `M_0=2` (plus the automatic state primitive `a^*(delta)=-delta/2`); pure orbit has nonconstant drift so literal physical E1 fails.
   - `eps_k=(-1)^k/4` (or the period-2 `3/10,4/5` pair shifted by its mean `11/20`): not `(SI+)`; bounded moving coboundary with `B_1=B_L+mean`, `M_0<=1/4` and the same automatic state primitive; not pointwise E1.
   - `eps_k=1/(k+2)`: bounded moving coboundary fails (`sup_N|sum_{j<N}eps_j|=infinity`); weighted sum `sum eps_k/u_k` can still be bounded with `u_k=k+2` (e.g. `sum 1/(k+2)^2<1`).
   - `eps_k=+1` on blocks of length `2^{j+2}` and `-1` on the following equal blocks: partial-sum peaks `2^{j+2}->infinity`, so no bounded moving coboundary for any `B_1`.
   - `eps_k=u_k^{-1}(1+log u_k)^M` along a fixed increasing `u_k` (e.g. `u_k=k+2`): the scalar partial sums diverge (so `(CC)` fails), while the trajectory-wise tolerance identity holds with `a_k(delta)=-delta/2` and `theta_k=-eps_k` at the allowed tolerance `C_theta=1`; this is the tolerance class of Proposition 1.2(1) with a state-dependent Gaussian coefficient.

*Proof.* The mixed derivative is the coefficient of `a b` in `t_x+1/2 r_x^2`, equal to `s+theta+NR` (exact Fraction polynomial check for four rational tuples and for the step-dependent family). With `theta_k=B_L-3/10+eps_k`, `N=1/4`, `s=1/20`: `c_k(R)=B_L+eps_k+(R-1)/4`. The orbit and all bounds follow immediately. ∎

**Scope.** Theorem 2 is a model-class realization in an exact Gaussian transfer family, not an actual 4D SU(2) Wilson construction. Its content is structural: any argument concluding bounded moving coboundary (or its failure) from Lipschitzness, contraction, `O(1/u)` generation, Gaussianity, or boundedness of coefficients alone is invalid; the deciding datum is exactly the scalar sequence `c_k(R_*^G)`.

## 4. Theorem 3 - two-loop extraction no-go from the printed estimates

Let `beta^B_{k+1}(g_0,...,g_k)` be Smith's coupling increment, `b_k=lim_{g->0+}beta(g)=b_k^{lead}`, and `u_k=g_k^{-2}`.

**Printed facts (source-locked).** From the audited TeX (`sec03.tex`, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`):
- `s03:prop:twoloop` (lines 1161-1168) and `s03:eq:DS1` (lines 726-728): `b_k` exists, equals the coefficient of the Gaussian factor `log Z^{(k)}` alone, depends on no coupling and not on depth or torus, and
  ```
  |beta^B_{j+1}(g_0,...,g_j) - b_j| <= C_1 g_j^2 (1+log(1/g_j))^{20}
  ```
  with `C_1` independent of `j`, depth, torus, history.
- `s03:thm:head` (lines 2465-2468): `|B_n-c_G n log L|<=E`, `B_n=sum_{j<n}b_j`.
- `(B3)(b)-(d)` (lines 168-211) keeps `C^{(k)}`, `log Z^{(k)}`, `E^{(k+1)}` indexed by `k`; no line prints `C^{(k)}=C` or step-invariance of the Gaussian kernel.

**Theorem 3 (PROVED source-level/quantitative).**
1. In `u=g^{-2}` variables the printed two-loop bound is
   ```
   |beta^B_{k+1}-b_k| <= C_1 u_k^{-1}(1+(1/2) log u_k)^{20}.
   ```
   The C12-L1 one-step expansion `(1L)` requires a bounded uniformly-in-`k,u` coefficient `c_k` and a remainder `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`. The printed bound has the same `u^{-1}` order as the two-loop term and cannot produce `(1L)`: for any `C_1,C_r>0` the ratio of the printed allowance to the required remainder is
   ```
   R_M(u) := (C_1/C_r) * u * (1+(1/2)log u)^{20} / (1+log u)^M,
   log R_M = log u + 20 log log u - M log log u + O(1) -> infinity
   ```
   for every finite `M`. At `u=10^{100}`: `log10 R_20 = 94.02`, `log10 R_32 = 65.65` (checks S4).
2. The printed bound does not even bound a two-loop coefficient: `(beta^B_{k+1}-b_k)/g_k^2` is only bounded by `C_1(1+log(1/g_k))^{20}->infinity` as `g_k->0`. Conversely, every bounded sequence `(c_k)` is compatible with the printed bound: with `C_1:=sup_k|c_k|`, `|c_k|/u <= C_1 u^{-1}(1+(1/2)log u)^{20}` for all `u>=1`. Hence the print admits every outcome of Theorem 2 and implies none of exact `(SI+)`, `(SI+)_as`, or bounded moving coboundary.
3. Therefore `(2L)` below is a genuinely new analytic input, not a rewriting of the printed estimates. The printed `C_g^2 log^{20}` bound is sufficient for shooting/containment (with the one-loop cumulative bound) but not for C12-L1's two-loop moving-coboundary chain.

*Proof.* (1) Substitute `g^2=1/u` and `log(1/g)=(1/2)log u`; the ratio and its logarithm are elementary; monotonicity for large `u` is checked numerically at `u=10^{30},10^{40},10^{60},10^{100}`. (2) The first sentence is `|(beta-b_k)/g^2|<=C_1(1+log(1/g))^{20}`; the second is the displayed inequality using `(1+(1/2)log u)^{20}>=1`. (3) Follows from (1)-(2). ∎

**Remark 4.1 (M=20 currency).** The row-sum route gives `M(a)=4a+8`; `a=3` gives `M=20`, superseding the crude `M=32` (`a=6`). `M=32` remains a valid conservative exponent. For the sharpened moving-CFN constant `C_v=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`, the exact difference is `(16/9)2^{20}(2^{12}-1)(C_r+2C_theta)`; at the rational test `(A,B,C_c,C_a,C_r,C_theta,M)=(2/5,1/16,13/80,1/10,0,0,0)` it is `478/675<317/100` (checks S3).

## 5. Shortest proof chain and precise failing lemmas for C12-L1

**Lemma `(2L)` (uniform two-loop extraction; OPEN for actual Wilson).** For every step `k` there is a uniformly bounded Lipschitz functional `c_k:B_r->R` (`L_c<infty`, `C_c<infty`) and a sequence `b_k` with `|sum_{j<n}(b_j-A_L)|<=E` such that, uniformly in depth, torus and admitted histories with `u_k>=U_*`,
```
beta^B_{k+1} = b_k + c_k(delta_k)/u_k + r_k,     |r_k| <= C_r u_k^{-2}(1+log u_k)^M   (M=20; M=32 conservative).
```
(Equivalently, the two-loop coefficient is separated from the `O(u^{-1}log^{20}u)` printed bound; the `u`-dependent asymptotic form `c_k(delta;u)=c_2(delta)+eps_k(delta;u)` with `eps_k/u=O(u^{-2}log^M u)` is absorbed into `r_k` with `C_r->C_r+C_0`.)

**Lemma `(CC)` (scalar bounded partial sums; OPEN for actual Wilson).** For `b_k^0:=c_k(0)=c_{2,k}^0(R_*^G)`, there exist `B_1 in R` and `M_0<infty` with
```
sup_{N>=1} |sum_{j=0}^{N-1}(b_j^0-B_1)| <= M_0.
```
(Exact `(SI+)` implies `(CC)` with `B_1=c_2(0)` and `M_0=0`; autonomy of the one-step pure-background functional would imply exact `(SI+)`; neither is printed.)

**Theorem 4 (conditional closure; PROVED-CONDITIONAL on `(TAIL)+(2L)+(CC)` + named Smith/Balaban readings).** Assume `(TAIL)`, `(2L)` with `M` (20 or 32), `(CC)`, and the named readings `(B1)-(B3)(d),(B5'),(F1-lin),(CH2),(O4a),(O4b+),(O4c)/(LOC2*)` on the tube. Then:
1. `a_k=alpha_k+a_k^*` from Theorem 1 is bounded Lipschitz with `C_a=M_0+L_c r/(1-rho)`, `L_a=L_c/(1-rho)`, `C_theta=L_a C_psi`. If `b_k≡A_L` (the stationary/moving case `E=0`), the coordinate `v_k=u_k+a_k(delta_k)/u_k` satisfies
   ```
   v_{k+1}=v_k-A_L-B_1/v_k+e_k,   |e_k| <= C_v v_k^{-2}(1+log v_k)^M,
   C_v = (16/9)[2^M(C_r+2C_theta)+3A_L(|B_1|+C_c+C_a)+(4/3)|B_1|C_a]
   ```
   under the normalized margin `A_L-C_c/U_*-C_r U_*^{-2}(1+log U_*)^M>=A_L/2` and `U_*>=max(3A_L,4C_a,1)`; the inherited conservative constant `4[6A_L(|B_1|+C_c+C_a)+2|B_1|C_a+2^M(C_r+4C_theta)]` is valid under its larger threshold. For general bounded leading primitive `|alpha_k^{lead}|<=E`, use the two-scale coordinate `v_k=u_k+alpha_k^{lead}+a_k(delta_k)/u_k`; the two-scale constant is `C_v^{2s}=4[4|B_1|(K+Delta)+2K(C_a+C_c)+2^M(C_r+2C_theta)]` with `K=A_L+2E+C_c+C_r U_*^{-2}(1+log U_*)^M`, `Delta=E+C_a` (red-team-repaired form), subject to the stated threshold inequalities.
2. `B_1` is unique (and equals the Cesaro mean of `b_k^0`). Under `B_1<B_L` (resp. `=B_L`, `>B_L`) the usual forward-containment (resp. two-sided normal-form window, exit) conclusions follow from the moving-CFN + two-loop barrier. Literal pointwise physical `(E1)` additionally requires the transient/centering clause `c_k(F_k...F_1 delta_0)=B_1` for all `k` (or `delta_0=0`).
3. **Nothing else is missing at the abstract level:** `(TAIL)+(2L)+(CC)` is sufficient for bounded moving coboundary; conversely `(CC)` is necessary for any bounded moving primitive in the depth-uniform class (Theorem 1(2)), and failure of `(CC)` is realized by exact Gaussian models (Theorem 2), so both hypotheses are independent.

**Proof.** Combine Theorem 1(1) with the two-scale moving-CFN algebra and the standard Fatou/barrier step; all algebra is exact over `Q` and the constants are as displayed. ∎

**Precise failing lemmas for actual 4D SU(2) Wilson (OPEN).** Both `(2L)` and `(CC)` are unproved for actual Wilson and neither follows from Smith's printed estimates (Theorem 3; exact model realization Theorem 2). `(CC)` for the pure-background scalar sequence `b_k^0=c_{2,k}^0(R_*^G)` is the exact gate for bounded moving coboundary/CFN; `(2L)` is the gate that even makes `b_k^0` a well-defined uniformly bounded two-loop sequence with `O(u^{-2}log^M u)` remainder. Thus C12-L1 remains `OPEN` unconditionally; its ledger status is `PROVED-CONDITIONAL` on `(TAIL)+(2L)+(CC)+named readings`, with `(2L)` and `(CC)` independently attackable.

## 6. Reproducible checks

```
python3 checks.py > checks.log
tail -1 checks.log    # SUMMARY PASS=157 FAIL=0 TOTAL=157
```
Pure Python 3 stdlib (`fractions.Fraction`, `math`), deterministic, reads no external files. Sections:
- **S0 constants:** exact `gamma_2=51/121`; numerical `c_G,c_*,A_L(3),B_L(3),A_L(13),B_L(13)`, ratio `17/(11 pi^2)`, bracket `149/1000<B_L(13)<3/20`.
- **S1 Gaussian model:** exact Fraction polynomial computation of `partial_a partial_b F_2|_0=theta+NR+s` for four rational tuples; step-dependent `theta_k=B_L-3/10+eps_k` identities `c_k(R_*)=B_L+eps_k`, Lipschitz slope `1/4`, pure-Wilson and centered orbits for k=0..8.
- **S2 scalar witnesses:** exact partial sums for `2^{-k}` (`S_N=2-2^{1-N}`, primitive `2(1-2^{-k})`); alternating `3/10,4/5` coboundary with `B=11/20`, `alpha=(0,-1/4)`; harmonic `S_128 ~ 4.440899`, `S_1024 ~ 6.510151`, dyadic lower bounds; block-drift peaks `4,8,...,512`; harmonic weighted sum `<1` via telescoping; exact trajectory-wise tolerance counterexample for `M=0` and numerical ratio `1` for `M=20`.
- **S3 constants:** `M=20` vs `M=32` difference identities for old and sharpened `C_v`; `478/675<317/100`.
- **S4 two-loop extraction:** exact log-ratio table `log10 R_20(10^{100})=94.02`, `log10 R_32(10^{100})=65.65`, monotonicity in `u`, `g^2`-to-`u` exponent identity, compatibility of bounded `c_k` with the printed bound.
- **S5 periodic state-dependent example:** exact polynomial coboundary at both parities; `L_c=11/14`, `C_a=51/28`, `L_a=11/7` bounds verified against actual sup/Lipschitz; truncated canonical series agrees with closed form to `1e-12`.

All exact identities are rational; float/Decimal displays are `NUMERICAL` only.

## 7. Label / verdict summary

| Claim | Label |
|---|---|
| Theorem 1: depth-uniform scalar iff, canonical primitive, explicit `C_a=M_0+L_c r/(1-rho)`, `L_a=L_c/(1-rho)`, `C_theta=L_a C_psi` | `PROVED` (abstract) |
| Proposition 1.2(1): trajectory-wise tolerance counterexample `c_k=B+u_k^{-1}(1+log u_k)^M`, `a_k=0`, `theta_k=-c_k+B`, unbounded partial sums | `PROVED` / `COUNTEREXAMPLE` (scalar model class) |
| Proposition 1.2(2): literal u-independent `(SI+)_as^M` collapses only tube-uniformly; trajectory-wise nonzero defect | `PROVED` (abstract quantifier) |
| Theorem 2: exact Gaussian realization of every bounded scalar sequence; exact `(SI+)`, MC, harmonic/block-drift failure all share structural constants | `PROVED` polynomial identity / `COUNTEREXAMPLE` (Gaussian model class) |
| Theorem 3: printed `O(g^2 log^{20}(1/g))` bound cannot yield `(2L)` or a bounded two-loop coefficient; ratio diverges for every finite `M` | `PROVED` source-level / quantitative |
| `M=20` current exponent; `M=32` conservative; `C_v^(32)-C_v^(20)` exact identity | `PROVED` algebra |
| Theorem 4: conditional closure `(TAIL)+(2L)+(CC)+named readings => MC + T1/T2/T3(clause)` with explicit constants | `PROVED-CONDITIONAL` |
| `(2L)` uniform two-loop extraction for actual Wilson; `(CC)` scalar bounded partial sums for `b_k^0=c_{2,k}^0(R_*^G)` | `OPEN` (the two precise failing lemmas) |
| Actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^M`, bounded moving coboundary, literal L10/`(E1)`, `B_eff<=B_L`/`=B_L`, mass gap | `OPEN` unconditionally (no toy/model promotion) |

## 8. Credits and scope limitations

Internal inputs: the inherited moving-coboundary/scalar-reduction corpus, the prior erratum/quantifier audits, the exact Gaussian mixed-derivative model, and Smith's audited TeX `sec03.tex` (4022 lines, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`). External credits: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; unrefereed, conditional; Hypothesis 10.16 open); Balaban RG papers (1982/1984-88, DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`). No unlicensed material was copied; no external item is treated as a proof input. All model-class examples are exact finite-dimensional/Gaussian constructions, not 4D Wilson counterexamples; actual-Wilson C12-L1 remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
