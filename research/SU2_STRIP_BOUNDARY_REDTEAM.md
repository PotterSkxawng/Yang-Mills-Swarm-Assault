# Red-team boundary audit of exact SU(2) Wilson-strip decimation

## Integrator card

- **Exact claims / labels:**
  1. `COUNTEREXAMPLE` (boundary convention): the unqualified statement "no `n`-plaquette strip decimation (`n≥2`) is of single-coupling Wilson form" is false at `x=0`: for every `n≥2`, `W_n(V;0)=1=exp(0·χ_{1/2}(V))` (`A=1,y=0`). The theorem is valid only after excluding `x=0`; `n=1` is exactly Wilson for all `x`.
  2. `COUNTEREXAMPLE` (sign sector) to extending character-coefficient positivity beyond `x>0`: `c_k(−x)=(−1)^k c_k(x)` and `b_k(−x)=(−1)^{kn}b_k(x)`; for odd `n≥3` and `x<0`, all odd-`k` coefficients are strictly negative (`b_1(−1)<0`), even though `W_n(V;x)>0` pointwise. For even `n`, `b_k(−x)=b_k(x)>0` for all real `x≠0`; for `x>0` all `b_k>0` (seed claim robust).
  3. `PROVED` (certified exact rational/interval): independent reproduction of the two finite-coupling seed certificates at `x=1/2,1` plus new certificates on `n∈{2,3}`, `x∈{1/2,1,2}`, channels `k=2,3`: every strip-Wilson mismatch `Δ_k^(n)(x)=q_k^{(n)}(x)−p_k(y_n(x))` is rigorously strictly negative (values below).
  4. `PROVED` (exact rational series): independent reproduction of seed `y_2` through `x^24`, mismatches `j=1,3/2`, action `a_1,a_2`; new exact leading terms for channel `k=3` (`n=2..6`) and verification that `a_2` leading equals `−D_n`.
  5. `PROVED` (Poincaré asymptotic at strong coupling): for fixed `n≥2`, `k∈{2,3}`, `log(q_k^strip/q_k^Wilson)=c_{n,k}/(8x^3)+O(x^{-4})` with `c_{n,k}<0` (`c_{n,2}=−10,−40,−100,−200,−350`; `c_{n,3}=−45,−180,−450,−900,−1575` for `n=2..6`). Thus the mismatch returns to `0` from below as `x→∞`; no uniform positive margin over `x>0`.
  6. `PROVED` (scope verdict): the `1×n` strip effective action `S_n(V)=Σ_{k≥1}a_k(x)χ_{k/2}(V)` is a single-loop class function of one boundary holonomy `V` (`χ_{k/2}(V)=U_k(t/2)`, `t=χ_{1/2}(V)`). It generates single-loop higher-spin couplings (e.g. `a_2χ_1=a_2(t^2−1)`, quadratic in the fundamental trace), not genuine multi-loop couplings between distinct loops/cycles. The multi-loop reading of C17-L5/C10-L6 is not established by the strip theorem and remains `OPEN`; the 4D bent two-plaquette coupling is unaffected.
- **Scope:** exact 2D SU(2) model-class strip/character algebra only; no actual 4D SU(2) Wilson existence, `(H2)`, mass-gap or Clay claim.
- **Constants:** `D_2=−1/24`, `D_3=−5/288`, `D_4=−19/3456`, `D_5=−65/41472`, `D_6=−211/497664`; `Δ_3^(n)` leading `−1/72,−1/432,−13/41472,−5/124416,−121/23887872`; certificates: `x=1/2,n=2: y=0.115642945738, Δ_2=−0.002048542799, Δ_3=−0.000162901834`; `x=1,n=2: y=0.384323673879, Δ_2=−0.0175652494, Δ_3=−0.00498997142`; `x=2,n=2: y=0.999688988633, Δ_2=−0.0502394416, Δ_3=−0.04323081`; `n=3` values in `checks.log`.
- **Files:** `REPORT.md`, `checks.py` (pure stdlib `Fraction` + directed-rounding `Decimal` intervals), `checks.log` (`34 PASS / 0 FAIL`), `CLAIM.md`.
- **One-line public summary:** Boundary and finite-coupling red-team audit of exact SU(2) strip decimation: zero-coupling and negative-coupling sign counterexamples, certified non-Wilson mismatches, strong-coupling asymptotic sign, and a single-loop scope verdict on generated couplings.
- **Opening exploited:** seed exact character-convolution strip formula and formal nonclosure mismatch (earlier report/earlier report), finite-coupling certificates (earlier report), and the ledger's "multi-loop" wording; checked inherited constants through `x^24` and extended to boundary sectors, new rational-interval points, and large-`x` asymptotics.
- **Ledger item moved:** C17-L5 from `OPEN` to `PROVED` finite/formal/asymptotic subclaims + boundary `COUNTEREXAMPLE`/scope verdict; global all-`x` strict nonclosure for all channels remains `OPEN` (conjecture supported by small-`x`, large-`x` and certified finite points); genuine multi-loop distinct-loop couplings remain `OPEN`.

