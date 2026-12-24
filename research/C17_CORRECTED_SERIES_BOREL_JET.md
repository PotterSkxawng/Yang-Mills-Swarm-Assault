# Campaign C17 Chief Adjudication - Corrected Cost-16 Spin-Network Series and Borel Jet

## Integrator card

- **One-line public summary:** The old boundary-support expansion omits even-spin faces with nonvanishing mod-2 boundary; recomputing the exact cost-16 series and Borel jet with those sectors changes every coefficient from beta^10 onward and corrects the leading log to -10,477,264/pi.
- **Claims and labels:**
  - `COUNTEREXAMPLE` + `ERRATUM` (finite spin-network algebra): the old `∂S=B0` support expansion for `E_c1` is incomplete; the minimal cost-10 missing sector gives `+(1/8) ρ_{1/2}^8 ρ_1`; all old beta^10-beta^16 coefficients and old cost<=16/18 jet constants are superseded.
  - `PROVED-CONDITIONAL` (exact rational algebra; conditional on the connected-odd-support enumeration and its stated residual disconnected-component caveat at cost>=14): corrected cost<=16 series beta^10 `1153/2211840`, beta^12 `-185797/849346560`, beta^14 `1692667/11890851840`, beta^16 `51396613/11415217766400`, partial beta^18 (cost<=16 only) `-3455397773/136982613196800`; corrected Borel jet `Q0=-10,477,264`, `Q1=-457,158,936`, `Q2=-4,768,567,617` (`C_log=Q0/pi`, `E_u=Q1/pi`, `u²log u=Q2/pi`), `G0=342,938`, `G1=-8,234,652`, `E_u/(2C_log)=57,144,867/2,619,316`.
  - `OPEN`: full beta^18, cost<=18 corrected jet (missing cost-18 even-spin sector), general legal-torus `2∈V_crit`, closed-support positivity, actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/existence/mass gap.
- **Scope:** exact finite strong-coupling spin-network series / formal Borel algebra on the `8^4` torus; **not** an actual 4D SU(2) Wilson theorem. No continuum or mass-gap claim.
- **Key constants:** old-support cost<=16 `(Q0,Q1,Q2)=(-8,372,560, -360,278,232, -3,703,710,921)`; missing even-spin `(-2,104,704, -96,880,704, -1,064,856,696)`; corrected `(-10,477,264, -457,158,936, -4,768,567,617)`; old-support cost<=18 total `Q0=-32,035,216`, `Q1=-1,531,579,704`, `Q2=-17,612,915,901` remains uncorrected.
- **Files:** `checks.py` (pure stdlib exact Fraction audit) -> `checks.log`; plus campaign ledger, lane board, directives, dossier updated in place.
- **Opening exploited:** the independent counterexample audit (missing even-spin faces `∂E≠0`) vs the old seed series and old-support Borel jets.
- **Ledger item moved:** C17-L1 (beta18/area18/cost18, redirected to corrected connected-odd enumeration), C17-L2 (cost<=18 Borel-Stokes jet, old constants superseded; corrected cost<=16 baseline delivered), C17-L6 (independent replication baseline); downstream C17-L4/L8 scope/errata.

---

## 1. Adjudication: old-support series is refuted

The old expansion sums connected supports `S` with `∂S=B0` and assigns spins to faces of `S`. The independent counterexample audit shows this misses valid spin networks with odd-spin faces `O` (`∂O=B0`) plus even-spin faces `E` satisfying `∂E≠0`, attached along links of `O`. The minimal instance has activity cost 10: 16 area-8 supports `O` plus one spin-1 face `Q` (four boundary links in the link set of `O`); each exact spin-network amplitude is `1/128`, total `1/8` on monomial `ρ_{1/2}^8 ρ_1`. The old formula predicts zero there. Exhaustive cost<=10 search finds exactly these 16 configurations.

The complete connected-odd cost<=16 enumeration adds 9 missing monomials:

| monomial | cost | configs | amplitude sum |
|---|---:|---:|---:|
| `ρ_{1/2}^8 ρ_1` | 10 | 16 | `1/8` |
| `ρ_{1/2}^{10} ρ_1^2` | 14 | 48 | `1/32` |
| `ρ_{1/2}^{12} ρ_1` | 14 | 576 | `9/32` |
| `ρ_{1/2}^4 ρ_1^5` | 14 | 16 | `2/81` |
| `ρ_{1/2}^{10} ρ_1^3` | 16 | 16 | `1/144` |
| `ρ_{1/2}^{12} ρ_1^2` | 16 | 320 | `7/48` |
| `ρ_{1/2}^{14} ρ_1` | 16 | 3368 | `349/256` |
| `ρ_{1/2}^8 ρ_1^4` | 16 | 32 | `1/108` |
| `ρ_{1/2}^3 ρ_1^5 ρ_{3/2}` | 16 | 16 | `2/81` |

