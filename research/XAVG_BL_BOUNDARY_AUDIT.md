# Boundary audit of the direct (X_avg)/(BL) route: hidden-island geometry, (LD)/(SC) separation, linear-hidden robustness, and multi-wall frontiers

## Integrator card

- **Exact claims / labels:**
  1. **Errata (EXACT):** the row-holonomy closed form displayed with `q^4/(q^2+1)^2` must read `h_2(q)=3/4+q^2/(q^2+1)^2`; moreover `h_2(q)-3/4=q^{-2}+O(q^{-4})`, not `O(q^{-4})` (the seed's own executable uses the correct `x=q^2` form, so no certified value changes).
  2. **COUNTEREXAMPLE (v7-geometry coarse-law class):** saturation `C_sec=n'` is not generic to two links sharing a hidden bit. A corner-sharing two-link island has `N_I=n'^d`, `Q_1<Q_0`, and `C_sec<n'` strictly for every `0<rho<1` (exact: `d=2,n'=4,rho=1/2: 31/8<4`; `d=4,n'=4,rho=1/2: 127/32<4`), whereas the collinear separated island has all depths 0 and `C_sec=n'` (also on the wrap-around minimal torus `L=3,d=4`).
  3. **COUNTEREXAMPLE / non-necessity (abstract coarse/fine model class):** Haar refinement of the hidden-island coarse law has `P'_x(g_x o c)=0` for every coarse `F`, hence `(LD)` holds with zero loss, `(X_avg)` with `eps_X=0`, and `(BL)` with constant 0, while the coarse law requires `C_sec=n'` for every `rho in [0,1)`. Thus `(SC)` is strictly stronger than `(LD)+(X_avg)/(BL)` and is not implied by them.
  4. **Sharp boundary constants (PROVED arithmetic):** for every fixed `C`, `C_sec<=C/(1-rho)` fails on the hidden-island law at `rho=0` once `n'>C`; the product sharp constant at `rho=0` is `C_sec^(1)(4,4,0)=39/10<4`; the large-`n'` limit `2(d+1-rho)/(1-rho)` does not commute with `rho->1` (at `n'=4,d=4,rho=19/20` exact `C_sec^(1)` is strictly below 4 while the limit display is `162`).
  5. **Robustness certificate (PROVED exact Fractions):** the linear-hidden scalar identity `K=lambda A` on `W=span{h_k-E[h_k|v]}` is verified beyond the seed's `L=3,n'=2,q=2,4` to `L=2,3,4`, `q=2,3,4,5` at `n'=2` and, newly, to `n'=4` (`L=3,q=2,3,4; L=4,q=2`) with `lambda=L/h_2(q)` resp. `lambda=L/h_4(q)`, matching the exact closed-form certificates. Boundary: at `n'=2L` the formula is outside its domain (`C_A=1`); for the hidden-only n'=2 identity the antiferromagnetic branch requires `q_h=e^{2|J_h|}` and `|tanh(2J_h)|`.
  6. **Multi-wall frontier (NUMERICAL direct sums; structural exact checks):** for the cyclic-Ising ladder `n'=4`, the `k=4` and `k=6` wall sectors do **not** replicate the linear growth of the two-wall Fourier quotient: at `J_c=0`, `Var/E'_4` for the same Fourier test decays (`0.1600, 0.1250, 0.1094, 0.1010` at `M=10,12,14,16` for `k=4`) while `E'_4/M` grows (`0.477,1.067,1.671,2.263`), i.e. `E'_4~cM^2`. The two-wall sector remains the critical Fourier frontier among even wall sectors.
  7. **Actual-Wilson scope:** all actual 4D SU(2) Wilson `(LD)` (`r>=1`), `(SC)`, `(X_avg)` p=1, `(BL)`, `(H2)`, and mass-gap targets remain `OPEN`; no actual-Wilson proof or counterexample is claimed.
- **Scope:** finite algebra/geometry, exact rational enumeration, constrained non-Wilson model classes, and floating direct sums for the multi-wall table only.
- **Constants:** corrected `h_2(q)=3/4+q^2/(q^2+1)^2`; `h_4(q)=(5x^4+60x^3+126x^2+60x+5)/(3x^4+32x^3+58x^2+32x+3)`, `x=q^2`; corner-island values `(15+rho)/4` (`d=2,n'=4`), `(31+rho)/8` (`d=3,n'=4`), `(63+rho)/16` (`d=4,n'=4`); product `C_sec^(1)(4,4,0)=39/10`; hidden-island `C_sec=n'` for all `rho`.
- **Files:** `REPORT.md`, `checks.py` (exact Fractions, deterministic, **97 PASS / 0 FAIL**), `checks.log`, `explore_multi.py`, `explore_multi.log`.
- **One-line public summary:** Exact boundary counterexamples and errata sharpen the direct `(X_avg)/(BL)` route: hidden-island saturation is geometry-specific, `(SC)` is strictly stronger than zero-loss `(LD)/(X_avg)`, the `h_2` display has a corrected `q^{-2}` approach, linear-hidden certificates extend to `n'=4`, and multi-wall Fourier sectors do not beat the two-wall frontier.
- **Opening exploited:** the all-d product-measure sector-covering theorem, hidden-island saturation `C_sec=n'`, row-holonomy ladder pinning/two-wall bounds, and the `h_2(q)` linear-hidden certificate of the C13 seed synthesis; plus the low-D/product-Gaussian `(X_avg)`/`(BL)` separators.
- **Ledger item moved:** `C08-L5` (direct `X_avg/BL` via `(LD)+(SC)`, hidden-holonomy pinning, low-D/multi-wall frontiers). Status change: `(SC)` boundary geometry/necessity sharpened with exact counterexamples; seed `h_2` errata adjudicated; linear-hidden robustness extended; two-wall frontier confirmed dominant over higher even-wall Fourier tests. Actual-Wilson status unchanged (`OPEN`).

---

## 1. Summary of claims

| # | Claim | Label | Evidence |
|---:|---|---|---|
| S1 | Seed display `h_2(q)=3/4+q^4/(q^2+1)^2` is wrong; correct `=3/4+q^2/(q^2+1)^2`; approach to `3/4` is `q^{-2}`, not `O(q^{-4})` | `PROVED` errata (exact Fractions) | `checks.py` §A; `checks.log` |
| S2 | Hidden-island saturation `C_sec=n'` requires every common cube to contain a depth-0 cut link; corner-sharing island has `C_sec<n'` strictly | `PROVED` exact enumeration d=2,3,4 (`COUNTEREXAMPLE` to generic saturation) | `checks.py` §B |
| S3 | Haar refinement of the hidden-island coarse law: `(LD)` zero loss, `(X_avg)` `eps_X=0`, `(BL)` constant 0, yet `(SC)` requires `C_sec=n'` for all `rho` | `PROVED` abstract model-class / `COUNTEREXAMPLE` to converse | §4 |
| S4 | No uniform `C_sec<=C/(1-rho)`; product `rho=0` value `39/10`; non-commuting `rho->1` vs `n'->infty` limits | `PROVED` arithmetic | `checks.py` §D |
| S5 | `K=lambda A` on linear-hidden `W` extends to `L=2,4`, odd `q`, and `n'=4` with `lambda=L/h_2` or `L/h_4` | `PROVED` exact Fractions | `checks.py` §C |
| S6 | `k=4,6` wall sectors do not yield linear growth for the two-wall Fourier test; two-wall remains critical frontier | `NUMERICAL` (direct sums) + exact structural checks | `explore_multi.py/.log`; `checks.py` §E |
| S7 | Actual 4D SU(2) Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)`, `(H2)`, mass gap | `OPEN` | unchanged |

---

## 2. Errata in the row-holonomy `h_2` display (S1)

The seed certificate and its executable use `x=q^2` and `h_2(q)=3/4+x/(x+1)^2`, which expands as
\[
h_2(q)=\frac{(3q^2+1)(q^2+3)}{4(q^2+1)^2}=\frac34+\frac{q^2}{(q^2+1)^2}.
\]
The printed report's second equality `3/4+q^4/(q^2+1)^2` is a typographical error: at `q=2`, the true value is `91/100`, the printed expression `3/4+16/25=139/100`. Likewise `h_2(q)-3/4=q^2/(q^2+1)^2=q^{-2}+O(q^{-4})`, so the report's `O(q^{-4})` approach rate is wrong by a factor `q^2` (`q^2(h_2-3/4)=q^4/(q^2+1)^2 -> 1`). Exact checks at `q=2,4,16,64` are in `checks.py` §A; inherited direct values `91/200, 91/300, 931/3468, 91/400` for `C_A^{min}=h_2(q)/L` are unchanged. No downstream number relies on the typo because the executable uses `x=q*q`.

**Boundary caveat (hidden-only ladder).** The identity `1-alpha_0=2/(q_h^2+1)`, `C_A^{min}=1/[L(1-alpha_0)]` assumes the ferromagnetic hidden coupling `J_h>=0` (equiv. `q_h=e^{2J_h}>=1`), or uses `alpha_0=|tanh(2J_h)|` and `q_h=e^{2|J_h|}`; substituting a signed `q_h<1` in the displayed expression for negative `J_h` gives the decreasing branch rather than the staggered-gauge-equivalent ferromagnetic value. This is a domain restatement, not a change to the cited ferromagnetic result.

---

## 3. Hidden-island geometry: collinear saturation vs corner strict bound (S2)

In the v7 base-in-cube geometry, two coarse links sharing one fair hidden bit `Z` have `Q_0=N_I` (number of cubes whose `T(x)` contains both links) and
\[
Q_1=\sum_{x:\,I\subset T(x)}\rho^{D_x},\qquad D_x=\min(d_x(e_1),d_x(e_2)),
\]
because `Delta_{x,r}F=0` for `r<D_x` and `Delta_{x,D_x}F=Z`. Saturation `Q_1=Q_0`, `C_sec=n'`, requires `D_x=0` for every common cube.