---

## 1. Exact strip setup and reproduced seed constants

For `x>0`, `exp(xχ_{1/2}(g))=Σ_{k≥0}c_k(x)χ_{k/2}(g)`, `c_k(x)=(k+1)I_{k+1}(2x)/x=Σ_{m≥0}(k+1)x^{k+2m}/(m!(k+1+m)!)`. Put `p_k(x)=c_k(x)/c_0(x)=(k+1)I_{k+1}(2x)/I_1(2x)`. Integrating the `n−1` internal links of an open `n`-plaquette row gives `W_n(V;x)=Σ_k b_k^{(n)}χ_{k/2}(V)` with `b_k^{(n)}=c_k^n/(k+1)^{n-1}`; normalized `q_k^{(n)}(x)=p_k(x)^n/(k+1)^{n-1}`. A Wilson weight has `q_k^W(y)=p_k(y)`.

`checks.py` independently reproduces:
- `y_2(x)=x²/2−x⁴/6+11x⁶/144−7x⁸/180+…` through `x^24` (all 12 listed coefficients match earlier report);
- `Δ_2^(2)=−x⁴/24+x⁶/24−161x⁸/5760+23x^10/1440−15343x¹²/1814400+…`;
- `Δ_3^(2)=−x⁶/72+x⁸/60−71x^10/5400+…`;
- `a_1^lead=−x²/2`, `a_2^lead=+x⁴/24` for `n=2`, and generally `a_2^lead=−D_n x^{2n}` with `D_n=(2^{n-1}−3^{n-1})/(2^{2n-1}3^{n-1})`;
- new exact channel `k=3` leading coefficients `1/(6^n4^{n-1})−1/(6·2^{3(n-1)})`, equal to `−1/72,−1/432,−13/41472,−5/124416,−121/23887872` for `n=2..6`.

## 2. Boundary counterexamples (`COUNTEREXAMPLE`, exact)

**(a) `x=0`.** `c_0(0)=1`, `c_k(0)=0` for `k≥1`, hence `b_0=1`, `b_k=0` and `W_n(V;0)=1=exp(0·χ_{1/2}(V))` for every `n≥2`. The literal earlier report Theorem 2 sentence must state `x≠0` (the formal proof already works in the punctured neighborhood). `n=1` is exactly Wilson for all `x` (`a_k=0` for `k≥2`).

**(b) `x<0` and odd `n`.** Coefficientwise `c_k(−x)=(−1)^k c_k(x)` because all terms of `c_k` have degree `k+2m`. Therefore `b_k^{(n)}(−x)=(−1)^{kn}b_k^{(n)}(x)`. For odd `n≥3` and `x<0`, every odd-`k` coefficient is strictly negative; e.g. `c_1(x)=2I_2(2x)/x<0` for `x<0` (since `I_2(2x)=I_2(2|x|)>0` and `x<0`), so `b_1^{(3)}(x)=c_1(x)^2 c_1(x)/2<0`. Yet `W_n(V;x)=∫∏exp(xχ_{1/2}(U_i))dU>0` pointwise. Thus "exact decimation preserves positivity" is true for `x>0` character coefficients and for even `n` at all real `x≠0`, but not for odd `n` across `x=0`: positivity is not a real-analytic continuation property.

## 3. Certified finite-coupling nonclosure (new points/channels)

