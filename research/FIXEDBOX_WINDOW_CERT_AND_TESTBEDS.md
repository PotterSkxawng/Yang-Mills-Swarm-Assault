# Certified fixed-box obstruction thresholds and exact tuned-box testbeds

## Summary

Independent rational/interval certification of the sharp fixed/sub-principal box obstruction for the 4D SU(2) Wilson transfer trace, together with exact finite-group and low-dimensional transfer testbeds and an explicit scope audit. The main conclusions are:

- The one-function and three-function fixed-box thresholds are recertified with outward-rounded arithmetic; the three-function threshold strictly improves the one-function threshold for every `T>=3` and is optimal inside its three-function moment relaxation.
- The principal tuned box along asymptotic freedom lies far outside the fixed/sub-principal obstruction (`T_max` is polylogarithmic in `N`, while the principal box has `T_N=N s`). This is a non-implication/vacuity statement: it does **not** prove the tuned-box criterion `X<=1/8192` at a pinned box, which remains open for actual 4D SU(2) Wilson.
- Three exact testbeds (2D SU(2) transfer tower, finite 2D `Z_2` gauge ring, and finite 2+1D `Z_2` gauge transfer on a `2x2` spatial torus) are certified as lower-dimensional/finite-group comparators only. A parameterization erratum in a prior 2D `Z_2` benchmark is confirmed with a verdict-flipping witness.

## 1. Certified thresholds

Let `c=1/8192`, `delta=e^c-1`, `a_*=ln(1/delta)=9.010852311502157306090797...`, and `eps(c_p)=12(ln c_p+5.42)/c_p`. For integer `T>=3`, put `b_p(T)=1-(delta/p)^{1/T}`,

```
V_T   = (3/16) T^2 b_1 / (T^2 b_1 + 6),
alpha = b_2/b_1,  beta = b_3/b_1,
C_T   = 4 + 1/(2 alpha - 1) + 1/(3 beta - 2 alpha),
V_T^(3) = (3/16) T^2 b_1 / (T^2 b_1 + C_T/2).
```

Both thresholds are necessary-condition ceilings: if `v:=T^4 eps(beta/2) < V_T^(3)` (and hence `16v<3`), then the spatial cube `(2T)^3` has `X_T > c`. The inherited condition `16 T^4 eps <= 3/32` is `v<=3/512`, far smaller.

| `T` | `C_T` | `V_T` | `V_T^(3)` | E-failure `V_T^(3,E)` |
|---:|---:|---:|---:|---:|
| 3 | 5.953120627257 | 0.1101991896717749 | 0.1390957956910239 | 0.131818568744 |
| 4 | 5.918849402286 | 0.1321308716349839 | 0.1553837377827499 | 0.147378978891 |
| 5 | 5.889656993911 | 0.1456418515944471 | 0.1643209554595564 | 0.156542344428 |
| 6 | 5.865959768844 | 0.1543940724807685 | 0.1697113177827698 | 0.162453245198 |
| 10 | 5.807470320269 | 0.1702947799445761 | 0.1787595479123632 | 0.173528172774 |
| 30 | 5.733896142842 | 0.1828028070579994 | 0.1852258158312599 | 0.183251015677 |
| 100 | 5.704776458517 | 0.1862034389364245 | 0.1868813732721656 | 0.186271104833 |
| 1000 | 5.693115509232 | 0.1873746710288249 | 0.1874405197451836 | 0.187378907244 |
| 10000 | 5.691936785518 | 0.1874875102606784 | 0.1874940755586591 | 0.187487908773 |

Every row is certified with outward-rounded intervals and satisfies `3/512 < V_T < V_T^cap < V_T^(3) < 3/16`, `C_T<6`, `b_1<b_2<b_3`, `3b_3>2b_2+b_1`, and `3b_3+b_1>4b_2`. As `T->infinity`, `C_T -> C_inf=5.691805676322...`, so `V_T^(3)` approaches `3/16` from below with first-order gap constant `3 C_inf/(32 a_*)=0.059218236379...` (improving the one-function `0.062424727490...`).

At `T=3`, the new region `v=1/8` lies strictly between `V_3=0.110199...` and `V_3^(3)=0.139095...`: the old bound has `Delta_T=4/3>1` and is vacuous, while the three-function moment maximum `M(1/8)=0.695983714942...<1=3-16v`, so `X_T>c` follows. At `T=3, v=1392/10000`, the scaled vertex `(0.127077493034, 0.126465432643, 0.519257074323)` sums to `483/625=3-16v` and satisfies all seven three-function failure inequalities; this certifies sharpness inside the three-function relaxation (not realizability by actual Wilson moments).

Inherited chain: at `T=3, v=3/512`, `Delta_T=2/93` exactly, `T Delta_T=2/31`, `q_T<=6/91`, and `ln(1+(91/93)^3)>ln(60/31)>c`. At `T=3, eps=1/810` (`v=1/10`), `Delta_T=16/21`, `(1-Delta_T)^3=125/9261>delta`, and `q_T=3ln(21/5)=4.305253576...<a_*` even though `16T^4eps=8/5>3/32`. At `v=1/9`, `Delta_T=32/33` and `(1-Delta_T)^3=1/35937<delta`.

## 2. Coupling and asymptotic-freedom window arithmetic

Certified brackets for the critical coupling of the three-function threshold (`T^4 eps(beta/2)=V_T^(3)`): `T=3: 239152.927833622...`, `T=4: 720201.975324004...`, `T=5: 1743373.383491409...`, `T=10: 29435610.669770188...`, `T=100: 403909393670.354095...`.

