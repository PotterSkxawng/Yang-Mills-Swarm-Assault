# Unified multi-scale moving CFN, state-dependent weighted forcing, M=20 currency, and a threshold erratum for C12-L4

## Integrator card

- **Exact claims / labels.**
  1. **Master multi-scale moving-CFN theorem (`PROVED`, abstract algebra/difference equations).** A single coordinate
     `w_k = u_k + alpha_k + (a_k(delta_k)+sigma_k)/u_k - S_k`
     simultaneously absorbs (i) a bounded leading-drift primitive `alpha_k` (`b_k=A+eta_k`, `alpha_{k+1}-alpha_k=eta_k`, `|alpha_k|<=E`), (ii) a scalar coefficient-forcing primitive `sigma_k` (`sigma_{k+1}-sigma_k=eps_k`, `|sigma_k|<=F`), (iii) a bounded moving coboundary `a_k` for the state-dependent coefficient `c_k(delta)` with tolerance `theta_k` (`|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M`), and (iv) a signed state-dependent forcing `tilde_eps_k(delta)` whose pathwise weighted cumulative sum `S_k=-sum_{j<k}tilde_eps_j(delta_j)/u_j` is bounded by `F_w` (no sign or pointwise bound assumed). It yields one fixed-coefficient recursion `w_{k+1}=w_k-A-B/w_k+e^w_k`, `|e^w_k|<=C_w w_k^{-2}(1+log w_k)^M`, with the explicit constant
     `C_w = (16/9)[2DK + 4|B|(K+Delta) + (1+log(4/3))^M(C_r+2C_theta)] + 2|B|F_w`,
     `Delta=E+C_a+F`, `D=C_a+C_c+F`, `K=A+2E+(C_c+2F)/U_*+2F_w+C_r U_*^{-2}(1+log U_*)^M`, under the repaired threshold `U_* >= max(1, exp(M/2-1), 4E, 4(C_a+F), 4Delta, 4(Delta+F_w), 4F_w, 3A, 2K)` and margin `2E+(C_c+2F)/U_*+2F_w+C_r U_*^{-2}(1+log U_*)^M <= A/2`. `B` is unique on depth-uniform exact-shooting tubes. It strictly generalizes the two-scale theorem, the multi-scale primitive theorem, the weighted-forcing comparison theorem, and the state-dependent weighted-forcing theorem (all recovered as special cases).
  2. **Threshold/margin erratum with certified rational counterexample (`COUNTEREXAMPLE`, abstract/model class; `PROVED` repair).** The inherited multi-scale and weighted-forcing thresholds bound `r_k` at `U_*` using the pointwise expression `u^{-2}(1+log u)^M`, but this expression increases on `(1, exp(M/2-1))`. Explicit rational witness: `M=32`, `A=1`, `E=C_a=F=C_c=C_theta=F_w=0`, `C_r=10^{-12}`, `U_*=4`, `u_0=16`, `r_0=-3` satisfies every displayed inherited threshold and margin (certified using `log 4<7/5`, `log 16>5/2`) yet gives `beta_1=-2`, `u_1=18`, `|u_0-u_1|=2>K<1.1`, contradicting the stated step bound. Adding `U_*>=exp(M/2-1)` (or replacing `f(U_*)` by `sup_{u>=U_*} f(u)`) repairs the proof; at `M=20` this costs only `U_*>=e^9≈8103` and at `M=32` `U_*>=e^15≈3.27e6`, far below the inherited `U_*~10^{29.8}` route values.
  3. **Currency `M=20` vs `M=32` and sharp `O(u^{-1}log^M u)` frontier (`PROVED` abstract/model class; `PROVED-CONDITIONAL` on the named O4c/Smith/Balaban readings for the sourced `M=20`).** All master-theorem constants are explicit functions of arbitrary `M>=0` and are nondecreasing in `M` (strict when `U_*>1` and `C_r+2C_theta>0`). The row-sum O4c-to-L10 chain supplies `M=4a+8=20` (`a=3`); the `M=32` C12 currency came from the crude `a=6` bound. At `M=20` the absorbed coefficient-defect class is `|tilde_eps_k|<=C u_k^{-1}(1+log u_k)^{20}`; the `M=32` allowance is strictly larger by `(1+log u_k)^{12}` (`≈10^{28.37}` at `u=10^{100}`), so a defect `u^{-1}(1+log u)^{21}` is absorbed at `M=32` but is fatal at the sourced `M=20`. The pointwise frontier is sharp: `u^{-alpha}(1+log u)^beta` is absorbed iff `alpha>1`, or `alpha=1, beta<=M`; step-index summable defects (`2^{-k}`) still fail at fixed early steps; scalar weighted summability is strictly weaker than the pointwise class.
  4. **Autonomy, non-Dini state-forcing separation, and hierarchy (`PROVED` abstract + `COUNTEREXAMPLE` in stated model class).** An autonomous one-step functional supplies a stationary bounded coboundary with explicit `C_a=L_c r/(1-rho)`, `L_a=L_c/(1-rho)`, `C_theta=L_a C_psi` and no extra analytic estimate; the master theorem then applies with `E=F=0`. Conversely coarse conclusions do not imply autonomy. A continuous stationary non-Dini coefficient `g(delta)=1/(n+1)` at `delta=2^{-n}` on `F(delta)=delta/2` has uniformly bounded pathwise weighted sums (`F_w=4/A`, exact harmonic identity) and is absorbed by the master theorem with `B=0, a=0`, yet admits no bounded moving coboundary for any `B`, even with the `O(u^{-1}(1+log u)^M)` tolerance. This proves state-dependent weighted forcing is strictly weaker than the bounded-moving-coboundary class (separator in the stated model class only).
  5. **Minimal actual-Wilson missing lemma `ML_W` (`OPEN`, isolated).** There is no actual 4D SU(2) Wilson proof or counterexample here. The minimal missing input is a depth-uniform, history-uniform two-loop coefficient/remainder estimate for the actual one-step increment with a bounded moving coboundary (or its weighted forcing weakening) plus coefficient matching `B<=B_L`/`B=B_L` and, for literal physical `(E1)`, transient centering. The printed Smith Prop. 4.15 bound `O(u^{-1}(1+log u)^{20})` does not define the two-loop `c_{2,k}`; `(SI+)`, L10, `(E1)`, `B_eff<=B_L`/`=B_L`, transient constancy, `E`, `(I1)`, `(I2)`, UV transfer, and mass gap remain `OPEN`.
