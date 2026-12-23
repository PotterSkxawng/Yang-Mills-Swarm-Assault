# O4c/LOC2, c2^infinity/B_L and c2 history: F2 reproducibility kit, sharp-rate theorem, and exact errata

**Role:** Formalization/Reproducibility 2 (F2), Campaign C16. **Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`; finite algebra/combinatorics only unless a Balaban/Smith reading is explicitly named. No actual 4D SU(2) Wilson theorem, mass gap, or intermediate claim is made.

---

## 0. Bottom line

1. **New sharp-rate theorem (`PROVED-CONDITIONAL` on `(LOC2_T)`; algebra `PROVED`).** Under the tree-localized `(L1_T)-(L3_T)` hypothesis with constants `A0>=1, delta0>0`, the O4c kernel obeys `|Pi^(2)(x)| <= C(delta1) exp(-delta1 |x|_1)` for **every** `delta1 < delta0` (not merely `delta0/2`). The optimal exponential rate is exactly `delta0` and is not attained: a family of abstract Gaussian base factors satisfying `(L1_T)-(L3_T)` with uniform constants produces `Pi^(2)(D,D,D,D) >= c (D+1)^4 exp(-4 delta0 D)`. Consequently at rate `delta0` the polynomial prefactor degree 24 is also optimal (six fluctuation indices in a 4D box give `C(D+6,6)^4 ~ D^24` with tree length `|x|_1=4D`).
2. **Torus comparison rate (`PROVED-CONDITIONAL`).** Combining the exact `c0<=2` inside-ball error `O(l^8 e^{-kappa0 l})` with the outside-ball spanning-tree split at angle `theta` yields `|Pi_T - Pi| <= C(eta) e^{-eta l}` for every `eta < min(kappa0, delta0/4)`. This improves the previously exported rate `min(kappa0/2, 3 delta0/16)`; the supremum `min(kappa0, delta0/4)` is the best obtainable from this split.
3. **Independent rerun: 82 PASS / 0 FAIL.** `c16_verify.py` (pure Python 3 stdlib, deterministic, no network) writes `checks.log` and `manifest.json` (19 file dependencies with SHA-256, locator strings, missing-artifact check). It reproduces: 23 Wick pairings; 463 two-derivative monomials (`101` same-factor + `362` distinct; diagonal `282`); exact `(m,n)` distribution; `c0` histogram `[1524,622,37]` (total 2183, max 2); exact rational Isserlis equality `z2 = 72393527/10160640` with corrected 1/24 convention; `c_G^2 gamma2=c_*`, `B_L/A_L=17/(11 pi^2)`, `N_b` exponent chain; Cauchy-min/tree inequality on 3x3 grid (0 violations; F=empty fails); 0D determinant toy `5/4`; affine cascade history coboundary.
4. **Errata confirmed by the rerun (`PROVED` algebra/text).**
   - **E1 (constant).** In the O4C convention `W_1=aB+vB^3`, `W_2=qB^2+rB^4`, `z2=E[W_2+1/2 W_1^2]`, the `aaC` channel is `(1/2) a_i a_j C_ij`, so its row-sum bound is `(1/2) A0^3 D`, not `A0^3 D`. The exact `K_exp` is therefore `A0 Gamma0 + 3 A0 Gamma0^2 + (1/2)A0^3 + 3 A0^3 Gamma0 + (15/2)A0^3 Gamma0^2 <= 15 A0^3 Gamma0^2`, giving `|F2| <= 30 A0^3 Gamma0^2 D` (the archived `31` is a harmless factor-2 slack; conclusions unchanged).
   - **E2 (triple count).** The `rCC` term with `W_2=qB^2+rB^4` is `r(C_ij C_kl + C_ik C_jl + C_il C_jk)` (3 pairings); with the standard symmetric-tensor normalization `(1/24)r B^4` it equals `(1/8) r C_ij C_kl` under ordered sums. The displayed `(1/8)r(three terms)` in `C2_UNIFORM.md` line 69 triple-counts; exact rational Isserlis check confirms `wrong_r = 3*rcc`.
   - **E3 (scheme covariance).** For `v=u+c0+c1/u+c2/u^2` and `u'=u-A-B/u-C/u^2`, exact series inversion gives `A'=A`, `B'=B`, **`C'=C+B c0-A c1`** (the `c2` term drops). The formula printed in `C2_UNIFORM.md` §2 (`C+c1A+c0c1-c2+2c0B-c0^2 c1`) is wrong; `C2_ATTRACTOR.md` §2 has the correct formula. The script verifies the correct series identity on three rational tuples.
   - **E4 (norm typo).** `||chi||_1=(pi^2/3-1)^4=27.4942510...`; the displayed `27.3032...` in `O4C_LOC2.md` §6/§5 is a typo (`chi_0=1` plus `2 sum_{n>=1}(1+n)^{-2}`).
   - **E5 (inherited).** `p0=6` is false; `p0=24` is exact (box count `C(D+6,6)^4 ~ D^24`). Confirmed.

---

## 1. Sharp-rate theorem and proof

Let `(L1_T)-(L3_T)` hold with `A0>=1`, `delta0>0`, and let `Pi^(2)` be the two-background-derivative kernel of `F2=z2(A)-z2(0)` built from the 23 Wick pairings and 463 product-rule terms.

**Theorem 1 (rate).** For every `delta1 in (0,delta0)` there is `C(delta1)<infinity`, depending only on `A0,delta0,delta1` and the finite combinatorics, such that
```
|Pi^(2)_{mu nu}(x)| <= C(delta1) exp(-delta1 |x|_1),     M2 := sum_x |x|^2 |Pi^(2)(x)| < infinity.
```
The supremum of admissible exponential rates is exactly `delta0`; no constant `C(delta0)` works in the abstract `(LOC2_T)` class.

*Proof.* Each of the 463 differentiated monomials has `m<=5` base factors and at most `n<=6` internal fluctuation indices. Factor-wise `(L2_T)` gives `A0^m exp(-delta0 tau({0,x} union F))`; connectedness gives the tree-union inequality. For fixed `x`, sum over the at most 6 internal positions using the shortest tree to the path from 0 to x. Points in the 4D box spanned by `0,x` cost no extra tree length (`tau=|x|_1`, count at most `(1+|x|_1)^4` per point); points outside the box pay at least their `l1` distance to it, producing a convergent geometric factor. Hence
```
sum_{F, |F|<=6} exp(-delta0 tau({0,x} union F)) <= C (1+|x|_1)^24 exp(-delta0|x|_1).
```
(Equivalently, the polynomial-free spanning-tree bound at rate `delta0/2` gives the same conclusion with rate `delta0/2`; the polynomial form is the sharp one for rates approaching `delta0`.) For any `delta1<delta0`, `(1+|x|)^24 exp(-(delta0-delta1)|x|)` is bounded by a constant, giving the stated bound and summability. ∎

**Sharpness (`COUNTEREXAMPLE` in the abstract Gaussian base-factor class).** Fix `x=(D,D,D,D)`, `delta0>0`, and take `C_A(i,j)=delta_ij`, `W_{A,1}=0`, `W_{A,2}(B)=sum_i q_{ii}(A) B_i^2` with
```
q_{ii}(A) = 1 + c A_0 A_x exp(-delta0 tau({0,x,i})),     0<c<=1,  c r0^2<=1.
```
Then `|q_ii|<=2`, `|D_0 q_ii|<=c r0 exp(-delta0 tau({0,x,i})) <= c r0 exp(-delta0 tau({0,i}))`, `|D_x q_ii|<=c r0 exp(-delta0 tau({x,i}))`, and `|D_0D_x q_ii|<=c exp(-delta0 tau({0,x,i}))`; `(L1_T)`-`(L2_T)` hold with constants independent of `x` (and `(L3_T)` is transparent since only distances inside the ball enter). Since `C=delta`, `F2(A)=sum_i (q_{ii}(A)-1)` and
```
Pi^(2)(x) = partial_0 partial_x F2(0) = c sum_{i in Z^4} exp(-delta0 tau({0,x,i})).
```
Restricting to the box `i in [0,D]^4` gives `(D+1)^4` terms with `tau({0,x,i})=|x|_1=4D` (monotone path through `i`), hence `Pi^(2)(x) >= c (D+1)^4 exp(-delta0 |x|_1)`, which is not `O(exp(-delta0|x|_1))`. For six independent fluctuation coordinates the same box gives `C(D+6,6)^4 = Theta(D^24)` terms, proving that `p0=24` cannot be lowered at rate `delta0`. ∎

**Remark (why this matters).** `(O4c)` only asks for some `delta1>0`; the previous `delta0/2` rate was an artifact of absorbing a degree-24 polynomial at once. The sharp statement separates the two losses: rate can be any `delta1<delta0`, while the polynomial degree 24 is sharp. No change to the actual-Wilson status: `(O4c)` remains conditional on the named `(W),(H),(A),(TL)`/`(B5')` readings.

---

## 2. Torus comparison rate

A prior report's exact `c0` enumeration gives `c0<=2` for every one of the 463 monomials and every error-factor choice, hence inside-ball error `<= C_in l^8 exp(-kappa0 l)`. Outside the `l/4` ball, write the spanning-tree weight as `q^{Sigma}=q^{(1-theta)Sigma}q^{theta Sigma}`. Since the tree contains `0` and a bad point `y` at torus distance `>=l/4`, one gets `exp(-(1-theta)delta0 l/4)`; summing the remaining `theta` weight over `n<=6` vertices gives `S4(theta delta0)^n`. Thus for every fixed `theta in (0,1)`,
```
|Pi_T(x)-Pi(x)| <= C_theta exp(-(1-theta)delta0 l/4) + C_in l^8 exp(-kappa0 l),   |x|_infty<=l/4.
```
For any `eta < min(kappa0, delta0/4)`, choose `theta` small with `(1-theta)delta0/4 > eta` and absorb `l^8` into `exp(-(kappa0-eta)l)`. Therefore
```
|Pi_T(x)-Pi(x)| <= C(eta) exp(-eta l),    eta < min(kappa0, delta0/4).
```
This strictly improves the exported `kappa_V=min(kappa0/2, 3delta0/16)`; all four `(O4c)` items hold with the improved constants. (Endpoint attainment is not asserted.)

---

## 3. What the independent rerun verified (82 PASS / 0 FAIL)

Run from `the working archive`: `python3 c16_verify.py`; writes `checks.log` and `manifest.json`.

| Group | Checks (all PASS) |
|---|---|
| Manifest/locators | 19 dependency files present with SHA-256; `BP_RG2_COMPLEX_B.md` confirmed absent; Smith `sec03` B1/B2/B3/B5 and linearized-lifts/`N_b<=g^{-1/8}` locators; Balaban `pbg` Theorems 3.12/3.14/3.15; RG2 Lemmas 1-2/(1.36)/(2.38). |
| Constants | `c_G^2*51/121=c_*`, `B_L/A_L=17/(11pi^2)`, `N_b` exponent chain (`13/8,13/4,39/8`), `||chi||_1=(pi^2/3-1)^4`, slow coordinate beats every exponential. |
| Scheme | Correct `C'=C+Bc0-Ac1` verified as exact rational series on three tuples; archived wrong formula differs (`-59/60` vs `103/60` for one tuple). |
| Wick combinatorics | 23 pairings `1+3+1+3+15`; all connected (`vvCCC` 9 one-cross + 6 three-cross); 463 monomials, 101/362 split, diagonal 282; `(m,n)` distribution; `c0` histogram `[1524,622,37]` exactly, total 2183, max 2. |
| Exact rational Wick | N=2 Gaussian Isserlis check of corrected 23-term formula: `z2=72393527/10160640`; 1/24 `rCC` convention vs triple-counted display: `wrong=3*rcc=65/32`. |
| Sharp rates | Degree-24 box count `C(16,6)^4=4.1124e15 > 17^6`; box lower bound `(D+1)^4 exp(-4D)`; polynomial absorption for `eps=0.1`; torus exponent inequalities. |
| Cauchy/tree | 3x3 nonempty-F Steiner inequality `T12<=T1+T2<=2max(T1,T2)` with 0 violations; `F=empty` failure; `M/(2r)` extremal; `q=1/2,T=10` violation factor 16. |
| c2/core | 0D Gaussian determinant toy `d_A0 d_A1 F2^tail=5/4` exact; affine cascade `B_eff` history independent, weighted difference decays `O(1/N)`; neutral tail `B_eff` history dependent. |

Dependencies are pure stdlib (Python 3.9); no non-stdlib packages or network are needed. Missing artifact flagged: the secondary note `BP_RG2_COMPLEX_B.md` cited by `O4AB_PROOF.md` is absent; it is not mathematically load-bearing once `rg2.txt` Lemmas 1-2 locators are used and its factor 2 is absorbed into `a'`.

---

## 4. c2^infinity, history independence, and exact residual (status)

The rerun confirms the exact algebra behind `c2^infinity`: in the abstract Gaussian determinant toy the tail contribution is `5/4 != 0`, so `c2^infinity = c2^loc(V_infinity)` with `V_infinity=(I-M0)^{-1}R_G` cannot be replaced by the pure-Wilson `c2^0`; in the affine contractive cascade `R_{j+1}=M R_j+G`, `c2(j)=c0+ell(R_j)+Q(R_j,R_j)`, the effective log coefficient is `B_eff=c0+ell(R_*)+Q(R_*,R_*)` independent of the initial tail, and initial-history differences enter only through a coboundary/`O(1/N)` constant. For the actual Balaban/Smith map, `c2^infinity=B_L=17/(3pi^4) log L`, `B_eff=B_L`, `B_eff<=B_L`, and uniform history independence remain `OPEN`/`CONJECTURE`: the exact rational checks certify the abstract residual structure, not the 4D Wilson coefficients.

**Exact residual ledger:** `B_eff - B_L = [c2^0(R_*) - B_L] + [L(V_inf)+Q(V_inf)]` in the linear-source decomposition, with `c2^0` the pure-Wilson 23-term Wick functional; both brackets are uncomputed for the 4D block average.

---

## 5. Files

- `REPORT.md` (this file)
- `c16_verify.py` - independent pure-stdlib rerun (82 PASS / 0 FAIL; exits nonzero on any fail)
- `checks.log` - full check log
- `manifest.json` - SHA-256 manifest of inspected dependencies and missing artifact record

**Labels at end:** sharp rate theorem and torus rate `PROVED-CONDITIONAL` on `(LOC2_T)` (algebra `PROVED`); base-factor sharpness family `COUNTEREXAMPLE` in the abstract Gaussian class; errata E1-E5 `PROVED` algebra/text; actual 4D SU(2) Wilson `(O4c)`, `c2^infinity=B_L`, history independence, `B_eff=B_L`/`B_eff<=B_L`, mass gap: `OPEN` (conditional chain unchanged).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
