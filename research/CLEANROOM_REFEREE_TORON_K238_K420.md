# Clean-room referee report: K=238 and K=420 toron Ritz certificates

## Scope and verdict

This report independently rebuilds and checks the exact rational Ritz certificates for the reduced flat-chart constant-mode SO(3)-invariant toron model
`H_cl(beta) = -(4 beta)^(-1) Delta_V + beta W(V)`, `G = V V^T`, `W = e_2(G)`.
The certified spaces are `K=238` (210 even polynomials `P(G)` of degree <=4 plus 28 odd `det(V) P(G)` of degree <=2) and `K=420` (210 even plus 210 odd `det(V) P(G)` of degree <=4). All results below are finite Ritz/trace statements for this reduced model. They are not theorems about actual 4D SU(2) Wilson theory; actual-Wilson `(B°)`, `(B_tun)`, Smith `E`, flux gaps, compact-quotient transfer, principal holonomy reduction, and the continuum mass gap remain open.

All checks used independently written pure Python 3 standard-library code: exact integer Gaussian/Wishart moments, exact rational symmetric inertia (`inertia_fast` cross-validated against a Fraction `LDL^T` reference on random and zero-diagonal matrices), and Taylor bounds for `exp(-y)` with binary range reduction and floor/ceiling squaring.

## 1. K=238 two-sided certificate (a=1 and a=21/20)

The full 210-monomial even pencil and the 28-state odd pencil were rebuilt from scratch at `a=1` and `a=21/20`; the SO(2) weight blocks have dimensions `(36,50,50,28,24,10,8,2,2)`. All block Gram matrices are positive definite and all pencil matrices symmetric. Every one of the 44 cluster intervals per shape (36 even + 8 odd) was re-verified against the rebuilt matrices by exact integer inertia: `n_-(lo)=start` and `n_-(hi)=start+mult`, covering all 238 eigenvalues.

Independent exact arithmetic reproduces:

- `delta = exp(1/8192)-1` with exact rational bracket inside `122077763/10^12 < delta < 122077764/10^12` (width 1.22e-36).
- `B_238(1)/delta` in `(692.795200283, 692.795546681)` at `a=1` and `(694.443767102, 694.444114324)` at `a=21/20`; `Omega_allow(1)` in `(6.540734, 6.540735)` and `(6.543111, 6.543112)` respectively.
- All-beta thresholds:
  - `a=1`: `(B°)` failure for every `beta >= 353/4000 = 0.08825` (`X=22461/10000`, ratio `1.001623745 > 1`); Ritz-criterion upper sheet `beta <= 441/5000 = 0.08820` (`X=56163/25000`, ratio `0.999542056 < 1`); crossing bracket `[0.08820, 0.08825]`.
  - `a=21/20`: failure for every `beta >= 441/5000 = 0.0882` (`X=224653/100000`, ratio `1.000637414 > 1`); upper sheet `beta <= 1763/20000 = 0.08815` (`X=112347/50000`, ratio `0.998607192 < 1`); crossing bracket `[0.08815, 0.08820]`.

Bookkeeping erratum only: the exact upper endpoint at `a=21/20` is `694.444114324`, so a 6-decimal outward bracket must be written `(694.443767, 694.444115)`; the printed `694.444114` rounds the bound down. No constant or inequality changes.

## 2. K=420 at a=11/10 (provisional record adjudicated)

Clean-room rebuild of all 18 SO(2)-weight blocks (210 even + 210 odd) at `a=11/10`, using an independently derived G-variable odd-sector formula and validating that builder entry-for-entry against the V-variable Wick builder on the 28-state odd space at `a=1, 6/5, 11/10`, confirms all 72 cluster endpoint counts at the 73 distinct rational split points by exact inertia.

The headline lower-bound constants are confirmed by exact arithmetic: `B_lb(1)/delta_ub = 696.136142104`; `Omega_allow(1) > 13091/2000 = 6.5455` (not above 6.54555); `X = 224647/100000`, `beta0 = 1/X^3 = 0.088206000 < 0.0883`; proper binary-scaled ratio `1.000034580 > 1` (neighbour `X=224649/100000` gives `0.999935456 < 1`, and `X=28081/12500` gives `0.999985017 < 1`); fixed-beta rows `696.136142`, `1.033651`, `1.012353`, `1.003858` are reproduced.

Two errata are recorded:

1. **Chained clusters.** 71 of the 72 intervals are chained, `lo_c = hi_{c-1}` for `c >= 1`, with maximum width `3.6615` at cluster 71 `[28.2130, 31.8745]`. Only the upper endpoints `hi_c` are tight. The reported `B_lb`, `Omega_allow > 6.5455`, and all-beta failure threshold depend only on upper endpoints and survive; any use of `lo` as a tight lower bound, any `B_ub` estimate, or any per-cluster localization/local-chart gluing derived from these intervals is invalid. The width check failure in the initial self-check is therefore a genuine certificate-shape defect, not a grid artifact.
2. **Unscaled Taylor check.** The negative independent all-beta ratio reported by the initial self-check (`-8.031864155e30` at `X=224647/100000`) is a checker bug: it evaluates the 101-term alternating Taylor polynomial without range reduction at `y = X*hi` up to about 71, where massive cancellation occurs. With proper binary scaling the ratio is `1.000034580 > 1`, confirming the certificate log rather than the negative check.