- **Scope:** abstract Banach-chart / difference-equation theorems and exact model-class counterexamples; no actual 4D SU(2) Wilson input is discharged. Every actual-Wilson statement is `OPEN`.
- **Constants:** `c_G=11/(3π^2)`, `c_*=17/(3π^4)`, `γ_2=c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π^2)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`, `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`. New/updated: `Delta`, `D`, `K`, `C_w` displayed above; exact rational test values (`M=0`): `Delta=19/200`, `D=7/40`, `K=722/625`, `C_w=178487/187500`; threshold witness constants `M=32`, `C_r=10^{-12}`, `U_*=4`, `u_0=16`, `r_0=-3`; sourced exponents `M=20` (row-sum `a=3`) vs `M=32` (crude `a=6`), `M=20=4·3+8`, `M=32=4·6+8`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (**94 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no external reads).
- **One-line public summary:** One exact multi-scale coordinate absorbs a bounded leading primitive, scalar forcing primitive, moving coboundary, and signed state-dependent weighted forcing with explicit constant; the inherited threshold has a certified rational counterexample and exact repair, the sourced exponent is `M=20` rather than `M=32`, and the non-Dini separator plus minimal actual-Wilson missing lemma are isolated.
- **Opening exploited:** combined the report multi-scale moving-CFN/weighted-forcing theorem (leading/coefficient primitives + moving coboundary + weighted forcing shift with explicit constants) and its autonomy corollary; the report state-dependent signed weighted-forcing check suite and non-Dini separator; the report row-sum `M=20` O4c-to-L10 transfer and exact forcing frontier; the earlier working reports threshold/margin-gap and constant-repair observations; and the earlier working reports line-locked source audit (Smith Prop. 4.15/Theorem 4.24: cumulative one-loop bound printed, two-loop `c_{2,k}` not printed).
- **Ledger item moved:** `C12-L4` - general abstract multi-scale + state-dependent signed weighted forcing + autonomy scope closed by the master theorem with repaired threshold and sharper constant; `O(u^{-1}log^M u)` currency corrected to the sourced `M=20`; threshold erratum and non-Dini separator certified; actual-Wilson core isolated as `ML_W` (`OPEN`); conditional chain `PROVED-CONDITIONAL` on the named readings.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson remains `OPEN`.** No actual-Wilson `(SI+)`, `c_{2,k}`, `B_eff`, `B_eff<=B_L`/`=B_L`, literal L10/`(E1)`, existence, or mass-gap statement is proved or refuted. All unconditional results below are exact abstract difference-equation theorems (`PROVED`) or explicit model-class counterexamples (`COUNTEREXAMPLE` in the stated model class only).
2. **C12-L4 abstract/conditional scope is closed by one master theorem.** The earlier two-scale theorem, the multi-scale theorem with scalar forcing primitive, the weighted-forcing comparison theorem, and the state-dependent signed weighted-forcing theorem are four faces of a single exact coordinate. The constant is explicit and improves the previous `(16/9)`/`2^M` log conversion.
3. **Two inherited bookkeeping errors are repaired.** (i) The threshold/margin must control `sup_{u>=U_*} u^{-2}(1+log u)^M`, not its value at `U_*`; an exact rational witness violates the stated step bound under all inherited inequalities. (ii) C12-L4 constants and frontiers must be stated at the sourced `M=20`, not `M=32`; the `M=32` allowance is strictly larger and unsupported by the row-sum chain.
4. **The sharp frontier and strict hierarchy are confirmed.** Pointwise coefficient tolerance `O(u^{-1}(1+log u)^M)` is the exact boundary; scalar weighted summability is strictly weaker; state-dependent weighted forcing is strictly weaker than bounded moving coboundaries (non-Dini separator); autonomy is sufficient but not necessary for coarse conclusions.
5. **The only missing actual-Wilson ingredient is `ML_W`** (plus `B` matching and, for raw `(E1)`, transient centering); the printed one-loop remainder does not define the two-loop coefficient.

---

## 1. Setting, dictionary, inherited constants

Pinned dictionary (inherited, not re-derived): `G=SU(2)` fundamental, odd block factor `L>=13` (`L=3` illustrative), `u_k=g_k^{-2}=beta_W=4x`, `u_{k+1}=u_k-beta^B_{k+1}`, sign convention `beta^B_{k+1}:=u_k-u_{k+1}`. Constants:
```
c_G = 11/(3 pi^2),   c_* = 17/(3 pi^4),   gamma_2 = c_*/c_G^2 = 51/121,
A_L = c_G log L,     B_L = c_* log L,     B_L/A_L = 17/(11 pi^2).
A_L(3)=0.408146557323525, B_L(3)=0.063910560808055;
A_L(13)=0.952906917895741, B_L(13)=0.149213105997897.
```
Smith's structural output `|B_n-A_L n|<=E`, `B_n=sum_{j<n}b_j` (Theorem 4.24) is used only as the named bounded-primitive input (`b_k=c_k(0)` or the one-loop coefficient); it is not upgraded to an actual-Wilson proof. No normalization `a_k(0)=0` is imposed (inherited erratum). Model-class targets: `(T1)` forward containment (`B<=B_L`), `(T2)` two-sided normal-form window (`B=B_L`), `(T3)` literal pointwise `(E1)` in physical `u` (additionally needs transient centering).

## 2. Master Theorem - unified multi-scale moving CFN with state-dependent weighted forcing (`PROVED`, abstract)

Let `E` be a real Banach space, `B_r` its closed `r`-ball, `A>0`, `B in R`, `M>=0`, `0<rho<1`. Work on a finite tube `0<=k<=N` with `u_k>=U_*` and `delta_k:=R_k-R_*^G in B_r` for all `k<=N`. Assume:

