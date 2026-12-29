# Legal-torus action-2 majorant exclusion for binary polyhedral finite subgroups, a continuous trace-sector theorem, and a sharp noncritical SU(2) barrier

## Integrator card

- **Exact claims and labels.**
  1. **`PROVED` (cube-support lemma).** On any 4D periodic torus with every side `L_i >= 3`, and for any connection with plaquette holonomies in `SL(2,C)` (or `SU(2)`), every 3-cube meets the set `N` of noncentral plaquettes (`U_P not in {+I,-I}`) in `0` or at least `2` faces. Consequently every nonempty `N` has `|N| >= 6`; the bound is sharp (a link star of six faces meets 12 cubes in two faces each).
  2. **`PROVED` (finite-subgroup all-configuration exclusion).** For `G` one of the binary polyhedral subgroups `Q8` (order 8), `2T` (24), `2O` (48), `2I` (120) of `SU(2)`, or any subgroup of one of them, on every 4D torus with all sides `>= 3` every `G`-valued connection has Wilson action `A(U) != 2`; hence `2` is not a critical value in these sectors. Exact trace spectra and exact action-2 multiset enumeration in `Z[sqrt2]` and `Z[sqrt5]` show every algebraic action-2 solution has either one central `-I` face and no noncentral faces (forbidden by cube parity) or at most 4 noncentral faces (forbidden by `|N| >= 6`). Max noncentral faces in an exact action-2 trace multiset: `Q8:2`, `2T:4`, `2O:4`, `2I:4`.
  3. **`PROVED` (continuous noncentral trace sector).** On every all-side-`>=3` torus over `SU(2)` or `SL(2,C)`, if every noncentral plaquette satisfies `Re(1/2 tr U_P) <= 1/2`, then the complex Wilson action `A_C != 2`. For real `SU(2)`, all-`+I` gives `A=0`; all-central with a nonzero `-I` cocycle gives `A >= 12`; otherwise `A >= 3`. The floor 3 is attained by a noncritical single-link defect with `w = 1/2`.
  4. **`PROVED` (complex finite-subgroup links).** Every finite subgroup of `SL(2,C)` is conjugate into `SU(2)`, so `SL(2,C)` connections whose links lie in a finite subgroup contained in one of the four binary polyhedral groups are covered by claim 2 under global conjugation.
  5. **`COUNTEREXAMPLE` (scope barrier).** In full `SU(2)`, on every all-side-`>=3` torus including `8^4`, the single-link defect `U_e = g`, all other links `I`, with `Re g = 2/3` has exactly six noncentral plaquettes and action exactly `2`. It is noncritical (exact gradient component `2 sqrt5 != 0`), so it does not put `2` in the critical-value set. It shows the finite-subgroup and `Re w <= 1/2` configuration-action exclusions do not extend to all `SU(2)` configurations.
  6. **`PROVED` (2D `L=2` Q8 testbed).** Exhaustive enumeration of all `8^5 = 32768` gauge-slice configurations over `Q8`: `608` critical configurations with action spectrum `0:40, 2:96, 4:336, 6:96, 8:40`; all `96` action-2 critical configs have one `-I` plaquette. The fast gradient criterion was validated against exact dual-number differentiation on 320 configurations with zero mismatches. The 2D `L=2` branch is non-legal; extruded to `8^4` its action scales by `L^2 = 64` to `128`, not `2`.
  7. **`OPEN`.** General legal-torus critical-value membership `2 in V_crit(L)` in full `SU(2)` with noncentral curvature (including near-identity plaquettes with `Re(1/2 tr) > 1/2`), general non-projective-flat complex `SL(2,C)` saddles, nonlinear `H2` convolution collisions at `t=2`, and all actual 4D continuum `SU(2)` Wilson existence, `(H2)`, `O4c`, or mass-gap claims remain open.
