# Integrator card

- **Exact claims / labels:**
  - `PROVED` (exact rational formal Borel algebra, computer-assisted): the corrected cost<=16 connected-odd Borel-Stokes jet at `t=2` is
    `B E(t) = -(10477264/pi) log u - (457158936/pi) u log u - (4768567617/pi) u^2 log u - (42041037681/(2 pi)) u^3 log u + O(u^4 log u)`, with `u = 1 - t/2`. Here `Q_N = pi A_N = (-10477264, -457158936, -4768567617, -42041037681/2)` and the large-beta jet is `G(0+)=342938`, `[z]G=-8234652`.
  - `PROVED` (exact): the missing even-spin-insertion sector through cost 16 contributes `Q_missing = (-2104704, -96880704, -1064856696, -4940162796)`; its leading-log numerator `2104704` reproduces the seed correction cumulatively (`8372560 + 2104704 = 10477264`).
  - `PROVED` (partial cost<=18, exact): adding the unchanged area-18 all-half contribution `Q_area18 = (-23662656, -1171301472, -13909204980, -70148683170)` gives `Q = (-34139920, -1628460408, -18677772597, -182338404021/2)`. Full corrected cost<=18 remains `OPEN` pending the cost-18 even-spin insertion census.
  - `PROVED` (Stokes jump / no leading cancellation): the lateral jump is nonzero with exact expansion `Delta G(beta) = 2 pi i exp(-2 beta) * (1/pi)[Q_0 - (Q_1/2) beta^-1 + (Q_2/2) beta^-2 - (3 Q_3/4) beta^-3 + O(beta^-4)]`. Corrected cost<=16: `C_log = -10477264/pi`, leading magnitude `2 pi |C_log| = 20954528 exp(-2 beta)`, ratio `E_u/(2 C_log) = 57144867/2619316 = 21.816713600039...`. Partial cost<=18: `C_log = -34139920/pi`, leading magnitude `68279840 exp(-2 beta)`, ratio `203557551/8534980 = 23.849798242058...`. An exact Sturm certificate shows the quadratic truncation `2 Q_0 - Q_1 x + Q_2 x^2` has no positive real root and negative discriminant, hence keeps the sign of `Q_0 < 0` for every `beta > 0`.
  - `COUNTEREXAMPLE` / `ERRATUM` (scope): the previously claimed complete cost<=18 jet `Q = (-32035216, -1531579704, -17612915901, -172458078429/2)` is arithmetically reproduced only inside the old boundary-support ansatz; it omits nine even-spin insertion monomials already at cost 10, 14, 16 and therefore is not the complete cost<=18 jet. The old cost<=16 values `(-8372560, -360278232, -3703710921, -32160712089/2)` are likewise superseded.
- **Scope:** finite 4D SU(2) strong-coupling graph/spin-network formal Borel algebra on the local `8^4` lattice, exact rational arithmetic; not a continuum, actual-Wilson, or mass-gap theorem. The cost<=16 connected-odd result inherits the seed report's exhaustive connected-class scope; disconnected odd components of area >= 8 at cost >= 14 and all cost-18 even-spin insertions remain `OPEN`.
- **Constants:** corrected cost<=16 `Q = (-10477264, -457158936, -4768567617, -42041037681/2)`; partial cost<=18 `Q = (-34139920, -1628460408, -18677772597, -182338404021/2)`; missing-sector `Q = (-2104704, -96880704, -1064856696, -4940162796)`; corrected beta-series coefficients `beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=51396613/11415217766400`, partial `beta^18=-8580682517/547930452787200`; `c_* = 3 pi^2/11` certified in `(2.69, 2.70)` so `t=2 < c_*`.
- **Files:** `checks.py` (pure-stdlib exact Fraction certificates, interval/Sturm checks, 22-mutation corruption suite), `checks.log` (95 PASS / 0 FAIL), `certificate.json` (machine-readable constants).
- **One-line public summary:** exact correction of the cost<=16 Borel-Stokes jet with new `u^2 log u` and `u^3 log u` terms, partial cost<=18 values, and a certified nonzero Stokes jump after including the missing even-spin insertion sector.
- **Opening exploited:** the prior campaign's explicit missing even-spin sector counterexample and exhaustive connected-odd through cost-16 census, together with the prior cost<=18 Borel-jet computation and exact series/area-18 data.
- **Ledger item moved:** C17-L2 primary (cost<=16 corrected jet, partial cost<=18, exact Stokes jump and no-cancellation certificate; old complete cost<=18 claim refuted as incomplete); C17-L6 certification/replication.

