# Six-character refinement of the fixed-box obstruction for the 4D SU(2) Wilson transfer trace

## Summary

For the actual 4D SU(2) Wilson transfer operator on a spatial cube `(2T)^3` at inverse coupling `beta >= 264`, let `v = T^4 eps(beta/2)` with `eps(c) = 12(log c + 5.42)/c`. Earlier work used one or three slice Polyakov-loop functions to show `X_T = log Tr R^T > 1/8192` when `v` lies below a threshold. This note uses the full cubic symmetry of the spatial torus and all six weight-1/2 centre-character functions: the three fundamental loops `Tr P_i` and the three pairwise loops `Tr(P_i P_j)` (`i<j`).

The main results are:

- **Theorem.** With `c=1/8192`, `delta=e^c-1`, `b_p(T)=1-(delta/p)^{1/T}` and `T>=3`, if

  ```
  v < V_T^(char) = (3/16) * T^2 b_3 / (T^2 b_3 + 3),
  ```

  then `X_T > c` on the cube `(2T)^3`. This strictly improves the three-function threshold for every `T>=3` and reaches the domain ceiling `3/16` with gap `O(T^{-2})` instead of `O(T^{-1})`.
- **Sharp six-character moment ceiling.** Optimising all subset Ky Fan/Fricke constraints of the six functions gives the exact relaxation threshold

  ```
  r_T = 8 b_6/b_3 - 4,
  s_T = 6/[T^2 b_3 r_T + 2(2+r_T)],   t_T = r_T s_T,
  V_T^(star) = (3-16 s_T - t_T)/16 = (3/16) T^2 b_3 r_T/[T^2 b_3 r_T + 2(2+r_T)],
  ```

  with binding subset patterns `(0,3)` and `(3,3)`. No bound using only these six-character second-moment/Dirichlet/Ky Fan inequalities can exceed `V_T^(star)`. This is a sharpness statement inside the moment relaxation, not a claim that actual Wilson moments realise the extremal vector.
- **New killed region.** At `T=3, v=1392/10000=0.1392`, the earlier three-function relaxation still allowed failure (`M(v)=0.775047 > 3-16v=0.7728`), but `V_3^(char)=0.139383753... > 0.1392`, so the six-character theorem now forces `X_T>c`.
- **Asymptotic-freedom window and principal tuning.** The leading obstructed window remains `T <= [c_1 log N/(128 log log N)]^{1/4}(1+o(1))` with `c_1=11/(3pi^2)=0.3715110066885718...` and leading constant `(c_1/128)^{1/4}=0.23210...`, but the relative finite-`N` correction improves from `O((loglog N/log N)^{1/4})` to `O((loglog N/log N)^{1/2})`. Along the asymptotic-freedom tuning `beta_N ~ c_1 log N`, the principal tuned box `T_N=floor(Ns)` has `16 T_N^4 eps(beta_N/2) ~ (384/c_1) N^4 s^4 loglog N/log N -> infinity` (`384/c_1=1033.61675182...`), so it lies far outside the obstruction; the obstruction does not contradict principal tuned-box targets and gives no positive evidence for `X<=c`. The residual sub-principal region between the polylogarithmic window and `T_N ~ N` remains open, as do the actual tuned-box criterion and mass gap.

## Thresholds

| `T` | one-function `V_T` | three-function `V_T^(3)` | `V_T^(char)` | `V_T^(star)` |
|---:|---:|---:|---:|---:|
| 3 | 0.110199189672 | 0.139095795691 | 0.139383753293 | 0.139556662213 |
| 4 | 0.132130871635 | 0.155383737783 | 0.155759958968 | 0.155996554301 |
| 5 | 0.145641851594 | 0.164320955460 | 0.164717390929 | 0.164971357437 |
| 6 | 0.154394072481 | 0.169711317783 | 0.170097749055 | 0.170347185870 |
| 10 | 0.170294779945 | 0.178759547912 | 0.179055646259 | 0.179247131922 |
| 30 | 0.182802807058 | 0.185225815831 | 0.185340447063 | 0.185413290497 |
| 100 | 0.186203438936 | 0.186881373272 | 0.186916811485 | 0.186939087957 |
| 1000 | 0.187374671029 | 0.187440519745 | 0.187444094022 | 0.187446329988 |
| 10000 | 0.187487510261 | 0.187494075559 | 0.187494433259 | 0.187494656915 |

All entries are certified with outward-rounded rational interval arithmetic.

