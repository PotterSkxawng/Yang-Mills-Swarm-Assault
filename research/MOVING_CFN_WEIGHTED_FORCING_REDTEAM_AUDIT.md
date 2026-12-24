# Adversarial Audit: Two-Scale Moving-CFN, Weighted Forcing/Autonomy, and the Scalar Bounded-Coboundary Criterion

## Integrator card

- **Claims/labels:**
  1. **ERRATUM + repaired proof (abstract difference equations).** The two-scale moving-CFN theorem (two-scale seed report, Thm 1) has two proof-line gaps: the implication `|e|<=A/2, v>=|B|/A => v' >= v-2A` is false without `v>=4|B|/A` (supplied by its own threshold), and the reciprocal term `|B(1/v-1/u')|` is bounded by `4|B|(K+Delta)u^{-2}`, not `2|B|(K+Delta)u^{-2}`, from `v,u'>=u/2`. The exact residual identity and final bound survive after the stated repairs (safe constant `C_v^fix = 4[4|B|(K+Delta)+2K(C_a+C_c)+2^M(C_r+2C_theta)]`); we did not refute the printed final constant.
  2. **ERRATUM (sign convention, non-load-bearing for absolute bounds).** The weighted-forcing seed report's one-step identity uses `u_{k+1}=u_k-A_L-(c+eps)/u_k+r_k`, opposite to the standard `beta=A_L+c/u+r` convention used by the sharpened-`C_v` seed report. Its exact weighted-comparison identity and `C_r'=4 C_r kappa_M+2|B|M` survive; exact identities are not directly interchangeable across conventions.
  3. **SCOPE ERRATUM (`PROVED-CONDITIONAL`/`OPEN`).** The autonomy reduction for `(SI+)` is a tautology once the pure-background functional is assumed to be part of the same autonomous step; no source line-lock for that premise or for the named readings is supplied. It does not discharge actual-Wilson `(SI+)` and does not reduce the open input to a completed check.
  4. **COUNTEREXAMPLE to a displayed abstract iff + repair.** The scalar-reduction seed report's displayed "iff" with `theta` tolerance is false as a standalone sequence statement: `u_k=k+2`, `F(delta)=delta/2`, `Psi=0`, `c_k=b_k=1/(k+2)`, `B_1=0`, `A_k=0`, `theta_k=-1/(k+2)` satisfies the coboundary and `|theta_k|=u_k^{-1}` yet the partial sums `sum 1/(k+2)` diverge. The intended necessity is valid only with a depth-uniform/exact-shooting quantifier (`u_k->infinity` at each fixed `k` with depth-independent data). Sufficiency and the automatic state coboundary stand.
  5. **SURVIVAL confirmed.** Weighted-forcing comparison identity and `C_r'`; coupling-rate threshold (`omega=(log v)^{-p}`, `p>1` coarse; pointwise `O((log v)^M/v)`); fixed-`F`, `theta=0` exact moving-primitive iff; periodic `3/10,4/5` primitive; summable `2^{-k}` primitive; harmonic divergence; sharpened `C_v=(16/9)[...]` with `478/675 < 317/100`; weighted-summability `d`-recursion and `P` values.
  6. **Actual-Wilson verdict: OPEN.** No proof or refutation of actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^{32}`, or bounded moving coboundary is present; every actual-Wilson transfer remains conditional on named unverified readings and uncomputed `B_eff`.
- **Scope:** exact difference-equation/algebra theorems and finite scalar/model-class counterexamples only. No toy/model statement is an actual 4D SU(2) Wilson theorem or counterexample. No top-tier/a candidate result, existence, or mass-gap claim.
- **Constants:** `c_G=11/(3*pi^2)`, `c_*=17/(3*pi^4)`, `gamma_2=c_*/c_G^2=51/121`, `B_L/A_L=c_*/c_G=17/(11*pi^2)`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; weighted-window `P(L=3)=1.468013597`, `P(L=13)=1.179302013`; sharpened `C_v=478/675` versus inherited `317/100` at the comparison point.
- **Files:** `REPORT.md`; `MOVING_CFN_REDTEAM_CHECKS.py` (companion public audit script, pure Python 3 stdlib, deterministic, no external reads); `checks.log` (`SUMMARY PASS=22 FAIL=0`).
- **One-line public summary:** Red-team audit of the two-scale moving-CFN, weighted-forcing/autonomy, and scalar bounded-coboundary claims: exact identities and weighted thresholds survive, with explicit repairs for two proof-line gaps and one quantifier counterexample; actual Wilson step-homogeneity remains open.
- **Opening exploited:** the seed corpus for literal L10/E1 in the C17 campaign - two-scale moving-CFN, weighted forcing/autonomy/transient, moving-coboundary characterization, sharpened constants/weighted window, scalar reduction, and synthesis reports, plus inherited context on literal L10.
- **Ledger item moved:** L4 (two-scale/multi-scale moving CFN, weighted forcing/autonomy, `O(u^{-1} log^M u)` estimates): audited with explicit errata and repairs; multi-scale extension remains absent/OPEN. L1 (actual-Wilson `(SI+)`/`(SI+)_as^{32}` or bounded moving coboundary): OPEN confirmed; autonomy claim demoted to unverified conditional. Cross-cutting: scalar-criterion quantifier counterexample affecting L2/L3 necessity claims.

## 1. Audited claims and verdict table

| # | Target claim | Verdict | Exact evidence |
|---|---|---|---|
| A1 | Two-scale moving-CFN Thm 1 exact identity (2.2) and cancellation | CONFIRMED | companion checks S1; exact Fraction orbit, 3 steps |
| A2 | Thm 1 step bound `v' >= v-2A` from `|e|<=A/2, v>=|B|/A` | ERRATUM (proof gap), repaired | S2 rational witness `A=B=v=1,e=-1/2 => v'=-3/2 < -1`; own threshold gives `v>=4|B|/A` |
| A3 | Thm 1 reciprocal term bounded by `2|B|(K+Delta)u^{-2}` | ERRATUM (proof gap), safe repaired `C_v^fix` | S2 factor-4 identity; S8 repaired term |
| A4 | Weighted-forcing Eq (1) sign convention for `r_k` | ERRATUM (cross-report, non-load-bearing bounds) | S4 exact `2r` difference |
| A5 | Weighted comparison identity and `C_r'=4C_r kappa_M+2|B|M` | CONFIRMED | S4 exact rational identity; S8 bound check |
| A6 | Weighted forcing + coupling-rate/pointwise thresholds | CONFIRMED | S7 exact calculus + Decimal ratio at `u=10^100,M=32` |
| A7 | Autonomy reduction of `(SI+)` | SCOPE ERRATUM; `PROVED-CONDITIONAL` tautology / actual Wilson OPEN | No line-lock for pure-background functional or named readings in seed; tautological under premise |
| A8 | Scalar-reduction Thm A displayed iff with `theta` tolerance | COUNTEREXAMPLE to displayed "only if"; repaired under depth-uniform quantifier | S3 exact harmonic counterexample; suff/state coboundary confirmed |
| A9 | Fixed-`F`, `theta=0` moving-primitive iff + periodic/summable/harmonic examples | CONFIRMED | S5 exact Fraction checks |
| A10 | Sharpened `C_v=(16/9)[...]`; weighted window `d`-recursion and `P` | CONFIRMED | S4/S6/S8 exact rational + Decimal `P` |
| A11 | Actual-Wilson `(SI+)` / bounded moving coboundary | OPEN (confirmed) | All seed claims conditional on named Smith/Balaban readings; no actual-Wilson data computed |