Using positive modified-Bessel series with rigorous geometric tails and directed-rounding `Decimal` interval arithmetic (55 digits; all interval operations outward-rounded), `checks.py` certifies `Δ_k^(n)(x)<0` by bracketing the unique `y_n(x)` with `p_1(y)=q_1^{(n)}(x)`:

| `n` | `x` | `y_n(x)` | `Δ_2` | `Δ_3` |
|---:|---:|---:|---:|---:|
| 2 | 1/2 | 0.115642945738 | −0.002048542799 | −0.000162901834 |
| 2 | 1 | 0.384323673879 | −0.01756524936 | −0.00498997142 |
| 2 | 2 | 0.999688988633 | −0.0502394416 | −0.04323081 |
| 3 | 1/2 | 0.0277185537891 | −0.000203029062 | −0.00000309423636 |
| 3 | 1 | 0.163228905153 | −0.00605652306 | −0.000589335995 |
| 3 | 2 | 0.603495708069 | −0.0470332054 | −0.0207741789 |

The two `n=2,k=2` rows at `x=1/2,1` independently reproduce earlier report (`−0.002048543`, `−0.017565249`) to all printed digits.

## 4. Strong-coupling asymptotic (`PROVED` Poincaré identity)

With `z=2x`, `w=1/z`, `log I_ν(z)~z−(1/2)log(2πz)+Σ_{j≥1}L_j(ν)w^j`, where `a_m(ν)=(−1)^m∏_{j=1}^m(4ν²−(2j−1)²)/(m!8^m)`, `L_1=a_1`, `L_2=a_2−a_1²/2`, `L_3=a_3−a_1a_2+a_1³/3`. Solving `log r_1(y_n)=n log r_1(x)` (`r_k=I_{k+1}/I_1`) as `w_y=nw+c_2w²+c_3w³+…` cancels the `w` and `w²` terms of `log(q_k^strip/q_k^Wilson)` and leaves the exact `w³` coefficients `c_{n,k}` listed in the card, all strictly negative. Hence for fixed `n≥2`, `Δ_k^(n)(x)~ (k+1)c_{n,k}/(8x³)<0` as `x→∞` (checked numerically at `x=1000`: `Δ_2^(2)=−3.746527e−9` versus `−3.75e−9`). Together with `Δ_2^(n)~D_nx^{2n}<0` as `x→0`, the mismatch is negative at both coupling ends and has no uniform positive lower bound.

## 5. Multi-loop scope verdict and OPEN items

`W_n(V;x)` depends on the strip links only through the single boundary product `V`; hence `S_n(V)=−log(W_n(V)/W_n(I))=Σ_{k≥1}a_k(x)χ_{k/2}(V)` is a single-variable class function. In the fundamental trace `t=χ_{1/2}(V)`, `χ_{k/2}=U_k(t/2)` (`χ_1=t²−1`, `χ_{3/2}=t³−2t`, `χ_2=t⁴−3t²+1`), so `a_2χ_1=a_2(t²−1)` is a quadratic/double-winding coupling at order `x^{2n}`, and similarly higher powers. This establishes generated higher-spin single-loop couplings if "multi-loop" means powers of the fundamental loop trace, but it does **not** produce couplings between independent loops or cycles; those require non-simply-connected/two-cycle 2D geometry or genuine multi-plaquette fusion and remain `OPEN` in this lane (the 4D connected bent two-plaquette term `6r_1^{10}=3β^{10}/524288+O(β^{12})` is a separate multi-plaquette statement and is untouched).

**OPEN / next tests:** global all-`x` strict negativity for every channel (not proved here; certified on a grid and at both ends), global `x>0` monotonicity of `log r_k(x)/log r_1(x)`, uniform-in-`x` non-Wilson margin (false: mismatch vanishes at `x→0` and `x→∞`), and genuine distinct-loop multi-loop couplings.

## 6. Reproducibility

Run `python3 checks.py > checks.log` in this directory; pure Python 3 stdlib, deterministic, no file reads; `SUMMARY PASS=34 FAIL=0`. `checks.py` sections A-D correspond one-to-one to §§2-5 above; all interval bounds are outward-rounded (`ROUND_FLOOR`/`ROUND_CEILING`) and exact series use `fractions.Fraction`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