## Critical couplings and maximal boxes

Certified brackets for the root of `T^4 eps(beta/2)=V_T`:

| `T` | `beta_crit^char` | `beta_crit^star` |
|---:|---:|---:|
| 3 | [238628.219775817, 238628.219775818] | [238314.220831349, 238314.220831350] |
| 4 | [718361.473090838, 718361.473090839] | [717208.702064927, 717208.702064928] |
| 5 | [1738945.937935800, 1738945.937935801] | [1736121.078868140, 1736121.078868141] |
| 10 | [29384609.609392, 29384609.609393] | [29351719.176026, 29351719.176027] |
| 100 | [403830300524.0789, 403830300524.0800] | [403780598139.8220, 403780598139.8230] |
| 1000 | [5239561227588852, 5239561227588853] | [5239497161558147, 5239497161558148] |

Exact maximal obstructed integers `T_max(beta)` for both `V_T^(char)` and `V_T^(star)`: none at `beta=264` or `10^4`; `4` at `10^6`; `124` at `10^12`; `11137` at `10^20`; `759341796013980761886214` at `10^100`.

E-failure thresholds (replace `delta` by `delta_E=e^{2/137}-1`): at `T=3`, `0.1337810024` (`V_E^(char)`) and `0.1347831749` (`V_E^(star)`), improving the three-function `0.1318185687`; at `T=4,10,100` the `V_E^(star)` values are `0.1504534574, 0.1754222472, 0.1864924493`.

## Proof idea

On the cubic spatial torus let `G_i=Tr P_i` and `G_ij=Tr(P_iP_j)`. Under the three centre flips `z_1,z_2,z_3`, these six functions transform by six distinct nontrivial characters of `Z_2^3`, so they are mutually orthogonal and orthogonal to the vacuum. Cubic symmetry gives equal norms `mu(G_i^2)=s` and `mu(G_ij^2)=t`. The Fricke identity on one coordinate plane gives `2s+t >= 3-16v`. The strip Dirichlet bounds are `<=8 lambda` for each `G_i` and `<=32 lambda` for each `G_ij`, where `lambda=T^2 eps=v/T^2`. If `X_T<=c`, then `sum_{j>=1} r_j^T <= delta`; convexity yields `sum_{j=1}^p (1-r_j) >= p b_p` for every `p>=1`. Ky Fan applied to the three normalised `G_i` gives `s <= 8 lambda/b_3`; applied to the three normalised `G_ij` gives `t <= 32 lambda/b_3`. Hence `3-16v <= 2s+t <= 48 lambda/b_3 = 48v/(T^2b_3)`, i.e. `v >= V_T^(char)`. Applying Ky Fan to every mixture of `a` single-loop and `b` pair-loop functions yields the 15 subset inequalities of the full six-character relaxation; minimising their envelope gives `V_T^(star)` with binding patterns `(0,3)` and `(3,3)`. The remaining pattern inequalities are certified in interval arithmetic for `3<=T<=49` and by elementary bounds for `T>=50`. Strict improvement `V_T^(char)>V_T^(3)` reduces to `b_3 C_T/2>3b_1`, certified for `3<=T<=29` and proved for `T>=30` by `alpha<=1+ln2/a_*`, `beta<=1+ln3/a_*`, `C_T/2>=2.7994`, `beta>=1.08373`.

## Scope

The only actual 4D SU(2) Wilson input is the quoted fixed-box gap proof: centre flips, the Fricke inequality, the curvature bound `mu(eta)<=16v`, the strip Dirichlet bounds, and the transfer trace dictionary. The sharpness statement concerns the symmetric six-character moment relaxation only and is not a claim about actual Wilson moments. No lower-dimensional, finite-group, or toy model is promoted. Actual tuned-box `X<=1/8192` at a pinned box, the sub-principal residual region, and the mass gap remain open.

## Constants

`c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710765035...e-4`; `a_*=ln(1/delta)=9.010852311502157306090797...`; `c_1=11/(3pi^2)=0.371511006688571828627558...`; `V_3=0.1101991896717749`; `V_3^(3)=0.1390957956910239`; `V_3^(char)=0.1393837532927299`; `V_3^(star)=0.1395566622127092`; `(c_1/128)^{1/4} in [0.2321,0.2322]`; `384/c_1=1033.6167518232...`. All claims above are backed by a deterministic pure-standard-library rational interval checker with 197 passed checks and 0 failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