- **(M0) Bounded leading primitive.** `b_k=A+eta_k` and there exist real `alpha_k` with `alpha_0=0`, `alpha_{k+1}-alpha_k=eta_k`, `sup_{k<=N}|alpha_k|<=E<infinity`.
- **(M1) One-step expansion with scalar forcing primitive and signed state-dependent forcing.** There exist a scalar sequence `eps_k` with primitive `sigma_0=0`, `sigma_{k+1}-sigma_k=eps_k`, `sup_k|sigma_k|<=F<infinity`; arbitrary signed state-dependent functions `tilde_eps_k:B_r->R`; and
  ```
  beta_{k+1} := u_k - u_{k+1}
      = A + eta_k + [c_k(delta_k) + eps_k + tilde_eps_k(delta_k)]/u_k + r_k,
  |r_k| <= C_r u_k^{-2}(1+log u_k)^M,    C_c := sup_k sup_{B_r}|c_k| < infinity.
  ```
  Define `S_0=0`, `S_{k+1}=S_k - tilde_eps_k(delta_k)/u_k` and assume the pathwise bound `sup_{0<=k<=N}|S_k|<=F_w<infinity`. No pointwise bound, sign, or regularity of `tilde_eps_k` is assumed beyond this weighted bound along the orbit. (The scalar forcing `eps_k` with bounded primitive is the special case `F>0, tilde_eps=0`; bounded weighted scalar forcing is `F=0, tilde_eps_k=eps_k` scalar; the state-dependent weighted-forcing problem is `F=0` with general `tilde_eps_k`.)
- **(M2) Tail dynamics.** `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)` with `F_k(0)=0`, `Lip(F_k)<=rho<1`, `sup_{B_r}||Psi_k||<=C_psi/u_k`, tube closure `rho r + C_psi/U_* <= r`, and `delta_0 in B_r`.
- **(M3) Bounded moving coboundary with tolerance.** There are `a_k:B_r->R`, `theta_k`, `sup_k sup_{B_r}|a_k|<=C_a<infinity`, and
  ```
  a_{k+1}(F_k delta + Psi_k(delta)) - a_k(delta) = c_k(delta) - B + theta_k(delta),
  |theta_k(delta)| <= C_theta u_k^{-1}(1+log u_k)^M.
  ```
  No value of `a_k(0)` is prescribed and no Lipschitz bound on `a_k` is used.

Define
```
Delta := E + C_a + F,          D := C_a + C_c + F,
K := A + 2E + (C_c + 2F)/U_* + 2F_w + C_r U_*^{-2}(1+log U_*)^M,
v^0_k := u_k + alpha_k + (a_k(delta_k)+sigma_k)/u_k,      w_k := v^0_k - S_k,
C_w := (16/9)[ 2 D K + 4|B|(K+Delta) + (1+log(4/3))^M (C_r+2C_theta) ] + 2|B| F_w.
```
Assume the repaired threshold and margin:
```
U_* >= max(1, exp(M/2-1), 4E, 4(C_a+F), 4Delta, 4(Delta+F_w), 4F_w, 3A, 2K),        (T*)
2E + (C_c+2F)/U_* + 2F_w + C_r U_*^{-2}(1+log U_*)^M <= A/2.                       (M*)
```
(Equivalently, without the explicit `exp(M/2-1)` clause, replace `C_r U_*^{-2}(1+log U_*)^M` in `K` and (M*) by `C_r Phi(U_*)` with `Phi(U_*):=sup_{u>=U_*} u^{-2}(1+log u)^M`; see §3.)

**Theorem.** Under (M0)-(M3), (T*), (M*), for every `0<=k<N`:
```
w_k >= u_k/2,   |w_k-u_k| <= Delta+F_w,   v^0_k in [w_k/2, 3w_k/2],   u_{k+1} >= u_k/2,
beta_{k+1} in [A/2, K],
w_{k+1} = w_k - A - B/w_k + e^w_k,    |e^w_k| <= C_w w_k^{-2}(1+log w_k)^M.
```
Moreover `B` is unique among bounded moving coboundaries for fixed data `(c_k,F_k,Psi_k)` on any depth-uniform exact-shooting tube with `u_k>=U_*+c(N-k)` (`c>0`) and `sum_{k<N} u_k^{-1}(1+log u_k)^M = o(N)` (automatic when `u_0` grows polynomially in the depth `N`).

**Proof.** Put `a_k:=a_k(delta_k)`, `c_k:=c_k(delta_k)`, `theta_k:=theta_k(delta_k)`, `tilde_eps_k:=tilde_eps_k(delta_k)`, `eta_k=alpha_{k+1}-alpha_k`, `eps_k=sigma_{k+1}-sigma_k`. From (M3), `a_{k+1}=a_k+c_k-B+theta_k`. Subtract the one-step recursion from the definition of `v^0`:
```
v^0_{k+1}-v^0_k
 = u_{k+1}-u_k + eta_k + (a_{k+1}+sigma_{k+1})/u_{k+1} - (a_k+sigma_k)/u_k
 = -A - (c_k+eps_k+tilde_eps_k)/u_k - r_k
   + (a_k+c_k-B+theta_k+sigma_k+eps_k)/u_{k+1} - (a_k+sigma_k)/u_k
 = -A - B/v^0_k + e^0_k - tilde_eps_k/u_k,
```
where the exact residual identity is
```
e^0_k = B(1/v^0_k - 1/u_{k+1})
        + (a_k+c_k+sigma_{k+1})(1/u_{k+1} - 1/u_k)
        + theta_k/u_{k+1} - r_k.                                   (2.1)
```
(Indeed `-(c_k+eps_k)/u_k + (c_k+eps_k)/u_{k+1} = (c_k+eps_k)(1/u_{k+1}-1/u_k)` and `sigma_k+eps_k=sigma_{k+1}`; the `tilde_eps_k/u_k` term stays explicit.) With `f_k:=-tilde_eps_k/u_k=S_{k+1}-S_k` and `w_k=v^0_k-S_k`, subtraction gives
```
w_{k+1}-w_k = -A - B/v^0_k + e^0_k,
e^w_k := w_{k+1}-w_k+A+B/w_k = e^0_k + B S_k/(w_k v^0_k).          (2.2)
```
*Comparability and step bounds.* From (M0) and (M3), `|v^0_k-u_k| <= E + (C_a+F)/U_* <= Delta`. Since `|S_k|<=F_w`, `|w_k-u_k|<=Delta+F_w`. By (T*), `Delta+F_w <= u_k/4` and `F_w <= u_k/4`, so `w_k in [3u_k/4, 5u_k/4]`, hence `w_k>=u_k/2>=1`, `u_k <= (4/3)w_k`, and `v^0_k=w_k+S_k in [w_k/2, 3w_k/2]`. Also `|v^0_k-u_k|<=u_k/4`, so `v^0_k in [3u_k/4,5u_k/4]`.

