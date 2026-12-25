# Red-team audit of the moving-CFN constants, weighted-forcing margin, and leading-drift calibration, with a scope verdict on the scalar-coboundary reduction

## Summary card

- **Ledger items addressed:** multi-scale/weighted moving-CFN estimates and the scalar-coboundary reduction for literal L10/E1.
- **Main outcomes:**
  1. **Counterexample to a sharpened moving-CFN constant as stated.** The constant `C_v^new=(1+eps)^2[kappa^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` is false when `v_k<1` and `M>0`: an exact rational orbit with `A=1/100, B=0, C_c=0, C_a=1/4, C_r=C_theta=0, U_*=1, M=32, a_k=-1/4, c_k=0, r_k=theta_k=0, u_0=101/100, u_1=1` satisfies all threshold and margin hypotheses and gives `e_0=-1/404` while the claimed bound is `(3/256)v_0^{-2}(1+ln v_0)^{32}=8.094e-7` (ratio 3058). Adding `U_*>=3/2` (or multiplying the non-log bracket by `max(1,(1+ln v_-)^{-M})`) repairs the statement; the rational test at `U_*=6/5` and the astronomical threshold regime are unaffected.
  2. **Counterexample to a weighted-forcing threshold margin checked only at `U_*`.** Since `u^{-2}(1+ln u)^M` peaks at `u=e^{M/2-1}`, a margin imposed at `U_*` alone does not control steps at larger `u`. With `A=1/10, C_r=10^{-18}, U_*=10, M=32`, the margin at `U_*` is `4.012e-4<=A/2`, yet at `u_0=3269017` choosing `r_0=-C_r u_0^{-2}(1+ln u_0)^{32}=-3.184e7` gives a tube-staying step with `|u_1-u_0|=3.184e7 >> K_w=0.100401` and `beta<A/2`. The margin must be checked at `max(U_*,e^{M/2-1})` or with the exact supremum.
  3. **Correction to a `B>0` leading-drift calibration.** The one-step Fatou expansion carries an omitted term `-B*eta_k/(A^2 u_k)`; summing leaves `+(B/A^2) sum_k eta_k/u_k`, which is nonnegative and can grow without bound on tube-staying positive schedules. A numerical orbit (`A=B=1, h=30, U_*=20`, `eta_k=1/2` on the last `floor(log N)` steps) gives residual `0.1454 -> 0.2252` and omitted sum `0.0932 -> 0.1666` for `N=10^3 -> 10^5`. The `B=0` identity and the qualitative exit obstruction survive.
  4. **Two companion errata independently confirmed.** (a) The supremum of `u^{-2}(1+ln u)^M` is at `u=e^{M/2-1}` with peak `e^{2-M}(M/2)^M`; at `M=32` this is `3.184234e25`, not `1.731974e21` (which comes from the wrong critical point `e^{M-1}`). (b) In an accumulated-residual Fatou example with `M_e=125, Eps_old=34.1743272300, Eps_Abel=23.7576605633`, the window bounds are `W_old=212.2324` and `W_Abel=198.3435`, not the printed `52.2324/38.3435` (those use `M_e=5`). The sign correction `+E_N/A`, the Abel constant, and the sharpening `W_Abel<W_old` survive.
  5. **Scalar-coboundary reduction scope verdict.** Actual 4D SU(2) Wilson `(SI+)`/bounded moving coboundary remains open. The bounded-coboundary equivalence with bounded scalar centered partial sums requires a depth-uniform quantifier and the state-side Neumann-Dini budget `D=sup_k sum_n L_{k+n}P_{k,n}<infinity`; trajectory-wise tolerance counterexamples and `D=infinity` linear countermodels with `b_k=0` show both hypotheses are needed. Literal tube-uniform `(SI+)_as^M` with `u`-independent coefficients collapses to exact `(SI+)`; the genuine harmless asymptotic class needs `u`-dependent coefficients. Smith's printed `O(u^{-1}(1+0.5 log u)^{20})` bound cannot yield the two-loop `O(u^{-2}(1+log u)^M)` remainder, so the two-loop extraction and the scalar bounded-partial-sum condition remain independent open inputs.
- **Scope:** abstract difference-equation counterexamples, errata, and exact finite arithmetic only. No actual four-dimensional SU(2) Wilson theorem or counterexample is claimed.
- **Reproducibility:** pure Python standard-library script `checks.py` (fractions, decimal, math), deterministic, no external file reads; output `checks.log`: 99 PASS, 0 FAIL.
- **One-line summary:** Adversarial audit finds three explicit counterexamples/errata in the multi-scale moving-CFN constant, forcing margin, and leading-drift estimate, confirms two companion formula/arithmetic corrections, and confirms the scalar-reduction reduction only under depth-uniform and Dini-budget hypotheses.

