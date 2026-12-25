# Two-Plaquette Terminal Reference Action, Exact Single-Plaquette Obstruction, and Crossover `(REF)_KP` Audit

## Integrator card

- **Exact claims / labels:**
  1. **Exact single-plaquette reference no-go (`PROVED`).** For every translation-invariant single-plaquette potential `V(U_p)` (an arbitrary class function, any number of character harmonics), the two-adjacent-plaquette bent expectation is exactly `E_bent = a_1^2/2`, where `a_1 = E[chi_1(W_P)]`. Hence no single-plaquette reference action can match the exact one-step block-spin coarse action on `(a_1, E_bent)`: the certified residual `R(beta) = E_bent - a_1^2/2 = 3 beta^10/524288 - 7 beta^12/4194304 + O(beta^14)` is nonzero at `beta^10` and `beta^12`.
  2. **Minimal two-plaquette matched reference action through `beta^12` (`PROVED`, formal power series at `beta=0`).** In the class `A_ref = -sum_p (v_1 chi_1(U_p) + v_2 chi_2(U_p)) - c sum_{<pp'> adj} chi_1(U_p U_p')`, with `chi_1` the fundamental character and `chi_2` the spin-1 character, the unique couplings matching the exact coarse data `(a_1, a_2, E_bent)` through `beta^12` are
     `v_1 = beta^4/128 - beta^6/768 + beta^8/1536 + 13 beta^10/138240 - 34387 beta^12/849346560 + O(beta^14)`,
     `v_2 = -19 beta^8/884736 + 7 beta^10/884736 - 1183 beta^12/212336640 + O(beta^14)`,
     `c = 3 beta^10/524288 - 7 beta^12/4194304 + O(beta^14)`.
     A one-harmonic single-plaquette potential cannot match `(a_1, a_2)`: it forces `a_2 = a_1^2/2 + O(beta^16)`, while the exact coarse data have `a_2 - a_1^2/2 = -19 beta^8/884736 + O(beta^10)` (ratio `a_2 : a_1^2/2 = 8 : 27` at `beta^8`). Thus two single-plaquette harmonics plus one nearest-neighbour bent coupling are minimal in this class.
  3. **Composite budget and crossover formal-series audit (`PROVED` algebra + `NUMERICAL` truncated-series evaluation).** `sup_{a>0} (a/4)e^{-a} = 1/(4e) in (0.09196, 0.09198)` and `theta_0 + theta_W + theta_0 theta_W = 3681/40000` at `u=v=9/200` with `e(u+v)<1/4<e(u+v+uv)`. Evaluating the `beta^12`-truncated matched two-plaquette reference at `beta_eff=11/5=2.2` gives `v_1 = 25290040046571773/207360000000000000`, `v_2 = -3234311747268943/51840000000000000`, `c = -6406543876447/1024000000000000`; its normalized single-plaquette reference activity has sup norm `> 1/3 > 1/(4e)` (attained near `U=-I`), so `(REF)_KP` fails for every `a>0` on this truncated-series reference. The bent term alone stays within budget at this truncation (`|c| < 1/(8e)`). This is a `NUMERICAL` formal-series statement at `beta=2.2`, **not** a theorem about the exact 4D Wilson coarse action.