For the step bound, (M1) gives
```
beta_{k+1} <= A + 2E + (C_c+2F)/U_* + |tilde_eps_k|/u_k + C_r u_k^{-2}(1+log u_k)^M <= K,
```
because `|tilde_eps_k|/u_k = |S_{k+1}-S_k| <= 2F_w` and, by `U_*>=exp(M/2-1)`, `u^{-2}(1+log u)^M` is nonincreasing for `u>=U_*`, so its value at `u_k` is at most its value at `U_*`. The lower bound uses `eta_k>=-2E`, `c_k+eps_k>=-C_c-2F`, `tilde_eps_k/u_k>=-2F_w`, and margin (M*), giving `beta_{k+1}>=A/2`. Hence `|u_k-u_{k+1}|<=K<=U_*/2<=u_k/2` by (T*), so `u_{k+1}>=u_k/2`.

*Residual bound.* Using `u_{k+1}>=u_k/2`, `|1/u_{k+1}-1/u_k|=|u_k-u_{k+1}|/(u_k u_{k+1})<=2K/u_k^2`. Using `v^0_k>=3u_k/4>=u_k/2` and `u_{k+1}>=u_k/2`, the numerator in the first term is `|u_{k+1}-v^0_k|<=|u_{k+1}-u_k|+|u_k-v^0_k|<=K+Delta`, and the denominator is at least `u_k^2/4`, so `|1/v^0_k-1/u_{k+1}|<=4(K+Delta)/u_k^2`. Also `|a_k+c_k+sigma_{k+1}|<=D`, `|theta_k|/u_{k+1}<=2C_theta u_k^{-2}(1+log u_k)^M`, and `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`. Therefore
```
|e^0_k| <= [2DK + 4|B|(K+Delta)] u_k^{-2}
           + (C_r+2C_theta) u_k^{-2}(1+log u_k)^M.
```
Now `u_k <= (4/3)w_k` and `w_k>=1`, so `u_k^{-2} <= (16/9)w_k^{-2}` and
`1+log u_k <= 1+log w_k+log(4/3) <= (1+log(4/3))(1+log w_k)`.
Folding the constant term into `(1+log w_k)^M>=1` yields
```
|e^0_k| <= (16/9)[ 2DK+4|B|(K+Delta) + (1+log(4/3))^M(C_r+2C_theta) ] w_k^{-2}(1+log w_k)^M.
```
Finally `|B S_k/(w_k v^0_k)| <= |B| F_w/(w_k*(w_k/2)) = 2|B|F_w w_k^{-2} <= 2|B|F_w w_k^{-2}(1+log w_k)^M`. Adding gives (2.2) with `C_w`. ∎

**Uniqueness of `B`.** Suppose `(a_k,theta_k,B)` and `(a'_k,theta'_k,B')` both solve (M3). Then `h_k:=a'_k-a_k` satisfies `|h_k|<=2C_a` and, along the orbit,
`h_{k+1}-h_k=(B-B')+(theta'_k-theta_k)`. Summing `k=0..N-1` gives
`|B-B'|N <= 2C_a + 2C_theta sum_{k<N} u_k^{-1}(1+log u_k)^M = o(N)`, forcing `B=B'`. ∎

**Remarks.** (i) When `F_w=0`, `S_k=0`, `w=v^0`, and the `(16/9)` conversion is already optimal for the ratio `u_k<= (4/3)w_k` implied by the stronger threshold `U_*>=4(Delta+F_w)`; it replaces the crude `4*2^M` conversion of the earlier multi-scale report by `(16/9)(1+log(4/3))^M` (strictly smaller for every `M>=0`). (ii) The `sigma_k` term is needed only when the forcing has bounded unweighted partial sums; the pathwise weighted bound `F_w` is strictly more general and contains the scalar weighted-forcing comparison as the special case `F=0`, `tilde_eps_k=eps_k` scalar. (iii) No sign assumption is used in (2.2); `S_k` can change sign. (iv) The threshold clause `U_*>=exp(M/2-1)` is necessary for the proof as written (§3).

### 2.1 Specializations (`PROVED`, abstract)

- **Two-scale moving CFN (lock removal):** `F=F_w=0`, `tilde_eps=0`, `sigma=0` recovers the `alpha_k`-plus-`a_k` coordinate with `Delta=E+C_a`, `D=C_a+C_c`, `K=A+2E+C_c/U_*+C_r U_*^{-2}(1+log U_*)^M` and constant `(16/9)[2DK+4|B|(K+Delta)+(1+log(4/3))^M(C_r+2C_theta)]`. In particular the Smith cumulative bound supplies `alpha_k` with `E`, removing the one-loop lock `b_k=A_L` for T1/T2.
- **Multi-scale primitive theorem:** `F_w=0`, `tilde_eps=0`, `F>=0` (scalar `sigma_k` primitive) yields the prior multi-scale coordinate `u_k+alpha_k+(a_k+sigma_k)/u_k` with the sharper conversion constant. Exact comparison with the prior constant `4[2DK+4|B|(K+Delta)+2^M(C_r+2C_theta)]`: our log-conversion coefficient is `(16/9)(1+log(4/3))^M < 4*2^M` for every `M>=0`.
- **Weighted-forcing comparison:** `F=0`, `tilde_eps_k` scalar (or state-independent), `sigma=0`; `w=v^0-S` is the exact `B S/(w v^0)` identity. The harmonic-convolution criterion `T_N^h(eps)=sum_{m<N} eps_{N-1-m}/(h+A m)` and its sharp classes are inherited, with the sharp sign convention `tilde_eps_k/u_k` (drift sign fixed by `S_k=-sum tilde_eps_j/u_j`).
- **State-dependent signed weighted forcing:** `F=0`, `sigma=0`, general `tilde_eps_k(delta)`, giving the exact `w` identity with `C_w` and no sign assumption; this formally supplies the report-level theorem for the prior report check suite (131/0) and generalizes it by keeping `E,C_a,C_theta` and by the sharper conversion.
- **Stationary/moving `C_v` with `F=0`, `E=0`, `C_a=0`:** the constant reduces to `(16/9)[2C_c K+4|B|K+(1+log(4/3))^M(C_r+2C_theta)]+2|B|F_w`, `K=A+C_c/U_*+2F_w+C_r U_*^{-2}(1+log U_*)^M`. For `F_w=0` this is a valid alternative to the stationary/moving `C_v` formulas; no claim of global pointwise optimality over the independently sharpened stationary constants is made.

## 3. Threshold/margin erratum with certified rational counterexample (`COUNTEREXAMPLE`; `PROVED` repair)

