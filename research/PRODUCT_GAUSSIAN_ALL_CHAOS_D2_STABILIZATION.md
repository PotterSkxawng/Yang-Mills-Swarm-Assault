# All-chaos exact stabilization of every SDPI constant in the 1D product-Gaussian block model (D=2 torus)

**Slot this report (E1 computation/certification), Campaign C14.** Pure-stdlib exact `Fraction` proofs and certificates; files: `src/explore.py`, `src/checks.py`, `logs/checks.log`.

## 0. Result

In the 1D product-Gaussian block model with fine torus `M=2L=8` sites, `L=4` blocks `{2y,2y+1}`, fine cube length `n'=2n=4` (`n=2`), coarse cube length `n=2`, aspect `a=L/n=2`, the `m`-th Wiener chaos splits into block-degree sectors `beta=(m_0,...,m_3)` with `sum m_y=m`. This is the `D=2` torus where prior reports observed cumulative SDPI constants stabilizing at chaos `m=2` (exact through `m=12` in a prior report), with the all-`m` proof explicitly left open.

**Theorem (all-chaos `D=2` stabilization).** For every chaos degree `m>=1` and every sector `beta`:
```
alpha <= 1,  beta_SDPI <= 15/14,  delta^2 <= 1/100,
eps_D <= 1/16,  ell <= 1/48,  kappa <= 1/71.
```
All five SDPI bounds are attained at `m=2` (and `alpha=1` at `m=1`, indeed every `m`); hence the exact cumulative maxima over all chaos degrees are
```
(alpha, beta_SDPI, delta^2, eps_D, ell, kappa) = (1, 15/14, 1/100, 1/16, 1/48, 1/71),
```
with `beta_SDPI`, `eps_D` attained by the opposite-block pair `(0,1,0,1)`, `delta^2` by the single-block `(0,0,0,2)`, and `ell`, `kappa` by the adjacent-block pair `(0,0,1,1)`.

**Labels:** Theorem and all inequalities below `PROVED` (exact rational algebra); finite "observed through m=12" anchors from prior waves are `QUOTE`/independently reproduced at `m<=6` here. This is a finite-dimensional product-Gaussian theorem, not a 4D SU(2) Wilson estimate.

## 1. Exact sector formulas and support reduction

For a sector `beta`, let `A={y:m_y>0}` be the active block set and set `x_y=2^{-m_y} in (0,1/2]` for `y in A`. In block `y` the occupied fine sites are: left only with probability `x_y`, right only with probability `x_y`, and both with probability `1-2x_y`, independently across blocks (from `Bin(m_y,1/2)` splits). Let `C` be the number of length-`4` cyclic fine cubes intersecting the occupied support, and `B` the number of length-`2` coarse cubes meeting `A`. Then with `t0=C/M`, `t_B=B/L`:
```
beta_SDPI = t_B E[1/t0] = t_B M E[1/C],
delta^2 = (t_B/a) Var(1/t0) = (t_B/a) M^2 Var(1/C),
eps_D = 1 - E[C]/(2B),
ell = (a/t_B) Var(t0) = (a/t_B) Var(C)/M^2,
kappa = 1 - 1/(E[t0] E[1/t0]) = 1 - 1/(E[C] E[1/C]),
```
and `alpha<=1` (prior reports exact occupation theorem; equality at single-site differences). The `kappa` identity is the exact scalar-Schur identity `1-kappa = T_cc^{-1} S = 1/(E[t0] E[1/t0])`.

For `M=8`, length-`4` cubes, the support classification by `|A|` is complete:

| `|A|` | type | `C` distribution | `B` | parameters |
|---:|---|---|---:|---|
| 1 | single block | `4` w.p. `2x`, `5` w.p. `1-2x` | 2 | `x in (0,1/2]` |
| 2 | opposite `(0,2)` | `7` w.p. `p=2xy`, `8` w.p. `1-p` | 4 | `p in (0,1/2]` |
| 2 | adjacent `(0,1)` | `5:xy`, `6:x+y-2xy`, `7:1-x-y+xy` | 3 | `x,y in (0,1/2]` |
| 3 | one inactive block | `7` w.p. `p=x_1 x_3`, `8` w.p. `1-p` | 4 | `p in (0,1/4]` |
| 4 | all blocks active | `C=8` deterministically | 4 | all `x_y` |

The `|A|=4` case is deterministic because every length-4 window contains a whole block (even starts) or a whole interior block (odd starts); the `|A|=3` case misses exactly one window iff the two blocks adjacent to the inactive block are right-only/left-only respectively; the `|A|=2` cases are read off the two-block state table. These are exact identities for all multiplicities.

## 2. Exact bounds by support type

**`|A|=4`.** `C=8`, so `beta=1`, `delta^2=eps_D=ell=kappa=0`.

**`|A|=1`.** With `x in (0,1/2]`:
```
beta=4/5+2x/5 <= 1,   eps_D=(2x-1)/4 <= 0,
delta^2=2x(1-2x)/25 <= 1/100,
ell=x(1-2x)/8 <= 1/64,
kappa=x(1-2x)/(10+x-2x^2) <= 1/81,
```
since `delta^2, ell` maximize at `x=1/4`, and
`1/81 - kappa = 10(4x-1)^2 / (81(10+x-2x^2)) >= 0` (exact polynomial identity).

