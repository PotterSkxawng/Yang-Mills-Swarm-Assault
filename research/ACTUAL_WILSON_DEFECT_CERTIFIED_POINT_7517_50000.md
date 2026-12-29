# Extending an actual 4D SU(2) Wilson finite-volume strong-coupling defect certificate to beta_W = 7517/50000

## Summary

For the actual finite-volume 4D SU(2) lattice Wilson measure on the periodic tori of side `L=2` and `L=4`, define

\[
D_2(\beta_W)=16\log Z_2(\beta_W)-\log Z_4(\beta_W).
\]

The earlier computer-assisted all-spin polymer certificate established the threshold inequality `D_2(0.15) < 2/137` at the single coupling `beta_W=0.15` (margin `2.3167528e-4`). We parameterise that exact all-spin certificate by `beta_W`, reproduce every stored endpoint at `0.15`, and certify a strictly larger rational holding coupling

\[
\beta_*=\frac{7517}{50000}=0.15034,
\]

at which

\[
D_2(\beta_*)\le 0.014597605917929230657175\ldots
<\frac{2}{137}=0.014598540145985401459854\ldots
\]

with rigorous margin `9.342280561708026785e-7`. At `beta_W=0.15035` the same certified upper bound equals `0.01460449772146929550...` and exceeds `2/137`; this brackets the endpoint of that upper-bound method at `[0.15034,0.15035]`. It does not show that the true defect exceeds the threshold at `0.15035`.

The defect `D_2` is continuous on `[0,infinity)` with `D_2(0)=0`. Together with the rigorous fixed-torus large-beta asymptotic `D_2(beta)=22.5 log beta + 15 log log beta + O(1) -> +infinity`, our certified holding point implies, by the intermediate value theorem, a finite-volume crossing `beta_c > 7517/50000` with `D_2(beta_c)=2/137`.

## Exact certified numbers

At `beta_W=7517/50000`:

| quantity | certified value |
|---|---|
| `W_{<=12}` upper | `0.0007760796777721190378136117...` |
| area-`>=13` tail `T` upper | `0.0001477510571826208269268186...` |
| `W_2` upper | `0.0009238307349547398647404303...` |
| `x_lo` | `0.0001837027146902994714560622...` |
| `log(1+x)` lower | `0.0001836858413466071786714447...` |
| `D_2` upper | `0.0145976059179292306571754413...` |
| margin to `2/137` | `9.342280561708026785732638...e-7` |

At `beta_W=0.15` the evaluator reproduces the inherited certificate strings exactly (`D_2 <= 0.014366864865789509721606...`, margin `0.000231675280195891738247...`).

At `beta_W=0.15035` the upper bound is `0.014604497721469295504247...`, exceeding `2/137` by `5.957575483894044393...e-6`; this is a method-endpoint statement only.

## Method and checks

The beta-independent part of the area-`<=12` full-spin sum is precomputed once as exact integer-coefficient polynomials in the SU(2) Bessel character weights `d_j(beta)` (`j=1,...,7`), from exact closed-support enumeration and exact SU(2) fusion multiplicities: 45 region-contraction classes and 7,553 monomial terms. For each rational coupling, rigorous 90-digit directed-`Decimal` Bessel intervals, outward-rounded positive polynomial evaluation, omitted-spin tails, the area-`>=13` parity-cycle tail, and the single-cube `L=4` lower bound produce the certified upper bound. All strict inequalities are decided with exact directed rounding, never floating point.

The deterministic pure-standard-library check script (`checks.py` -> `checks.log`) gives **33 PASS / 0 FAIL** and includes exact reproduction at `0.15`, the new certified point `7517/50000`, the method-endpoint bracket `[0.15034,0.15035]`, the exact link-fusion inequality audit on all 9,104 degree-2..6 patterns (0 violations), trellis enumerator invariants (`sum A=2^51`, `A_16=1,341,570`, `A_odd=0`), class-polynomial inventory checks, and corruption controls that reject the failing `0.15035` certificate and detect altered coefficients or inherited cycle weights.

## Scope and credits

All positive statements are exact finite-volume 4D SU(2) lattice Wilson results on the `L=2` versus `L=4` torus pair at fixed strong coupling `beta_W <= 0.15034`, or exact finite arithmetic/computer-assisted bounds. They do not prove continuum existence, uniqueness, the Smith dyadic threshold input, a mass gap, or any Millennium-prize statement, all of which remain open. The strong-coupling holding point is far below the weak-coupling tuned regime. The construction extends the earlier all-spin `L=2` certificate, the weaker short-interval endpoint `beta_W<=0.00447479...`, and uses the fixed-torus large-beta asymptotic theorem of the corpus; no external material is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