- **Scope.** Finite 4D lattice tori with all sides `>= 3` (hence legal `L >= 8`); exact finite-subgroup configurations and the stated continuous trace sector; one 2D `L=2` exact Q8 testbed. No actual 4D continuum `SU(2)` Wilson existence, mass-gap, `(H2)`, or `O4c` theorem is proved or refuted.
- **Constants.** `|Q8|=8`, `|2T|=24`, `|2O|=48`, `|2I|=120`. Noncentral `w = 1/2 tr` spectra: `Q8: {0}`; `2T: {0, +-1/2}`; `2O: {0, +-1/2, +-1/sqrt2}`; `2I: {0, +-1/2, +-phi/2, +-(phi-1)/2}` with `phi=(1+sqrt5)/2`. Support floors: noncentral `|N| >= 6` (sharp, link star); central nonzero cocycle `|C| >= 6` (`A >= 12`). Exact action-2 solutions: `(c=1,n=0)` or `(c=0,n<=4)`. Single-link defects: `w=2/3 -> A=2` noncritical (`grad_i=2 sqrt5`); `w=1/2 -> A=3` noncritical (`grad_i=3 sqrt3`); `U=-I -> A=12` critical (`grad_i=0`). Q8 2D census: `32768 / 608 / {0:40,2:96,4:336,6:96,8:40} / 96`; lift factor `64`, lift action `128`. Torus incidence checks at `L=3,4,8`: face counts `486/1536/24576`, cube counts `324/1024/16384`, local face-pair checks `4860/15360/245760`, weight-5 local supports checked `625`, solutions `0`; link star weight `6`, 12 incident cubes.
- **One-line public summary.** Exact cube incidence and trace-field enumeration exclude Wilson action 2 for every configuration in the binary polyhedral finite-subgroup sectors and in the continuous noncentral trace sector `Re(1/2 tr U_P) <= 1/2` on legal 4D tori, while an explicit noncritical single-link SU(2) defect shows why this does not extend to all SU(2) configurations and leaves critical-value membership open.
- **Opening exploited.** Earlier work excluded only the projective-flat (all-plaquettes-central) sector over `SU(2)`/`SL(2,C)` and left noncentral plaquette curvature open; finite-subgroup computations existed only on the 2D `L=2` torus; an unfinished finite-subgroup all-configuration script had no report and its gradient predicate was found to be incorrect (corrected here).
- **Ledger item moved.** Legal-torus action-2 membership in allowed sectors: from general open with only projective-flat exclusions to proved exclusion across all finite-subgroup configurations over `Q8, 2T, 2O, 2I` and their subgroups (real and complex finite-group links conjugate into them) and across the continuous sector `Re(1/2 tr U_P) <= 1/2`, with positive configuration-action floor 3 and a sharp noncritical full-`SU(2)` action-2 barrier; general real noncentral-curvature and complex saddle critical membership remains open.

---

## 1. Cube-support lemma

Let `Lambda=(Z/L_0) x ... x (Z/L_3)` with `L_i >= 2`, link variables `U_mu(x) in SL(2,C)`, plaquette holonomies `U_P = U_mu(x) U_nu(x+mu) U_mu(x+nu)^(-1) U_nu(x)^(-1)`, and `w_P = 1/2 tr U_P`, so `A(U) = sum_P (1 - w_P)`.

**Lemma 1 (cube condition).** For any 3-cube, the set `N = {P : U_P not in {+I,-I}}` meets the cube in `0` or at least `2` faces.

Proof. Transporting the six face holonomies to a common cube vertex along paths in the cube skeleton and composing them with boundary orientations gives a closed walk that is null-homotopic in the simply connected cube, hence evaluates to `I` for every link assignment. Conjugation preserves centrality and the inverse of a noncentral element is noncentral. If exactly one face were noncentral, the other five transported factors would be `+-I`, and the product would be `+-h` with `h` conjugate to the noncentral holonomy or its inverse, hence noncentral and unequal to `I`. Contradiction.

**Lemma 2 (support floor).** If every `L_i >= 3` and `N` is nonempty, then `|N| >= 6`. The bound is sharp.