- **Scope:** exact SU(2) character algebra and formal power series at `beta=0`; formal truncated-series evaluation at `beta=2.2`; actual 4D SU(2) Wilson `A_K`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap, and continuum/Clay statements remain `OPEN`. No model/finite/series result is presented as an actual-Wilson proof.
- **Constants:** `19/884736`; `3/524288`; `-7/4194304`; `8/27`; `1/(4e) in (0.09196,0.09198)`; `1/(8e) in (0.04598,0.04599)`; `u+v+uv = 3681/40000` at `u=v=9/200`; formal `beta=11/5` values above; `v_1` range bound `1/3 > 1/(4e)`; `1/8192`, `2/137` inherited unchanged.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=55 FAIL=0`; pure Python 3 stdlib, deterministic, no file reads, no network).
- **One-line public summary:** the single-plaquette terminal-reference class is closed by an exact all-orders identity, the minimal two-plaquette matched reference action is constructed through `beta^12`, and its truncated crossover evaluation violates the reference KP budget.
- **Opening exploited -> result -> ledger change:** prior-wave opening map Attack 2 (terminal reference-action construction) combined with the exact `beta^12` one-step coarse action, the `(REF)_KP` definition and bare-reference crossover failure, the K-step endpoint-collapse theorem, and the composite budget lemma -> exact all-orders single-plaquette obstruction; explicit unique two-plaquette matched action through `beta^12`; formal-series `(REF)_KP` failure at `beta=2.2` -> **C10-L2** advances from "single-plaquette reference fails through `beta^12`" to "all single-plaquette references fail exactly; minimal two-plaquette matched reference constructed and its crossover budget obstruction quantified"; actual-Wilson `(CB0)/(CB1)` remains `OPEN`. **C10-L7** advances with 55 deterministic exact checks.

---

## 1. Setting and exact objects

Let `G = SU(2)` with normalized Haar measure `dU`, characters `chi_n` (`n=0,1,2,...`) of the spin-`n/2` representation of dimension `d_n=n+1`, orthonormal: `int chi_m chi_n dU = delta_{mn}`, `chi_0=1`. Fusion rules used below are
`chi_1^2 = 1 + chi_2`, `chi_1^3 = 2 chi_1 + chi_3`, `chi_1^4 = 2 + 3 chi_2 + chi_4`.

A central (class-function) single-plaquette probability density has the unique convergent expansion
`rho(U) = 1 + sum_{n>=1} a_n chi_n(U)`, `a_n = int rho(U) chi_n(U) dU = E[chi_n(U)]`.

The `b=2` one-step coarse action `A_1` of the 4D SU(2) Wilson theory has three load-bearing coarse data:
- `a_1 = E_coarse[chi_1(W_P)]` (single coarse plaquette fundamental character),
- `a_2 = E_coarse[chi_2(W_P)]` (single coarse plaquette spin-1 character),
- `E_bent = E_coarse[chi_1(W_bent)]` for the bent two-coarse-plaquette boundary `W_bent = U_p U_p'` of two adjacent orthogonal coarse plaquettes sharing one edge.

Their exact `beta^12` series were computed by the earlier report report via finite surface enumeration and mixed-spin contributions. We independently re-derive them from the Bessel ratios
`r_n(beta) = I_{n+1}(beta)/I_1(beta)`, and from the exact surface data through area 12:
`a_1 = 2 r_1^4 + 32 r_1^8 + 224 r_1^10 + 616 r_1^12 + 96 r_1^8 r_2 + O(beta^14)`,
`a_2 = 3 r_2^4 + O(beta^14)`,
`E_bent = 2 r_1^8 + 6 r_1^10 + 76 r_1^12 + O(beta^14)`.
Here `96 r_1^8 r_2` is the mixed-spin contribution: 16 bumped area-8 supports, each with one attached even-label `n=2` face, amplitude `1/128`.

---

## 2. Theorem 1 - exact single-plaquette reference obstruction (`PROVED`)

> **Theorem 1.** Let `A_ref = sum_p V(U_p)` be any translation-invariant reference action that is a sum of identical single-plaquette class functions `V` (arbitrary, with any number of character harmonics), and let `a_1 = E_ref[chi_1(U_p)]`. Then for any two plaquettes `p,p'`,
> `E_ref[chi_1(U_p U_{p'})] = a_1^2 / 2` exactly.

**Proof.** Let `rho(U) = e^{-V(U)}/Z_1` be the normalized single-plaquette reference density, a central function written `rho(U) = 1 + sum_{n>=1} a_n chi_n(U)`. For independent plaquette holonomies `U,V` with density `rho`,
`E[chi_1(UV)] = int int chi_1(UV) rho(U) rho(V) dU dV`.

By Schur orthogonality of the spin-`1/2` representation, for every `n`,
`int chi_1(U V) chi_n(V) dV = delta_{n,1} chi_1(U)/d_1 = delta_{n,1} chi_1(U)/2`.
(Indeed, `int D^1(V)_{ab} D^1(V)_{cc} dV = (1/d_1) delta_{ac} delta_{bc}`, and summing gives `chi_1(U)/2`; for `n != 1` the integral vanishes.) Inserting the expansion of `rho(V)` and integrating `V` gives `int chi_1(UV) rho(V) dV = a_1 chi_1(U)/2`. Integrating `U` against `rho(U)` gives `a_1 * (1/2) int chi_1(U) rho(U) dU = a_1^2/2`. ∎

