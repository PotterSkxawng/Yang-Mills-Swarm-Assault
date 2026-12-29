# Independent Adversarial Audit of the Corrected Cost<=18 Borel Jet, Truncated Stokes Prefactors, and Inventory Counts

**Scope and labels.** All verified statements are exact finite rational algebra for the one-step `b=2` coarse-plaquette activity on the finite `8^4` torus (4D SU(2) strong-coupling graph/spin-network expansion) and exact rational real-root certificates. They are not an actual 4D SU(2) Wilson theorem. Actual-Wilson `E`, mass gap, `H2`, `H1`, `BP_loc`, `O4c`, `Wall-II`, all-order resummation and higher orders `N>24` remain `OPEN`.

## Integrator card

- **Claims / labels:**
  1. `PROVED` (independent exact rational recomputation; pure Python standard library, 176 PASS / 0 FAIL): over the published 23-monomial corrected connected-odd cost<=18 ledger, all 25 coefficients `Q_0..Q_24` match the published table exactly (`Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`, `Q_15=9,970,039,537,496,693,347,219/9,673,340,092,416,000>0`, all nonzero, `Q_0..Q_14<0`, `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=24`); `G_0..G_4 = 1,124,746, -29,498,956, 373,647,766, -6,073,404,795/2, 35,499,447,977/2`; group shifts old `(923,338,-24,063,276)`, missing `(76,896,-1,918,368)`, new `(124,512,-3,517,312)`; `K=-Q_0=38,000,400`; Stokes ratio `228,893,999/9,500,100`; leading magnitude `76,000,800`; `beta^18=-7,963,164,917/547,930,452,787,200`; `beta^20=259,582,951,951/65,751,654,334,464,000` ledger-only/provisional; quadratic discriminant `-3,102,129,929,005,353,536<0`; tail bound `sum_{N=1}^{18}|s_N/s_0|/50^N=0.612100859...<1`.
  2. `PROVED` (exact Sturm classification, `N=1..24`): every truncated prefactor `P_N(x)=sum_{r<=N} s_r x^r`, `s_r=(-1)^r r! Q_r/2^r`, is squarefree with `P_N(0)=-38,000,400<0`. For even `N=2..24` and odd `N=15,17,19,21,23`, `P_N` has zero positive real roots, hence `P_N(x)<0` for all `x>0` (all `beta>0`). For `N in {1,3,5,7,9,11,13}`, `P_N` has exactly one simple positive root `x_N in (0,1)`, with published exact rational brackets of width `7.5232e-37<2^-100` independently verified (`P_N(lo)<0<P_N(hi)`, interval Sturm count 1, strictly ordered brackets). Exact `N=1` root: `x_1=9,500,100/228,893,999`, `beta_1=228,893,999/9,500,100=Q_1/(2Q_0)`.
  3. `PROVED` (non-circular normalization): the log-coefficient formula `Q_N(S_nu)=(-1)^(nu+1)(nu+1/2)_N(1/2-nu)_N/(N!)^2` is verified from the hypergeometric ODE recurrence plus exact half-integer Gamma reflection, independent of the product-rule recursion.
  4. `ERRATUM` (prose only; all roots/signs survive): the summary equation `Delta G(beta)=2 pi i e^{-2 beta} sum_r s_r beta^{-r}` is a factor `pi` too large; the correct convention is `Delta G(beta)=2 pi i e^{-2 beta}(1/pi) sum_r s_r beta^{-r}=2 i e^{-2 beta} sum_r s_r beta^{-r}`. Multiplying by the positive scalar `1/pi` changes no zero, sign, Sturm count or bracket.
  5. `ERRATUM` (count only, amplitude-invariant): the canonical complete cost-18 missing-even-spin inventory is `399 orbits / 20,768 supports` (two additional zero-amplitude tricube-bubble orbits, sizes 64 and 32, 96 supports; the `(1^16,2^1)` support count is 17,664, not 17,568), superseding `397 / 20,672`. All five monomial sums, the full jet, `beta^18` and `K` are unchanged because both added orbits have exact amplitude 0.
  6. `ERRATUM` (minor typo): one superseded-constants list prints the corrected-partial `Q2` as `-18,677,725,797`; the recomputed value is `-18,677,772,597` (difference 46,800), consistently printed elsewhere. Full-jet constants are unaffected.
  7. `ERRATUM` (live public stale constants): at audit time, 22 public files still carried old-support `beta^18=-5,694,677,477/547,930,452,787,200` and cumulative `32,035,216` without restricted labels; canonical full corrected values are `beta^18=-7,963,164,917/547,930,452,787,200` and `K=38,000,400`. Consumers must use the full values; historical old-support arithmetic must be labelled restricted.
- **Scope:** finite `8^4` lattice spin-network formal Borel algebra and exact rational polynomial root classification; 23 monomial amplitudes inherited as published seed inputs.
- **Constants:** as above; canonical inventory 399 orbits / 20,768 supports; bracket width `7.5232e-37`; tail bound `0.612100859`.
- **One-line summary:** An independent exact-arithmetic audit confirms the full corrected cost<=18 Borel jet through `u^24 log u` and its exact Sturm root classification `N=1..24`, while correcting a factor-pi prose slip in the Stokes jump, updating the cost-18 inventory to 399 orbits/20,768 supports, and flagging stale old-support constants in public files.

## 1. Audit method

A fresh pure-Python standard-library implementation recomputes from definitions: the hypergeometric series `S_nu`, the quotient/product log-coefficient recursion, the 23-monomial ledger, `Q_0..Q_24`, `G_0..G_4`, group shifts, `K`, the Stokes coefficients `s_r`, quadratic discriminant, an independent Bessel-ratio beta-series through order 24, exact `Fraction` Sturm chains and published root brackets. A read-only deterministic source sweep checks stale constants, canonical-vs-stale orbit counts, the repaired new-sector `G1=-3,517,312`, Stokes-jump conventions and scope statements.

## 2. Verification results

- Jet/group: 176 PASS / 0 FAIL, exit 0; public log summary `SUMMARY PASS=176 FAIL=0`.
- Sturm: all `P_N` squarefree, root counts exactly `1` for odd `N=1,3,5,7,9,11,13` and `0` otherwise through `N=24`; `P_N(1)>0` precisely for those seven odd orders; all brackets verified and strictly ordered (`beta_N` decreasing from `24.093851538405` to `4.079620478785`).
- Normalization: half-integer reflection holds for `nu=1..7`; ODE recurrence holds for `nu=1..6, N<=23`; `Q_0(S_1)=+1`, `Q_0(S_2)=-1`, `Q_0(rho_{1/2})=-4`; typo sign `(-1)^nu` gives `+4` and is rejected.
- Corruption controls: dropping a cost-18 monomial changes `Q_0` to `-34,621,200` and is rejected; flipped `Q_15` rejected by sign law; collapsed root bracket, `-P_24`, unscaled `s_1`, typo partial `Q_2` all rejected.
- Source checks: canonical count arithmetic `399*` supports `448+240+112+2304+17664=20,768` vs stale `20,672` (`+96 = 64+32`); repaired `G1=-3,517,312` present and build log ends `71 PASS / 0 FAIL`; no toy-to-Wilson leak found in audited seed claims (all keep actual-Wilson targets `OPEN`).

## 3. Survival ruling

Every load-bearing coefficient, sign, Sturm root count, isolation bracket and bound survives independent exact recomputation with no numerical change. The corrections are prose-only (factor `pi`), count-only (two zero-amplitude orbits), a superseded-list typo, a provisional label for `beta^20`, and a public stale-constant propagation warning. Actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