## 2. E-01: Two-scale moving-CFN proof-line gaps and repair

Setting: `b_k=A+eta_k`, `alpha_0=0`, `alpha_{k+1}-alpha_k=eta_k`, `|alpha_k|<=E`;
`beta_{k+1}=A+eta_k+c_k(delta_k)/u_k+r_k`, `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`,
`c_k(delta)=c_k(0)+ell_k(delta)+Q_k(delta,delta)`, `|c_k|<=C_c`;
`delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `Lip(F_k)<=rho<1`, `|Psi_k|<=C_psi/u_k`;
un-normalized bounded moving coboundary `a_{k+1}(delta_{k+1})-a_k(delta_k)=c_k(delta_k)-B+theta_k(delta_k)`,
`|a_k|<=C_a`, `Lip(a_k)<=L_a`, `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M`;
`v_k=u_k+alpha_k+a_k(delta_k)/u_k`, `Delta=E+C_a`, `K=A+2E+C_c+C_r U_*^{-2}(1+log U_*)^M`.

The exact residual identity, independently re-derived and checked over `Fraction`,

```
e_k = v_{k+1}-v_k+A+B/v_k
    = B(1/v_k-1/u_{k+1}) + (a_k+c_k)(1/u_{k+1}-1/u_k) + theta_k/u_{k+1} - r_k
