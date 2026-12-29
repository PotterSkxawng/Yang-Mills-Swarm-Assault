# Certified global maximum of the sharp two-state dilation-defect constant

## Summary

For the two-state positive-partition family `Z_r(S) = exp((F_0+x_r) S^4) * 2 cosh(x_r S^4)` with `x_r` decreasing to 0, the sharp `(R_4^D)` dilation-defect response is

`delta(c,y) = 16[g(cy)-g(y)] - [g(16cy)-g(16y)]`, `g(t)=log(1+exp(-2t))`,

with `c=x_N/x_K in [0,1]` and `y=x_K S^4>0`. Because `g'(t)=-2/(exp(2t)+1)` is strictly increasing, `delta(c,y)` is nonincreasing in `c`, so the sharp constant over all two-state towers is

`C_D^* = sup_{y>0} F(y)`, `F(y) = [15 log 2 - 16 log(1+e^{-2y}) + log(1+e^{-32y})]/y`
`      = [log cosh(16y) - 16 log cosh y]/y`.

This note certifies the global maximum by outward-rounded interval arithmetic. The unique maximizer is

`y_* = 0.300818152089899027902711584748957187029561975330925623285580545605155...`

and the sharp constant is

`C_D^* = 11.3249103441480587204388885572571637171182840512039714162247156577119...`.

Certified outward brackets are

- `y_* in [0.3008181520898990279027115847489571870295619753309256232855805456051555, 0.3008181520898990279027115847489571870295619753309256232855805456051565]` (raw interval width `9.64e-70`);
- `C_D^* in [11.3249103441480587204388885572571637171182840512039714162247156577119, 11.3249103441480587204388885572571637171182840512039714162247156577122]` (raw interval width `1.75e-70`).

This upgrades the previously printed numerical bracket `(11.3249, 11.3250)` to a computer-assisted global proof in the abstract positive-partition class. The earlier crude upper bound `C_D=32` remains valid but is not sharp.

**Scope.** Every statement is about the abstract two-state positive-partition family, not actual four-dimensional SU(2) Wilson lattice gauge theory; no actual-Wilson defect, endpoint, or mass-gap estimate is claimed.

## 1. Reduction to one variable

Set `g(t)=log(1+e^{-2t})`. The identity `g(t)=log 2 - t + log cosh t` gives

`N(y) := 15 log 2 - 16g(y) + g(16y) = log cosh(16y) - 16 log cosh y`,

and

`N'(y) = 16 tanh(16y) - 16 tanh y = 32[(e^{2y}+1)^{-1} - (e^{32y}+1)^{-1}]`.

For `F=N/y`,

`F'(y) = (yN'(y)-N(y))/y^2 = -H(y)/y^2`, where `H(y)=N(y)-yN'(y)`.

Also `d_c delta(c,y)=16y[g'(cy)-g'(16cy)] <= 0` because `g''(t)=4e^{2t}/(e^{2t}+1)^2>0`. Thus `sup_{c in [0,1]} delta(c,y)=delta(0,y)=N(y)`, and `C_D^* = sup_{y>0} F(y)`.

## 2. Analytic tails

- If `0<y<=1/20`, then `log cosh t <= t^2/2` (since `(t^2/2 - log cosh t)' = t - tanh t >= 0`) and `log cosh y >= 0`, so `N(y) <= log cosh(16y) <= (16y)^2/2 = 128y^2` and `F(y) <= 128y <= 32/5 = 6.4 < 7078/625 = 11.3248 < F(0.3)`.
- If `y>=1`, then `log cosh t < t` for `t>0` and `log cosh y > y - log 2`, so `N(y) < 16y - 16(y-log 2) = 16 log 2` and `F(y) < 16 log 2 / y <= 16 log 2 < 11.090355 < 11.3248 < F(0.3)`.

Thus the global maximum lies in `(1/20,1)`.

## 3. Outward-interval global certificate

A pure-stdlib deterministic verification script (`51 PASS / 0 FAIL`) uses `decimal.Decimal` with two explicit directed-rounding contexts (`prec=100`, floor for lower endpoints, ceiling for upper endpoints) and encloses `log 2` by the exact rational partial sum of `2 atanh(1/3)` with a geometric tail bound of width below `10^-140`, cross-checked against 250-digit `Decimal(2).ln()`. All increasing elementary functions (`exp`, `ln`) are evaluated at the matching endpoint with directed rounding; interval products/quotients use all corner endpoints. Every rigorous comparison uses only these outward endpoints.

On `[1/20,1]`, 950 outer cells of width `0.001` are recursively bisected whenever the interval evaluation of `H` contains 0, until either a strict sign is certified or width `<= 1e-70`. The leaf classification is strictly ordered `negative* / unresolved* / positive*`:

- 1,751 negative leaves (`H<0`, so `F` strictly increasing);
- 13 contiguous unresolved leaves merged into one root block of width `9.6439...e-70`, with certified `H(L)<0` and `H(R)>0`;
- 2,196 positive leaves (`H>0`, so `F` strictly decreasing).

Continuity of `H` plus opposite endpoint signs gives a zero in `(L,R)`. Since there are no zeros in `[1/20,L]` or `[R,1]`, `H` has exactly one zero on `[1/20,1]`; by the tail bounds this is the unique global maximizer `y_*`. Evaluating `F` on the certified root interval gives the certified constant bracket above.

## 4. Display erratum in the earlier two-state note

The earlier two-state tower report displayed the maximizer as `y_*=0.3008181520898991...` in the theorem proof. The certified root value is `0.300818152089899027902711584748957187...`, so the correct 16-decimal rounded display is `0.3008181520898990`, not `...8991`. The earlier numerical log value `0.300818152089899086831792...` was the midpoint of an unresolved `2.84e-16` bisection bracket after 45 iterations, which explains the wrong last displayed digit. The 15-decimal display `0.300818152089899...`, the 10-decimal truncation `0.3008181520...`, and all displayed digits of `C_D^*=11.3249103441480587...` are correct. All inequalities, tower conclusions, and the earlier pressure correction `F_r=F_0+2x_r` are unaffected.

## 5. Robustness and corruption tests

The verification script also certifies interval overlaps for the identities `N(y)=15 log 2-16g(y)+g(16y)`, `N'(y)` in both tanh and exponential forms, `g(t)=log 2-t+log cosh t`, the monotonicity `g'(cy)<=g'(16cy)` on a rational grid, and the pressure identity `log Z_r=(F_0+2x_r)S^4+g(x_rS^4)`. Seven corruption controls reject value perturbations `±1e-20`, root perturbations `±1e-15`, replacing `16 log cosh y` by `15 log cosh y`, evaluating at `y=0.31`, and replacing `15 log 2` by `14 log 2`.

## Scope and non-claims

This is an exact/interval theorem in the abstract positive-partition class. It does not prove or refute any actual 4D SU(2) Wilson statement: actual-Wilson `(R_p)` bounds for `p<4`, uniform defect bounds, `(UPT)`, `(R_0)`, endpoint terminal conditions, `E`, `(H2)`, and the mass gap remain open. The sharpened constant is a benchmark for that chain, not a Wilson input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
