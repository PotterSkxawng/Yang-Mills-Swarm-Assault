# earlier report - Counterexample to the boundary-support coarse-activity series and exact corrected Borel jet

**Lead:** earlier report (Campaign C17 Exploitation Lead - Theory, L1). **Date:** 2026-12-23/24.

## Integrator card

- **Ledger item moved:** C17-L2 (cost ≤ 18 Borel-Stokes jet/log terms; exact cancellation or Stokes jump), with an erratum/obstruction on C17-L1 (exact β^18 coefficient) and C17-L6 (inherited constants).
- **Opening exploited:** the certified-computation counterexample (earlier report) showing that the `∂S = B0` boundary-support expansion of the one-step `b=2` coarse activity `E_c1` omits connected spin networks with odd-spin skeleton `O`, `∂O = B0`, and even-spin faces `E` with `∂E ≠ 0` (minimal cost 10). The claimed "complete cost ≤ 18 Borel jet" (earlier report), full β^18 (earlier report/489), and all inherited β^10…β^18 constants (earlier report/142/147) use that incomplete expansion.
- **Result:** (i) explicit independent statement and audit of the minimal cost-10 counterexample (`(1/8) ρ_{1/2}^8 ρ_1`, amplitude `1/128` × 16 placements); (ii) `COUNTEREXAMPLE` to every claimed old β^10…β^18 coefficient and old cost ≤ 18 Borel jet; (iii) exact corrected connected-odd series through β^16 and corrected partial β^18; (iv) exact corrected cost ≤ 16 Borel jet `(Q0,Q1,Q2,G0,G1)` and corrected known cost ≤ 18 part, with corrected Stokes ratio; (v) exact residual obstruction: the missing cost-18 even-insertion sector is the only remaining input for the full corrected cost ≤ 18 jet/β^18.
- **Labels:** `PROVED` (exact finite spin-network/formal-series/large-β algebra; exact computer-assisted orbit table inherited and audited); `COUNTEREXAMPLE` (old boundary-support exact-series/jet values); `OPEN` (full corrected cost ≤ 18 jet/β^18 beyond the known part; all-area cancellation; actual 4D SU(2) Wilson H2/O4c/Wall-II/existence/mass gap).
- **Scope:** formal strong-coupling graph/spin-network series and formal Borel asymptotics for the finite-volume `8^4` one-step coarse plaquette activity. No continuum, all-order, or actual 4D SU(2) Wilson theorem is claimed; no toy-to-Wilson transfer.
- **Key constants:** corrected β^10 `1153/2211840`; β^12 `-185797/849346560`; β^14 `1692667/11890851840`; β^16 `51396613/11415217766400`; corrected partial β^18 `-3455397773/136982613196800`; corrected known β^18 `-8580682517/547930452787200`; corrected cost ≤ 16 `Q0=-10477264, Q1=-457158936, Q2=-4768567617, G0=342938, G1=-8234652`; missing correction `ΔQ0=-2104704, ΔQ1=-96880704, ΔQ2=-1064856696`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `correction_jet.py` → `correction_jet.log`.
- **One-line public summary:** Connected even-spin insertions omitted from the boundary-support strong-coupling expansion are explicit at cost 10, refuting the old β^10…β^18 coefficients and Borel jet; exact corrected coefficients and the corrected t=2 Borel jet through cost 16 are given, with the remaining cost-18 obstruction isolated.
- **Opening exploited → result → ledger change:** earlier report missing-even-sector counterexample → explicit counterexample plus exact corrected cost ≤ 16 Borel jet and corrected known β^18, with exact cost-18 residual → C17-L2 old cost ≤ 18 jet refuted and corrected cost ≤ 16 jet accepted; C17-L1 remains OPEN with corrected known partial; C17-L6 erratum recorded.

---

## 1. Exact expansion and the omission

Let `ρ_{n/2}(β) = (n+1) I_{n+1}(β)/I_1(β)` (`n = 2j ≥ 1`), so a monomial `∏ ρ_{n_f/2}` has activity cost `Σ n_f`. The true connected strong-coupling expansion of the one-step `b=2` coarse plaquette activity is a sum over connected admissible SU(2) spin networks: a spin `n_f` is assigned to each occupied fine plaquette, the external `2×2` loop `B0` carries spin 1, and at every link the multiset of incident labels must satisfy SU(2) fusion (even sum and max ≤ sum of the others).

