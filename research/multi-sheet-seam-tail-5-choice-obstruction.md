# Sharp failure of the repeated-face closed-surface-map count and of its 6-choice repair in the weighted seam tail

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` exact integer counterexample: the count assertion "every connected closed unfolded square-face surface map through a fixed lattice link with `F` faces has at most `3*5^{F-1}` realizations" is false when faces may repeat (multi-sheet components). At `F=24`, the quadrupled unit-cube family (sheet number `k_p=4` on all six cube faces, with a 4-cycle monodromy on each face) gives `N_4 = 12*(4!)^12*(3!)^6 = 20,446,719,959,719,867,318,272` connected multi-sheet components through a fixed link, while `3*5^23 = 35,762,786,865,234,375`; the ratio is `5.71732e5`.
  2. `PROVED` exact arithmetic (erratum/obstruction): the proof step "at most 5 choices for the new face image" fails for repeated faces because the new face can map to any of the 6 lattice plaquettes containing the boundary link, including the old face's plaquette. Replacing 5 by 6 gives the repaired uniform `k>=2` majorant `R_6 = (755/1000)^6 * T12_6(x_eff)` with `T12_6(x)=(12/5)(6x)^12/(1-36x^2)`. It fails the certificate budgets: at `beta_W=55615/100000`, `x_eff=0.140884900`, `R_6=0.207275610 > 3/200=0.015` (factor `13.8184`); at `beta_W=539/1000`, `x_eff=0.136766328`, `R_6=0.126886903 > 0.01544` (factor `8.2181`).
  3. `PROVED` exact replay: all inherited single-sheet entropy-tail constants are reproduced to the printed digits (`T12(u(0.539))=0.032671648`, `T18(u(0.539))=0.002844442`, `T12(u(0.55615))=0.049634479`, `x(0.55615)=0.144509753819`, `T12(x)=0.101685504`, `T18(x)=0.014469783683`), and the exact seam link values `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(2,2,2,2,2,2)=4832/63` and mixed values are re-derived from the matching formula.
  4. `OPEN`: a positive all-order weighted seam/mixed-`k` multi-sheet tail that fits the `0.55615` or `0.539` certificate budgets, and all actual 4D SU(2) Wilson weak-coupling, mass-gap, crossover, continuum, and Clay targets.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics only. The results are (i) an explicit finite counterexample to an inherited all-order count lemma for repeated-face surfaces and (ii) exact rational/interval failure of its natural repair. No actual-Wilson theorem is claimed.
- **Constants:** `N_4=20,446,719,959,719,867,318,272`; `3*5^23=35,762,786,865,234,375`; `3*5^17=2,288,818,359,375`; `N_3=1,671,768,834,048 < 3*5^17`; `12*(4!)^12=438,244,169,232,678,912`; `u(0.539) in [0.133147900848764,0.133147900848764]`; `u(0.55615) in [0.137279577500801,0.137279577500801]`; `x_eff(0.55615)=0.140884900`; `T12_5(x_eff)=0.071117824`; `T12_6(x_eff)=1.119093804`; `(755/1000)^6=0.185278...`; `R_5(0.55615)=0.013172256`; `R_6(0.55615)=0.207275610`; `x_eff(0.539)=0.136766328`; `R_5(0.539)=0.008731044`; `R_6(0.539)=0.126886903`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`, `checks.json`, `explore.py`, `explore2.py`.
- **One-line public summary:** The 5-choice closed-surface-map count used for a uniform multi-sheet seam tail is false once faces may repeat, and the natural 6-choice repair exceeds the coupling budgets by factors 13.8 and 8.2.
- **Opening exploited:** the prior seam-tail attempt that introduced the `3*5^{F-1}` closed-surface-map lemma, the single-sheet tail `T_N(x)`, and the uniform `k>=2` bound `(0.755)^6 T12(x_eff)`; the prior support-count counterexample and the exact degree-2/seam link-matching algebra; the explicit connected multi-sheet cube family.
- **Ledger item moved:** C09-L1 (weighted multi-sheet tail for actual Wilson beyond profile heuristics; seam/degree-3/4/6 links). The uniform `k>=2` bound and the repeated-face `3*5^{F-1}` lemma move from "unverified / inherits gap" to `COUNTEREXAMPLE`/`ERRATUM`; the natural corrected 6-choice bound is exactly certified to fail both budgets. C09-L1 remains `OPEN` for a genuine weighted seam/mixed-`k` tail; C09-L6/L7 receive the finite obstruction.

## 1. Opening, result, and ledger change

The fixed-coupling strong-coupling polymer certificate needs a positive all-order bound on the subset of sheet components with at least two sheets on some plaquette (and especially seam links incident to 3, 4, or 6 plaquettes). The prior seam-tail attempt supplied:

