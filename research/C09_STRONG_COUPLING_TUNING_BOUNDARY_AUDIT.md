# Boundary and counterexample audit of the strong-coupling threshold-to-crossover and Wilson tuning comparison

## Summary card

- **Claims.** (1) A tuning-safety theorem: for linear schedules `β_k=c k` the exact set of slopes whose strong-coupling window `[0,β_*]` touches an index `k≥12` is `0<c≤β_*/12`; the actual one-loop asymptotically-free SU(2) slope `c_G log L`, `L≥2`, satisfies `c_G log L > 847/3290 = 0.2574468… > 11/60 = 2.2/12`, so no `k≥12` endpoint lies in any strong-coupling window `≤2.2` (at most `k≤8` can be touched at crossover `2.2`, and at most `k≤2` for boxes `≤0.600203`). The quoted `c≥0.05` example is false at `β_*=0.600203` (`β_*/12=0.0500169166…`, `β_12=0.6≤0.600203`) but `c=0.05` is safe at `β_*=0.55615` (`β_*/12=0.0463458333…`); there `c=0.046` is an explicit counterexample (`β_12=0.552≤0.55615`). (2) An exact interval-coverage erratum: the statement that "no fixed-β strong-coupling positivity reaches the `(H2)_diag` interval `[0,k+2]`" is literally false; `β=1/2∈[0,14]` has `w_cube(1/2)<r_min`, so positivity holds there, and at `k=12` the covered fractions of `[0,14]` are `14.01157%` (origin-Taylor local-zero), `4.28716%` (`0.600203`), `3.97250%` (`0.55615`), `3.97857%` (`0.557`), with failure on the upper `(β_loc,14]` (`>85.98843%`). (3) Full re-certification of the named local criterion ladder and its exact sensitivity boundary `2.144940249229`, with an explicit crossover-revision counterexample at `β_c=2.14` reached by the regular-tree criterion. (4) A finite-star re-centering certificate showing the `1.96162046` local-zero threshold is only an unshifted origin-Taylor radius ceiling, not a positivity no-go at crossover; the regular-tree threshold `2.144940249229` remains the tightest named sufficient local criterion. (5) Exact coupling-normalization check: standard coupling `β_W^{std}=β_N(h)` (matched v4 action coupling `β_N/4`), separation ratios `>1.09×10^8` standard and `>2.75×10^7` conservative. (6) Conditional profile ceiling `[0.55615,0.557]` and its fragile `1.007758617×10^{-6}` witness margin are recorded with their inherited conditional scope.
- **Scope.** Exact finite arithmetic, Sturm/Bessel enclosures and boundary/counterexample search for fixed-coupling strong-coupling method ceilings versus crossover and beta tuning. No actual 4D SU(2) Wilson crossover, tuning, mass-gap, continuum or Clay theorem is claimed; all such targets remain open.
- **Key constants.** `c_AF>847/3290=0.257446809…`; critical slopes `0.0463458333…` (`0.55615`), `0.0500169167…` (`0.600203`), `0.1634683717…` (`β_loc`), `11/60` (`2.2`); `r_min∈[0.024190252493510478,0.024190252493511366]`; `w_cube(2.2)∈[0.040165819655,0.040165819655]`; `w_tree=0.036001918164…`; `w_cube(14)≥2.054804001`; coverage `14.01157%, 4.28716%, 3.97250%, 3.97857%`; failure segment `>85.98843%`; separations standard `≥1.102648×10^8` (crossover), `≥1.130953×10^8` (tree), min `>1.09×10^8`, conservative min `>2.75×10^7`; conditional witness margin `1.007758617×10^{-6}`.
- **Reproduction.** Pure Python 3 standard library, exact `fractions.Fraction`; 80 checks PASS, 0 FAIL, exit 0. All asserted inequalities are exact rational; floats are display only.

## 1. Tuning-safety theorem for actual asymptotically-free slopes

For a linear tuning `β_k=c k`, the strong-coupling window `[0,β_*]` touches `k≥12` iff some `k≥12` satisfies `c k≤β_*`. Since `c>0`, this holds iff `c≤β_*/12`, and then `k=12` itself is touched; equality `c=β_*/12` touches exactly `k=12`; every `c>β_*/12` touches none.