Split the occupied faces into
`O = { f : n_f odd }`, `E = { f : n_f even }`.
Reducing the link fusion conditions mod 2 at every link shows the necessary boundary condition is
\[
\partial O = B_0 \quad (\text{mod }2),
\]
with **no** constraint on `∂E`: even-spin faces may attach to any link where fusion is satisfied. The boundary-support expansion used in earlier report/138/142/147/456/489 instead restricted to
`∂(O ∪ E) = B0`, i.e. `∂E = 0`, omitting every connected spin network with `∂E ≠ 0`.

**Proposition 1.1 (`COUNTEREXAMPLE`, exact).** *The boundary-support expansion misses connected admissible spin networks of the true `E_c1` from activity cost 10 onward.*

**Minimal configuration.** Take a `2×2` coarse block, remove one fine face `Q`, replace it by the five-plaquette cap of the adjacent 3-cube, and call this eight-face odd support `O` (`∂O = B0`, `|O| = 8`). Assign `n=1` (spin 1/2) to all eight faces of `O` and `n=2` (spin 1) to `Q`. Every link of `Q` is incident either to two `O` faces plus `Q` (`{1,1,2}`) or to the external boundary label `1`, one `O` face and `Q` (`{1,1,2}`); all links are fusible. The configuration is connected to the boundary, has total cost `8·1 + 2 = 10`, and does not satisfy `∂(O∪{Q}) = B0`.

For each of the 16 choices (four faces of the block × four transverse directions) the exact spin-network integral is
\[
\int \chi_{1/2}(V_P)\prod_{f\in O}\chi_{1/2}(U_f)\,\chi_1(U_Q)\,dU = \frac{1}{128},
\]
verified by two independent exact evaluators (SU(2) pairing/J-constraint and S³ quaternion rational moments; earlier report `myspin.py`, `moments.py`). Summing the 16 placements gives
\[
\frac{1}{8}\,\rho_{1/2}^{8}\rho_{1}, \qquad [\beta^{10}] = \frac{1}{16384},
\]
whereas the old boundary-support formula predicts zero for this monomial. Hence the old β^10 coefficient `509/1105920` is false; the corrected coefficient is
`509/1105920 + 1/16384 = 1153/2211840`.

The aggregate table of the nine missing connected-odd monomials through cost 16 (106 symmetry orbits, 4,408 configurations; 105 rows in `missing_even_orbits.csv` plus the heavy moments row in `heavy_orbit_moments.csv`) was independently re-aggregated from the certified orbit tables; exact sums:

| monomial `∏ρ_{n/2}` | cost | amplitude sum |
|---|---:|---:|
| `ρ_{1/2}^8 ρ_1` | 10 | `1/8` |
| `ρ_{1/2}^{10} ρ_1^2` | 14 | `1/32` |
| `ρ_{1/2}^{12} ρ_1` | 14 | `9/32` |
| `ρ_{1/2}^4 ρ_1^5` | 14 | `2/81` |
| `ρ_{1/2}^{10} ρ_1^3` | 16 | `1/144` |
| `ρ_{1/2}^{12} ρ_1^2` | 16 | `7/48` |
| `ρ_{1/2}^{14} ρ_1` | 16 | `349/256` |
| `ρ_{1/2}^8 ρ_1^4` | 16 | `1/108` |
| `ρ_{1/2}^3 ρ_1^5 ρ_{3/2}` | 16 | `2/81` |

## 2. Corrected exact series and erratum

Exact Bessel-ratio expansion (`correction_jet.py`) reproduces all old β^4…β^18 coefficients and adds the missing monomials:

| power | old boundary-support | missing correction | corrected connected-odd |
|---:|---:|---:|---:|
| 4 | `1/128` | 0 | `1/128` |
| 6 | `-1/768` | 0 | `-1/768` |
| 8 | `1/1536` | 0 | `1/1536` |
| 10 | `509/1105920` | `1/16384` | `1153/2211840` |
| 12 | `-165277/849346560` | `-19/786432` | `-185797/849346560` |
| 14 | `1515833/11890851840` | `12631/849346560` | `1692667/11890851840` |
| 16 | `-3427667/11415217766400` | `65267/13589544960` | `51396613/11415217766400` |
| 18* | `-2733896513/136982613196800` | `-12025021/2283043553280` | `-3455397773/136982613196800` |