1. a claim that every connected closed square-face surface map `C` through a fixed lattice link with `F` faces satisfies `#{C} <= 3*5^{F-1}`;
2. a single-sheet tail `T_N(x)=(12/5)(5x)^N/(1-25x^2)` for even `N`; and
3. a uniform `k_p>=2`, connected-unfolded bound `R_{k>=2}^{unif} <= (755/1000)^6 T12(x_eff)`, with `0.013172256 < 0.015` at `beta_W=0.55615` and `0.008731044 < 0.01544` at `beta_W=0.539`.

The prior support-count audit warned that `3*5^{F-1}` shares the gap of the false `6*5^{n-1}` support count. Here we decide the count question and the natural repair with exact arithmetic and explicit objects:

- `3*5^{F-1}` is **false** for repeated-face (multi-sheet) unfolded maps already at `F=24`, with the explicit quadrupled-cube component count `N_4` exceeding `3*5^23` by a factor `571,732`.
- The literal reason is structural: a new abstract face glued along an edge can map to any of the six lattice plaquettes containing that edge, including the old face's plaquette when the plaquette already has a sheet. For distinct-face (single-sheet) maps the old plaquette is excluded, but the repeated-face case is exactly the multi-sheet sector needed by C09-L1.
- Replacing the factor `5^{F-1}` by `6^{F-1}` in the uniform `k>=2` majorant changes `0.013172256` to `0.207275610` at `0.55615` and `0.008731044` to `0.126886903` at `0.539`, exceeding both budgets by more than an order of magnitude in the first case. Thus the entropy-only uniform-sector architecture cannot be repaired by the 6-choice correction.

## 2. Definitions and inherited objects

Let `K` be a connected sheet component with support `gamma_K` (`n` plaquettes), sheet numbers `k_p >= 1`, total sheet weight `F = sum_p k_p`, and support links `L(K)`. Write `m_l = (1/2) sum_{p incident to l} k_p`. In the standard domination (summing over link matchings and monodromies),

\[
\sum_{\pi,\mu} w_0(K)
 \le 4\prod_{p\in\gamma_K}\rho(k_p)\prod_{l\in L(K)} L(k_{\vec l}),
\qquad
L(k_1,\dots,k_r)=\frac{2^{m_l}}{(m_l+1)!}\,\mathrm{nadm}(k_1,\dots,k_r),
\]
with `rho(k)` the Bessel-weighted single-plaquette activity, `rho(1)=u=I_2/I_1`, and `nadm` the number of perfect matchings of coloured corners with no same-colour pair.

For the profile constants, `u=I_2(beta_W)/I_1(beta_W)`, `q_eff=q_s(1-F_s)^{-2}`, `Psi=(1-(2/3)F_s)^{-1}`, and `x=u q_eff Psi^2`. Exact outward Bessel enclosures give the constants in Section 0.

The inherited exact seam-link values are re-derived from `nadm` by inclusion-exclusion (checked exactly, `checks.py` section C):