**Consequence for `(CB1)` references.** If a single-plaquette reference action matches the exact one-step coarse action on the one-plaquette marginal `a_1`, its prediction for the bent two-plaquette observable is identically `a_1^2/2`. The exact coarse action has
`E_bent = a_1^2/2 + R(beta)`, with `R(beta) = 3 beta^10/524288 - 7 beta^12/4194304 + O(beta^14) != 0` (checked exactly in `checks.py` B8-B10). Therefore **no single-plaquette reference action of any harmonic content** can match the exact coarse action on `(a_1, E_bent)` through `beta^10` or `beta^12`. This upgrades the earlier "any single-plaquette potential matched through `beta^12` fails" statement to an all-orders identity for the entire single-plaquette reference class.

**One-harmonic subcase.** If `V` contains only `v_1 chi_1` (one harmonic), then `Z=1+v_1^2/2+O(v_1^4)`, `a_1(v_1)=v_1-v_1^3/6+O(v_1^5)`, and `a_2=v_1^2/2+O(v_1^4)=a_1^2/2+O(beta^16)`. But the exact coarse data satisfy
`a_2 - a_1^2/2 = -19 beta^8/884736 + 7 beta^10/884736 - 1183 beta^12/212336640 + O(beta^14)`,
with leading ratio `a_2 / (a_1^2/2) = (1/110592)/(1/32768) = 8/27`. Hence a one-harmonic single-plaquette potential cannot match `(a_1, a_2)` either (checks C3-C5).

---

## 3. Exact power series through `beta^12` (`PROVED`)

Exact `Fraction` division of the Bessel series `I_{n+1}/I_1` gives
`r_1 = beta/4 - beta^3/96 + beta^5/1536 - beta^7/23040 + 13 beta^9/4423680 - 11 beta^11/55050240 + ...`,
`r_2 = beta^2/24 - beta^4/384 + beta^6/5760 - 13 beta^8/1105920 + 11 beta^10/13762560 - 647 beta^12/11890851840 + ...`.

Substitution and exact truncation yield the following table, which independently reproduces every `beta^12` coefficient of the one-step coarse-action report:

| series | `beta^4` | `beta^6` | `beta^8` | `beta^10` | `beta^12` |
|---|---:|---:|---:|---:|---:|
| `a_1` | `1/128` | `-1/768` | `1/1536` | `13/138240` | `-34597/849346560` |
| `a_2` | 0 | 0 | `1/110592` | `-1/442368` | `77/212336640` |
| `E_bent` | 0 | 0 | `1/32768` | `-7/1572864` | `161/37748736` |
| `R = E_bent - a_1^2/2` | 0 | 0 | 0 | `3/524288` | `-7/4194304` |

Mixed-spin decomposition: `96 r_1^8 r_2 = beta^10/16384 - 19 beta^12/786432 + ...`; the pure all-fundamental `beta^10` coefficient is `73/2211840`, and `73/2211840 + 1/16384 = 13/138240` (checks B1-B11). The `beta^14` terms of the displayed truncated formulas are not certified because no area-14 surface/mixed-spin enumeration is used here; all claims are restricted to `beta^12`.

---

## 4. Theorem 2 - minimal two-plaquette matched reference action (`PROVED`, formal series)

Define the two-plaquette reference action
`A_ref = -sum_p ( v_1 chi_1(U_p) + v_2 chi_2(U_p) ) - c sum_{<pp'> adj} chi_1(U_p U_{p'})`,
whose density is `e^{-A_ref}` normalized by the partition function. It has two single-plaquette character couplings `v_1, v_2` and one nearest-neighbour bent coupling `c`.

### 4.1 Single-plaquette marginal relations

For the single-plaquette density `e^{v_1 chi_1 + v_2 chi_2}/Z`, exact expansion of the exponential with the character moments of §1 gives, with `wt(v_1)=4`, `wt(v_2)=8`,
`Z = 1 + v_1^2/2 + O(beta^16)`,
`N_1 = int chi_1 e^{...} = v_1 + v_1 v_2 + v_1^3/3 + O(beta^16)`,
`N_2 = int chi_2 e^{...} = v_2 + v_1^2/2 + O(beta^16)`.
Dividing,
`a_1(v_1,v_2) = v_1 + v_1 v_2 - v_1^3/6 + O(beta^16)`,
`a_2(v_1,v_2) = v_2 + v_1^2/2 + O(beta^16)`.
Inverting through `beta^12` gives
`v_1 = a_1 - a_1 a_2 + (2/3) a_1^3 + O(beta^14)`,
`v_2 = a_2 - a_1^2/2 + O(beta^14)`.