- **Collinear separated island** (paths `0->1` and `n'->n'+1` along one axis): every common cube contains a cut path, so `D_x=0` for all common cubes and `C_sec=n'` for every `rho` (including wrap-around at `L=3,n'=4,d=4`, where `N_I=256=n'^d`).
- **Corner-sharing island** (paths `0->e_0` and `0->e_1` from the same coarse base): a common cube is any cube containing the origin; `N_I=n'^d`, but some cubes contain both full paths with positive depth, so `D_x>=1` on a positive fraction. Exact v7 enumeration:

| Geometry | `N_I` | depth histogram `{D: count}` | `C_sec(rho=1/2)` | `C_sec(rho=9/10)` |
|---|---:|---|---:|---:|
| collinear `d=2,L=5,n'=4` | `4` | `{0:4}` | `4` | `4` |
| corner `d=2,L=5,n'=4` | `16` | `{0:15,1:1}` | `31/8` | `159/40` |
| collinear `d=2,L=7,n'=6` | `6` | `{0:6}` | `6` | `6` |
| corner `d=2,L=7,n'=6` | `36` | `{0:27,1:8,2:1}` | `125/24` | `1167/200` |
| collinear `d=3,L=4,n'=4` | `32` | `{0:32}` | `4` | `4` |
| corner `d=3,L=4,n'=4` | `64` | `{0:62,1:2}` | `63/16` | `319/80` |
| collinear `d=4,L=3,n'=4` | `256` | `{0:256}` | `4` | `4` |
| corner `d=4,L=3,n'=4` | `256` | `{0:252,1:4}` | `127/32` | `639/160` |