Proof. A face lies in exactly four 3-cubes (two transverse directions times two sides), and for `L_i >= 3` two distinct cubes containing a fixed face `P` intersect exactly in `P`; hence any other face `Q != P` lies in at most one of those four cubes. By Lemma 1 each of the four cubes through `P` needs another face of `N`, and these four companions are distinct, giving `|N| >= 5`. A weight-5 support is `{P}` plus one of the 5 other faces in each of the four cubes through `P`; exhaustive enumeration of all `5^4 = 625` choices on `L=3,4,8` finds no support for which every cube meets the support in `0` or `>= 2` faces. The local incidence pattern is identical for every `L >= 3` (the coordinates `-1,0,1` in the transverse directions stay distinct). A link star (the six faces containing one edge) has weight 6 and every cube meets it in 0 or 2 faces (12 incident cubes have 2 faces), so 6 is attained.

Exact machine checks confirm on `L=3,4,8`: each face lies in exactly 4 distinct cubes; any two distinct faces share at most 1 cube; no weight-5 support among all 625 local candidates satisfies the cube condition; the link star has weight 6; and a single `-I` face has odd parity in all 4 containing cubes.

---

## 2. Exact finite-subgroup spectra and action-2 classification

Exact unit-quaternion constructions over `Z[sqrt2]` and `Z[sqrt5]` (scale 4) verify orders, norms, closure under multiplication and conjugation, and exact `w = 1/2 tr` spectra:

| group | order | exact `w` spectrum (noncentral in bold; multiplicities) |
|---|---:|---|
| `Q8` | 8 | `-1:1`, **`0:6`**, `1:1` |
| `2T` | 24 | `-1:1`, **`-1/2:8`**, **`0:6`**, **`1/2:8`**, `1:1` |
| `2O` | 48 | `-1:1`, **`-1/sqrt2:6`**, **`-1/2:8`**, **`0:18`**, **`1/2:8`**, **`1/sqrt2:6`**, `1:1` |
| `2I` | 120 | `-1:1`, **`-phi/2:12`**, **`-1/2:20`**, **`0:30`**, **`1/2:20`**, **`phi/2:12`**, **`-(phi-1)/2:12`**, **`(phi-1)/2:12`**, `1:1` |

Write `c` for the number of `-I` faces and `n = |N|`. Then `A = 2c + sum_N (1-w_P)`. Exact multiset enumeration of all positive contributions summing to 2 gives:

| group | exact action-2 solutions `(c,n)` and contribution multisets | max `n` for `c=0` |
|---|---|---:|
| `Q8` | `(1,0)`; `(0,2): 1+1` | 2 |
| `2T` | `(1,0)`; `(0,4): 4x(1/2)`; `(0,3): 2x(1/2)+1`; `(0,2): (1/2)+(3/2)`; `(0,2): 1+1` | 4 |
| `2O` | `(1,0)`; `(0,2): (1-1/sqrt2)+(1+1/sqrt2)`; `(0,4): 4x(1/2)`; `(0,3): 2x(1/2)+1`; `(0,2): (1/2)+(3/2)`; `(0,2): 1+1` | 4 |
| `2I` | `(1,0)`; `(0,4): 4x(1/2)`; `(0,3): 2x(1/2)+1`; `(0,3): (1-phi/2)+(1/2)+((1+phi)/2)`; `(0,2): (1-phi/2)+((2+phi)/2)`; `(0,2): (1/2)+(3/2)`; `(0,2): ((1+phi)/2)+((3-phi)/2)`; `(0,2): 1+1` | 4 |

Every solution has either `c=1,n=0` (a single `-I` face, excluded by cube parity: each of its 4 cubes has odd `-I` count) or `c=0,n <= 4` (excluded by `|N| >= 6`). Hence no configuration over `Q8, 2T, 2O, 2I` or their subgroups on an all-side-`>=3` torus has action 2; in particular none is a critical point of action 2.

---

## 3. Continuous trace sector and sharp boundary

**Theorem.** Let every `L_i >= 3` and let `U` be an `SL(2,C)` or `SU(2)` connection with `Re(1/2 tr U_P) <= 1/2` for every noncentral plaquette. Then `A_C != 2`. For real `SU(2)`: all-`+I` gives `A=0`; all-central with a nonzero `-I` cocycle gives `A >= 12`; otherwise `A >= 3`.