### 4.2 Bent coupling and matching theorem

Under the product single-plaquette reference at `c=0`, with reference marginals `a_1, a_2`,
`E_0[chi_1(UV)] = a_1^2/2` (Theorem 1), and its variance is
`kappa_2 = E_0[chi_1(UV)^2] - (a_1^2/2)^2 = 1 + a_2^2/3 - a_1^4/4 = 1 + O(beta^16)`,
using `chi_1(UV)^2 = 1 + chi_2(UV)` and `E_0[chi_2(UV)] = a_2^2/3` (the general Schur contraction with `d_2=3`). Expanding `e^{c chi_1(UV)}` in `c`,
`E_c[chi_1(UV)] = a_1^2/2 + c kappa_2 + O(c^2) = a_1^2/2 + c + O(beta^14)`
because `c = O(beta^10)`, `c^2 = O(beta^20)`, and `c*(kappa_2-1) = O(beta^26)`.

The bent terms also leave the single-plaquette marginals unchanged through `beta^12`: integrating each neighbour plaquette `V` of a fixed plaquette `U` gives the first-order factor `1 + c a_1 chi_1(U)/2 + O(c^2)`; with finitely many neighbours (12 in `Z^4`) the correction to the effective single-plaquette potential is `O(c a_1) = O(beta^14)`, and second-order terms are `O(c^2)=O(beta^20)`. Hence the marginal equations at `beta<=12` are exactly the single-plaquette ones.

> **Theorem 2 (matched two-plaquette reference).** With `v_1, v_2, c` chosen as
> `v_1 = beta^4/128 - beta^6/768 + beta^8/1536 + 13 beta^10/138240 - 34387 beta^12/849346560 + O(beta^14)`,
> `v_2 = -19 beta^8/884736 + 7 beta^10/884736 - 1183 beta^12/212336640 + O(beta^14)`,
> `c = 3 beta^10/524288 - 7 beta^12/4194304 + O(beta^14)`,
> the reference action `A_ref` satisfies, as formal power series,
> `a_1(A_ref) = a_1^W + O(beta^14)`, `a_2(A_ref) = a_2^W + O(beta^14)`, `E_bent(A_ref) = E_bent^W + O(beta^14)`.
> The coefficients are unique order by order in this class.

**Proof.** Substitution of the inverted relations gives `a_1(v_1,v_2)=a_1` and `a_2(v_1,v_2)=a_2` through `beta^12`; the bent expansion gives `a_1^2/2 + c = E_bent` through `beta^12` by the definition of `c=R`. Uniqueness is triangular at each weighted order: `v_{1,4}=a_{1,4}`, `v_{1,6}=a_{1,6}`, `v_{1,8}=a_{1,8}`, `v_{2,8}=a_{2,8}-a_{1,4}^2/2`, `v_{1,10}=a_{1,10}`, `v_{2,10}=a_{2,10}-(a_1^2/2)_{10}`, `c_{10}=E_{bent,10}-(a_1^2/2)_{10}`, and at `beta^12` similarly `v_{1,12}=a_{1,12}-(a_1a_2)_{12}+(2/3)(a_1^3)_{12}`, `v_{2,12}=a_{2,12}-(a_1^2/2)_{12}`, `c_{12}=E_{bent,12}-(a_1^2/2)_{12}`; the leading Jacobian is the identity. ∎

**Minimality.** By Theorem 1, an arbitrary single-plaquette potential (any harmonics) fails at `E_bent`. A single-harmonic (`v_1 chi_1` only) potential fails already at `(a_1,a_2)` by the `19/884736` mismatch. Two single-plaquette harmonics plus one bent coupling suffice through `beta^12`; hence the support/range two adjacent plaquettes and three couplings are minimal for matching these three coarse data at this order.

---

## 5. `(REF)_KP` budget and formal crossover audit at `beta_eff = 2.2`

### 5.1 Exact budget inequalities (`PROVED`)

