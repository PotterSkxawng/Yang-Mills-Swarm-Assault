# Actual-Wilson Principal-Aspect Ceiling Violation at Time Extent 1 and Two-Sided-Range No-Go on Every Principal Box with T >= 2

## Summary

Let `T_D = D^{1/2} K D^{1/2}` be the normalized positive transfer operator of 4D SU(2) lattice Wilson gauge theory on a spatial three-torus of side `L` (integer `L>=1`, `P=3L^3` spatial plaquettes, `N=3L^3` links) and integer time extent `T>=1`, at inverse coupling `beta>0`, with `K=prod_p exp(beta cos theta_p)` and link character diagonal `D` (`c_n(beta)=2 I_{n+1}(beta)/beta`, `n=0,1,2,...` in the convention where link label `n` is spin `n/2`, dimension `n+1`). Define the trace defect and ceiling constant

```
X_T := log Tr(T_D^T) - log lambda_max(T_D)^T,     c := 1/8192,     delta := e^c - 1.
```

The tuned-box program seeks a proof of `X_T <= c` along moving principal boxes (`L=2T`, `T=T_N=floor(Ns) -> infinity`, `beta` tuned). This note proves two exact finite-box facts about the actual untruncated Wilson operator and isolates what they do and do not decide:

1. **Exact principal-aspect ceiling violation at `T=1` (`PROVED`, actual Wilson finite box).** On the spatial torus `L=2`, time `T=1` (principal aspect `L=2T=2`), for every `beta` on `[3/100, 11/200]` one has `X_1(beta) > 1/8192`. At `beta=1/25`, a certified lower bound is `X_1 > 1.4408 c`. The mechanism is twelve explicit gauge-invariant two-link loop singlets (one for each doubled edge of the `2^3` spatial torus; link label `n=1` on the pair, `n=0` elsewhere), each with `D`-eigenvalue ratio `r_1(beta)^2 = (I_2(beta)/I_1(beta))^2`, giving
   `X_1(beta) >= log(1 + 12 r_1(beta)^2 e^{-48 beta})`.
2. **Two-sided-range no-go on the principal box `L=4`, `T=2` for every `beta>0` (`PROVED`, operator algebra/elementary bound, corrected link weights).** With the single-link trace sum `S_2(beta)=sum_{n>=0}(n+1)^2 r_n(beta)^2`, `r_n=I_{n+1}/I_1`, the two-sided-range lower bound has exponent `A(beta)=e^{-768 beta}(S_2(beta)^{192}-1) < delta` for all `beta>0` (certified regime bounds `0.698 delta`, `3^-114`, `3^-667`). Combined with the already-proved `T>=3` case (`L>=2`, all `beta>0`), the two-sided-range mechanism is strictly below `c` on every principal box `L=2T`, `T>=2`.
3. **Corrected constant anchors.** At `beta=1`, the corrected single-link weights `(n+1)^2` give `S_1=2.404881925511...`, `S_2=1.245000694077...`, `S_3=1.055974999215...`, `e^{-12}(S_2^3-1)=5.712792505e-6`, `e^{-18}(S_3^3-1)=2.703321102e-9`; the earlier `(2n+1)^2` values are rejected. The retained low-sector exponent `Q_1=1+3r+6r^2+5r^3` reproduces `X_1 >= 23.0356 c` at `beta=1` unchanged.

## Scope: what is and is not proved

- The `T=1`, `L=2` result is an **actual 4D SU(2) Wilson finite-box theorem on the full untruncated operator**. It shows that the assertion "`X_{2T,T}<=c` for every principal box `T>=1` and every `beta>0`" is false: the boundary box `T=1` fails the ceiling.
- It does **not** refute the moving tuned-box statement `X_N(s)<=c` along `T_N=floor(Ns) -> infinity` with `beta_N` tuned. `T=1` is not a term of the moving sequence and `beta in [0.03,0.055]` is not the weak-coupling tuned regime. The moving principal-box threshold remains **open**.
- The `L=4, T=2` result is a no-go for the two-sided-range lower-bound mechanism only; it does not assert an actual-Wilson upper bound `X_2<c` on that box.

## Structure of the two proofs

Write `m=e^{-beta P}`, `M=e^{beta P}`, so `mI<=K<=MI` and min-max monotonicity gives `m d_i <= lambda_i <= M d_i`, `lambda_0<=M d_0`. Hence for all integer `T>=1`

```
X_T >= log(1 + e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T).
```

For `L=2, T=1`: the 24 spatial edges split into 12 doubled-edge pairs (3 directions times 4 transverse positions). Each pair carries one gauge-invariant two-link singlet with link labels `n=1,1` and `n=0` on the other 22 links, so `d_i/d_0=r_1^2`. Restricting the sum to the 12 orthogonal loop states gives `X_1 >= log(1 + 12 r_1^2 e^{-48 beta})`. Exact rational positive-series enclosures for `I_1,I_2` and Taylor/geometric-tail enclosures for `exp` certify the lower bound exceeds `delta` at `beta=1/25` and on an 80-point rational grid covering `[3/100,11/200]`.

For `L=4, T=2`: `P=192` and the full-space domination `sum_{GI, i>=1}(d_i/d_0)^2 <= S_2^{192}-1` gives exponent `A(beta)=e^{-768 beta}(S_2^{192}-1)`. Putting `x=beta/2`, the Bessel comparison `r_n <= e^{x^2/(n+2)} x^n/(n+1)!` and `r_n<=1` give three regimes: (`x<=1/10`) `S_2-1<=1.02x^2`, hence `A<=195.84(2/1516)^2 e^{-2}=8.52e-5<delta`; (`1/10<=x<=1`) `S_2<=S_1<=e^{x^2}(x+1)e^x` and a monotone exponent bound `<=-114.048`; (`x>=1`) cutoff sum `M=ceil(4x)` gives polynomial part `<=91x^3`, geometric tail `<=1`, `S_2<=92x^3`, exponent bound `<=-667.776`. All three bounds are strictly below `delta~1.22078e-4`.

## Reproduction and controls

All constants and inequalities are certified by deterministic exact rational interval arithmetic (Taylor enclosures with geometric tails for exponentials; positive power-series enclosures with geometric tails for modified Bessel functions). Negative controls reject a point below the certified window (`beta=1/100`), an undercount of the 12 loop states (8 loops at `beta=1/25`), a doubled exponent `e^{-96 beta}`, the superseded `(2n+1)^2` single-link weight, the erroneous step-1 `1,3,9,15` multiplicity polynomial, and an out-of-range exponential sanity check. No floating-point value enters any assertion. No toy model, adjacent-dimension result, conditional input, or abstract transfer spectrum is used; the moving tuned-box target, Smith `E`, mass gap, `(H2)`, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