The `n'=4` corner formula is exact and uniform in `d=2,3,4`: `C_sec=(2^{d+2}-1+rho)/2^d`, i.e. `(15+rho)/4`, `(31+rho)/8`, `(63+rho)/16` (all `<4=n'` for every `rho in [0,1)`; at `rho=0` they are `15/4, 31/8, 63/16`). Thus the universal ceiling `C_sec<=n'` is sharp, but saturation is a depth-0 cut-geometry property of the collinear island, not a consequence of "two links share a hidden bit".

---

## 4. `(SC)` is strictly stronger than zero-loss `(LD)/(X_avg)/(BL)` (S3, S4)

Let `mu^c` be the hidden-island coarse law on the 2-link island in v7 geometry and let `mu'` be its Haar refinement along the straight-path block map (each coarse block path carries fine Haar links conditioned on the block product). For any coarse function `h in Ran(I-P_T(x))`, the fine exterior sigma-field determines the coarse links outside `T(x)` and contains only uniform Haar fibre noise from cut blocks, independent of the block products inside `T(x)`; hence
\[
P'_x(h\circ c)=E_{\mu^c}[h\mid\text{coarse links outside }T(x)]=0.
\]
Therefore `D_x=M_x-P_T=0` for all `x`, so `(X_avg)` holds with `eps_X=0`, `(BL)` with constant 0, and `(LD)` on every `Ran Delta_{x,r}\subset Ran(I-P_T)` with left side 0 for any `rho,C_L,q`. Yet `(SC)` is a statement about the coarse law alone: the hidden-island coarse law has `C_sec^{req}=n'` for every `rho in [0,1)`. Thus:

1. **`(LD)` and `(X_avg)/(BL)` do not imply `(SC)`**, even in the strongest sense (`eps_X=0`). The `(LD)+(SC)` route is a sufficient, strictly stronger architecture, not a reorganization of `(X_avg)`.
2. **No universal `C_sec<=C/(1-rho)` bound** can hold for general coarse laws: hidden-island gives `C_sec=n'` independent of `rho`, so at `rho=0` it exceeds any fixed `C` once `n'>C`. Also, the product sharp constant at `rho=0` is `C_sec^(1)(4,4,0)=n'M_e/T=39/10`, strictly below the hidden-island `4`.
3. **Boundary non-commutation:** `lim_{rho->1} C_sec^(1)(n',d,rho)=n'` (finite) whereas `lim_{n'->infty} C_sec^(1)=2(d+1-rho)/(1-rho)` blows up as `rho->1`; the limit display must not be substituted at finite `n'` near `rho=1`. At `n'=4,d=4,rho=19/20`, exact `C_sec^(1)=799/200=3.995` while the display `2(5-rho)/(1-rho)` is `162`, a relative factor `>40`. Optimizing `B_dir=C_L^2q^2 C_sec/(1-rho)` in `rho` should use exact finite-`n'` values (the inherited monotonicity of `C_sec^(1)(16,4,rho)/(1-rho)` on the `k/20` grid is re-verified in `checks.py` §D).

Low-D check: in `d=1,n'=4,rho=1/2`, the product sharp value is `C_sec^(1)=18/5=3.6`, below the hidden-island `4`; at `rho=0` it is `16/5=3.2`. This is the same low-dimensional `C_sec` ceiling that any `(LD)+(SC)` proof must overcome.

---

## 5. Linear-hidden robustness and boundary (S5)

The seed's exact `Fraction` certificate `K=lambda A` on `W=span{h_k-E[h_k|v]}` for the pinned chain (`q_h=q_v=1,q_c=q`) was reported at `L=3,n'=2,q=2,4`. The exact check now covers:
- `n'=2`: `(L,q)=(2,2),(2,3),(2,4),(3,2),(3,3),(3,4),(3,5),(4,2),(4,3)`, all with `lambda=L/h_2(q)`;
- `n'=4`: `(L,q)=(3,2),(3,3),(3,4),(4,2)`, all with `lambda=L/h_4(q)` and `h_4(2)=7381/3875`, matching `C_A^{min}=7381/11625` (`L=3`) and `7381/15500` (`L=4`).