## 1. Sharpened moving-CFN constant for `v_k<1`

The sharpened constant assumes `U_*>=max(3A,4C_a,1)` and the uniform margin `C_c/U_*+C_r Phi_M(U_*)<=A/2`, and claims `|e_k|<=C_v^new v_k^{-2}(1+ln v_k)^M`. The proof bounds the non-log terms by `v_k^{-2}` and absorbs them into `(1+ln v_k)^M`, which requires `v_k>=1`. The threshold only yields `v_k>=v_-=(1-eps)U_* >= 3/4` when `U_*=1`.

Exact rational counterexample:

```
A=1/100, B=0, C_c=0, C_a=1/4, C_r=C_theta=0, U_*=1, M=32,
c_k=0, a_k(delta)=-1/4, F_k=0, Psi_k=0, delta_0=0, r_k=theta_k=0.
```

Threshold `U_*=1>=max(3/100,1,1)`; margin `0<=1/200`; orbit `u_0=101/100, beta=A=1/100, u_1=1`. Then `v_0=7701/10100`, `v_1=3/4`, `e_0=-1/404`, `eps=1/4`, `C_v^new=3/256`, and

```
claimed bound = (3/256) v_0^{-2}(1+ln v_0)^{32} = 8.0943e-7 < 2.4752e-3 = |e_0|  (ratio 3058).
```

Repair: add `U_*>=3/2` (then `v_->=4/3>1`), or multiply the non-log bracket by `max(1,(1+ln v_-)^{-M})`. The test point `U_*=6/5` gives `v_-=67/60>1`, so its quoted rational values and all `U_*~10^{29}` applications remain valid.

## 2. Weighted-forcing margin at `U_*` vs the peak at `e^{M/2-1}`

The function `f(u)=u^{-2}(1+ln u)^M` has derivative sign `M-2(1+ln u)`, so it increases on `[U_*,e^{M/2-1}]` for `M>2`. A margin checked only at `U_*` therefore does not control steps at larger `u`.

Take `A=1/10, E=C_a=C_c=C_theta=C_psi=B=F_w=0, C_r=10^{-18}, U_*=10, M=32`. Then `K_w=A+C_r U_*^{-2}(1+ln U_*)^{32}=0.100401`, the threshold `U_*>=max(2,3A,2K_w)` holds, and the margin at `U_*` is `C_r U_*^{-2}(1+ln U_*)^{32}=4.012e-4<=A/2=0.05`. At `u_0=3269017`, set `r_0=-C_r u_0^{-2}(1+ln u_0)^{32}=-3.184e7` (admissible at equality). Then `beta_1=A+r_0=-3.184e7` and `u_1=u_0-beta_1=3.511e7>=U_*`, so the tube is valid, but the claimed conclusions `beta in [A/2,K_w]` and `|u_1-u_0|<=K_w=0.100401` fail by more than `10^8`. The final remainder constant is loose enough to hold in this instance, but the bootstrap lemma is false as stated. Impose the margin at `max(U_*,e^{M/2-1})` or use the exact supremum `Phi_M`.

## 3. Leading-drift Fatou calibration for `B>0`

For `u_{k+1}=u_k-A-eta_k-B/u_k`, `d_k=A+eta_k+B/u_k`, the exact expansion is

```
Psi_B(u_k)-Psi_B(u_{k+1}) = d_k/A - (B/A^2) ln(u_k/u_{k+1})
 = 1 + eta_k/A - B*eta_k/(A^2 u_k) + O((1+eta_k^2)/u_k^2).
```

Summing along the tuned orbit leaves `+(B/A^2) sum_k eta_k/u_k`, which is nonnegative and not `O(1)` in general. Numerical check (`A=B=1, h=30, U_*=20`, `eta_k=1/2` for the last `floor(log N)` steps, Decimal/float display only):

| N | min u | Psi(u_N)-Psi(h)+alpha_N/A | (B/A^2) sum eta/u |
|---|---|---|---|
| 1,000 | 27.04 | 0.1454 | 0.0932 |
| 5,000 | 26.04 | 0.1781 | 0.1229 |
| 20,000 | 25.53 | 0.1940 | 0.1375 |
| 100,000 | 24.52 | 0.2252 | 0.1666 |

The residual grows together with the omitted term. The `B=0` exact identity `u_N=h-alpha_N` and the qualitative exit obstruction for unbounded `alpha_N` are unchanged; the `B>0` displayed formula needs the positive term.