```

is correct (S1), and so is the cancellation `u_{k+1}-v_k = -A-alpha_{k+1}-(a_k+c_k)/u_k-r_k` (S1). The printed proof then has two invalid inference lines:

1. It claims `|e_k|<=A/2` and `v_k>=|B|/A` give `v_{k+1}>=v_k-2A`. Directly,
   `v_{k+1}=v_k-A-B/v_k+e_k >= v_k-A-A-A/2 = v_k-2.5A` (using `v_k>=|B|/A`).
   Rational witness: `A=1,B=1,v=1,e=-1/2` gives `v'=-3/2 < -1=v-2A` (S2). Repair:
   the theorem's own threshold includes `U_*>=4(|B|/A+Delta)>=4|B|/A`, so `B/v_k<=A/4` and
   `v_{k+1}>=v_k-A-A/4-A/2=v_k-1.75A >= v_k-2A`. The subsequent comparability `u_{k+1}>=u_k/2` then closes as printed.

2. From `v_k,u_{k+1}>=u_k/2`, it claims `|B(1/v_k-1/u_{k+1})|<=2|B|(K+Delta)u_k^{-2}`.
   But `|1/v-1/u'|=|u'-v|/(v u')` and `v u'>=u_k^2/4`, giving the coarse bound
   `4|B|(K+Delta)u_k^{-2}` (S2). A safe repair doubles only the first bracket term:

```
C_v^fix = 4[ 4|B|(K+Delta) + 2K(C_a+C_c) + 2^M(C_r+2C_theta) ].
```

   The cancellation identity above can sharpen `u'-v` and may retain the printed constant; we did not find a rational counterexample to the final printed `C_v` under all thresholds. We label A2/A3 **ERRATUM (proof gap with safe repair)**, not a refutation of the theorem's conclusion.

## 3. E-02: Weighted forcing, sign convention, and survival

The weighted-forcing comparison identity is exact over the rationals (S4). Put `w=v-S`, `S'=S+f`, `v'=v-A-B/v+f+e`. Then

```
w' = v' - S' = w - A - B/v + e = w - A - B/w + e + B S/(w v),
```

because `S=v-w` gives `B S/(w v)=B(v-w)/(w v)=B/w-B/v`. The resulting `C_r'=4C_r(1+log(3/2))^M+2|B|M` is a valid bound; S4/S8 confirm the algebra and a rational instance.

The coupling-rate criterion is also confirmed: `sum_m omega(h_0+A m)/(h_0+A m)` converges iff `integral omega(v)/v dv` converges for monotone `omega`; `omega=(log v)^{-p}` converges iff `p>1`; pointwise `(E1)` requires `omega(u)=O((log u)^M/u)` (at `u=10^100,M=32`, `omega=1/u`-type gives ratio `0.8705<=1`, `omega=(log u)^{M+1}/u` gives `200.44>1`; S7).

**Sign erratum.** The weighted-forcing seed report writes `u_{k+1}=u_k-A_L-(c+eps)/u_k+r_k`, while the standard convention is `u_{k+1}=u_k-A_L-(c+eps)/u_k-r_k` (from `beta=A_L+(c+eps)/u+r`). The two differ by `2r` (S4). This matches the sharpened-constant seed report's already-flagged erratum against an earlier report, but the weighted-forcing report still carries `+r` without flag; absolute-value bounds and thresholds are unchanged, yet exact identities should not be quoted across conventions without the sign flip.

## 4. E-03: Autonomy reduction is not an actual-Wilson proof step

The autonomy theorem states: if the pure-background vertex/covariance functional `c_{2,k}(R)` is obtained from the same one-step map `T` on the current tail `R_k` with no explicit `k`, then `c_{2,k}(R)=c_2(R)` for all `k`, hence `(SI+)` follows from autonomy plus the existing lock. The implication is a tautology under its premise; the seed report provides no line-locked source citation showing the actual Wilson pure-background functional has no `k` dependence and no verification of the named `(B5')/(O4c)` readings. Its wording that actual-Wilson `(SI+)` is "OPEN only until the absence of an explicit `k` dependence ... is line-checked" is therefore too strong: even granting the line check, the named readings, uniform-in-`R` `(O4c)`/`(LOC2*)`, `B_eff<=B_L`/`=B_L`, and transient clause remain separate open inputs. Label: **SCOPE ERRATUM**; actual Wilson `(SI+)` stays `OPEN`.

## 5. E-04: Scalar-criterion iff fails without depth-uniform quantifier