# Opening -> result -> ledger status change

1. **Opening exploited.** The seed Borel-jet report computed an exact cost<=18 jet from the boundary-support expansion `sum_{S: boundary(S)=B0}` and asserted completeness. A sibling certified-computation seed found explicit connected spin networks with even-spin faces `E` satisfying `boundary(E) != 0`, attached along links of an odd-face support `O` with `boundary(O)=B0`; the smallest has cost 10 and the exhaustive connected-odd census through cost 16 produced nine missing monomial families with total leading-log numerator `2104704`. The old series therefore does not equal the true coarse activity once even-spin insertions are admitted.
2. **Result.** I independently rebuilt the exact Borel-jet engine (Fraction, product rule), reproduced every published old-support number exactly (`Q0`, `Q1`, `Q2`, `G0`, `G1`, beta-series coefficients and the prior published ratios), verified the seed missing-monomial sums from both the light-orbit and heavy-orbit tables, and computed the exact missing-sector jet `Q_missing` through `u^3 log u`. Corrected cost<=16 `Q0 = -10477264 < 0`; corrected partial cost<=18 `Q0 = -34139920 < 0`. The leading Stokes jump is nonzero and its quadratic prefactor has no positive real root by an exact Sturm sequence. Full corrected cost<=18 is `OPEN` because the seed census stopped at cost 16.
3. **Ledger status change.** C17-L2 advances from `OPEN` to: `PROVED` exact corrected cost<=16 jet and partial cost<=18 jet, `PROVED` nonzero Stokes jump and no leading cancellation in the known sector, `COUNTEREXAMPLE`/`ERRATUM` against the old "complete cost<=18" claim, and `OPEN` only for the missing cost-18 even-spin insertions, disconnected odd components of area >= 8 at cost >= 14, and all-order resummation. C17-L6 gains an independent exact replication of the corrected constants and corruption tests.

# 1. Conventions and exact jet computation

Let `z = 1/beta`, `u = 1 - t/2`, and `B E(t) = sum_{N>=0} A_N u^N log u + analytic` near `t=2`, with `Q_N = pi A_N` exact rationals. The seed Borel algebra uses:

- `S_nu(z) = sum b_k z^k`, `b_k = (nu+1/2)_k (1/2-nu)_k / (k! 2^k)`, with exact log jet `Q_N(S_nu) = (-1)^(nu+1) (a)_N (b)_N / (N!)^2`, `a = nu+1/2`, `b = 1/2-nu`.
- `rho_{n/2} = (n+1) S_{n+1}/S_1`; ratios are inverted as formal power series; the all-order product rule `Q_N^{fg} = (1/N!) sum_{n+m=N} (-1)^m 2^m n! [Q_n^f a_m^g + Q_n^g a_m^f]` propagates `Q_0..Q_3`.

The implementation was checked three ways: (i) every single factor `rho_{1/2}, rho_1, rho_{3/2}` and every old term reproduces the closed `Q_0, Q_1` formulas from the seed Borel report; (ii) all-half terms reproduce `Q_0 = -A 2^(A+1)` and `Q_1 = 3 A (3-2A) 2^A`; (iii) reversing the multiplication order leaves `Q_0..Q_3` and raw series unchanged.

Term table (weighted contributions; coefficient of `1/pi`; `Q_N = pi A_N`):

| term | `Q_0` | `Q_1` | `Q_2` | `Q_3` |
|---|---:|---:|---:|---:|
| area 4 | -16 | -120 | -165 | -85/2 |
| area 8 | -512 | -9984 | -43680 | -73680 |
| area 10 | -13440 | -342720 | -2013480 | -4758180 |
| area 12 | -14784 | -465696 | -3434508 | -10425030 |
| area 14 | -637952 | -23923200 | -212318400 | -786774240 |
| area 16 | -7683584 | -334235904 | -3467697504 | -15170516272 |
| mixed A `rho_{1/2}^4 rho_1^6` | -11520 | -777600 | -12042000 | -76902600 |
| mixed B `rho_{1/2}^13 rho_{3/2}` | -10752 | -523008 | -6161184 | -30906000 |
| area 18 all-half | -23662656 | -1171301472 | -13909204980 | -70148683170 |
| **old cost<=16 total** | **-8372560** | **-360278232** | **-3703710921** | **-32160712089/2** |
| **old cost<=18 total** | **-32035216** | **-1531579704** | **-17612915901** | **-172458078429/2** |