The exact Smith-Wilson identity gives standard coupling `β_W^{std}=β_N(h)` and matched v4 action coupling `β_v4=β_N/4`. Exact-shooting trajectories have one-loop slope `c_G=11/(3π²)` per `log L` block, hence linear slope `c_AF=c_G log L` per depth step. With exact rational bounds `π²<987/100` and `log 2>693/1000`, every block factor `L≥2` obeys
`c_AF > (1100/2961)·(693/1000) = 847/3290 = 0.257446809…`.

Consequences:
- `c_AF > 11/60`, so the worst-case critical slope at crossover `2.2` is smaller by `>1.4043×`; at `β_*=0.600203` it is smaller by `>5.1472×`.
- `12 c_AF > 3.0893 > 2.2≥β_*`: no `k≥12` endpoint lies in any window `≤2.2`.
- `9 c_AF > 2.2` while `8 c_AF≤2.2`: all touched levels are `≤8` at crossover; `3 c_AF>0.7723>0.600203` while `2 c_AF≤0.5149`: all touched levels are `≤2` for thresholds `≤0.600203`.
- At `β_*=0.600203`, `c=0.05` gives `β_12=0.6≤0.600203` and touches exactly `k=12`; it is a genuine counterexample to the advertised `c≥0.05` example. At `β_*=0.55615`, `c=0.05` is safe, while `c=0.046` gives `β_12=0.552≤0.55615` and touches `k=12`. The "`c≥0.05`" example fails at the larger threshold and holds at the smaller one.
- For `c=0.05` at `β_*=2.2`, the touched set is `k=12..44`; at `β_loc` it is `k=12..39`.

**Status:** exact arithmetic theorem for linear schedules; the one-loop slope identity is quoted from exact-shooting theory. No actual-Wilson tuning theorem is claimed.

## 2. Exact `(H2)_diag` interval coverage and literal-wording erratum

The `(H2)_diag` quantifier at level `k≥12` ranges over `0≤β_k≤k+2`. At `k=12` this is `[0,14]`. The point `β=1/2` lies in `[0,14]` and has `w_cube(1/2)≈1.4×10^{-5}<r_min=0.024190252493511`, so the origin-Taylor local zero-free criterion holds at `β=1/2`. Hence the sentence "no fixed-β strong-coupling positivity reaches the `(H2)_diag` interval `[0,k+2]`" is false literally; it is true only for the upper endpoints `β_k=k+2`.

Exact covered fractions of `[0,14]` at `k=12`:
- origin-Taylor local-zero `[0,1.961620460495]`: `≤14.01157%` covered (`>14.01%` by the lower endpoint);
- first-strip `[0,0.600203]`: `4.28716%`;
- conditional box `[0,0.55615]`: `3.97250%`;
- profile-ceiling endpoint `[0,0.557]`: `3.97857%`;
- failure segment `(1.961620460495,14]`: `>85.98843%` of the interval, with `w_cube(14)≥2.054804001`, `w_cube(14)/r_min>84.9435`.

For all `k≥12`, every upper endpoint `β_k=k+2≥14` satisfies `w_cube(k+2)≥w_cube(14)>r_min` by monotonicity of `w_cube`. Corrected wording: fixed-β strong-coupling results fix at most the lower slice `[0,β_*]` (fraction `β_*/(k+2)≤14.01%` at `k=12`), leave all upper endpoints and at least the upper `85.99%` uncovered, and do not supply the multiscale/intermediate-tower inputs required for `(H2)_diag`.

**Status:** exact arithmetic counterexample and non-breaking wording erratum (the obstruction to `(H2)_diag` is unchanged).

## 3. Local criterion ladder, sensitivity boundary, and local-zero scope

Exact Sturm/Bessel re-certification gives the thresholds in standard coupling `β_W` (origin-Taylor local-zero is the unshifted radius ceiling `w_cube=r_min`; tree is regular-tree uniqueness):

| criterion | certified `β` bracket | lower margin `2.2−β_hi` | relative margin |
|---|---:|---:|---:|
| cube-KP `1/(78e)` | `[1.402595540094,1.402595540095]` | `>0.79740446` | `>36.24566%` |
| Shearer `77^77/78^78` | `[1.404348147437,1.404348147438]` | `>0.79565185` | `>36.16599%` |
| clique surrogate `(12/11)^12/121` | `[1.948815232292,1.948815232293]` | `>0.25118477` | `>11.41749%` |
| origin-Taylor local-zero `w_cube=r_min` | `[1.961620460494,1.961620460495]` | `>0.23837954` | `>10.83543%` |
| regular-tree uniqueness `77^77/76^78` | `[2.144940249228,2.144940249229]` | `>0.05505975` | `>2.50272%` |