- `L(2,2)=4/3`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(2,2,2,2,2,2)=4832/63`;
- `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(1,1,1,1,2)=4`, `L(1,1,1,1,1,1)=5`.

The equal-sheet tables `L(k^r)` for `r=2..6`, `k=1..6`, are recorded exactly in `checks.json`.

## 3. Counterexample to the repeated-face `3*5^{F-1}` count

**Lemma (false count).** The assertion that the number of connected closed unfolded square-face surface maps through a fixed lattice link with `F` faces is at most `3*5^{F-1}` is false when faces are allowed to share a lattice plaquette (multi-sheet components).

**Proof (explicit family + exact count).** Take a unit cube support (six plaquettes) through the fixed lattice link and put sheet number `k_p=4` on every face, with a 4-cycle monodromy on each face. There are 12 unit cubes containing a fixed lattice link. At each of the 12 cube links, the two incident plaquettes each carry 4 sheet corners; every bijection between their corner sets is an admissible matching (`nadm(4,4)=4!`), and `(4!)^{12}=24^{12}` choices give distinct connected multi-sheet structures because the cube face-adjacency graph (octahedron) is connected and each face monodromy is a 4-cycle. Each face contains `k_p=4` unfolded faces, so `F=6*4=24`. Hence the number of connected multi-sheet components through the fixed link is

\[
N_4 = 12\,(4!)^{12}\,(3!)^6
 = 20\,446\,719\,959\,719\,867\,318\,272.
\]

The claimed count at `F=24` is

\[
3\cdot 5^{23}=35\,762\,786\,865\,234\,375,
\]

and `N_4 / (3*5^23) = 571,732.4... > 1`. The exact inequality is certified in `checks.py` section D. For comparison, at `F=18` (`k=3`) the connected count `N_3 = 1,671,768,834,048` is still below `3*5^17=2,288,818,359,375`; the first violation in this cube family is at `F=24`. Also `12*(4!)^{12}=438,244,169,232,678,912 > 3*5^{23}` already at the pairing level. `QED`.

**Structural failing step.** In the 5-choice proof, after gluing a new face along a boundary edge with lattice link `l`, one says there are at most 5 choices for the new face image because one of the six lattice plaquettes containing `l` is the old face. If the new abstract face maps to the same lattice plaquette as the old face (which is exactly what happens when a plaquette has more than one sheet), that sixth choice is legal; the correct bound for repeat-allowed faces is `6^{F-1}` per root, not `5^{F-1}`. The quadrupled-cube count above confirms that the distinction is not cosmetic.

## 4. Exact failure of the 6-choice repair of the uniform `k>=2` tail

The inherited uniform `k>=2`, connected-unfolded `r=1` bound is

\[
R_{k\ge2}^{\rm unif} \le (755/1000)^6\, T_{12}(x_{\rm eff}),
\qquad
T_{12}(x)=\frac{12}{5}\frac{(5x)^{12}}{1-25x^2},
\qquad
x_{\rm eff}=u\sqrt{q_{\rm eff}}\,\Psi,
\]
using `rho(k)<=u^k` for `k>=2` and `rho(k)<=0.755 u^k` for `k>=2` to gain `(0.755)^n` with `n>=6`. Replacing the invalid 5-choice count by the repeat-permitting 6-choice count gives

\[
R_6(x_{\rm eff})=(755/1000)^6\,T_{12,6}(x_{\rm eff}),
\qquad
T_{12,6}(x)=\frac{12}{5}\frac{(6x)^{12}}{1-36x^2}.
\]

Exact rational interval enclosures (outward Bessel series with 34 terms and geometric tail, `checks.py` sections A/E) give:

| coupling | `x_eff` | inherited `R_5` | repaired `R_6` | budget | `R_6/budget` |
|---|---:|---:|---:|---:|---:|
| `beta_W=55615/100000` | `0.140884900` | `0.013172256` | `0.207275610` | `3/200=0.015` | `13.8184` |
| `beta_W=539/1000` | `0.136766328` | `0.008731044` | `0.126886903` | `0.01544` | `8.2181` |

Here `q_eff=1.031719446520`, `Psi=1.010101010101`, and the rational upper bound `sqrt(q_eff)<=1016/1000` is certified by `(1016/1000)^2 >= q_eff`. Thus the precise failing inequality is

\[
(755/1000)^6\,T_{12,6}(x_{\rm eff}) \le F_s,
\]

which is false at both couplings by the exact factors above. The earlier 5-choice numbers `0.013172256` and `0.008731044` are reproduced exactly, so the failure is caused by the count correction, not by rounding or by a different profile point.

**Consequence for the proof chain.** The uniform `k>=2` entropy bound cannot be retained as stated, and its immediate 6-choice repair cannot fit either certificate budget. A successful C09-L1 proof needs a genuinely weighted support/matching bound that keeps the factorial activity suppression `rho(k)` and link weights `L(kvec)` (rather than discarding both into `u^F` and an unweighted map count), or a sharper enumeration of the low-`F` seam shells.

## 5. Reproduced constants and scope audit

`checks.py` section B reproduces the inherited single-sheet entropy constants to the printed digits: `T12(u(0.539))=0.032671648`, `T18(u(0.539))=0.002844442`, `T12(u(0.55615))=0.049634479`, `x(0.55615)=0.144509753819`, `T12(x)=0.101685504`, and `T18(x)=0.014469783683`. These values are arithmetic diagnostics; this report does not claim a new positive all-order weighted seam tail.

**Scope.** Everything above is fixed-coupling finite combinatorics and exact rational/interval arithmetic. It is not an actual 4D SU(2) Wilson proof, positivity theorem, mass-gap result, crossover estimate, or continuum/Clay claim.

## 6. Reproduction

Pure Python 3 standard library; no network and no third-party imports.

```
python3 checks.py
```

writes `checks.log` and `checks.json` and prints `SUMMARY: ALL ASSERTIONS PASS`. Sections:

- A: exact Bessel enclosures for `u` at `beta_W=539/1000` and `55615/100000`;
- B: replay of the inherited single-sheet entropy constants;
- C: exact seam link values from inclusion-exclusion and the equal-`k` table for `r=2..6`, `k=1..6`;
- D: connected multi-sheet cube count `N_3`, `N_4`, and the exact inequality `N_4 > 3*5^23`;
- E: 6-choice repair values and exact failures against both budgets;
- F: scope summary.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