In the reference expansion `e^{-V_0}=1+z_0`, `(REF)_KP(a,theta_0;A_ref)` requires `e^a ||z_0||_infinity <= theta_0`, and the composite budget is `theta_0 + theta_W <= theta_* <= a/4` (or `theta_0 + theta_W + theta_0 theta_W` under raw reference×cumulant product composition). The elementary maximum
`sup_{a>0} (a/4) e^{-a} = 1/(4e)` (attained at `a=1` because `d/da (a e^{-a}) = e^{-a}(1-a)`)
gives a parameter-free necessary condition `||z_0||_infinity <= 1/(4e)`. Exact rational Taylor brackets give `e in (2.718,2.719)`, hence `1/(4e) in (0.09196,0.09198)`.

For the composite budget at `u=v=9/200`, exact arithmetic gives `u+v = 9/100`, `uv=81/40000`, `u+v+uv = 3681/40000 = 0.092025`; with `e<2.72`, `e(u+v) < 0.2448 < 1/4`, while with `e>2.718`, `e(u+v+uv) > 0.25012 > 1/4` (checks E1-E5). Thus the raw product composition exceeds `a/4` in the inherited witness even though the additive budget would pass.

### 5.2 Formal-series evaluation at `beta=11/5 = 2.2` (`NUMERICAL`, truncated `beta^12` series)

Evaluating the `beta^12`-truncated couplings of Theorem 2 at `beta=11/5` (exact rational arithmetic) gives:

| quantity | exact value at `beta=11/5` | decimal |
|---|---:|---:|
| `v_1` | `25290040046571773/207360000000000000` | `0.121961998681384` |
| `v_2` | `-3234311747268943/51840000000000000` | `-0.062390272902565` |
| `c` | `-6406543876447/1024000000000000` | `-0.006256390504343` |
| `a_1` (series) | `24630970087460363/207360000000000000` | `0.118783613461904` |
| `a_2` (series) | `187640546995517/51840000000000000` | `0.003619609317043` |
| `E_bent` (series) | `550688179647881/9216000000000000` | `0.059753491715265` |
| `R = c` (series) | `-6406543876447/1024000000000000` | `-0.006256390504343` |

For the single-plaquette reference factor `P(chi)=v_1 chi+v_2(chi^2-1)` (since `chi_2=chi_1^2-1`), exact character-ring integration with a rigorous Taylor remainder bound gives
`Z_1 = int exp(v_1 chi_1 + v_2 chi_2) dU in [1.073877884977..., 1.073877884977... + 1.2e-191]`.
On `chi in [-2,2]`, `P` is a concave quadratic (`v_2<0`) with interior maximiser `chi_* = -v_1/(2v_2) = 0.9774...` and minimum at `chi=-2`, where `P(-2)=-2v_1+3v_2=-0.4310948...`. Hence the normalized single-plaquette activity satisfies
`||z_0(P)||_infinity >= 1 - exp(P(-2))/Z_1 > 1/3`.
Since `1/3 > 1/(4e)`, `e^a ||z_0||_infinity > a/4` for every `a>0`; `(REF)_KP` fails for this truncated-series matched reference. The bent term alone has `|c| = 0.006256... < 1/(8e) = 0.04598...` (`sup_a (a/4)e^{-2a}=1/(8e)`), so at this truncation the single-plaquette activity is the binding obstruction, not the bent term.

**Strict scope of §5.2.** This is a `NUMERICAL` evaluation of the `beta^12`-truncated formal series at `beta=2.2`. The one-step coarse-action series is an analytic germ at `beta=0`; convergence at `beta=2.2` is not proved, and the exact `beta=2.2` coarse action is not computed. Therefore §5.2 does **not** assert that the exact 4D SU(2) Wilson coarse action at crossover violates `(REF)_KP`; it quantifies the failure of the polynomial two-plaquette reference obtained by truncating the formal construction, consistent with the earlier bare-reference failure at `beta_eff=2.2`. The exact `(CB0)/(CB1)` targets remain `OPEN`.

---

## 6. Ledger status change