`*` cost ≤ 16 monomials only. Adding the area-18 all-fundamental leading term `41081/2^32` to the old row gives the claimed old full coefficient `-5694677477/547930452787200`; adding the same term to the corrected row gives the corrected **known** β^18
\[
-8580682517/547930452787200,
\]
which is already different from the old full value by `-12025021/2283043553280`. Because the cost-10 counterexample alone contributes a nonzero subleading term to β^18 (and the other eight missing monomials also contribute), the old full β^18 claim of earlier report/489 is **refuted**. The true full β^18 still requires the cost-18 even-insertion sector (§5), so C17-L1 remains `OPEN` with the corrected known part above.

**Immediate Borel leading-log corollary.** Every missing monomial has positive coefficient and at least one odd-spin face, so its `t=2` leading-log numerator is strictly negative. Through cost 10 the old cumulative `Q0=-13968` becomes `Q0=-15504`; through connected-odd cost 16 it becomes `Q0=-10477264` (old `-8372560`), so termwise leading-log non-cancellation survives strictly through cost 16, but all old numerical jet claims are wrong.

## 3. Exact corrected Borel jet at `t=2`

Conventions: `z=1/β`, `u=1-t/2`, `B f(t)=Σ_N A_N u^N log u + analytic`, `Q_N=π A_N`; `S_ν(z)=Σ b_k^{(ν)}z^k`, `b_k^{(ν)}=(ν+1/2)_k(1/2-ν)_k/(k!2^k)`, `ρ_{n/2}=(n+1)S_{n+1}/S_1` in the rescaled jet algebra of earlier report. The product rule is `Q_N^{fg}=N!^{-1}Σ_{n+m=N}(-1)^m 2^m n![Q_n^f a_m^g+Q_n^g a_m^f]`. Our implementation independently reproduces every earlier report old value (`Q0,Q1,Q2,G0,G1` through cost 16 and 18) before adding corrections.

Per-monomial missing corrections to the jet (`n` labels; entries include the amplitude coefficient):

| monomial | `Q0` | `Q1` | `Q2` | `G0` | `G1` |
|---|---:|---:|---:|---:|---:|
| `(1^8,2)` | -1536 | -43776 | -286560 | 96 | -1536 |
| `(1^{10},2^2)` | -5760 | -248256 | -2528712 | 288 | -6624 |
| `(1^{12},2)` | -82944 | -3331584 | -31669056 | 3456 | -76032 |
| `(1^4,2^5)` | -768 | -44160 | -578160 | 96 | -2496 |
| `(1^{10},2^3)` | -3840 | -199296 | -2462256 | 192 | -5184 |
| `(1^{12},2^2)` | -129024 | -6300672 | -73368960 | 5376 | -139776 |
| `(1^{14},2)` | -1876224 | -86440320 | -950089680 | 67008 | -1675200 |
| `(1^8,2^4)` | -3072 | -170496 | -2243520 | 192 | -5376 |
| `(1^3,2^5,3)` | -1536 | -102144 | -1629792 | 192 | -6144 |
| **total Δ** | **-2104704** | **-96880704** | **-1064856696** | **76896** | **-1918368** |

Exact corrected jet values:

| jet | old boundary-support | corrected connected-odd / known |
|---|---|---|
| cost ≤ 16 `Q0` | -8372560 | -10477264 |
| cost ≤ 16 `Q1` | -360278232 | -457158936 |
| cost ≤ 16 `Q2` | -3703710921 | -4768567617 |
| cost ≤ 16 `(G0,G1)` | (266042, -6316284) | (342938, -8234652) |
| cost ≤ 18 `Q0` | -32035216 | -34139920 (known part) |
| cost ≤ 18 `Q1` | -1531579704 | -1628460408 (known part) |
| cost ≤ 18 `Q2` | -17612915901 | -18677772597 (known part) |
| cost ≤ 18 `(G0,G1)` | (923338, -24063276) | (1000234, -25981644) (known part) |