The earlier multi-scale theorem and the state-dependent weighted-forcing theorem state thresholds of the form `U_*>=max(1,4E,4(C_a+F),4Delta,3A,2K)` (plus `4(Delta+F_w),4F_w` in the weighted version) and margins bounding `C_r U_*^{-2}(1+log U_*)^M <= A/2`, with `K` defined using the value at `U_*`. The proof then uses `C_r u_k^{-2}(1+log u_k)^M <= C_r U_*^{-2}(1+log U_*)^M` for all `u_k>=U_*`. This inequality is false when `U_*<exp(M/2-1)`: `f(u):=u^{-2}(1+log u)^M` has derivative `f'(u)=f(u)[M/(1+log u)-2]/u`, so it increases on `(1, exp(M/2-1))` and decreases on `(exp(M/2-1),infinity)`.

**Exact rational witness (M=32).** Take `A=1`, `E=C_a=F=C_c=C_theta=F_w=0`, `C_r=10^{-12}`, `M=32`, `U_*=4`, `delta_0=0`, `a_k=c_k=theta_k=0`, `B=0`, `rho=1/2`, `F_k(delta)=delta/2`, `Psi_k=0`, and the single allowed residual `r_0=-3`. Then:
- `log 4 < 7/5` gives `f(4) < (12/5)^{32}/16`, hence `C_r f(4) < 9.176×10^{-2} < 1/10 < A/2`; margin (M*) holds strictly. Also `K < 1+0.092 < 11/10`, so `2K < 4`; with `3A=3`, all components of the inherited threshold (including `exp(-1)<1`) are at most `3<=U_*=4`. All hypotheses hold at `k=0`.
- `log 16 > 5/2` gives `C_r 16^{-2}(1+log 16)^{32} > 10^{-12}(7/2)^{32}/256 > 1004 > 3 = |r_0|`, so the residual bound `|r_k|<=C_r u_k^{-2}(1+log u_k)^M` holds exactly at `u_0=16`.
- Yet `beta_1 = u_0-u_1 = A+r_0 = -2`, so `u_1=18` and `|u_0-u_1|=2 > K < 1.1`, contradicting the theorem's claimed bound `|u_k-u_{k+1}|<=K` (and `beta_1>=A/2`). The repaired condition `U_*>=exp(M/2-1)=e^{15}≈3.27×10^6` excludes `U_*=4`; the same witness also satisfies the state-dependent weighted-forcing threshold as stated because `F=0` reduces `Delta_0=E+C_a=0`.

**Repair (`PROVED`).** Add `U_*>=exp(M/2-1)` (with the `max(1,·)` already present) to the threshold, or define `Phi(U_*):=sup_{u>=U_*} u^{-2}(1+log u)^M` (which equals `(M/2)^M e^{2-M}` when `U_*<exp(M/2-1)`, and `U_*^{-2}(1+log U_*)^M` otherwise) and replace `C_r f(U_*)` by `C_r Phi(U_*)` in `K` and margin (M*). Both repairs make the proof valid and preserve all constants except replacing the value at `U_*` by the maximum. At `M=20`, `e^{M/2-1}=e^9≈8103`; at `M=32`, `e^{15}≈3.27×10^6`; both are far below the route-scale thresholds `U_*~10^{29.8}` (`M=32`) / `10^{16.1}` (`M=20`), so the repair costs nothing in practice. The same repair is required in the two-scale and stationary moving-CFN margin statements (`e^{M/2-1}` or `Phi`).

## 4. Currency `M=20` vs `M=32` and the sharp `O(u^{-1}log^M u)` frontier

### 4.1 Sourced exponent (`PROVED` algebra + `PROVED-CONDITIONAL` on named readings)

The row-sum O4c-to-L10 chain replaces the crude `N_b^6 g^4` (`a=6`) remainder by the row-sum `N_b^3 g^4` (`a=3`) bound; the summation exponents are `M(a)=4a+2+6=4a+8`, giving `M=20` (`a=3`) and `M=32` (`a=6`). The report row-sum transfer carries `M=20` through the moving-CFN coordinate (`C_v^{(20)}<C_v^{(32)}`). All statements in §2 hold for every `M>=0`; their constants are explicit functions of `M`. For fixed data and `U_*>1`, `C_w(M)` is nondecreasing in `M` (strict if `C_r+2C_theta>0`) because both `(1+log U_*)^M` (in `K`) and `(1+log(4/3))^M` increase with `M`; hence the sourced `M=20` gives strictly sharper constants than the inherited `M=32` currency. For the exact rational `M=0` test data of `checks.py`, `C_w(0)=178487/187500≈0.952`; at `U_*=10` the same parameters give `C_w(20)≈3.64×10^6`, `C_w(32)≈6.13×10^12`; the `(1+log U_*)^{12}` ratio in the log-remainder term is `>10^{22}` at `U_*=10^{30}`. Consequently C12-L4 must be stated at `M=20`; any claim relying on an `O(u^{-1}(1+log u)^k)` tolerance with `20<k<=32` is unsupported by the sourced row-sum chain.

### 4.2 Sharp coefficient-defect frontier (`PROVED` algebra/model class)

The contribution of a scalar/state coefficient perturbation `tilde_eps_k` of size `C u_k^{-alpha}(1+log u_k)^beta` to the CFN residual is `-tilde_eps_k/u_k`; absorption into `C_r u_k^{-2}(1+log u_k)^M` requires exactly
```
|tilde_eps_k| u_k / (1+log u_k)^M <= C_r.
```
At fixed early step along shooting (`u_k->infinity`):
- `alpha>1`: absorbed for every fixed `beta`;
- `alpha=1, beta<=M`: absorbed; at `beta=M` the ratio is `C_r` (exact boundary);
- `alpha=1, beta>M`: ratio `(1+log u_k)^{beta-M}->infinity` (`COUNTEREXAMPLE` at the `M`-level; at `M=20`, `beta=21` fails already because `1+log u_k->infinity`, while the unsourced `M=32` would absorb it);
- `alpha<1`: fails for every finite `M` (`u_k^{1-alpha}(1+log u_k)^{beta-M}->infinity`; finite-`u` tests can mislead because `alpha=1/2, beta=0, M=32` is tiny at `u=10^{100}` but exceeds 1 by `u=10^{200}`, `log10` ratio `≈14.75`);
- `alpha=0`: fails at every fixed step for every `M`; summable-in-step `tilde_eps_k=2^{-k}` is still fatal because at fixed `k=10`, `u=10^{100}`, `M=32` the log10 ratio is `≈21.34` (`>10^{20}`), and at the sourced `M=20` it is `≈49.71`.
By contrast, coarse weighted summability is strictly weaker: scalar forcing `tilde_eps_k=u^{-alpha}` is harmless for every `alpha>0`; step-index `(log k)^{-p}` is harmless for coarse T1/T2 iff `p>=1` (constant asymptotic shift at `p=1`); coupling-dependent `(log u)^{-p}` is harmless for coarse conclusions iff `p>1` (`p=1` gives `log log` divergence). Thus `1/k`, `(log k)^{-2}`, and `2^{-k}` are coarse-harmless yet fail raw pointwise `(E1)` (model-class witnesses only). The same `M` currency applies to the harmonic-convolution frontier: at the sourced `M=20` the pointwise absorbed defect is `O(u^{-1}(1+log u)^{20})`, not `O(u^{-1}(1+log u)^{32})`.