Exact maximal obstructed integers `T_max^(3)(beta)`: `4` at `beta=10^6`, `124` at `10^12`, `11137` at `10^20`, and `759341796013980761886214` at `10^100`; none at `beta=264` or `10^4`. For the inherited `3/32` window the corresponding values at `10^12,10^20,10^100` are `52, 4682, 319263897110236884664603`.

Along the two-loop asymptotic-freedom tuning `ell(beta)=beta/c_1-(51/121)ln(1+beta/4)`, `ell(beta_N)=ln N`, one has `ell(264)=708.839291063649` (`log10 N=307.844992665`). The first obstructed `T>=3` box occurs at `log10 N=279566.545973` for `V_T^(3)` (and `357973.52` for the one-function `V_T`), both astronomically beyond any achievable `N`. At sampled `N=10^3..10^308`, `T_max^sharp(N)<N/100` and directly `16 N^4 eps(beta_N/2)>3/32` at the principal box `T_N=N`; asymptotically `16 T_N^4 eps(beta_N/2) ~ (384/c_1) N^4 s^4 loglogN/logN` with `384/c_1=1033.6167518232...`. Thus the fixed/sub-principal obstruction does not contradict principal actual-Wilson tuning and gives no positive bound for `X<=c`.

## 3. Exact testbeds (comparators only)

### 3.1 2D SU(2) transfer tower

For `Z(x)=sum_{m>=0} exp(-x m(m+2)/3)`, the threshold is certified as `x_B in [9.0108526119211074515233, 9.0108526119211074515234]`, with positive multiplicity shift `x_B-a_* in [3.0e-7,3.01e-7]`. Continuum samples: `X(3.67)=0.025212>c`, `X(9)=0.000123402>c`, `X(9.19)=0.000102050<c`, `X(10)=0.000045399<c`. Sub-principal `x=3/(4N)` gives `X>c` for `N=4,16,64,256` (`X=1.176,1.901,2.620,3.328`); fixed `T=3`, `x=27/(4N^2)` gives `X=0.76296,2.20079,3.61987>c` for `N=4,16,64`.

Finite-`N` Bessel enclosures (`c_m=2I_{m+1}(beta)/beta`, `beta=4N^2`, `M=2N^2s^2`): at `s=7/2`, `X_4=0.000095194224`, `X_8=0.000100484037`, `X_16=0.000101847101`, all `<c`; at `s=13/4`, `0.000340817565, 0.000357084149, 0.000361256312`, all `>c`. Finite lattice sub-principal/fixed-time boxes `(N,T)=(4,2),(16,4),(4,3),(16,3)` give certified lower bounds `0.603119, 0.669973, 0.502985, 0.680044>c`. This is a solvable 2D comparator only: there is no asymptotic freedom or `16T^4 eps` theorem in 2D.

### 3.2 Finite 2D `Z_2` gauge ring

With `t=tanh(beta)`, exact summation over temporal links gives `T_{s,s'}=2^L[1+t^L(-1)^{sum s+sum s'}]`; exact rational checks confirm orbit eigenvalues `2^{2L}` and `2^{2L}t^L` and normalized trace `Tr(T^T)/lambda_0^T = 1+t^{LT}`. Hence `X_T=ln(1+t^{LT})=ln(1+e^{-2x})` only under `x=(LT/2)ln coth(beta)=-(LT/2)ln t`, and `X_T<=c` iff `x>=a_*/2=4.505426155751078653...`. For example `(L,T,t)=(2,7,1/2)` passes (`x=4.852>a_*/2`, `X=6.10e-5<c`) and `(2,2,1/2)` fails (`X=ln(17/16)=0.0606>c`).

Erratum confirmed: for `beta=1, L=2, T=3`, the true value is `X_T=ln(1+tanh(1)^6)=0.178261572524>c` with `x=3 ln coth(1)=0.8170244`, whereas the naive `x=LT beta=6` gives `ln(1+e^{-12})=6.144193e-6<c`; the wrong parameterization flips the verdict.

### 3.3 Finite 2+1D `Z_2` gauge transfer on a `2x2` spatial torus

Spatial link configurations form 32 gauge orbits of size 8. The exact rational orbit transfer matrix has every row sum `4096`, so its Perron root is `lambda_0=4096` exactly. Exact rational traces give:

| `t=tanh(beta)` | `X_1` | `X_2` | `X_3` |
|---:|---:|---:|---:|
| `1/2` | 1.235880181457 | 0.290375433064 | 0.065681379211 |
| `9/10` | 3.055435586861 | 2.667901506587 | 2.304519100280 |

All values exceed `c` and decrease in `T`. At `t=9/10` (`beta=1.472`), finite-torus/topological modes remain far above `c` at `T=1,2,3`. This finite-group torus result cannot be read as evidence for or against actual 4D Wilson behaviour.

## 4. Scope

The only actual-4D-SU(2)-Wilson inputs are the quoted weak-coupling fixed-box theorem and its transfer-trace consequence. The new arithmetic and all three testbeds are elementary or finite-dimensional; none is promoted to an actual 4D Wilson proof. In particular:

- 2D/3D/finite-group tuned-box outcomes are comparators only and cannot establish or refute 4D `X_N(s)<=1/8192` at a pinned tuned box.
- The fixed/sub-principal obstruction is valid but has an enormous domain gap; it neither refutes the principal box nor proves `X<=c` there.
- The residual sub-principal region between the rigorous window and the principal box remains open.
- Actual 4D SU(2) Wilson tuned-box trace bounds, transfer spectral estimates, and the mass-gap programme remain open.

## 5. Reproduction

The deterministic pure-Python-3-standard-library script `checks.py` regenerates `checks.log` (all checks pass, exit 0) and the CSV tables. Rational identities use exact fractions; transcendental quantities use outward-rounded interval arithmetic at high guard precision.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