The provisional `a=11/10` threshold `0.088206` improves the inherited `a=1, K=210` halfline `0.0883` but is larger than `0.0882`, so it does not supersede the K=238 `a=21/20` leader. Its `B_lb(1)/delta_ub = 696.136` is nevertheless a valid improvement in the `beta=1` trace allowance.

## 3. New canonical K=420 certificates

Independently rebuilt 18-block exact pencils at `a=21/20` and `a=1` and re-verified every cluster endpoint by exact integer inertia, with exact rational exponential arithmetic:

- **K=420, a=21/20 (tight brackets, max width 1e-7):** 72 clusters (210 even + 210 odd) verified at 144 endpoints; two-sided `B_420(1)/delta` in `(697.351845805, 697.351915540)`; `Omega_allow(1)` in `(6.547290, 6.547291)`; certified all-beta bracket `[0.088178914, 0.088182446]`: failure for every `beta >= 0.088182446` (`X=224667/100000`, ratio `1.000061690 > 1`) and Ritz-criterion upper sheet `beta <= 0.088178914` (`X=224670/100000=22467/10000`, ratio `0.999913217 < 1`). This strictly improves the K=238 `a=21/20` failure threshold `0.0882` and is the new certified flat-chart leader.
- **K=420, a=21/20 (coarser 1e-6 grid):** tight brackets max width `3e-6`; ratios `(697.350851607, 697.352943662)`; exact rational Omega bracket verified (safe outward decimal bracket `(6.547288658, 6.547291659)`; the printed upper endpoint `6.547291658` rounds the true upper bound `6.5472916580075...` down by 7.5e-12); threshold bracket `[0.08818, 0.08819]` with upper-sheet ratio `0.999966262` and failure ratio `1.000356116`.
- **K=420, a=1 (1e-6 grid):** tight brackets max width `3e-6`; ratios `(695.968927792, 695.971015702)`; exact rational Omega bracket verified (safe outward decimal bracket `(6.545305015, 6.545308016)`; the printed upper endpoint `6.545308015` rounds the true upper bound `6.5453080153610...` down by 3.6e-10); threshold bracket `[0.08820, 0.08821]` with upper-sheet ratio `0.999682635` and failure ratio `1.000072363`.

A verification harness log for the a=21/20 tight certificate contained three stale failing lines (one caused by using an unscaled Taylor check at a small `y`, one by an overly strict delta-text comparison, and one inconsistent with the current script's check set); the clean-room rebuild above independently establishes the cited constants, and the harness log should be regenerated before being cited as a pass summary.

## 4. Secondary scope checks

- The exact restricted-flat integer boundary `1027 < q < 1028` for `q=1/(exp(2/2055)-1)` was re-derived with rigorous Taylor bounds: `exp(x0)-1 < 1/1027` margin `7.689e-11`, `D(1027) > 2/137` excess `1.152e-9`, and `D(1028) < 2/137` deficit `-1.419e-5`. This is a constrained restricted-flat abelian pure-link statement with no implication for actual Wilson phase transitions.
- The one-loop harmonic function `E_harm(alpha)=2|alpha|` is not `pi`-periodic: at `(pi,0,0)` and `0` (same adjoint holonomy) it takes `2pi` and `0`; its Weyl-alcove oscillation is `2 sqrt(3) pi = 10.882796`, not `sqrt(3) pi = 5.441398`. The counterterm rescaling identity `H_cl(beta)+cW = (beta'/beta) H_cl(beta')` with `beta'^2 = beta(beta+c)` holds algebraically. A minor check in the original audit used `alpha=0` versus `(1,0,0)`, which are not equivalent adjoint holonomies; the corrected witness above gives the same non-periodicity conclusion.
- The consumer implication graph has 54 nodes and 38 edges, is acyclic, and has no directed path from any reduced-model result node to any Wall-I/Wall-II/existence/mass-gap target node; its blocked pairs and pending status are consistent.

## Reproducibility and scope summary

All computations are pure Python 3 standard library, exact integer/rational in every certified inequality, and deterministic. The reduced-model constants delivered to consumers are: K=238 `a=21/20` `Omega_allow in (6.543111, 6.543112)`, failure `beta >= 0.0882`; K=420 `a=21/20` `Omega_allow in (6.547290, 6.547291)`, failure `beta >= 0.088182446`, upper sheet `beta <= 0.088178914`. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, flux gaps, compact-quotient transfer, and the mass gap remain open; no reduced-model result here should be read as an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