The old totals and every old term match the seed Borel-jet report exactly.

# 2. Missing even-spin sector and corrected jets

The seed certified-computation report lists nine missing monomials (sums of exact spin-network amplitudes over all connected odd supports plus even-spin insertions through cost 16). Recomputing the sums from the 105 light-orbit rows plus the one heavy-orbit row reproduces the published nine coefficients and the total `K = 2104704`. For each monomial, `Q_0 = -2 N_odd c prod_f (n_f+1)`, verified term by term against the jet engine.

| missing monomial | coefficient | cost | `Q_0` | `Q_1` | `Q_2` | `Q_3` |
|---|---:|---:|---:|---:|---:|---:|
| `rho_{1/2}^8 rho_1` | 1/8 | 10 | -1536 | -43776 | -286560 | -752400 |
| `rho_{1/2}^10 rho_1^2` | 1/32 | 14 | -5760 | -248256 | -2528712 | -10742004 |
| `rho_{1/2}^12 rho_1` | 9/32 | 14 | -82944 | -3331584 | -31669056 | -125655840 |
| `rho_{1/2}^4 rho_1^5` | 2/81 | 14 | -768 | -44160 | -578160 | -3093400 |
| `rho_{1/2}^10 rho_1^3` | 1/144 | 16 | -3840 | -199296 | -2462256 | -12810680 |
| `rho_{1/2}^12 rho_1^2` | 7/48 | 16 | -129024 | -6300672 | -73368960 | -360158400 |
| `rho_{1/2}^14 rho_1` | 349/256 | 16 | -1876224 | -86440320 | -950089680 | -4403556360 |
| `rho_{1/2}^8 rho_1^4` | 1/108 | 16 | -3072 | -170496 | -2243520 | -12401632 |
| `rho_{1/2}^3 rho_1^5 rho_{3/2}` | 2/81 | 16 | -1536 | -3526272 | -45886080 | -309276000 |
| **missing total** | | | **-2104704** | **-96880704** | **-1064856696** | **-4940162796** |

Corrected jets:

| jet | `Q_0` | `Q_1` | `Q_2` | `Q_3` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|---:|
| corrected cost<=16 | -10477264 | -457158936 | -4768567617 | -42041037681/2 | 342938 | -8234652 |
| corrected partial cost<=18 | -34139920 | -1628460408 | -18677772597 | -182338404021/2 | 1000234 | -25981644 |

Thus, within the connected-odd class through cost 16,
`B E(t) = -(10477264/pi) log u - (457158936/pi) u log u - (4768567617/pi) u^2 log u - (42041037681/(2 pi)) u^3 log u + O(u^4 log u)`.
The partial cost<=18 expression adds the unchanged area-18 all-half term and gives
`Q = (-34139920, -1628460408, -18677772597, -182338404021/2)`.
The old-support cost<=16 and cost<=18 values are not the complete coarse-activity jets; the difference at leading log is exactly `2104704/pi`.

# 3. Exact Stokes jump and Sturm certificate

For `t > 2`, `Disc B(t) = 2 pi i [A_0 + A_1 u + A_2 u^2 + A_3 u^3 + ...]`. The lateral Laplace transform gives

`Delta G(beta) = (1/z) integral_2^infinity exp(-t/z) Disc B(t) dt = 2 pi i exp(-2 beta) sum_{N>=0} (-1)^N N! A_N z^N / 2^N`

hence

`Delta G(beta) = 2 pi i exp(-2 beta) [ A_0 - (A_1/2) beta^-1 + (A_2/2) beta^-2 - (3 A_3/4) beta^-3 + O(beta^-4) ]`.