| Ledger item | Before | After this note | Scope guard |
|---|---|---|---|
| **C10-L2** (RG map `A_K` and terminal landing `(CB0)/(CB1)`) | Single-plaquette reference class known to fail through `beta^12`; no explicit multi-plaquette matched reference; bare reference fails at `beta_eff=2.2` | Single-plaquette reference class closed by all-orders identity (`PROVED`); unique minimal two-plaquette matched reference constructed through `beta^12` (`PROVED` formal series); its `beta^12`-truncated crossover evaluation violates `(REF)_KP` via single-plaquette activity (`NUMERICAL`, truncated series); composite budget witness re-confirmed | Actual 4D Wilson `A_K`, `(CB0)/(CB1)` remain `OPEN`; no actual-Wilson obstruction claimed from the truncated evaluation |
| **C10-L7** (truncation/tail and finite-group/SU(2) exact checks) | Seed series re-verified | 55 deterministic exact checks (`PASS=55 FAIL=0`): character fusion, Schur/Q8 contraction, Bessel-ratio series, coarse-action coefficients, residual, coupling inversion, matching, mismatch, rational `e`/budget brackets, character-ring `Z_1` enclosure, corruption controls | Formal/finite exact checks only |

**Opening exploited -> result -> ledger change.** The terminal-reference opening asked for an explicit two-plaquette matched reference action through `beta^12`, its KP-budget evaluation at `beta_eff=2.2`, and the `u+v+uv` composition with a centre-sensitive guard. Result: the entire single-plaquette class is obstructed exactly; the minimal two-plaquette matched reference is explicit and unique through `beta^12`; its truncated crossover reference fails `(REF)_KP`; the composite budget and `sup_a (a/4)e^{-a}=1/(4e)` are certified. Ledger: C10-L2 terminal-reference subproblem moved from `OPEN`/single-plaquette obstruction to exact class closure plus minimal explicit construction and crossover audit; actual-Wilson terminal landing remains `OPEN`. The centre-sensitive guard is preserved: all identities are for SU(2) centre-sensitive fundamental/spin-1 characters, and no adjoint/SO(3) or centre-neutral model is substituted; the actual-Wilson reference must still be centre-sensitive and RG-evolved.

---

## 7. Inherited constants audit and errata

- earlier report coefficients through `beta^12` (`a_1`, `a_2`, `E_bent`, `R`) are independently reproduced exactly, including the mixed-spin contribution `96 r_1^8 r_2 = beta^10/16384 - 19 beta^12/786432 + O(beta^14)` and the pure all-fundamental `73/2211840` `beta^10` term.
- The `19/884736` single-Wilson `beta^8` mismatch, `8/27` ratio, `3/524288` bent residual, and `-7/4194304` `beta^12` residual are exact (`PROVED` arithmetic); no inherited constant changed.
- The `beta^14` coefficients that appear if the truncated formulas are extended one order further are not certified by this note and are not used.
- No erratum to earlier report, earlier report, earlier report, earlier report, or earlier report is issued here; their `(REF)_KP`, `1/(4e)`, endpoint-collapse, rank-budget, and `theta_0+theta_W+theta_0 theta_W` statements are used with their stated scopes.

---

## 8. Reproduction and credits

Pure Python 3 stdlib, deterministic, reads no files:

```sh
python3 checks.py
```

→ `checks.log`, `SUMMARY: PASS=55 FAIL=0`.

Sections of `checks.py`: A character fusion and Q8 Schur contraction; B exact Bessel-ratio and coarse-action series; C single-plaquette obstruction and one-harmonic mismatch; D two-plaquette coupling inversion, matching, uniqueness and corruption controls; E rational `e` brackets, composite budget, formal `beta=11/5` evaluation, character-ring `Z_1` enclosure and activity lower bound; F inherited constants and scope guards.

**Credits.** Internal inputs (read-only): one-step coarse-action `beta^12` report (surface enumeration, mixed-spin term, residual); terminal-landing wrapping/norm report (bent `beta^10`, `(REF)_KP`, bare-reference crossover failure); `beta^10` cumulant consumer note; endpoint-collapse and rank-budget terminal-landing notes; wrapping/dyadic-telescope/composite-budget note; opening map Attack 2. No external material is copied. Actual 4D SU(2) Wilson `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap, and Clay problem remain `OPEN`.

**Labels (final):** `PROVED` - Theorem 1 exact single-plaquette identity and residual obstruction; Theorem 2 formal-series matched reference construction and uniqueness; one-harmonic `19/884736` obstruction; `sup (a/4)e^{-a}=1/(4e)` and composite budget inequalities; all 55 exact checks. `NUMERICAL` - truncated `beta^12` formal-series evaluation at `beta=11/5` (including the single-plaquette activity bound `>1/3` and `(REF)_KP` failure at that truncation). `OPEN` - actual 4D SU(2) Wilson `A_K`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap, continuum/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