`P_78(w)=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸` has 8 simple negative real roots; `r_min∈[0.024190252493510478,0.024190252493511366]`; `P_78(1)=532956`. At `β=2.2`, `w_cube∈[0.040165819655,0.040165819655]`, `w_cube/r_min>1.660413`, `w_cube/w_tree>1.115658`, `P_78(-w_cube)<0`, and `P_78(w_cube)>0` (positive coefficients). At `β=14`, `w_cube(14)∈[2.054804001,2.054804001]`, `/r_min>84.9435`.

The statement "all named criteria stop below the crossover `β_c`" holds iff `β_c>2.144940249229`. Explicit crossover-revision counterexample: at `β_c=2.14`, `w_cube(2.14)∈[0.035642538,0.035642538]<w_tree=0.036001918164`, so the regular-tree criterion holds at the revised crossover; the suite does not stop below `2.14`.

Local-zero scope: by the rational Rouché certificate `2P_78(3/100)=11.385989062>P_78(41/1000)=9.085398973` with `|w_cube(2.2)−3/100|<0.011`, the disk `|w−3/100|≤11/1000` is zero-free and the re-centered `log P_78` Taylor series converges at `w_cube(2.2)`. Thus `1.96162046` is an unshifted origin-Taylor radius ceiling, not a positive-axis positivity barrier even at the finite-star level. This does not prove an infinite-volume cluster expansion at `w=0.0402`; that stays open. The regular-tree threshold `2.144940249229` is the tightest surviving named sufficient criterion.

**Status:** finite exact arithmetic; sensitivity and re-centering statements are method-scoped, not actual-Wilson no-gos.

## 4. Coupling normalization, separations, and profile-ceiling note

With exact `e^{20}` enclosures and outward Bessel brackets: `β_N(h)≥e^{20}/2>2.4258259×10^8`, `β_eff:=β_N/4≥e^{20}/8>6.06456×10^7`. Standard `β_N/β_*` lower bounds: KP `>1.729526×10^8`, tree `>1.130953×10^8`, local-zero `>1.236644×10^8`, `0.600203` `>4.041676×10^8`, `0.55615` `>4.361820×10^8`, crossover `2.2` `>1.102648×10^8`; minimum over all thresholds `>1.09×10^8`. Conservative `β_eff/β_*` values are exactly one quarter: minimum `>2.75×10^7` (crossover `>2.756620×10^7`). Gate ratios: `2.2/0.55615>3.9558`, `2.2/0.600203>3.6654`, `2.2/2.14494>1.0257`, `14/2.2>6.3636`. Both separation columns are valid; the standard column is the sharp matched-coupling statement, the effective column is conservative. The lower bound `β_N(h)≥e^{20}/2` is conditional on the quoted Smith exact-shooting theorem.

The `R_n11`-complete `μ=5` formal profile ceiling is inherited as conditional `[0.55615,0.557]` on the named finite-shell census and weighted tail. At `β=0.55615` the witness margin is only `1.007758617×10^{-6}` (`T_0=11608`, gap `≥5.8356204651×10^{-5}`); any omitted `F≥18` shell above `1.00776×10^{-6}` kills that endpoint. The upper endpoint `0.557` infeasibility is only strengthened by additional positive shells. The conditional gap ratios `2.2/0.55615=3.9558` and `2.2/0.557=3.9497` remain valid.

## 5. Final status

- **Proved (finite exact arithmetic):** tuning-safety theorem (`c_AF>847/3290`, dangerous-slope set `(0,β_*/12]`), local criterion brackets/margins, sensitivity boundary `2.144940249229`, finite-star Rouché re-centering arithmetic, `(H2)_diag` coverage fractions, normalization/separation inequalities.
- **Counterexamples / errata:** `c=0.05, k=12` at `β_*=0.600203` (and `c=0.046,k=12` at `β_*=0.55615`); crossover revision to `2.14` reached by the regular-tree criterion; `β=1/2∈[0,14]` against the literal zero-coverage `(H2)_diag` wording.
- **Conditional / quoted:** Smith lower bound `β_N(h)≥e^{20}/2`; profile ceiling `[0.55615,0.557]` and its `R_n11`-complete witness.
- **Open:** infinite-volume positive-axis positivity at `w=0.0402`; weighted seam/mixed-`k` tail and residual `F=18` shells; actual 4D SU(2) Wilson crossover, beta tuning, `E`/`(B°)`, `(H2)_diag`/`BP_loc`, mass gap, continuum and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