### 4.3 Printed Smith remainder gap (line-locked source verdict)

The printed Smith Proposition 4.15 / Proposition 4.9(a) gives only `|beta^B_{j+1}-b_j| <= C_1 g_j^2(1+log(1/g_j))^{20}`, i.e. `O(u_j^{-1}(1+log u_j)^{20})`. This is (i) not a two-loop remainder `O(u_j^{-2}(1+log u_j)^M)`, and (ii) does not define any coefficient `c_{2,k}` of `u_k^{-1}`; the symbol `c_{2,k}` does not occur in the printed source. Even at `u=10^{100}` the ratio to the `u^{-2}(1+log u)^{32}` target is `4.443×10^{65}`. Smith Theorem 4.24 (`|B_n-c_G n log L|<=E`) supplies only the cumulative one-loop bound, i.e. the bounded primitive `alpha_k` in (M0). These are line-locked readings (conditional on the unrefereed source being correct), not actual-Wilson estimates.

## 5. Weighted forcing, autonomy, non-Dini separation, and hierarchy

### 5.1 Autonomy compatibility (`PROVED` abstract; `PROVED-CONDITIONAL` on source reading; actual Wilson `OPEN`)

Suppose the one-step functional is autonomous on the tube: `b_k≡A_L` (i.e. `eta_k≡0`), `F_k≡F`, `c_k≡c` with `c` bounded and `L_c:=Lip(c)<infinity`, `F(0)=0`, `Lip(F)<=rho<1`, and `delta_{k+1}=F delta_k+Psi_k(delta_k)` with `||Psi_k||<=C_psi/u_k`. Define `B:=c(0)` and
```
a(delta) := - sum_{n>=0} [c(F^n delta) - c(0)].
```
The series converges absolutely (`|c(F^n delta)-c(0)|<=L_c r rho^n`), `|a|<=C_a:=L_c r/(1-rho)`, `Lip(a)<=L_a:=L_c/(1-rho)`, and `a(F delta)-a(delta)=c(delta)-c(0)=c(delta)-B`. Evaluating at `F delta_k+Psi_k(delta_k)` gives (M3) with `a_k≡a`, `theta_k(delta)=a(F delta+Psi_k(delta))-a(F delta)`, `|theta_k|<=L_a C_psi u_k^{-1}`; hence `C_theta=L_a C_psi` works for every `M>=0` (with `(1+log u_k)^M>=1`). Thus the master theorem applies with `E=0`, `F=0`, and any additional scalar or state-dependent forcing enters only through `F_w`/`C_w`; no new full-functional analytic estimate is needed once autonomy holds. Conversely, the master theorem only needs (M0), (M3), and the weighted sum, so autonomy is sufficient but not necessary for coarse conclusions; the non-autonomous models (alternating `theta_k`/`N_k`, block drift, harmonic forcing) are witnesses that coarse conclusions do not imply autonomy.

**Source scope.** Smith's printed text fixes a unit-lattice/rescaling-invariant Gaussian factor but still indexes it by `k`; full-state autonomy of the rescaled step map is a coherent structural reading, not a printed theorem. Conditional on it, the one-loop lock `b_k≡A_L` follows from Theorem 4.24. However `c_{2,k}` is not printed, and extracting it with a two-loop remainder is a new analytic estimate. Therefore autonomy cannot discharge actual-Wilson `(SI+)`, L10, or `(E1)`; actual-Wilson `(SI+)` remains `OPEN`.

### 5.2 Non-Dini state-dependent weighted-forcing separator (`COUNTEREXAMPLE`, stated model class)

Let `F(delta)=delta/2` on `B_1=[-1,1]` (`rho=1/2`), `Psi=0`, and let `g:[0,1]->[0,1]` be the piecewise-linear interpolation of `g(0)=0`, `g(2^{-n})=1/(n+1)` (`n>=0`), with `g(-x)=g(x)`. Set `c_k(delta):=0` (so `B=0`, `a_k=0`), `alpha=0`, `sigma=0`, and state-dependent forcing `tilde_eps_k(delta):=g(delta)` in the master recursion with `A>0`, `B=0`, `r_k=0`. Along the pure orbit `delta_j=2^{-j}delta_0` (`|delta_0|<=1`), `g(delta_j)<=g(2^{-j})=1/(j+1)`. On any tube with step `beta>=A/2` (`u_{k+1}>=u_k/2` gives `u_j>=u_N+(A/2)(N-j)>= (A/2)(N-j)`), for every depth `N`:
```
sum_{j=0}^{N-1} g(delta_j)/u_j
 <= (2/A) sum_{j=0}^{N-1} 1/((j+1)(N-j))
 = (4/A) H_N/(N+1) <= 4/A,
```
using the exact identity `sum_{j=1}^N 1/(j(N+1-j))=2H_N/(N+1)` (checked exactly in `checks.py`). Hence `F_w=4/A` uniformly for all orbits in the ball (`B_r=B_1`). At `A=4`, `U_*=16`, `F_w=1`, margin `2F_w=2<=A/2=2` holds (with `C_r=0`) and the master theorem yields `w_{k+1}=w_k-A` exactly on the rational model orbit, `w_k=u_k-S_k` pinned.