Adding these to the old-support terms gives the corrected coefficients recorded in the Integrator card: beta^10 gains `1/16384`, beta^12 loses `19/786432`, beta^14 gains `12631/849346560`, and beta^16 changes from `-3427667/11415217766400` to `+51396613/11415217766400` (sign flip). Cost<=10/12 corrections are exhaustive; beta^14/16 are exhaustive over connected odd-face supports with a residual disconnected-closed-component caveat at cost>=14.

## 2. Corrected exact Borel jet at t=2

With `z=1/beta`, `ρ_{n/2}=(n+1) S_{n+1}/S_1`, `t=2`, `u=1-t/2`, and `B f(t)=Σ A_N u^N log u + analytic`, exact `Fraction` product-rule arithmetic computes `Q_N=π A_N` for every monomial. Running the same exact jet code on the old-support terms reproduces the published old-support cost<=16 assertions `Q0=-8,372,560`, `Q1=-360,278,232`, `Q2=-3,703,710,921`, `G0=266,042`, `G1=-6,316,284`. Adding the 9 missing monomials contributes:

\[
\Delta Q_0=-2,104,704,\qquad \Delta Q_1=-96,880,704,\qquad \Delta Q_2=-1,064,856,696,
\]

giving corrected cost<=16:

\[
Q_0=-10,477,264,\quad Q_1=-457,158,936,\quad Q_2=-4,768,567,617,
\]
\[
G_0=342,938,\qquad G_1=-8,234,652,\qquad \frac{E_u}{2C_{\log}}=\frac{57,144,867}{2,619,316}=21.8167136\ldots
\]

All three corrected cumulatives remain strictly negative, so no finite-order cancellation occurs through corrected cost<=16. The nearest graph Borel singularity remains `t=2<c_*=3π²/11=2.691710…`. The old-support cost<=18 jet (`Q0=-32,035,216`, `Q1=-1,531,579,704`, `Q2=-17,612,915,901`; descendants and lateral-Stokes ratio `191,447,463/8,008,804`) is missing the cost<=16 correction above plus the not-yet-enumerated cost-18 even-spin sector; it is therefore provisional/stale and full cost<=18 jet is `OPEN`. The old cost-20 partial beta^20 ledger and its leading-log threshold `A20>-412709/524288` are likewise old-support based and require recomputation.

## 3. Ledger status changes

- **C17-L1:** OPEN, redirected. Old beta^10-beta^16/partial beta^18 values refuted. Corrected cost<=16 series delivered. Full beta^18 requires area-18 all-half sum plus cost-18 mixed and missing even-spin sectors. Area<=18 support universe has 122,029 supports (area 18: 101,616).
- **C17-L2:** OPEN, redirected. Old-support cost<=18 jet/log constants superseded; corrected cost<=16 jet delivered exactly; cost-18 even-spin jet and Stokes jump remain the blocking target.
- **C17-L4:** PARTIAL/OPEN. Finite area-16 orbit/amplitude checks (`15007/4096`) and 128 area-18 Möbius negative supports (`-1/262144`) survive; closed-support positivity and all-area sign theorem remain OPEN; stale CSV constants must be replaced.
- **C17-L3:** OPEN general; finite central/constant/abelian legal-torus exclusions remain PROVED.
- **C17-L6:** IN PROGRESS. Exact audit implemented in `checks.py`; replication must use corrected series.
- **C17-L7/L8:** OPEN/in progress. Borel `t=2` obstruction survives corrected coefficients in finite order; actual-Wilson H2/O4c/mass-gap routeI remains OPEN. Public stale-constant audit must add the superseded old-support beta^10-beta^16/jet constants.

## 4. Reproduction, scope, and credits

`checks.py` (pure Python 3 stdlib, exact `Fraction`) verifies: (i) old-support cost<=16 jet equals the published values; (ii) the 9 missing even-spin monomials add the stated `ΔQ`; (iii) corrected totals and `G0,G1`; (iv) arithmetic consistency of the corrected series table; (v) printed corrected constants. All assertions pass (`checks.log`).

Credits (read-only): independent support/amplitude enumeration and counterexample audit; exact seed series ledger; exact Borel product rule; cost-20 mixed-spin family ledger; legal-torus and bridge errata context. No external unlicensed material copied.

**Final labels:** `COUNTEREXAMPLE`/`ERRATUM` for the old-support expansion and its cost<=18/20 constants; `PROVED-CONDITIONAL` for corrected cost<=16 series and Borel jet (exact algebra under the connected-odd enumeration caveat); `OPEN` for full beta^18, cost<=18 corrected jet, legal-torus general membership, closed-support positivity, and all actual 4D SU(2) Wilson statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