Corrected cost<=16:
`Delta G(beta) = (2 pi i / pi) exp(-2 beta) [ -10477264 + 228579468 beta^-1 - (4768567617/2) beta^-2 + (126123113043/8) beta^-3 + O(beta^-4) ]`.
Leading magnitude `2 pi |C_log| = 20954528 exp(-2 beta)`; exact ratio `E_u/(2 C_log) = 57144867/2619316 = 21.816713600039...`.

Corrected partial cost<=18:
`Delta G(beta) = (2 pi i / pi) exp(-2 beta) [ -34139920 + 814230204 beta^-1 - (18677772597/2) beta^-2 + (547015212063/8) beta^-3 + O(beta^-4) ]`.
Leading magnitude `68279840 exp(-2 beta)`; exact ratio `E_u/(2 C_log) = 203557551/8534980 = 23.849798242058...`.

For each of old cost<=18, corrected cost<=16, and corrected partial cost<=18, the quadratic truncation `2 Q_0 - Q_1 x + Q_2 x^2` (`x = 1/beta`) has `Q_2 < 0`, negative discriminant (old: `-2168132132522229312`; corrected cost<=16: `-190698041836627008`; partial cost<=18: `-2449377997494651456`), and an exact Sturm sequence counts zero positive real roots. Since its value at `x=0` is `2 Q_0 < 0`, the truncated Stokes prefactor is strictly negative for every `beta > 0`; there is no sign flip or cancellation at this order. This is a finite algebraic statement about the finite jet; all-order cancellation remains `OPEN`.

The certified rational interval for `pi` (Machin alternating series) gives `3.14159 < pi < 3.1416` with width `< 10^-40`, certifying `2.69 < c_* = 3 pi^2/11 < 2.70`, hence `t=2 < c_*`. The interval rejects the corrupted bounds `22/7` (too large) and `333/106` (too small).

# 4. Beta-series cross-check

Exact Fraction expansion of the same monomials reproduces the old coefficients `beta^4=1/128`, `beta^6=-1/768`, `beta^8=1/1536`, `beta^10=509/1105920`, `beta^12=-165277/849346560`, `beta^14=1515833/11890851840`, `beta^16=-3427667/11415217766400`, full old `beta^18=-5694677477/547930452787200` (partial old cost<=16 tail `-2733896513/136982613196800` plus `A_18/2^18` with `A_18=41081/16384`). With the missing sector added, the corrected coefficients are `beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=51396613/11415217766400`, and partial cost<=18 `beta^18=-8580682517/547930452787200`. This independently matches the seed corrected-series table and confirms that the missing sector changes the series starting at `beta^10`, with a sign flip at `beta^16`.

# 5. Certification and corruption tests

`checks.py` contains 95 checks, all PASS (`checks.log`), covering: single-factor and monomial closed forms; old table and totals; seed orbit-table sums (105 light rows + 1 heavy row = nine monomials); missing monomial `K` identities; corrected and partial cost-18 jets; beta-series coefficients; Machin pi rational interval; exact Stokes ratios and leading magnitudes; Sturm root counts and discriminants; and a deterministic corruption suite. The corruption suite must reject 22 mutations: dropping any one of the nine missing monomials, flipping the sign of any missing monomial, doubling the largest missing monomial coefficient, altering the area-16 amplitude by `+1/4096`, altering the area-18 amplitude by `+1/16384`, and mutating a seed orbit-table amplitude. Result: `0 escapes across 22 mutations`.

# 6. Scope, OPEN items, and reproduction

- `PROVED` (exact finite algebra): corrected cost<=16 connected-odd jet, partial cost<=18 jet, missing-sector jet, beta-series coefficients, nonzero Stokes jump and Sturm sign certificate, and the old-support erratum.
- `OPEN`: cost-18 even-spin insertions (the seed census stopped at cost 16), disconnected odd components of area >= 8 at cost >= 14, full corrected cost<=18 jet, all-order resummation/cancellation, legal-torus singularity membership, and every actual 4D SU(2) Wilson/the continuum target.
- Reproduce: `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib; writes `certificate.json`). Seed data read-only: the prior campaign orbit tables `missing_even_orbits.csv` and `heavy_orbit_moments.csv` and published `missing_monomial_sums.json`; credits to the prior campaign certified-computation, exact-series, area-18/20, and Borel-jet reports, and to the earlier exact-series/evaluator lineage.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