All are exact rational identities `K_{ab}=lambda A_{ab}` (`checks.py` §C). This extends the trial-subspace (lower-bound) certificate to odd `q`, `L=4`, and `n'=4`; it does **not** prove equality of the full minimax constant on all of `V` for general `(L,n',q)` (still a proof sketch). Boundary: at `n'=2L` the window covers the whole cycle, `E'=Var` on `V`, `C_A^{min}=1`, and the formulas `h_2/L`, `h_4/L` are outside their stated domain `n'<2L`.

---

## 6. Multi-wall frontier (S6)

Generalising the two-wall sector (`k=2` walls, `n'=4`, `M=2m` fine rows) to exactly `k=4,6` walls with the same `J_h->infinity` sector rule (active groups where the minimal total hidden-wall count over inside completions equals `k`; inactive projection 0), direct finite-state summation gives for the same Fourier test `f=sum_j h_j cos(2pi j/m)` at `J_c=0`:

| `M` | `k=2`: `Var/E'` | `k=2`: `E'/M` | `k=4`: `Var/E'` | `k=4`: `E'/M` | `k=6`: `Var/E'` | `k=6`: `E'/M` |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | `0.3750` | `0.889` | - (`Var=0`) | 0 | - | - |
| 10 | `0.3761` | `0.962` | `0.1600` | `0.477` | - | - |
| 12 | `0.4000` | `1.000` | `0.1250` | `1.067` | `0` (`Var=0`) | 0 |
| 14 | `0.4339` | `1.020` | `0.1094` | `1.671` | `0.0816` | `0.539` |
| 16 | `0.4730` | `1.031` | `0.1010` | `2.263` | `0.0652` | `1.283` |

At `J_c=0.5` the same qualitative pattern holds (`k=4` `Var/E'` `0.1274, 0.1123, 0.1040` at `M=12,14,16`). For `k=4`, `E'_4` grows like `cM^2` (inactive groups contain at least two window walls; probability `~1/m^2` and Fourier residual squared `~m^2`), so its Fourier quotient decays rather than growing linearly. Hence extending to higher even wall sectors does not strengthen the scale-uniform pinning counterexample through this Fourier mechanism; the rare two-wall sector remains the critical frontier. This is a floating direct-sum table (`NUMERICAL`, `explore_multi.py/.log`; `checks.py` §E re-verifies the exact two-wall probability/variance algebra and `k`-wall state counts, `#states=2 C(m,k)` with zero translation mean). Whether the optimized `C_A^{(k)}` for `k>=4` is bounded or grows is left `OPEN`.

---

## 7. Ledger status change and actual-Wilson scope

- **C08-L5 moved:** exact boundary counterexamples/certificates replace generic assumptions: hidden-island saturation is geometry-specific (corner island `C_sec<n'`); `(SC)` is strictly stronger than zero-loss `(LD)/(X_avg)/(BL)`; `rho=0` kills uniform `C/(1-rho)` bounds; `h_2` display and approach exponent errata; linear-hidden exact certificate extended to `n'=4`/odd `q`/`L=4`; multi-wall `k>=4` Fourier sectors do not beat the two-wall frontier.
- **Unchanged:** actual 4D SU(2) Wilson `(LD)` for `r>=1`, non-product Gibbs `(SC)`, `(X_avg)` p=1, `(BL)`, `(H2)`, `E`, mass gap remain `OPEN`; all results above are finite algebra/geometry, constrained non-Wilson model classes, or numerical direct sums. No actual-Wilson proof, reduction closure, or counterexample is claimed.

---

## 8. Reproduce

Run from the working lane: `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, deterministic; **97 PASS / 0 FAIL**) and `python3 explore_multi.py > explore_multi.log 2>&1` (float direct sums, ~2 s). External credits: none beyond the internal C13 row-holonomy/model lineage; no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