Yet no bounded moving coboundary exists for any `B`, even with the `O(u_k^{-1}(1+log u_k)^M)` tolerance. Iterating the coboundary equation along `delta_j=2^{-j}` (and along exact-shooting histories `u_j->infinity` at fixed `j<=K`, which forces `theta_j->0`) gives
```
a_N(2^{-N}) - a_0(1) = sum_{j=0}^{N-1} [g(2^{-j}) - B] = H_N - B N.
```
For `B=0` this grows like `H_N`; for `B>0` like `-BN`; for `B<0` like `|B|N`; in every case `|a_N|` is unbounded. The Dini sum `sum omega(2^{-n})=sum 1/(n+1)` diverges, so `g` is the sharp continuous non-Dini boundary. Thus `(H-wt-state)` is strictly weaker than the bounded moving-coboundary class even state-dependently, while the master theorem still gives coarse CFN/window conclusions. No sign assumption is needed for this separator (the sequence is positive).

### 5.3 Strict hierarchy (all separations exact/model-class)

```
(H0) exact (SI+)  =>  (H1) tube-uniform O(u^{-1}(1+log u)^M)  =>  (H2) bounded moving coboundary
      =>  (H3) bounded scalar weighted forcing  =>  (H-wt-state) pathwise bounded weighted forcing
      =>  coarse T1/T2 via Master Theorem (with B matching; + transient for T3)
(H4) pointwise decay does NOT imply (H3)             [eps_k=(1+log(k+e))^{-alpha}, 0<alpha<1 exits]
(H3) does NOT imply (H2)                             [alpha=2 weighted-bounded, unweighted partial sums diverge]
(H-wt-state) does NOT imply (H2)                     [non-Dini g separator above]
(H2) does NOT imply (H0)/pointwise (E1)              [alternating eps_k=(-1)^k eta: a_even=0,a_odd=eta exact, yet ratio eta*u/(1+log u)^M -> infinity; log10 ≈23.35 at u=10^100,M=32]
(H0) with B_eff=B_L does NOT imply T3                [saturated c_{2,k}=B_L-2^{1-k}; partial sums 4(1-2^{-N})<4; minimax incl. limit =1; raw E1 fails]
```
The alternating model has exact bounded coboundary `a_even=0`, `a_odd=eta` (`a_{k+1}-a_k=(-1)^k eta`) and bounded weighted sum, yet literal pointwise `(E1)` fails for every fixed `B` and fixed `M`. The saturated transient `c_{2,k}=B_L-2^{1-k}` (exact block-map model `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c_2(R)=B_L-2+R`) satisfies `(H0)` exactly with `B_eff=B_L` and T2 window but fails T3; centering `R_0=R_*` restores literal `(E1)` with `M=0`. This confirms the hierarchy and all earlier separators.

## 6. Minimal actual-Wilson missing lemma `ML_W` (`OPEN`) and conditional chain

**Minimal package `L_min^{L4}` (`PROVED-CONDITIONAL` sufficiency; model-class necessity).**
- **(L0)** Leading cumulative bound: `b_k=A_L+eta_k` with bounded primitive `alpha_k` (`|alpha_k|<=E`; Smith Theorem 4.24 under the named readings), or the exact one-loop lock `b_k≡A_L`.
- **(L1)** One-step expansion with uniform bounded `c_k(delta)` and remainder `|r_k|<=C_r u_k^{-2}(1+log u_k)^M` at the sourced `M=20` (or any fixed `M>=0` with the explicit constant), plus any of:
  - **(H-mov)** bounded moving coboundary `a_{k+1}(F_k delta+Psi_k delta)-a_k(delta)=c_k(delta)-B+theta_k(delta)` with `sup|a_k|<=C_a`, `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M`;
  - **(H-prim)** scalar forcing `eps_k` with bounded primitive `sigma_k` (`sup|sigma_k|<=F`);
  - **(H-wt)** scalar weighted forcing `sup_N|sum_{j<N} eps_j/u_j|<=F_w`;
  - **(H-wt-state)** signed state-dependent weighted forcing `sup_N|sum_{j<N} tilde_eps_j(delta_j)/u_j|<=F_w`;
  - **(H-auto)** autonomy (`c_k≡c`, `F_k≡F`, `b_k≡A_L`), which implies (H-mov).