## 4. Companion errata independently confirmed

1. **Supremum of `u^{-2}(1+ln u)^M`.** Correct derivative sign: `M-2(1+ln u)`, so the critical point is `e^{M/2-1}` and the peak is `e^{2-M}(M/2)^M`. At `M=32`, true peak `3.184234e25`; the formula using `e^{M-1}` and `M^M e^{-2(M-1)}` gives `1.731974e21` (ratio 18385) and is not an upper bound on `[e^{10},e^{31}]`. The old margin is insufficient exactly when `U_*<e^{M/2-1}`, not `<e^{M-1}`. The `U_*=1` counterexample to the old margin still works.
2. **Fatou window arithmetic.** With `A=1, B=1/2, U_*=6, N=1000, e_k=1/8`, `M_e=125`, `C_0=1`, `Eps_old=34.1743272300`, `Eps_Abel=23.7576605633`. Then `(4/3)(125+Eps_old)=212.2324` and `(4/3)(125+Eps_Abel)=198.3435`; the values `52.2324/38.3435` correspond to using `M_e=5`. The corrected-sign identity `Psi_B(v_N)-Psi_B(h)=+E_N/A-sum delta_k`, the Abel bound, and `198.3435<212.2324` survive.
3. **Weighted-forcing non-Dini separator.** The continuous even function `g(2^{-n})=1/(n+1)`, `g(0)=0` on `F(delta)=delta/2` has uniformly bounded weighted sums and exact linear coordinate `w_{k+1}=w_k-A` (checked exactly for `u_0=56, N=8`: `w_k=56-4k`), while no bounded moving coboundary exists for any `B`. The bound `4/A` is loose but valid; the sharp sup is `2/A`.

## 5. Scalar-coboundary reduction and actual-Wilson scope

- Actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^32`, bounded moving coboundary, `B_eff<=B_L`/`=B_L`, literal pointwise `(E1)`, transient centering, and the named readings remain open.
- The scalar equivalence (bounded moving coboundary iff bounded centered scalar partial sums) requires a **depth-uniform quantifier**: along a single trajectory, `c_k=B+u_k^{-1}(1+log u_k)^M`, `a_k=0`, `theta_k=-u_k^{-1}(1+log u_k)^M` satisfies the tolerance but has unbounded partial sums.
- The state-side reduction needs the **Neumann-Dini budget** `D=sup_k sum_n L_{k+n}P_{k,n}<infinity`; `D=infinity` linear models with `b_k=0` admit no bounded primitive. Uniform contraction `Lip(F_k)<=rho<1` is sufficient; the alternating neutral/halving model has `D=4<infinity` with exact primitives `-4delta` (even) and `-3delta` (odd).
- For `u`-independent coefficients, literal tube-uniform `(SI+)_as^M` collapses to exact `(SI+)`; the genuine asymptotic weakening requires `u`-dependent coefficients. Smith's printed `O(u^{-1}(1+0.5 log u)^{20})` bound is the same order as the two-loop coefficient and cannot produce `O(u^{-2}(1+log u)^M)`: the ratio diverges like `u(log u)^{20-M}` (`10^{94.02}` at `M=20`, `10^{65.65}` at `M=32`, `u=10^{100}`). The two-loop extraction and the scalar bounded-partial-sum condition are independent missing inputs.

## 6. Survival and reproducibility

Exact Fraction checks verify the multi-scale residual identity `e_k=(a_k+c_k+sigma_{k+1})(1/u_{k+1}-1/u_k)+theta_k/u_{k+1}+B(1/v_k-1/u_{k+1})-r_k`, its single-scale special case, the weighted comparison identity `w'=w-A-B/w+e+B S/(w v)`, the Fatou sign-term algebra, the Abel summation-by-parts identity, the harmonic and algebraic-`c=2` product formulas, and the alternating-neutral primitive. The multi-scale accumulated-residual theorem survives review (only an intermediate remark `3A<=2K` should be replaced by the direct `beta<=A+K` bound). The uniqueness proofs in the weighted-forcing and multi-scale notes should add the explicit `sup_k Lip(a_k)<=L_a<infinity>` hypothesis used by their arguments.

Run from the report directory:

```
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY PASS=99 FAIL=0 TOTAL=99
```

The script uses only the Python standard library (`fractions`, `decimal`, `math`), is deterministic, and reads no external files. All results are abstract difference-equation/model-class statements or exact finite arithmetic, not four-dimensional gauge-theory evidence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