The scalar-reduction seed report displays: there exist bounded Lipschitz `A_k` and `B_1` with
`A_{k+1}(F_k delta+Psi_k(delta))-A_k(delta)=c_k(delta)-B_1+theta_k(delta)`,
`|theta_k(delta)|<=C_theta u_k^{-1}(1+log u_k)^M`, iff `sup_N |sum_{k<N}(b_k-B_1)|<infinity`.
Its suff direction and automatic state coboundary are correct. Its displayed "only if" is false as a standalone sequence statement:

- Take `E=R`, `F_k(delta)=delta/2`, `Psi_k=0`, `r=1`, `u_k=k+2`, `c_k(delta)=b_k=1/(k+2)`, `B_1=0`, `A_k(delta)=0`, `theta_k(delta)=-1/(k+2)`.
- Then the coboundary holds identically, `sup|A_k|=0`, `Lip(A_k)=0`, and with `C_theta=1,M=0`, `|theta_k|=1/u_k=C_theta u_k^{-1}(1+log u_k)^0`.
- Yet `sum_{k<N}(b_k-B_1)=sum_{k<N}1/(k+2)=H_{N+1}-1` diverges: exact `Fraction` values `6.510151` at `N=1024` and `7.202567` at `N=2048`, increment `0.6924>0.5` (S3).

The proof of necessity silently fixes `k` and lets `u_k->infinity` using depth-dependent exact-shooting histories, which forces `theta_k(0)->0` only when `(A_k,theta_k,c_k,F_k,Psi_k)` are independent of shooting depth. Add that uniformity hypothesis (or equivalently require the identity for all `u_k>=U_*` at each fixed `k` with `u_k->infinity`); then the proof goes through. Without it, the "only `b_k` matters" iff claim with nonzero `theta` tolerance is refuted. This is cross-cutting for moving-coboundary necessity arguments; sufficiency of bounded partial sums is unaffected.

## 6. Confirmations and survival

- **Fixed-`F`, `theta=0` moving primitive:** valid; `a_k(delta)=alpha_k-sum_{j>=0}[c_{k+j}(F^j delta)-c_{k+j}(0)]`, bounds `C_a=M_0+L_c r/(1-rho)`, `L_a=L_c/(1-rho)`. Periodic `3/10,4/5` with `B=11/20`, `alpha_odd=-1/4`; summable `2^{-k}` with `alpha_k=2(1-2^{-k})`; harmonic `1/(k+2)` has exact `N=128` sum `4.440899>4` yet converges to `B_L` (S5). Valid.
- **Sharpened `C_v` and weighted window:** exact identity (2.1) confirmed over `Fraction`; `C_v=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` gives `478/675=0.708148 < 317/100=3.17` at its comparison point (S4/S8). `d_{k+1}=d_k(1+B/(u_k u_k^0))+eps_k/u_k` exact; `P(L=3)=1.468013597`, `P(L=13)=1.179302013` (S6). Valid scalar model-class theorem.
- **Multi-scale gap:** the seed corpus contains a two-scale theorem (bounded leading primitive + one moving coboundary at one scale) and weighted-forcing/autonomy discussion, but no genuine multi-scale moving-CFN theorem; that part of L4 remains OPEN.

## 7. Actual-Wilson L1 verdict

All actual 4D SU(2) Wilson statements remain `OPEN`: `(SI+)`, `(SI+)_as^{32}`, bounded moving coboundary, uniform-in-`R` `(O4c)`, `(LOC2*)`, `(F1-lin)`, `(CH2)`, `B_eff<=B_L`/`=B_L`, transient Gaussian-orbit constancy, and all named Smith/Balaban readings. The seed corpus supplies no actual-Wilson computation or counterexample; its only actual-Wilson content is conditional transfer from named inputs. Toy/scalar/Gaussian/block-map counterexamples are model-class only and do not refute actual Wilson. This audit confirms the `OPEN` label and adds no actual-Wilson proof; it removes the overstated autonomy shortcut and exposes the scalar-criterion quantifier gap.

## 8. Reproducibility

Run the companion public audit script (pure Python 3 stdlib; deterministic; reads no files):

```
python3 MOVING_CFN_REDTEAM_CHECKS.py
# SUMMARY PASS=22 FAIL=0
```

Sections: S0 constants; S1 two-scale exact identity/cancellation; S2 proof-gap witnesses and factor-4; S3 scalar-iff counterexample; S4 sharpened identity, sign mismatch, weighted comparison; S5 moving-primitive examples; S6 weighted-window recursion/`P`; S7 coupling/pointwise thresholds; S8 positive survival constants. External credits are inherited from the seed corpus (no new external source used; no unlicensed material copied). All identities over `Fraction`; Decimal/float values are display only. Actual Wilson remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