**`|A|=2`, opposite.** `E[C]=8-p`, `E[1/C]=(7+p)/56`, `p in (0,1/2]`:
```
beta=1+p/7 <= 15/14,  eps_D=p/8 <= 1/16,
delta^2=p(1-p)/98 <= 1/392,  ell=p(1-p)/32 <= 1/128,
kappa=(p-p^2)/(56+p-p^2) <= 1/225,
```
all increasing in `p` on `(0,1/2]`, max at `p=1/2` (attained at `(0,1,0,1)`).

**`|A|=2`, adjacent.** Let `s=x+y in (0,1]`, `q=xy in (0,s^2/4]`. Then
`E[C]=7-s`, `Var(C)=x(1-x)+y(1-y)<=1/2`, and
`E[1/C] = 1/7 + s/42 + q/105`.
```
beta = 6 E[1/C] = 6(1/7+s/42+q/105) <= 71/70 < 15/14,
eps_D = 1 - E[C]/(2B) = (s-1)/6 <= 0,
ell = Var(C)/24 <= 1/48.
```
For `kappa`: `E[C]E[1/C]=(7-s)(1/7+s/42+q/105)` is linear increasing in `q`, so its max is at `q=s^2/4`, where
`E[C]E[1/C] = 1+s/42-s^2/140-s^3/420`, and
`71/70 - E[C]E[1/C] = (1-s)(6-4s-s^2)/420 >= 0` on `[0,1]`; hence `kappa <= 1/71` (attained at `x=y=1/2`, i.e. `(0,0,1,1)`).

For `delta^2`: from `E[1/C]=1/7+s/42+q/105` and
`E[1/C^2]=1/49+13s/1764+107q/22050`,
```
Var(1/C)= s/1764 + 47q/22050 - s^2/1764 - sq/2205 - q^2/11025.
```
Its `q`-derivative is `47/22050 - s/2205 - 2q/11025 >= 36/22050 > 0` for `s<=1, q<=1/4`; hence max at `q=s^2/4`, where
`Var(1/C)(s)=s/1764 - s^2/29400 - s^3/8820 - s^4/176400`.
With `D(s)=176400(73/176400 - Var)=73-100s+6s^2+20s^3+s^4`, we have `D(1)=0` and `D'(s)=4s^3+60s^2+12s-100 <= -24 < 0` on `[0,1]`; so `Var(1/C)<=73/176400` and
`delta^2=24 Var(1/C) <= 73/7350 < 1/100`.

**`|A|=3`.** One inactive block; `p=x_1 x_3 in (0,1/4]`, `C in {7,8}` with `P(C=7)=p`, `B=4`:
```
beta=1+p/7 <= 29/28 < 15/14,  eps_D=p/8 <= 1/32 < 1/16,
delta^2=p(1-p)/98 <= 3/1568 < 1/100,
ell=p(1-p)/32 <= 3/512 < 1/48,
kappa=(p-p^2)/(56+p-p^2) <= 3/899 < 1/71.
```
All are increasing on `p in (0,1/4]` and evaluated at `p=1/4`.

Combining all support types proves the Theorem. The equality witnesses are exactly the `m=2` sectors listed in §0; at `m=1` all fields are zero except `beta=1`, and every `m>=3` sector lies strictly below the five bounds (`beta<=29/28`, `eps_D<=1/32`, `delta^2<=29/3675`, `ell<=7/384`, `kappa<=1/85`; exact attainability of these per-`m` maxima follows from the same table and agrees with a prior report through `m=12`).

## 3. Certified checks and audit notes

`src/checks.py` (pure Python 3 stdlib, exact `Fraction`) independently enumerates the site-occupancy distribution of every sector at `L=4,n=2` for `m=1..6`, reproduces the exact anchors and the closed support formulas of §1-2, verifies the rational polynomial identities used in §2 (single-block `kappa` square, adjacent `delta^2` derivative `D'<0`, adjacent `kappa` factor `(1-s)(6-4s-s^2)>=0`), and verifies the exact `m=2` equality witnesses. `logs/checks.log` reports `255 PASS / 0 FAIL` (all exact `Fraction`). Inherited constants reproduced: `(beta,delta^2,eps_D,ell)=(15/14,1/100,1/16,1/48)` and `kappa=1/71` at `L=4,n=2,m=2`; single-block `kappa=1/81`; adjacent-pair `kappa=1/71`; a prior report's note that the `m=2` `delta^2=1/100` rational PSD upper certificate was missing is already resolved by prior reports (exact rational PSD + kernel certificates), and the closed-form proof here gives an elementary alternative.

## 4. Consumer bridge / open scope

This closes the all-`m` `D=2` stabilization demand of Opening a prior report in the product-Gaussian testbed and supplies a sharp chaos-2 regression: any proposed all-chaos product-Gaussian bound with a smaller constant than `(15/14,1/100,1/16,1/48,1/71)` is false. The general `(L,n)` all-chaos extremality statements `kappa<=1/[2(2n+2)^2-1]`, `delta^2,ell` maximal at `m=2`, and the exact general-`L` `beta_SDPI` supremum remain `OPEN` (exact finite scans in prior reports agree with them); actual 4D SU(2) Wilson and intermediate-law SDPI/H2 remain `OPEN`.

**Final labels:** Theorem and support formulas `PROVED` (exact rational algebra, finite-dimensional product-Gaussian model); exact checks `PROVED` finite computation; general-`(L,n)` all-chaos extremality and actual 4D SU(2) Wilson claims `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