Thus the earlier report "complete cost ≤ 18 Borel-Stokes jet" is **refuted**; the corrected connected-odd cost ≤ 16 jet is exact (subject to the inherited residual disconnected-odd caveat of earlier report), and the corrected cost ≤ 18 jet is exact only after adding the still-open cost-18 even-insertion sector.

**Corrected Stokes jump.** With `C_log=Q0/π`, `E_u=Q1/π`,
\[
\Delta E_{c1}(\beta)=2\pi i\,e^{-2\beta}C_{\log}\Bigl[1-\frac{E_u}{2C_{\log}}\beta^{-1}+O(\beta^{-2})\Bigr].
\]
Through corrected cost ≤ 16: `C_log=-10477264/π`, `E_u=-457158936/π`, leading magnitude `2π|C_log|=20,954,528`, and `E_u/(2C_log)=57144867/2619316=21.816713600…` (old cost ≤ 16 was `45034779/2093140=21.5154…`). Known cost ≤ 18 part: `C_log=-34139920/π`, `E_u=-1628460408/π`, leading magnitude `68,279,840`, ratio `203557551/8534980=23.84979824…` (old was `191447463/8008804=23.904625834…`). These are exact finite formal asymptotics; no claim is made that the full all-order Borel sum is non-cancelling or sectorially bounded.

## 4. Checks, files, credits

- `the working archive report/correction_jet.py` → `correction_jet.log` (pure stdlib `Fraction`): aggregates the two orbit CSV tables (106 rows) to the nine monomial sums, recomputes all old and corrected β coefficients through β^18, recomputes old jet values and all corrected `Q0,Q1,Q2,G0,G1`, asserts every stated fraction; all assertions pass.
- The minimal cost-10 counterexample and the missing-monomial orbit amplitudes/table are inherited read-only from earlier report (`REPORT.md`, `tables/missing_even_orbits.csv`, `src/myspin.py`, `src/moments.py`); exact Borel-jet conventions and old comparator values are from earlier report `borel_jet18.py`; old β^18/A18 values from earlier report/489. No shared files or `the public repository` edited; work confined to `the working archive report/`.
- Scope caveat: the connected-odd census through cost 16 leaves disconnected odd components of area ≥ 8 unclassified (earlier report); the minimal closed odd cube bridge was checked there and contributes none. This caveat does not affect the explicit cost-10 counterexample or its refutation of the old coefficients/jets.

## 5. Exact residual obstruction and next target

Any spin configuration of total cost 18 not already in the corrected cost ≤ 16 monomials or the area-18 all-fundamental term must contain at least one even-spin face `E` with `∂E ≠ 0` and an odd skeleton of cost ≤ 16. The complete full β^18 and full corrected cost ≤ 18 jet therefore require enumerating this cost-18 even-insertion sector (including possibly disconnected odd skeletons bridged by even faces). Until then:
- old earlier report/489 β^18 is `COUNTEREXAMPLE` (false);
- corrected known β^18 `-8580682517/547930452787200` is a strict partial value (`PROVED`), full corrected β^18 is `OPEN`;
- old earlier report cost ≤ 18 jet is `COUNTEREXAMPLE` (false); corrected cost ≤ 16 jet is `PROVED`; corrected full cost ≤ 18 jet is `OPEN` with known part above;
- Borel leading-log non-cancellation through connected-odd cost 16 is `PROVED` (strictly negative); cost 18 and all-order cancellation remain `OPEN`; legal-torus `2∈V_crit` and actual 4D SU(2) Wilson H2/O4c/Wall-II/existence/mass gap remain unchanged and `OPEN`.

**Final labels.** `PROVED`: exact minimal cost-10 counterexample existence/fusion/amplitude audit, corrected β^4…β^16 coefficients, corrected partial β^18, corrected cost ≤ 16 Borel jet `(Q0,Q1,Q2,G0,G1)`, corrected known cost ≤ 18 partial, and corrected Stokes ratio arithmetic. `COUNTEREXAMPLE`: old boundary-support β^10…β^18 coefficients and old cost ≤ 18 Borel jet. `OPEN`: cost-18 even-insertion enumeration and full corrected cost ≤ 18 jet/β^18, all-area cancellation, actual 4D SU(2) Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