Proof. If `N` is empty, all plaquettes are `+-I`; the `-I` faces form a Z2 2-cocycle, so their weight is `0` or `>= 6` (Lemma 2), giving `A_C = 0` or `>= 12`. If `N` is nonempty, `|N| >= 6`; each noncentral plaquette has real contribution `1 - Re w_P >= 1/2`, and each `-I` face contributes 2. Thus `Re A_C >= 6 * (1/2) = 3`, so `A_C != 2`.

The condition and floor are sharp for configurations. Put `U_e = g` on one link and `I` on all other links. Exactly six plaquettes contain `e`: three have holonomy `g`, three `g^(-1)`, so `A = 6(1-Re g)`.
- `Re g = 1/2`: `g = exp(i pi/3)` has `A = 3` exactly; the exact gradient component along generator `i` is `6 Im g = 3 sqrt3 != 0`, so it is noncritical.
- `Re g = 2/3`: `A = 6(1-2/3) = 2` exactly on every all-side-`>=3` torus including legal `8^4`; the exact gradient component is `6 Im g = 2 sqrt5 != 0`, so it is noncritical. Therefore the statement "no SU(2) configuration on a legal torus has action 2" is false; the finite-subgroup and `Re w <= 1/2` exclusions do not extend to all `SU(2)` configurations. Since the defect is noncritical, this says nothing about whether `2` is a critical value.
- `U_e = -I`: six `-I` plaquettes (link star), `A = 12` exactly, gradient 0, recovering the critical central action-12 configuration.

---

## 4. Complex finite-subgroup links

Every finite subgroup of `SL(2,C)` preserves a positive-definite Hermitian form (average `sum h* h` over the group), hence is conjugate into `SU(2)`. Global conjugation preserves traces and the action, so an `SL(2,C)` connection whose links lie in a finite subgroup contained in (a conjugate of) `Q8`, `2T`, `2O`, or `2I` is covered by the finite-subgroup exclusion. General complex `SL(2,C)` saddles and non-polyhedral finite groups remain outside this result.

---

## 5. 2D `L=2` Q8 census and scope guards

All `32768` gauge-slice configurations over `Q8` were enumerated exactly. The fast critical criterion was validated against exact dual-number differentiation on 300 deterministic pseudo-random plus 20 action-2 critical configurations with zero mismatches. Results: `608` critical configurations; action spectrum `A=0:40, 2:96, 4:336, 6:96, 8:40`; `96` action-2 critical configurations, all with one `-I` plaquette. This independently reproduces earlier 2D `Q8` counts. Extruded to `8^4` with identity transverse links, action scales by `L^2 = 64` to `128 != 2`; the 2D `L=2` branch is non-legal.

An earlier unfinished 2D census script used a gradient predicate with mismatched ordering; a faithful port gives only `128` critical `Q8` configurations and zero action-2 critical configurations, contradicting exact dual differentiation. The corrected criterion here gives `608/96` and matches the earlier report. The abandoned script must not be cited.

Scope guards:
1. Finite subgroups are proper subsets of `SU(2)`; absence in these sectors does not prove absence in general `SU(2)`.
2. A noncritical full-`SU(2)` configuration with action 2 exists on legal tori; claims about "no configuration of action 2" are false in full `SU(2)` and must be restricted to the stated sectors. It is not a critical point and does not decide critical-value membership.
3. The 2D `L=2` finite-subgroup testbed is non-legal and does not lift to action 2 on `8^4`.
4. Complex finite-subgroup links conjugate into `SU(2)`; general complexified saddles are not covered.
5. No result here proves or refutes actual 4D continuum `SU(2)` Wilson existence, mass gap, `(H2)`, `O4c`, or any Borel-resummation cancellation at `t=2`.

---

## 6. Reproducibility

- `checks.py` (pure Python 3 standard library, exact integer ring arithmetic in `Z[sqrt2]`, `Z[sqrt3]`, `Z[sqrt5]`, deterministic) produces `checks.log` with **85 PASS / 0 FAIL** (`SUMMARY PASS=85 FAIL=0`), runtime about 2.6 to 5.4 seconds.
- Coverage: 4 finite groups and spectra (29 checks); 4 exact action-2 multiset enumerations (16); 3 torus incidence sets and local weight-5 certificates (24); 3 single-link defect cases (9); clean-room Q8 2D census with dual-number validation (7).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