- **(L2)** Fixed-Banach contraction `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `Lip(F_k)<=rho<1`, `sup||Psi_k||<=C_psi/u_k`, `rho r+C_psi/U_*<=r`, `delta_0 in B_r`.
- **(L3)** Coefficient matching `B<=B_L` (T1) or `B=B_L` (T2); `B` unique when (H-mov) holds.
- **(T)** Transient clause for raw physical `(E1)`: `c_k(F_{k}^{circ k} delta_0)=B` for all `k` (or `delta_0=0`); otherwise only normal-form/averaged conclusions hold.

**Minimal missing actual-Wilson lemma `ML_W` (`OPEN`).** There exist `B in R`, `C_a<infinity`, functions `a_k` on `R_*^G+B_r`, and `theta_k` such that **uniformly over all admitted histories/tori/steps with `u_k>=U_*`, and with the depth-uniform exact-shooting quantifier (data independent of shooting depth, `u_k->infinity` at each fixed `k`)**,
```
a_{k+1}(F_k delta+Psi_k delta) - a_k(delta) = c_{2,k}(R_*^G+delta) - B + theta_k(delta),
|a_k(delta)|<=C_a,    |theta_k(delta)| <= C_theta u_k^{-1}(1+log u_k)^{20},
```
together with the two-loop one-step expansion defining `c_{2,k}` and remainder `O(u_k^{-2}(1+log u_k)^{20})`; or, for coarse T1/T2 only, the weaker pathwise weighted estimate
```
sup_N |sum_{k<N} (c_{2,k}(R_k^G)-B)/u_k| <= F_w
```
(up to `O(u_k^{-2}(1+log u_k)^{20})` remainders). Closing `ML_W` plus `B<=B_L`/`B=B_L` feeds the master theorem and the inherited Fatou/barrier lemmas to give T1/T2; `T3` additionally needs `(T)`. The depth-uniform quantifier matters: without it the displayed scalar "iff" fails (counterexample `u_k=k+2`, `F(delta)=delta/2`, `c_k(delta)=b_k=1/(k+2)`, `B_1=0`, `A_k=0`, `theta_k=-1/(k+2)` satisfies the coboundary with `|theta_k|=u_k^{-1}` while `sum 1/(k+2)` diverges; inherited red-team erratum). No abstract argument supplies `ML_W`, `B<=B_L`/`=B_L`, or `(T)`; all actual-Wilson targets remain `OPEN`.

**Why no stronger abstract theorem decides actual Wilson.** Periodic scalar models with the same `(M1)-(M3)` bounds realize `B<B_L` (T1 containment), `B=B_L` (T2 window), and `B>B_L` (exit) (identical structural constants); the saturated Gaussian/block models realize `B_eff=B_L` + `(SI+)` + T2 but fail raw `(E1)`. Thus structural O4c/CFN estimates cannot decide the sign of `B_eff-B_L` or the transient; those are independent actual-Wilson inputs.

**Dependency DAG (acyclic; machine-checked).** `C0 constants -> Master`; `A0 named readings -> Master`; `Smith cumulative -> Master`; `Autonomy -> Master`; `ML_W -> Master`; `Master -> T1,T2,T3`; `Bmatch -> T1,T2`; `Transient -> T3`. No path from `Master,T1,T2,T3` to `E_seed,I1,I2,UV,MassGap`; `ML_W,Bmatch,Transient` are open ancestors; corruption test adding `T2->MassGap` is detected.

## 7. Reproducibility, checks, and coverage

`python3 checks.py` (pure Python 3 stdlib: `fractions`, `decimal`, `math`, `os`; deterministic; reads no files; writes `checks.log`) -> **94 PASS / 0 FAIL**. Sections:
- **S0:** exact rational constants `(11/3)^2(51/121)=17/3`, `gamma_2=51/121`; `B_L/A_L=17/(11 pi^2)`, `A_L/B_L` at `L=3,13`.
- **S1:** exact `Fraction` verification of the full master identities (weighted-shift `w`, `v^0` recursion with forcing `f_k=-tilde_eps_k/u_k`, `w` recursion, residual `e^0` identity) on three independent signed rational 6-step orbits with nontrivial `alpha_k`, `sigma_k`, `theta_k`, `r_k`, and signed state-dependent forcing `tilde_eps_k(delta)`; non-vacuity and unshifted-recursion failure on every orbit; `sigma=0` specialization recovering the prior multi-scale residual form.
- **S2:** exact `M=0` constants (`Delta=19/200`, `D=7/40`, `K=722/625`, `C_w=178487/187500`), threshold/margin/tube-closure checks, a genuine exact rational 5-step orbit satisfying all hypotheses, exact `e^w` identity at every step, `max|e^w|w^2=0.020676<=C_w`, and corruption controls (unshifted recursion fails; inflated 100× residual violates `C_w`).
- **S3:** `M=20=4·3+8` vs `M=32=4·6+8`; strict growth `C_w(0)<C_w(2)<C_w(20)<C_w(32)` at `U_*=10` (`0.952<0.989<3.64e6<6.13e12`); `(1+ln U_*)^{12}>10^{20}` at `U_*=10^{30}`; coefficient frontier gap `log10((1+ln 1e100)^{12})=28.37>28`; `u^{-1}(1+ln u)^{21}` passes at `M=32` but fails at `M=20`; repair thresholds `e^9≈8103`, `e^{15}≈3.27e6`.
- **S4:** certified rational counterexample to the inherited threshold/margin using only rational bounds `log 4<7/5`, `log 16>5/2`: margin `<1/10`, `K<1.1`, threshold `<=3<=4`, allowed residual `>1004>3`, yet `beta_1=-2`, `u_1=18`, `|du|=2>K`; repaired threshold excludes it; same witness satisfies the state-dependent weighted-forcing threshold as stated.
- **S5:** non-Dini separator: dyadic `g` values/decreasing property; exact harmonic identities up to `N=128`; exact weighted bounds `<=4/A=1` for `N=10,50,200`; exact 8-step rational model orbit with `u_N=23.941`, `S_N=-0.0587`, `w` linear; `H_32>4`, `H_128>5`, `H_1024>7`; linear divergence of `H_N-BN` for `B=±1/4`; strict separation `F_w=1` vs absent moving primitive.
- **S6:** sharp frontier displays (`log10` ratio `21.3386` for `2^-10`, `14.7460` for `alpha=1/2` at `u=1e200`, `23.3489` for alternating), exact alternating coboundary, exact saturated partial sum `4(1-2^{-25})<4` and minimax `=1` including limit, acyclicity/no-forbidden-path DAG checks and corruption test.

All transcendental values (`log`, `pi`, `M=20/32` numerical evaluations) are `NUMERICAL` displays/sanity checks; exact identities and the `M=0` bound/orbit are certified over `Fraction`, and the threshold witness uses only stated rational bounds on `log 4` and `log 16`.

## 8. Limits, credits, and licences

- **Actual 4D SU(2) Wilson status:** every actual-Wilson clause (`(SI+)`, `(SI+)_as`, bounded moving coboundary, two-loop `c_{2,k}`/remainder, `ML_W`, `B_eff<=B_L`/`=B_L`, transient constancy, named Smith/Balaban readings, `(O4c)/(LOC2*)`, `E`, `(I1)`, `(I2)`, UV transfer, mass gap) remains `OPEN`. Model-class counterexamples are not 4D Wilson counterexamples; abstract theorems are not actual-Wilson theorems.
- **Internal credits (read-only inputs, no external fetching):** report two-scale/moving-CFN, weighted-forcing/autonomy, sharpened-`C_v`, scalar-reduction and Gaussian/transient seed reports; report consolidated C12 ledger/dossier; report multi-scale moving-CFN/weighted-forcing report; report Dini/dyadic-forcing report; report red-team report (`C_v` factor repair, sign convention, scalar-iff quantifier counterexample); report source-autonomy audit; report row-sum `M=20` transfer and forcing-frontier report; report state-dependent weighted-forcing check suite (131/0); report source-scout report (Smith Prop. 4.15/Theorem 4.24 line-lock, ratio `4.443e65`); report sibling claims (threshold-gap opening, scalar signed-forcing lane, L5 errata lane, red-team lane) read without duplication.
- **External credits (inherited context only; no new external input closes C12-L4):** Smith, *Yang-Mills mass gap from finite tori*, Zenodo `24094979` (CC-BY-4.0; conditional, unrefereed; Prop. 4.9/4.15/Theorem 4.24/Lemma 4.26 context); Balaban 1982/1984-88 RG papers (cite only); an external public claim `yang-mills-group/YM` commit `319ecd5…` (Apache-2.0; existence only, no unique infinite-volume limit/mass gap); Alpöge-Sussman (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context); da Silva Jr Zenodo `25508176` (MIT); Armstrong `balaban-lean` / `yang-mills-informalization` (Apache-2.0); Hairer et al. `humanise-yang-mills` (CC-BY-4.0); lower-dimensional comparators and rStation preprints (cite only). No unlicensed material was copied; no external claim is used as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
