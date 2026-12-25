# Normalization-Invariant Sharp Primitive Norm for Bounded Moving Coboundaries

## Integrator card

- **Exact claims / labels:** `PROVED` (abstract/model class): the scalar constant part of any bounded moving primitive has exact minimax norm `M_0^* = inf_c sup_k |c + S_k| = (M-m)/2`, where `S_k = sum_{j<k}(b_j-B)` and `m = inf_k S_k`, `M = sup_k S_k`; consequently the moving-primitive bound sharpens to `C_a^* = M_0^* + L_c r/(1-rho)` with unchanged `Lip(a_k) <= L_c/(1-rho)`. `PROVED`: `M_0^* <= M_0` with sharp uniform factor `2` (never worse, strictly better by up to `2x`), and both `C_a^*` and `Lip(a_k)` are attained in scalar-linear model families. `PROVED` / exact enumeration: complete rational tables over small periodic grids. `NUMERICAL` (display only): none needed for the theorem.
- **Scope:** abstract bounded-Lipschitz difference-equation class and explicit model class only. No actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^{32}`, `(C_const)`, `B_1`, `B_eff`, or `(E1)` statement is proved or refuted; those remain `OPEN`.
- **Constants:** exact rational values `M_0^*=1/8` vs `M_0=1/4` and `C_a: 51/28 -> 95/56` on the periodic state-dependent seed; sharp uniform ratio `2`; exact `C_v` substitution illustration `863/675 -> 149/150` (difference `77/270`). No irrational arithmetic is used in any check.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib: `fractions`, `itertools`; deterministic; reads no files), `checks.log` (all checks pass, 0 fail).
- **One-line public summary:** The moving-coboundary primitive in the scalar reduction can be centered optimally and normalization-independently: its sharp constant-part norm is half the oscillation of the bounded partial sums, improving the standard bound by a uniform factor of at most two, with exact rational enumeration and sharpness certificates.
- **Opening exploited:** the normalization-fixed moving-coboundary theorem and scalar reduction (bounded-Lipschitz moving primitive with `alpha_0=0`, bound `M_0=sup_N|sum_{j<N}(b_j-B)|`) and the normalization erratum (dropping `a_k(0)=0` but recording only the non-optimal `alpha_odd=-1/4` witness).
- **Ledger items moved:** C12-L1 (sharp scalar bounded moving-coboundary primitive, normalization-independent optimal `C_a`, exact finite enumeration of the gain) and C12-L5 (normalization erratum refinement and improved constants in the minimal local lemma). Related constant substitution touches C12-L2/L3.

## 1. Setting and theorem

Let `E` be a real Banach space, `B_r = {delta : ||delta|| <= r}`, `F: B_r -> B_r` with `F(0)=0` and `Lip(F) <= rho < 1`, and let `c_k: B_r -> R` be uniformly bounded-Lipschitz with `L_c := sup_k Lip(c_k) < infinity` and `b_k := c_k(0)`. Suppose `B in R` gives bounded scalar partial sums

```
S_0 := 0,   S_N := sum_{j=0}^{N-1} (b_j - B),   M_0 := sup_{N>=0} |S_N| < infinity.
```

Write `m := inf_{N>=0} S_N`, `M := sup_{N>=0} S_N`; since `S_0=0`, `m <= 0 <= M` and `M_0 = max(M, -m)`.

**Theorem 1 (minimax primitive norm; `PROVED`).** Every bounded solution of the scalar recurrence `alpha_{k+1} - alpha_k = b_k - B` is `alpha_k = c + S_k` for a constant `c`. Its least possible sup norm is

```
M_0^* := inf_{c in R} sup_{k>=0} |c + S_k| = (M - m) / 2,
```

attained uniquely at `c_* = -(M + m)/2`. Consequently

```
M_0^* <= M_0 <= 2 M_0^*,
```

with the upper comparison sharp: `M_0/M_0^* = 2` iff the partial-sum set lies one-sidedly at the origin (`min(M,-m)=0`), attained by every alternating nonzero scalar sequence.

*Proof.* For any `c`, taking sequences `S_{k_j} -> M` and `S_{l_j} -> m` gives

```
2 sup_k |c + S_k| >= |c + S_{k_j}| + |c + S_{l_j}| >= |S_{k_j} - S_{l_j}| -> M - m.
```

Conversely `c_* + S_k in [-(M-m)/2, (M-m)/2]` for all `k`, with equality in the limit at the extremes. For the comparison, `M - m <= max(M,-m) + max(M,-m) = 2 M_0` gives `M_0^* <= M_0`; and `M_0 = max(M,-m) <= M - m = 2 M_0^*` gives `M_0 <= 2 M_0^*`, with equality exactly when one of `M, -m` vanishes. ∎

**Theorem 2 (normalization-invariant moving primitive; `PROVED`).** In the bounded-Lipschitz class with bounded scalar partial sums `(C_const)`, the canonical moving primitive is

```
a_k(delta) = alpha_k - sum_{n>=0} [ c_{k+n}(F^n delta) - b_{k+n} ],
```

with `alpha_k = c_* + S_k` chosen as in Theorem 1. Then

```
a_{k+1}(F delta) - a_k(delta) = c_k(delta) - B,
sup_k sup_{B_r} |a_k| <= C_a^* := M_0^* + L_c r/(1-rho),
sup_k Lip(a_k) <= L_c/(1-rho).
```

The state-dependent series has zero value at `delta=0`; adding any common constant to all `a_k` leaves the coboundary invariant. In particular, replacing the normalization-fixed `C_a = M_0 + L_c r/(1-rho)` by `C_a^*` strictly lowers `C_a` whenever both signs of partial sums are attained with unequal amplitudes; no constant larger than `C_a^*` is needed in any downstream estimate that is monotone nondecreasing in `C_a` (for instance the moving-CFN remainder constant and its thresholds).

*Proof.* The series converges absolutely and uniformly because `|c_{k+n}(F^n delta) - b_{k+n}| <= L_c rho^n r`; its Lipschitz constant is at most `sum_n L_c rho^n = L_c/(1-rho)`; `alpha` solves the scalar recurrence and is bounded by `M_0^*`. Reindexing gives the exact coboundary. The lower bound for `M_0^*` is Theorem 1. ∎

**Sharpness (`PROVED`, exact model class).**

1. *Lipschitz bound:* take `c_k(delta)=b_k+L_c delta` with all slopes `+L_c`, `F(delta)=rho delta`. Then `a_k^*(delta) = -L_c delta/(1-rho)` and `Lip(a_k^*)=L_c/(1-rho)` exactly.
2. *`C_a^*` bound:* take the same linear family with any scalar sequence attaining `M_0^*` at some index `k` (for example alternating `b_k-B = ±1/4` with `M_0^*=1/8`). At that index `alpha_k = ±M_0^*`; evaluating `a_k(delta)=alpha_k - L_c delta/(1-rho)` at `delta = -sign(alpha_k) r` gives `|a_k| = M_0^* + L_c r/(1-rho)`. Thus `C_a^*` cannot be reduced within this family.

## 2. Exact rational witnesses

**Alternating scalar pair (from the seed reports):** `b_even=3/10`, `b_odd=4/5`, `B=11/20`. Partial sums are `S_0=0`, `S_1=-1/4`, `S_2=0`, hence `m=-1/4`, `M=0`, `M_0=1/4`, `M_0^*=1/8`, optimal shift `c_*=+1/8`, and ratio `M_0/M_0^*=2`. Every shift `c` obeys `max(|c|,|c-1/4|) >= 1/8` exactly, with equality only at `c=+1/8`.

**Periodic state-dependent seed:** `b_even=4/5`, `b_odd=3/10`, `B=11/20`, `S={0,1/4,0}`, so `m=0`, `M=1/4`, `M_0=1/4`, `M_0^*=1/8`, `c_*=-1/8`. The published primitive polynomials

```
a_even(delta) = -delta/9 - (92/525) delta^2,
a_odd(delta)  =  1/4 + 4 delta/9 + (52/525) delta^2
```

satisfy the exact coboundaries at both parities for `F(delta)=delta/2`, `c_even(delta)=4/5 + delta/3 + delta^2/5`, `c_odd(delta)=3/10 - delta/2 - delta^2/7`, `B=11/20`. Adding the common shift `-1/8` gives `a_even^*(0)=-1/8`, `a_odd^*(0)=+1/8`, preserves both coboundaries exactly, and keeps `L_c=11/14`. At `r=1`, `rho=1/2`:

```
C_a   = M_0   + L_c r/(1-rho) = 1/4 + 11/7 = 51/28,
C_a^* = M_0^* + L_c r/(1-rho) = 1/8 + 11/7 = 95/56,
C_a - C_a^* = 1/8 > 0.
```

The printed witness `a_odd(0)=-1/4` is therefore not minimax; the centered pair `(-1/8,+1/8)` strictly reduces the constant-part norm while leaving both the coboundary and all Lipschitz bounds untouched.

**B uniqueness:** if `B' = B + d` with `d != 0`, the partial sums shift by `N d`; for example with `d=1/100`, `S_100(B')` has absolute value `1 > M_0=1/4`, escaping every bounded-primitive bound.

## 3. Exact enumeration over periodic sequences

For a rational periodic sequence `b_0,...,b_{p-1}` we set `B=(1/p) sum b_i`, `S_k=sum_{j<k}(b_j-B)`, `m=min_{0<=k<=p} S_k`, `M=max_{0<=k<=p} S_k`, `M_0=max_{0<=k<=p}|S_k|`, `M_0^*=(M-m)/2`, `ratio=M_0/M_0^*` (with `ratio=1` for constant sequences). For every enumerated tuple the script verifies `M_0^* <= M_0`, `ratio <= 2`, and that the explicit shift `c_* = -(M+m)/2` attains `sup_k |c_*+S_k| = M_0^*`.

| alphabet | periods | total tuples | nonconstant | ratio = 1 (all tuples) | sharp ratio = 2 | max ratio |
|---|---|---|---|---|---|---|
| `{-1,0,1}` | 1..6 | 1092 | 1074 | 176 | 504 | 2 |
| `{-2,-1,0,1,2}` | 1..4 | 780 | 760 | 106 | 466 | 2 |

Per-period sharp counts for `{-1,0,1}`: `p=2: 6`, `p=3: 18`, `p=4: 48`, `p=5: 116`, `p=6: 316` (and `p=1: 0`). For `{-2,...,2}`: `p=2: 20`, `p=3: 88`, `p=4: 358`. Exact sample rows:

| sequence | `B` | partial sums | `M_0` | `M_0^*` | ratio |
|---|---|---|---|---|---|
| `(3/10, 4/5)` | `11/20` | `0, -1/4, 0` | `1/4` | `1/8` | 2 |
| `(1/4, -1/4)` | `0` | `0, 1/4, 0` | `1/4` | `1/8` | 2 |
| `(1, 0)` | `1/2` | `0, 1/2, 0` | `1/2` | `1/4` | 2 |
| `(1, 1, -1, -1)` | `0` | `0, 1, 2, 1, 0` | `2` | `1` | 2 |
| `(1, -1, 0)` | `0` | `0, 1, 0, 0` | `1` | `1/2` | 2 |

The enumeration certifies that the worst-case gain factor `2` is not a rare or asymptotic artefact: it occurs on 970 exact small rational periodic patterns and on simple sawtooth/alternating shapes.

## 4. Modular constant substitution and exponent bookkeeping

Using the exact rational earlier report moving-CFN constant

```
C_v = (16/9) [ 2^M (C_r + 2 C_theta) + 3 A (|B| + C_c + C_a) + (4/3) |B| C_a ],
```

the published rational test `A=2/5`, `B=1/16`, `C_c=13/80`, `C_a=1/10`, `M=0`, `C_r=C_theta=0` reproduces `C_v=478/675` exactly. Because this expression is linear with positive coefficients in `C_a`, replacing `C_a` by `C_a^*` strictly lowers it whenever `M_0^* < M_0`. As an exact modular illustration with the worst-case scalar gain `1/8` and `L_c r/(1-rho)=1/10` (e.g. `L_c=1/20`, `rho=1/2`, `r=1`, `C_a^old=7/20`, `C_a^*=9/40`):

```
C_v^old = 863/675,   C_v^* = 149/150,   difference = 77/270 = (16/9)(3A + (4/3)|B|)(1/8).
```

This is a modular substitution statement, not a claim that the displayed quadratic-in-`C_a` formula is the final sharpest constant; any alternative `C_v` monotone in `C_a` inherits the same replacement.

**Exponent boundary check (exact algebra).** For a tube-uniform defect `epsilon_k = C u_k^{-alpha} (1+log u_k)^beta`, the ratio of `epsilon_k/u_k` to the target remainder envelope `u_k^{-2}(1+log u_k)^M` is `C u_k^{1-alpha}(1+log u_k)^{beta-M}`. With `M=32`: at `alpha=1`, `beta=32` the ratio is `1`, while `beta=33` gives `1+log u_k > 1`; for `alpha>1` the ratio tends to `0`, and for `alpha<1` it diverges. This independently confirms the exponent boundary used by `(SI+)_as^{32}` without asserting anything about actual Wilson inputs.

## 5. Checks and scope

`checks.py` contains only standard-library exact `Fraction` arithmetic plus deterministic enumeration; it reads no files. Sections: S0 normalization-invariant theorem and exact seed witnesses (including polynomial coboundary checks and sharp constants); S1 complete periodic enumeration over both alphabets plus sample exact table; S2 modular `C_v` substitution; S3 exponent boundary algebra. `checks.log` records `SUMMARY PASS=30 FAIL=0`.

**Scope and limits.** Everything above is `PROVED` in the abstract bounded-Lipschitz/model class or certified by exact rational computation in finite/model families. The sharpened constants improve conditional moving-CFN estimates only through their monotone dependence on `C_a`. No actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^{32}`, scalar `(C_const)`, `B_1`, `B_eff <= B_L`/`=B_L`, transient centering, literal `(E1)`, existence, or mass-gap claim is made; every actual-Wilson root remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
